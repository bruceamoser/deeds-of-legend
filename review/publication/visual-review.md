# Deeds of Legend · spread review

The baseline is the two local v17.15.0 playtest PDFs. Page 1 is the cover. Reviewed all 547 baseline pages as facing-page contact sheets, then the 546 revised pages and selected individual pages at reading size. The two print title leaves replace the covers at the same folio. The printer’s final blank does not change facing pages.

Recreate the full-size paired PDFs, page inventory and illustration audit with `python scripts/review_publication.py`. For the comparison pass append the original Player and Guide PDF paths, in that order. The reports are in `output/pdf/review/{baseline,current}`. Open spreads at 100% to inspect the type. Columns in pages.csv give the book, folio, body word count, links, placed images and last body text position. The CSV counts flag pages for inspection. They cannot determine whether a transition reads well.

## Both books

| Original pages | Finding and disposition |
|---|---|
| 1 | Matching ruin art and small volume labels made the thumbnails hard to tell apart. Compared full-bleed, arched and horizontal treatments at trim and reduced sizes. Bruce chose B. The green ascent and oxblood bell tower now have separate silhouettes and the same dragon crest. |
| 2–3 | Playtest labeling, incomplete contributor and license information and little direction for the companion volume. Separate credits from illustrated contents. The right-hand prompts link to tasks. Page 2 has linked print-readable SRD and CC addresses and a separate copying grant. |
| Running heads and feet | Removed the edition tag and moved folios inward. Rechecked the long Guide title, chapter labels and sheet footers against the trim. |

Used Galaxies for task links and credit grouping, Neon Relic for the separation of illustration, worksheets and press files, Vaesen for role-based credits and Forbidden Lands for illustrated navigation. Kept the fantasy type, heraldry and approved rules.

## Player’s Book

| Original pages | Problem | Proof pages and action |
|---|---|---|
| 10–11 | Ancestry introduction and height comparison used two short pages. | 10 combines them. The related scene now closes the short section on 156. |
| 27–60 | A class spread could repeat the Guide’s generic object art. | 26–59 keep a distinct portrait for each class. Reserve Guide objects from automatic placement. |
| 63–88 | Technique paths began on a right-hand page, forcing turns within a discipline. | 62–87 put each of 13 disciplines on an even/odd pair. Inspected the Arms paths and tier headings at reading size. |
| 91–93 | Narrow study labels broke awkwardly and an alignment page had little to offer. | 91–93 give the cost table, study directory and linked mastery lookup. The 29 spellbooks stay on 94–151. |
| 179 | Camp Shelter pointed to the retired Raise a Frame ranks. | Trail Workshop I–III and A Roof before Nightfall I point into Craft. The completion target, progress, tools and timing are unchanged. See #1336 and Foundry #404. |
| 183–223 | Summoned creatures reused the Guide portraits. | 182–219 keep the choice list and rules cards together. The 73 portraits live with the corresponding full bestiary entries. |
| 224–225 | Short scars text left a large opening before sample heroes. | 220–221 add a relevant scene and introduce the company. |
| 226–237 | The six prebuilt heroes had sparse pages and little space to track changes. | 222–233 use paired two-column records with full attribute names, learned techniques, equipment and writable panels. Checked Borin’s spend and gear tables. |
| 240–243 | Cropped crest and tight learning column. | 236–239 contain the mark, separate subtitle and name, and keep the main writing surfaces clear. |
| 244–245 | Level 3 signature list continued above a new level. No alphabetical spell lookup. | 240–241 group levels at headings. 242–243 provide the linked 319-spell index. |

## Dungeon Architect’s Guide & Bestiary

| Original pages | Problem | Proof pages and action |
|---|---|---|
| 4–5, 10–11, 17, 21, 26, 28, 33 | Repeated player art and uneven opener heights. | Reassigned chapter illustrations, including the transparent treasure on 26. Increased opener space on 4 and 10. Short closing columns on 5 and 11 keep the next chapter intact. |
| 14–16 | Route heading and diagram could separate. Both battle maps left unused space. | Locked the route map to its heading. Added ruled notes for cover, routes and sentries on 15–16. |
| 39–230 | Cross-book portrait duplicates. Similar boar poses flagged on 46 and 60. | Kept one illustration per creature. The Giant Boar has high bristles and tusks, the Wild Boar a low head and brown coat. These are separate drawings. Checked card edges and action tables. |
| 282–285 | Tinted shallow cells, little roster space and a split word in the recovery heading. | White rows, deeper fields, seven roster lines, whole words in headings. Map notes and worksheets are free of decorative art. |
| 288–302 | Small dense lookup type. | 288–303 use larger type and two-column references. The final role entries end on 303. |

