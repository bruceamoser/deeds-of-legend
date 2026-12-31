# First edition · production notes

The two softcovers are scheduled for April 2, 2027. Bruce supplied the day and month. The year is the next April after the December 2026 review. Prices follow his approximate $7 equal-channel target. See [pricing](pricing.md), [visual review](visual-review.md) and [the checklist](checklist.md).

Bruce selected arched frames (direction B), the existing dragon crest, his byline and creative roles, the five proofreaders and playtesters, the dedication to Kandi, First edition and permission to copy the play aids for personal noncommercial use. The copyright range runs from 2024 through the planned publication year. Generated art includes the two cover paintings, ferry panorama, transparent treasure and 18 new interior pieces in the second pass and Nera in the bell loft in the third. The [Legend System SRD](https://omniscientforge.com/system/) and its license file limit the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) grant to SRD rules text, tables and reusable examples. The notice on p. 2 credits Bruce Moser for Legend System design separately and distinguishes the Deeds material.

## Paperback records

Bruce authorized both records, both approved JPGs and publication of the site. The [Bowker dashboard](https://www.myidentifiers.com/isbn_dashboard) confirmed both submissions on December 31, 2026. Both displayed **Pending** and offered a change link for the uploaded image. The unused numbers had no earlier title assignments. Local JPGs and the submission log are in `output/pdf/bowker/`. Use each number only for its stated paperback. Digital readers identify the corresponding print edition on page 2.

| Deeds of Legend subtitle | Paperback ISBN | Billed pages | US price |
|---|---|---:|---:|
| Player’s Book | 979-8-9833693-4-4 | 244 | $45 |
| Dungeon Architect’s Guide & Bestiary | 979-8-9833693-5-1 | 304 | $50 |

Bruce approved the revised US prices on December 31. Both Bowker records still showed Pending after the new amounts were saved and reopened. The [standalone PDF prices](pricing.md#digital-editions) are $18 for the Player’s Book and $20 for the Guide. DriveThru saved those prices with sales disabled. No digital files were uploaded there during this pricing pass.

Both are English-language trade paperbacks by Bruce Moser, Games, forthcoming April 2, 2027. Bowker locks the publisher to Omniscient Forge LLC. The credits use Bruce’s spelling, OmniscientForge LLC. The edition number accepts values above one only and the optional copyright selector ended in 2026. Both fields are blank there. The books state First edition and © 2024–2027 Bruce A. Moser.

The [publisher page](https://omniscientforge.com/deeds-of-legend/) went live from publisher commit a6653ee. Commit 6d7732f refreshed both public samples and the spell preview. Publisher commit e9be3ef updated both prices. The site and deployment checks passed. The books section, legacy route, Workshop, downloads and images returned HTTP 200. A rendered comparison of the two samples and two worksheet PDFs found no differences from the later interior proof.

## Reproduction

Use the environment in [the two-book build guide](../../release/README.md) with Typst 0.15.1, Poppler, PyMuPDF, ImageHash, pikepdf, Pillow with LittleCMS, and NumPy. Run from the source root. The CrPC1 profile argument points to the existing verified printer profile used for Neon Relic. The scripts write to ignored `output/pdf` subdirectories. None upload files. Keep the original printer jobs at `output/pdf/templates/player-244.pdf` and `output/pdf/templates/da-304.pdf`. The wrap script checks both SHA-256 hashes and the crop marks.

```sh
export TYPST="$(command -v typst)" PDF_PYTHON="$(command -v python)"
python scripts/build_starter_kit.py
python scripts/audit_spellbooks.py
python scripts/audit_spellbook_spreads.py
typst compile --root . --font-path design/player-book/fonts review/publication/options.typ output/pdf/cover-directions.pdf
python scripts/review_publication.py
python scripts/prepare_proofs.py
python scripts/kdp_proofs.py
python scripts/drivethru_proofs.py "$HOME/repos/neon-relic/dist/submission-work/CGATS21_CRPC1.icc"
python scripts/drivethru_wraps.py "$HOME/repos/neon-relic/dist/submission-work/CGATS21_CRPC1.icc"
for file in output/pdf/{readers,printables,kdp,drivethru}/*.pdf
do
    qpdf --check "$file" || exit 1
done
```

The local v17.15.0 bundle is an internal build artifact. Do not replace a published release with it. The reader files have front covers. Both paperback files use a title leaf in their place. Reader navigation stays interactive, printer files omit links. The four character pages and four Table Tools pages are separate Letter handouts. Public extracts retain original folios 94–95 and 12–16.

## Printer checks

- [KDP manuscript requirements](https://kdp.amazon.com/en_US/help/topic/G201857950) and [paperback covers](https://kdp.amazon.com/en_US/help/topic/G201953020). US Letter trim with 9 pt bleed on top, bottom and fore edge. Page box 621 × 810 pt. Mirrored minimum inside text clearances measured 58.2 and 63.8 pt against requirements of 36 and 45 pt. The smallest remaining margin measures 36.9 pt. Illustrated pages are flattened at 300 dpi. Both interiors are below 650 MB. The final blanks give 244 and 304 pages. Premium color spines at 0.002347 in per page measure 0.572668 and 0.713488 in. Wraps are 17.822668 × 11.25 and 17.963488 × 11.25 in with empty 2 × 1.2 in barcode areas.
- [DriveThru specifications](https://help.drivethrupartners.com/hc/en-us/articles/12780800178583-Quick-Specifications-for-Print-Books). The 243 and 303 interior pages allow one tracking page per book. The 300 dpi CMYK plates use CGATS21_CRPC1, 240% maximum ink and black-only dark text interiors. The exports carry PDF/X-1a:2001 intent. The local checks do not certify conformance or replace printer preflight. Check the fine lines, small type and edge antialiasing on proof stock.
- Use the exact Lightning Source templates for 244 and 304 premium color perfect-bound pages. Both jobs arrived December 31 with the same filename. The ticket on each sheet identifies the job. CSS5641485 is the Player’s Book with a 0.634 in spine. CSS5641486 is the Guide with a 0.790 in spine. The original 21 × 12 in sheet, marks, job ticket and production QR remain. The 13 zeroes printed outside the trim are the generator placeholder. They never replace the Bowker numbers. Both wraps omit the sample barcode and reserve a white 0.75 × 0.5 in SKU box. The CMYK cover plates peak at 236.5% and 236.1% ink respectively. Never substitute a KDP wrap. DriveThru accepted both private uploads while the publisher account still displayed its verification notice. Check that notice before release.
- Both softcovers are private drafts on KDP and DriveThruRPG. Check printer results and physical copies before release. Bruce has not authorized paid proofs or sales. Set April 2, 2027 on KDP when its scheduling window opens.
