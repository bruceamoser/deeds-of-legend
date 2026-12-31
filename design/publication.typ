// Shared first-edition front matter. Only confirmed paperback assignments belong here.
#let edition = json("publication/edition.json")
#let green = rgb("#18362a")
#let gold = rgb("#a47a38")
#let label-text(body) = text(font:"Cinzel", weight:"bold", size:10pt, fill:green, body)
#let rule() = line(length:100%,stroke:.65pt+gold)
#let title-leaf(title) = {
  set page(header:none,footer:none)
  align(center)[
    #v(95pt)
    #image("player-book/art/dol-crest.png",width:220pt)
    #v(32pt)
    #text(font:"Almendra",weight:"bold",size:60pt,fill:green)[Deeds of Legend]
    #v(18pt)
    #text(font:"Cinzel",size:22pt,weight:"bold",title)
    #v(26pt)
    #line(length:96pt,stroke:1pt+gold)
    #v(20pt)
    #text(size:18pt)[Bruce Moser]
    #v(1fr)
    #image("publication/publisher-logo.png",width:62pt)
    #v(7pt)
    #label-text[OmniscientForge LLC]
    #v(46pt)
  ]
  pagebreak(weak:true)
}
#let publication(title, introduction, destinations, release, before: []) = {
  let player = before != []
  let isbn = edition.paperback.at(if player {"player"} else {"da"})
  set par(leading:.43em,spacing:.6em)
  set text(size:11pt,hyphenate:false)
  set page(header:none,footer:none)
  grid(columns:(1fr,auto),label-text[Publication and credits], label-text[#edition.edition · Levels 1–10])
  v(6pt)
  rule()
  v(12pt)
  align(center)[
    #image("player-book/art/dol-crest.png",width:87pt)
    #v(9pt)
    #text(font:"Almendra",size:39pt,weight:"bold",fill:green)[Deeds of Legend]
    #v(9pt)
    #text(font:"Cinzel",size:18pt,weight:"bold",title)
    #v(30pt)
    #label-text[Game design, writing, editing and art direction]
    #v(5pt)
    #text(size:18pt)[Bruce Moser]
    #v(25pt)
    #label-text[Proofreading and playtesting]
    #v(5pt)
    Eric Talarico, Chris Bennett, Tyler Siders, Paul Schirf and Stewart Voit
    #v(32pt)
    #label-text[Special thanks]
    #v(5pt)
    #text(size:13pt,style:"italic")[Kandi, thanks for always supporting my creative adventures.]
  ]
  v(1fr)
  grid(columns:(1fr,1fr),gutter:20pt,[
    #label-text[Cover and interior illustrations]
    #v(4pt)
    Contains AI-generated artwork.
  ],[
    #label-text[Typography]
    #v(4pt)
    Almendra, Cinzel and EB Garamond
  ])
  v(12pt)
  rule()
  v(9pt)
  grid(columns:(70pt,1fr),gutter:16pt,align:horizon,
    image("publication/legend-crest.webp",width:70pt,alt:"Legend System crest"),
    [
      #label-text[Legend System design] #h(6pt) *Bruce Moser*
      #v(5pt)
      _Deeds of Legend_ adapts _The Legend System Standard Reference Document_
      (SRD), © 2026 Bruce A. Moser, for fantasy play. The SRD’s rules text, rules
      tables and reusable examples are licensed under Creative Commons Attribution
      4.0 International (CC BY 4.0). The license excludes art, logos and branding.
      #v(6pt)
      #text(size:10.5pt,weight:"bold")[#link("https://omniscientforge.com/system/")[omniscientforge.com/system/] #h(1fr) #link("https://creativecommons.org/licenses/by/4.0/")[creativecommons.org/licenses/by/4.0/]]
    ])
  v(10pt)
  rule()
  v(9pt)
  grid(columns:(70pt,1fr),gutter:16pt,align:horizon,
    image("publication/publisher-logo.png",width:66pt,alt:"Omniscient Forge"),
    [
      #label-text[Published by] #h(5pt) *OmniscientForge LLC* #h(1fr) #link("https://omniscientforge.com/")[omniscientforge.com]
      #v(6pt)
      _Deeds of Legend_ © #edition.copyright Bruce A. Moser. All rights reserved in the
      original material in this book. You may copy the character sheets and play aids
      for personal, noncommercial use.
      #if isbn != none {v(6pt); [*Paperback ISBN* #isbn]}
    ])
  pagebreak()
  grid(columns:(1fr,auto),label-text[Deeds of Legend],label-text(title))
  v(6pt)
  rule()
  v(10pt)
  text(font:"Cinzel",size:25pt,weight:"bold",fill:green)[Contents]
  v(14pt)
  grid(columns:(278pt,1fr),gutter:22pt,[
    #set text(size:10.6pt)
    #show outline.entry: it => block(above:0pt,below:if player {5.9pt} else {11pt},it)
    #outline(title:none,depth:1)
  ],[
    #label-text[Where to begin]
    #v(6pt)
    #introduction
    #v(7pt)
    #for (task,topic) in destinations {
      block(width:100%,inset:(y:5pt),stroke:(bottom:.35pt+gold),context {
        let dest = query(heading.where(level:1)).find(h => h.body == text(topic) or h.body == [#topic]).location()
        link(dest,grid(columns:(1fr,22pt),task,align(right,strong(str(counter(page).at(dest).first())))))
      })
    }
    #v(9pt)
    #label-text[The companion book]
    #v(5pt)
    #if player [
      Give the _Dungeon Architect’s Guide & Bestiary_ to the person running the game.
      Leave _The Bell at the Crossing_ for them to read. Your own summoned companions
      are here in the Player’s Book.
    ] else [
      Keep the _Player’s Book_ open to *Playing the Game* for turns and defenses.
      Use *Harm and Recovery* when a hero falls. For a first session, offer the six
      *Ready-to-Play Heroes* and let each player choose one.
    ]
    #if player {
      v(7pt)
      set text(size:10pt)
      show heading.where(level:2): it => block(above:3pt,below:4pt,label-text(it.body))
      before
    }
  ])
  v(1fr)
  image(if player {"player-book/art/interior/journey.png"} else {"publication/ferry.png"},width:100%,height:if player {195pt} else {176pt},fit:"cover",alt:if player {"The road into the valley"} else {"The ferry at the crossing"})
  pagebreak(weak:true)
}