## Art and navigation evidence

The decoded pixel comparison includes transparency composited on white, independent of filenames. The 82 cross-book image matches fell to three shared marks (Deeds, Legend System and publisher). Repeated discipline glyphs identify related rules within the Player’s Book. The perceptual comparison flagged the two boars at distance six. The 192-profile art manifest and 391 single-page Guide cards passed their audits.

The reader files contain 1,928 links and 1,310 bookmarks in the Player’s Book, 2,787 links and 457 bookmarks in the Guide. The audit checks internal page destinations. Both system and license URLs appear on each credit page. The build verified 1,798 fields, 357 worked-example checks, 90 signatures and 29 spellbook spreads. This pass makes no new play-balance claim.

Source resolution remains a press risk. The two approved cover paintings are about 157 and 158 ppi at placement. Exporting a 300 dpi JPG or plate cannot restore missing detail. The sub-250 ppi placements beyond the covers are Player 3–4, 22, 60–61, 92, 152, 156–157, 164, 169, 189, 219–221 and Guide 5, 9, 11, 25, 32, 36, 44, 56, 58, 105, 111, 139, 141, 170, 242, 281, 287 and 303. See images.csv for all effective resolutions. Inspect physical proofs for small type, thin rules, shadows, color and portrait detail before release.

## Second proof · December 31

Compared the revised set to the first publication proof as well as the playtest. The local gallery defaults to the first proof. Switch the comparison to Playtest to see the original submission. The [copy review](editorial.md) records the writing changes.

| Revised pages | First proof problem | Second proof |
|---|---|---|
| Both 2 | Pending ISBN line was empty. | Paperback numbers now print under the sheet grant. Checked the final KDP and CMYK images as well as reader text. |
| Player 11–20 | Trait cards doubled their first line. | The larger portraits share a row with the ancestry story. Each trait opener appears once. |
| Player 28, 31, 34, 37, 41, 45, 48, 51, 54, 57 | Small portraits and tightly packed prices and choices left about 210 pt below most classes. | Raised portrait height from 308 to 390 pt. Enlarged prose, prices and choices. |
| Player 38–44 | Level choices crossed pages. The final Intellect card stood alone. | One milestone per page for both classes. Placed the new field bag, wooden cup, dividers and armillary sphere on 39, 40, 42 and 44. |
| Player 60–93 | Short discipline columns and a small directory left large gaps. | Larger study guide, training yard on 61 and a library on 92. Kept each path together and enlarged the second page where it fit. All 13 disciplines occupy facing pages. |
| Player 169 and 182–219 | One final action group and two singleton profiles each left over 340 pt. | Added the potion case on 169, Clockwork Scout on 189 and Zombie Shambler on 219. Retained the Adder below the roster. Set the other 70 forms in 35 pairs with larger type where the pair fits. |
| Player 222–239 | Reference table left a 458 pt gap on 234. Hero record boxes looked empty on a density scan. | Split the table on 234, moved survival beside the turn sequence and put the glossary on 235. Preserve writable fields on all six characters and four sheets. |
| Guide 5, 9, 11, 25, 32 and 36–37 | Chapter endings left 288–442 pt. | Added the lantern signal, camp, forked road, dark cave, woodland refuge and tethered wolf. The refuge was an unused original. Enlarged the movement and tether diagrams. |
| Guide 38–230 | Long repeated instructions left less room for the pictures. | Move general loot guidance to 38. Give each of 192 creatures more portrait room. Checked the full card, family headings and summon links. |
| Guide 242, 281, 287 and 303 | Short final groups above wide gaps. | A protective bear follows Warning Bellow. Quarry chains recall the Zombie Brute. A healer tends a scar. The final view looks toward a distant citadel. |
| Guide 288–293 | Six short, tight tables underused the columns. | Increased row padding and type, kept the headers with the rows and retained the page links. |

The scan flagged pages where both column bottoms had more than 120 pt clear. Player flags fell from 86 to 45 and Guide flags from 46 to 33. The scan counts light rules and pale form fields as gaps. Remaining examples include map notes, play records, short spell lists and intact pairs of summoned forms. Leave space there for writing or quick lookup. Judge those pages in the spreads.

The second scan identified 305 single-use raster images and 15 repeating images, comprising three brand marks and twelve small discipline icons. Every illustration appears once. The visual comparison includes the two different boars. Matching source names are unnecessary for the pixel check.

## Third proof

The [page log](remaining.md) follows all 78 remaining flags through the next builds. It includes proof comparisons for the writing areas, numerical references and new artwork.
