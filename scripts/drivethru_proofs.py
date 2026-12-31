"""Make 300 dpi, four-channel softcover interior proofs from prepare_proofs.py.
Supply the path to CGATS21_CRPC1.icc as the argument. Requires numpy, Pillow,
pikepdf and PyMuPDF. Inspect the proofs before submission to a printer.
"""
from concurrent.futures import ProcessPoolExecutor
from datetime import datetime, timezone
from hashlib import sha256
from pathlib import Path
import sys
import zlib

import numpy as np
from PIL import ImageCms
import pymupdf as fitz
import pikepdf as pdf

from prepare_proofs import BOOKS, OUT

PROFILE_SHA = 'f0d784825f8f358db94fd71c7de9f56ba228df9a606667fa7c1a9850332fa317'
XMP = '{http://ns.adobe.com/pdfx/1.3/}'


def init(path, profile):
    global source, transform
    source = fitz.open(path)
    transform = ImageCms.buildTransform(ImageCms.createProfile('sRGB'), str(profile), 'RGB', 'CMYK')


def plate(n):
    page = source[n]
    rgb = page.get_pixmap(dpi=300).pil_image()
    # Convert dark manuscript type to black only. Preserve reversed type.
    data = np.array(ImageCms.applyTransform(rgb,transform))
    a = np.asarray(rgb)
    for color in {s['color'] for b in page.get_text('dict',flags=0)['blocks']
                  for line in b['lines'] for s in line['spans'] if s['size']<=24}:
        r,g,b = color>>16,(color>>8)&255,color&255
        if max(r,g,b) < 130:
            data[(a[:,:,0]==r)&(a[:,:,1]==g)&(a[:,:,2]==b)] = (0,0,0,255)
    limit_ink(data)
    return rgb.size,zlib.compress(data.tobytes(),3)


def limit_ink(data):
    # Keep black and reduce chromatic ink proportionally over the 240% limit.
    total = data.sum(axis=2,dtype=np.uint16)
    mask = total>612
    if mask.any():
        pixels = data[mask].astype(np.uint32)
        k = pixels[:,3:4]
        pixels[:,:3] = pixels[:,:3]*(612-k)//(total[mask,None]-k)
        data[mask] = pixels
        assert data[mask].sum(axis=1).max()<=612


def press_document(title,profile):
    out = pdf.Pdf.new()
    icc = out.make_stream(profile.read_bytes())
    icc.N = 4
    out.Root.OutputIntents = [out.make_indirect(pdf.Dictionary(
        Type=pdf.Name.OutputIntent,S=pdf.Name.GTS_PDFX,OutputConditionIdentifier='CGATS21_CRPC1',
        RegistryName='http://www.color.org',DestOutputProfile=icc))]
    stamp = datetime.now(timezone.utc).strftime('D:%Y%m%d%H%M%SZ')
    out.docinfo.update(pdf.Dictionary(Title='Deeds of Legend — '+title,Author='Bruce Moser',
        CreationDate=stamp, ModDate=stamp,Trapped=pdf.Name('/False'),
        GTS_PDFXVersion='PDF/X-1:2001',GTS_PDFXConformance='PDF/X-1a:2001'))
    with out.open_metadata(set_pikepdf_as_editor=False,update_docinfo=False) as meta:
        meta[XMP+'GTS_PDFXVersion']='PDF/X-1:2001'
        meta[XMP+'GTS_PDFXConformance']='PDF/X-1a:2001'
        meta['pdf:Trapped']='False'
        meta['dc:title']=str(out.docinfo.Title)
        meta['dc:creator']=['Bruce Moser']
    return out


def press(key, profile):
    title,count,*_ = BOOKS[key]
    layout = OUT/'layouts'/(key+'-bleed.pdf')
    with fitz.open(layout) as src:
        assert len(src)==count and count%4==3
    out = press_document(title,profile)
    with ProcessPoolExecutor(max_workers=5,initializer=init,initargs=(layout,profile)) as pool:
        for i,((w,h),data) in enumerate(pool.map(plate,range(count))):
            page = out.add_blank_page(page_size=(621,810))
            x = 9 if i%2 else 0
            page.TrimBox=[x,9,612+x,801]
            page.BleedBox=page.MediaBox
            im=out.make_stream(data)
            im.update(pdf.Dictionary(Type=pdf.Name.XObject,Subtype=pdf.Name.Image,
                Width=w,Height=h,ColorSpace=pdf.Name.DeviceCMYK,BitsPerComponent=8,
                Filter=pdf.Name.FlateDecode))
            page.Resources = pdf.Dictionary(XObject=pdf.Dictionary(Plate=im))
            page.Contents=out.make_stream(b'q 621 0 0 810 0 0 cm /Plate Do Q')
            if i%25==0: print(key,i+1,flush=True)
    dest = OUT/'drivethru'/(key+'-interior.pdf')
    out.save(dest,force_version='1.3',object_stream_mode=pdf.ObjectStreamMode.disable)
    with pdf.open(dest) as proof:
        assert len(proof.pages)==count and proof.pdf_version=='1.3'
        assert all(p.Resources.XObject.Plate.ColorSpace==pdf.Name.DeviceCMYK for p in proof.pages)
    print(dest, dest.stat().st_size, flush=True)


if __name__=='__main__':
    path = Path(sys.argv[1])
    assert sha256(path.read_bytes()).hexdigest()==PROFILE_SHA
    for name in sys.argv[2:] or BOOKS:
        press(name,path)
