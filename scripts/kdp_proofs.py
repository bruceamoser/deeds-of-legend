"""Flatten illustrated print pages at 300 dpi, leaving text-only pages as vectors."""
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
import zlib

import pikepdf as pdf
import pymupdf as fitz

from prepare_proofs import BOOKS, OUT


def init(path):
    global src
    src = fitz.open(path)


def page_data(i):
    if not src[i].get_images():
        return None
    pix = src[i].get_pixmap(dpi=300)
    return pix.width, pix.height, zlib.compress(pix.samples, 6)


def flatten(key):
    src_path = OUT/'layouts'/(key+'-bleed.pdf')
    dest = OUT/'kdp'/(key+'-interior.pdf')
    with pdf.open(src_path) as out:
        assert len(out.pages)==BOOKS[key][1]
        with ProcessPoolExecutor(max_workers=5,initializer=init,initargs=(src_path,)) as pool:
            for i,result in enumerate(pool.map(page_data,range(len(out.pages)))):
                if result is None:
                    continue
                w,h,data = result
                im = out.make_stream(data)
                im.update(pdf.Dictionary(Type=pdf.Name.XObject,Subtype=pdf.Name.Image,
                    Width=w,Height=h,ColorSpace=pdf.Name.DeviceRGB,BitsPerComponent=8,
                    Filter=pdf.Name.FlateDecode))
                page = out.pages[i]
                page.Resources = pdf.Dictionary(XObject=pdf.Dictionary(Art=im))
                page.Contents = out.make_stream(b'q 621 0 0 810 0 0 cm /Art Do Q')
        # DriveThru supplies a tracking page. KDP needs our own trailing blank.
        blank = out.add_blank_page(page_size=(621,810))
        blank.TrimBox = [9,9,621,801]
        blank.BleedBox = blank.MediaBox
        temp = dest.with_suffix('.new.pdf')
        out.save(temp)
    assert temp.stat().st_size < 650_000_000
    with fitz.open(temp) as doc:
        assert len(doc)==BOOKS[key][1]+1
        for page in doc:
            assert page.rect==fitz.Rect(0,0,621,810)
            assert not page.get_links()
            for x in page.get_images():
                assert not x[1] and x[2]>=2588 and x[3]>=3375
            for f in page.get_fonts():
                assert doc.extract_font(f[0])[3]
    temp.replace(dest)
    print(dest,dest.stat().st_size,flush=True)


if __name__=='__main__':
    for name in BOOKS:
        flatten(name)
