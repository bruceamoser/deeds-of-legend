"""Inspect the finished reader PDFs. Requires PyMuPDF, Pillow and ImageHash."""
import csv
from collections import defaultdict
from hashlib import sha256
from pathlib import Path
from io import BytesIO
import sys

from PIL import Image
import imagehash
import numpy as np
import pymupdf as pdf

root = Path(__file__).resolve().parents[1]
paths = [Path(p) for p in sys.argv[1:]] or [
    next((root/'design'/folder/'output').glob('heroes*.pdf')) for folder in ('player-book','da-book')]
out = root/'output/pdf/review'/('baseline' if sys.argv[1:] else 'current')
out.mkdir(exist_ok=True, parents=True)
art = defaultdict(list)
perceptual = {}
rows = []
pages = []
spaces = []


def clear_ends(page):
    # Half-scale grayscale scan, excluding folios and running heads.
    pix = page.get_pixmap(matrix=pdf.Matrix(.5,.5), colorspace=pdf.csGRAY)
    body = np.frombuffer(pix.samples, dtype=np.uint8).reshape(pix.height,pix.width)[24:373]
    result = []
    for column in (body[:,20:148],body[:,157:286]):
        ink = np.flatnonzero((column < 197).sum(axis=1) > 1)
        result.append(int(2*(len(body)-ink[-1])) if ink.size else 2*len(body))
    return result


for key, path in zip(('Player','Guide'),paths,strict=True):
    doc = pdf.open(path)
    assert all(1 <= item[2] <= len(doc) for item in doc.get_toc())
    cache = {}
    links = 0
    numbered = 0
    for n,p in enumerate(doc,1):
        words = p.get_text('words')
        body = [w for w in words if 48<w[1]<745]
        refs = p.get_links()
        links += len(refs)
        bad = [r for r in refs if r['kind']!=pdf.LINK_URI and not 0<=r.get('page',-1)<len(doc)]
        if bad:
            raise ValueError((key,n,bad[:1]))
        left, right = clear_ends(p)
        spaces.append([key,n,left,right,min(left,right)>120])
        if not sys.argv[1:]:
            for ref in refs:
                if ref['kind']==pdf.LINK_URI:
                    continue
                text = ' '.join(w[4] for w in words
                                if pdf.Point((w[0]+w[2])/2,(w[1]+w[3])/2) in ref['from'])
                if text.isdecimal() and len(text)<=3:
                    numbered += 1
                    if int(text) != ref['page'] + 1:
                        raise ValueError((key,n,'wrong page',text,ref['page']+1))
        for info in p.get_image_info(xrefs=True):
            x = info['xref']
            if not x: continue
            if x not in cache:
                pix = pdf.Pixmap(doc,x)
                if pix.colorspace.n!=3:
                    pix=pdf.Pixmap(pdf.csRGB,pix)
                mask = doc.xref_get_key(x,'SMask')
                if mask[0]=='xref':
                    pix=pdf.Pixmap(pix,pdf.Pixmap(doc,int(mask[1].split()[0])))
                im = pix.pil_image()
                if im.mode=='RGBA':
                    base = Image.new('RGB',im.size,'white')
                    base.paste(im,mask=im.getchannel('A'))
                    im=base
                digest = sha256(im.tobytes()).hexdigest()
                cache[x]=digest
                perceptual[digest]=imagehash.phash(im)
            digest=cache[x]
            art[digest].append(f'{key} {n}')
            box=pdf.Rect(info['bbox'])
            dpi=min(72*info['width']/box.width,72*info['height']/box.height)
            rows.append([key,n,x,digest,str(perceptual[digest]),round(dpi),round(box.width),round(box.height)])
        pages.append([key,n,len(body),len(refs),len(p.get_image_info()),round(max((w[3] for w in body),default=0))])
    print(key,len(doc),'pages',links,'links',len(doc.get_toc()),'bookmarks',numbered,'numeric links checked',flush=True)
    # Single-page covers followed by even/odd spreads at full physical size.
    spread=pdf.open()
    for i in range(0,len(doc)+1,2):
        leaf=spread.new_page(width=1224,height=792)
        for side in range(2):
            n=i+side
            if 1<=n<=len(doc):
                leaf.show_pdf_page(pdf.Rect(side*612,0,(side+1)*612,792),doc,n-1)
    spread.save(out/(key+'-spreads.pdf'),garbage=2,deflate=True)
for stem,header,data in [('pages','book,page,body_words,links,images,last_text_y',pages),
                         ('spaces','book,page,left_pt,right_pt,flag',spaces),
                         ('images','book,page,xref,decoded_sha256,phash,ppi,width_pt,height_pt',rows)]:
    with (out/(stem+'.csv')).open('w') as f:
        w=csv.writer(f)
        w.writerow(header.split(','))
        w.writerows(data)
with (out/'matches.txt').open('w') as f:
    for h,uses in art.items():
        if len(uses)>1: print('Same pixels',*uses,file=f)
    for i,h in enumerate(art):
        for k in list(art)[:i]:
            distance=perceptual[h]-perceptual[k]
            if distance<=7: print('Check',distance,art[h],art[k],file=f)

# A copy can be renamed or embedded under a different PDF xref.
# Only shared marks and functional, miniature discipline glyphs may recur.
if not sys.argv[1:]:
    for digest, uses in art.items():
        if len(uses) == 1:
            continue
        placements = [row for row in rows if row[3] == digest]
        if all(row[0] == 'Player' and max(row[6:]) <= 22 for row in placements):
            continue
        if set(uses) <= {'Guide 1','Player 1','Guide 2','Player 2',
                         'Player 236','Player 237','Player 238','Player 239'} and all(
                max(row[6:]) <= 100 for row in placements):
            continue
        raise ValueError(f'Illustration repeated across the set: {uses}')
