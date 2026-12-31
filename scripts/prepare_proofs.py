"""Separate reader PDFs, handouts and US Letter paperback proof layouts.
Run after build_starter_kit.py. No uploads. Needs PyMuPDF and Typst 0.15.1.
"""
import json
import os
import shutil
import subprocess
from pathlib import Path

import pymupdf as pdf

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'output/pdf'
EDITION = json.loads((ROOT / 'design/publication/edition.json').read_text())
BOOKS = {
    'player': ('Player’s Book', 243, 'character-sheet', 236, 'winds-and-thunder', 94, 95),
    'da': ('Dungeon Architect’s Guide & Bestiary', 303, 'table-tools', 282, 'bell-at-the-crossing', 12, 16),
}


def extract(doc, stem, start, end):
    part = pdf.open()
    part.insert_pdf(doc, from_page=start-1, to_page=end-1, links=True)
    part.set_metadata(dict(title='Deeds of Legend — ' + stem.replace('-', ' ').title(), author='Bruce Moser'))
    part.save(OUT / 'printables' / (stem+'.pdf'), garbage=4, deflate=True)


def layout(key, src, title, start):
    # Keep the folios and recto starts of the digital edition.
    leaf = OUT / 'layouts' / (key+'-title.pdf')
    subprocess.run([os.environ.get('TYPST','typst'), 'compile', '--root', '.',
                    '--font-path','design/player-book/fonts','--input','binding=paperback',
                    '--pages','1','--no-pdf-tags',f'design/{key}-book/book.typ',str(leaf)],
                   cwd=ROOT, check=True)
    front = pdf.open(leaf)
    assert title in ' '.join(front[0].get_text().split())
    body = pdf.open()
    margins = [612]*4
    for i in range(len(src)):
        doc = front if i == 0 else src
        p = body.new_page(width=621, height=810)
        trim = 9 if i%2 else 0
        p.set_trimbox(pdf.Rect(trim,9,trim+612,801))
        p.set_bleedbox(p.rect)
        paper = (1,1,1) if start <= i+1 <= start+3 else (247/255,243/255,233/255)
        p.draw_rect(p.rect, fill=paper, color=None)
        # Reserve six points of additional space on the binding side.
        x = trim + (6 if not i%2 else -6)
        rect = pdf.Rect(x+18.36,32.76,x+593.64,777.24)
        p.show_pdf_page(rect, doc, i)
        for w in p.get_text('words'):
            sides = [w[0]-trim, trim+612-w[2]]
            distances = (sides[::-1] if i%2 else sides) + [w[1]-9,801-w[3]]
            margins = list(map(min, margins, distances))
    print(key,'minimum text clearance (pt) inner, outer, top, bottom',*[round(v,1) for v in margins],flush=True)
    assert margins[0] >= (45 if len(src)>300 else 36) and min(margins[1:]) >= 36
    body.set_metadata(dict(title='Deeds of Legend — '+title, author='Bruce Moser'))
    body.save(OUT/'layouts'/(key+'-bleed.pdf'),garbage=2,deflate=True)


def wrap(key, src):
    spine = (len(src)+1)*0.002347*72
    file = OUT/'layouts'/(key+'-base.pdf')
    subprocess.run([os.environ.get('TYPST','typst'), 'compile','--root','.',
                    '--font-path','design/player-book/fonts','--input','book='+key,
                    '--input','spine='+str(spine),'--input','printer=kdp',
                    'design/publication/wrap.typ',str(file)],cwd=ROOT,check=True)
    base = pdf.open(file)
    assert len(base)==1
    page = base[0]
    page.show_pdf_page(pdf.Rect(621+spine,9,1233+spine,801),src,0)
    out = pdf.open()
    cover = out.new_page(width=page.rect.width,height=810)
    cover.insert_image(cover.rect,pixmap=page.get_pixmap(dpi=300),keep_proportion=False)
    cover.set_trimbox(pdf.Rect(9,9,1233+spine,801))
    cover.set_bleedbox(cover.rect)
    out.save(OUT/'kdp'/(key+'-wrap.pdf'),deflate=True)


def player_maps():
    for paper,pages in (('tabloid',2),('letter',3)):
        dest=OUT/'printables'/f'crossing-maps-{paper}.pdf'
        subprocess.run([os.environ.get('TYPST','typst'), 'compile','--root','.',
                        '--font-path','design/player-book/fonts','--input','paper='+paper,
                        'design/da-book/table-maps.typ',str(dest)],cwd=ROOT,check=True)
        with pdf.open(dest) as doc:
            assert len(doc)==pages
            assert all(page.rect==pdf.Rect(0,0,1224 if paper=='tabloid' else 612,792)
                       for page in doc)


def prepare(key):
    title,count,sheets,start,sample,first,last = BOOKS[key]
    path = next((ROOT/'design'/(key+'-book')/'output').glob('heroes*.pdf'))
    src = pdf.open(path)
    assert len(src) == count and (count+1)%4 == 0
    assert src.metadata['author']=='Bruce Moser'
    isbn = EDITION['paperback'][key]
    assert (isbn and isbn in src[1].get_text()) or (not isbn and 'ISBN' not in src[1].get_text())
    assert {'https://omniscientforge.com/system/','https://creativecommons.org/licenses/by/4.0/'} <= {
        a.get('uri','') for a in src[1].get_links()}
    for p in src:
        assert p.rect == pdf.Rect(0,0,612,792)
        assert not any(word in p.get_text() for word in ('Playtest Edition','Starter Kit','Design Review','Raise a Frame'))
    for x in {f[0] for p in src for f in p.get_fonts()}:
        assert src.extract_font(x)[3], x
    shutil.copy2(path, OUT/'readers'/('Deeds of Legend - '+title+'.pdf'))
    extract(src,sheets,start,start+3)
    extract(src,sample,first,last)
    if key == "da":
        player_maps()
    wrap(key,src)
    layout(key,src,title,start)


if __name__=='__main__':
    for folder in ('printables','readers','layouts','kdp','drivethru'):
        (OUT/folder).mkdir(parents=True,exist_ok=True)
    for k in BOOKS:
        prepare(k)
