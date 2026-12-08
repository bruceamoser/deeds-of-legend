// Credits and reader navigation shared by both starter-kit volumes.
#let publication(title, introduction, destinations, release, before: []) = {
  let green = rgb("#15221c")
  let gold = rgb("#b39253")
  set par(leading: .45em, spacing: .7em)
  align(center)[
    #image("player-book/art/dol-crest.png", height: 86pt)
    #v(7pt)
    #text(font: "Almendra", size: 30pt, weight: "bold")[Deeds of Legend]
    #v(6pt)
    #text(font: "Cinzel", size: 19pt, fill: green, title)
    #v(6pt)
    #text(size: 11pt)[Levels 1–10 · Playtest Edition]
  ]
  v(12pt)
  line(length: 100%, stroke: .7pt + gold)
  block(above: 9pt, below: 12pt, text(size: 12pt, introduction))
  text(font: "Cinzel", size: 14pt, weight: "bold")[Where to begin]
  for (task, topic) in destinations {
    let ref = context {
      let dest = query(heading.where(level: 1)).find(h => h.body == text(topic) or h.body == [#topic]).location()
      link(dest)[#topic #h(6pt) #counter(page).at(dest).first()]
    }
    block(width: 100%, inset: (y: 4pt), stroke: (bottom: .3pt + gold))[
      #grid(columns: (1fr, auto), gutter: 10pt, task, ref)
    ]
  }
  if before != [] { v(7pt); before }
  v(1fr)
  line(length: 100%, stroke: .7pt + gold)
  v(7pt)
  text(font: "Cinzel", size: 15pt, weight: "bold")[Publication and credits]
  v(5pt)
  grid(columns: (86pt, 1fr), row-gutter: 6pt,
    [*Game design*], [Bruce A. Moser],
    [*Publisher*], link("https://omniscientforge.com")[OmniscientForge LLC],
    [*Edition*], [Starter Kit v#release.version · #release.date],
    [*Copyright*], [© 2024–2026 Bruce A. Moser.])
}
