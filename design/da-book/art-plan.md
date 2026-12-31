# Art and diagram record

## Current artwork

`generated/pdf-manifest.json` lists every placed interior asset and its SHA-256.
`generated/layout-metadata.json` records the actual page of each placement.
The current Guide uses **218 distinct interior assets**. These include 192
creature portraits, three illustrated adventure maps and a separate vector
overlay for the toll yard. The front cover is counted separately.

Every creature now has a dedicated portrait, mapped by stable creature ID in
[the shared art manifest](../bestiary/art/manifest.json). Seventy-three are existing
Player's Book creature cutouts; 119 are new transparent illustrations made with
the built-in image generation tool. Chapter illustrations reuse nine existing
objects, landscapes and scenes. The book renderer and future VTT share the same
portrait references, with image hashes and dimensions recorded. See the
[art catalog](../bestiary/art/README.md) and [prompt set](../bestiary/art/prompts.json).
No creature receives a prop image as a substitute, and no interior image is repeated.

## The Bell at the Crossing

The adventure uses the numbered scenes in [the manuscript](manuscript/03a-bell-at-the-crossing.md).
The [layout](crossing.typ) places the labels, grids and suggested adversaries
over three original AI-generated terrain illustrations. The five map labels
on page 12 link to their scenes. Each tactical page keeps six lines for notes.

- Page 15 uses a 12 × 10 grid. The [vector blockade](maps/toll-blockade.svg)
  spans C6–J6. The two-wheeled cart fits F6–G6, with a timber toll rail
  on each side. Columns A–B and K–L remain open at row 6.
- Page 16 uses an 8 × 8 grid. The sentries stay north of the painted
  threshold at D8–E8. The stores corridor runs outside the west wall.

The proof script builds both player editions without opposition markers.
Print at actual size for one-inch squares. Use the two 11 × 17 sheets or
print the three Letter sheets, trim the first two along the map edges and
join the yard between F and G. The third sheet holds the signal room.

## Rules diagrams

`draw_diagrams.py` rebuilds two diagrams.

- `stability-sequence.svg`: the approved push-5 collision example, with damage before
  the new participant’s Stability deduction.
- `summon-tether.svg`: nearest occupied squares at distance 6; a distance beyond 6
  immediately ends the form.

Map positions illustrate the approved adventure and remain suggestions. The diagrams
introduce no additional turn, surprise, terrain or creature rules. They were checked
against the adventure text, Stability ruling and ordinary summon-distance rule.
