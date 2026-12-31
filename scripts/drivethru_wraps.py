"""Build one-page cover proofs on the original Lightning Source job sheets.

Run after prepare_proofs.py and drivethru_proofs.py. Pass the same ICC file.
Template PDFs stay in output/pdf/templates alongside the local proofs.
"""
from hashlib import sha256
from pathlib import Path
import os
import subprocess
import sys
import zlib

import numpy as np
import pikepdf as pdf
import pymupdf as fitz
from PIL import ImageCms

from drivethru_proofs import PROFILE_SHA, limit_ink, press_document
from prepare_proofs import BOOKS, EDITION, OUT, ROOT

# Outlined job tickets. Protect against transposing identically named attachments.
TEMPLATES = {
    "player": ("CSS5641485", 0.634, "dfb9eaf4425dbcdd4637c550e7e523269a3bb583dcabc2779037dfd139d73fcb"),
    "da": ("CSS5641486", 0.790, "9a5d36884f1cb6b9ecfa0366745e48c6cac30e1be3e43c17226f2cecac760eca"),
}
SHEET = [0, 0, 1512, 864]
BASE = 54.09743  # lower edge of the blue area in both jobs, in PDF coordinates


def cover_plate(key, spine, profile):
    title, count, *_ = BOOKS[key]
    layout = OUT / "layouts" / (key + "-dt-base.pdf")
    subprocess.run([os.environ.get("TYPST", "typst"), "compile", "--root", ".",
                    "--font-path", "design/player-book/fonts", "--input", "book=" + key,
                    "--input", f"spine={spine}", "--input", "printer=drivethru",
                    "design/publication/wrap.typ", str(layout)], cwd=ROOT, check=True)
    with fitz.open(OUT / "readers" / ("Deeds of Legend - " + title + ".pdf")) as src, fitz.open(layout) as base:
        assert len(src) == count and EDITION["paperback"][key] in src[1].get_text()
        page = base[0]
        assert abs(page.rect.width - (1242 + spine)) < .001
        page.show_pdf_page(fitz.Rect(621 + spine, 9, 1233 + spine, 801), src, 0)
        rgb = page.get_pixmap(dpi=300).pil_image()
    colors = ImageCms.profileToProfile(rgb, ImageCms.createProfile("sRGB"), str(profile), outputMode="CMYK")
    data = np.array(colors)
    limit_ink(data)
    return rgb.size, zlib.compress(data.tobytes(), 6)


def fit(key, profile):
    ticket, inches, digest = TEMPLATES[key]
    title, count, *_ = BOOKS[key]
    path = OUT / "templates" / f"{key}-{count+1}.pdf"
    if sha256(path.read_bytes()).hexdigest() != digest:
        raise ValueError(f"Expected {ticket} for {count+1} pages")
    with pdf.open(OUT / "drivethru" / (key + "-interior.pdf")) as interior:
        assert len(interior.pages) == count and count % 4 == 3
    spine = round(inches * 72, 3)
    left = 891 - spine - 621
    with fitz.open(path) as original:
        # Black vertical crop marks below the artwork, including both spine folds.
        marks = sorted(round(r["rect"].x0, 3) for r in original[0].get_drawings()
                       if r["rect"].width == 0 and 21 < r["rect"].height < 22)
        assert marks == [round(left+9, 3), round(891-spine, 3), 891, 1503], marks
    (w, h), pixels = cover_plate(key, spine, profile)
    out = press_document(title + " | DriveThru softcover", profile)
    with pdf.open(path) as src:
        out.pages.append(src.pages[0])
    sheet = out.pages[0]
    assert list(sheet.MediaBox) == SHEET
    sheet.TrimBox = sheet.BleedBox = sheet.MediaBox
    # Preserve the printer's outlined job information, QR and crop marks. Remove
    # the sample barcode object entirely. Clear chromatic guides under the plate.
    barcode, = [name for name, obj in sheet.images.items() if (obj.Width, obj.Height) == (719, 573)]
    commands = []
    for args, op in pdf.parse_content_stream(sheet):
        code = str(op)
        if code == "Do" and str(args[0]) == barcode:
            continue
        if code in ("rg", "RG"):
            shade = 1 - float(args[0]) if args[0] == args[1] == args[2] else 0
            args, op = [0, 0, 0, shade], pdf.Operator("k" if code == "rg" else "K")
        elif code in ("k", "K") and any(args[:3]):
            args = [0, 0, 0, 0]
        commands.append((args, op))
    del sheet.Resources.XObject[barcode]
    plate = out.make_stream(pixels)
    plate.update(pdf.Dictionary(Type=pdf.Name.XObject, Subtype=pdf.Name.Image, Width=w, Height=h,
                                ColorSpace=pdf.Name.DeviceCMYK, BitsPerComponent=8, Filter=pdf.Name.FlateDecode))
    sheet.Resources.XObject.Cover = plate
    # The last vector rectangle defines the exact 0.75 x 0.5 inch SKU reserve.
    overlay = (f"\nQ\nq {1242+spine:.3f} 0 0 810 {left:.3f} {BASE} cm /Cover Do Q\n"
               f"q 0 0 0 0 k {left+518:.3f} {BASE+75} 54 36 re f Q\n")
    sheet.Contents = out.make_stream(b"q\n" + pdf.unparse_content_stream(commands) + overlay.encode())
    dest = OUT / "drivethru" / (key + "-wrap.pdf")
    out.save(dest, force_version="1.3", object_stream_mode=pdf.ObjectStreamMode.disable)
    with pdf.open(dest) as result:
        page, = result.pages
        assert list(page.MediaBox) == SHEET and len(page.images) == 2
        assert sorted(obj.Height for obj in page.images.values()) == [370, h]
        assert all(str(op) not in ("rg", "RG") for _, op in pdf.parse_content_stream(page))
    print(ticket, key, count+1, inches, w, h, dest, flush=True)


if __name__ == "__main__":
    icc = Path(sys.argv[1])
    if sha256(icc.read_bytes()).hexdigest() != PROFILE_SHA:
        raise ValueError("Use the verified CGATS21_CRPC1 profile")
    for book in TEMPLATES:
        fit(book, icc)
