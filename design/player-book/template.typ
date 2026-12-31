#let forest = rgb("#15221c")
#let gold = rgb("#b39253")
#let ivory = rgb("#f1e6ce")
#let paper = rgb("#f7f3e9")
#let ink = rgb("#28251c")
#let chapter-name = state("chapter-name", "Player’s Book")
#let setup(body) = {
  set document(title: "Deeds of Legend — Player’s Book", author: "Bruce Moser")
  set text(font: "EB Garamond", size: 10.5pt, fill: ink, lang: "en", hyphenate: true)
  set par(leading: 0.42em, spacing: 0.65em, justify: false)
  set page(width: 612pt, height: 792pt, margin: (left: 42pt, right: 42pt, top: 52pt, bottom: 46pt), fill: paper,
    background: context {
      for item in json("generated/space-art.json").filter(it => it.page == here().page()) {
        place(top+left, dx:item.x*1pt, dy:item.y*1pt,
          image("art/interior/"+item.asset+".png",width:item.width*1pt,height:item.height*1pt,fit:"contain"))
      }
    },
    header-ascent: 22%, footer-descent: 25%, header: context {
      grid(columns: (1fr, 1fr), text(font: "Cinzel", size: 8pt, fill: forest)[Deeds of Legend],
        align(right, text(size: 8pt, fill: forest, {
          let hs = query(heading.where(level: 1)).filter(h => h.location().page() <= here().page())
          if hs.len() > 0 { hs.last().body } else { [Player’s Book] }
        })))
      v(4pt); line(length: 100%, stroke: 0.5pt + gold)
    },
    footer: context {
      line(length: 100%, stroke: .5pt + gold)
      v(4pt)
      grid(columns: (1fr, 1fr), text(size: 8pt)[Player’s Book],
        align(right, text(font: "Cinzel", size: 9pt, counter(page).display())))
    })
  set heading(numbering: none)
  show heading.where(level: 1): it => block(above: 0pt, below: 13pt)[
    #text(font: "Cinzel", size: 26pt, fill: forest, weight: "bold", it.body)
    #v(7pt)#line(length: 100%, stroke: 1pt + gold)
  ]
  show heading.where(level: 2): it => block(above: 12pt, below: 6pt)[
    #text(font: "Cinzel", size: 14pt, fill: forest, weight: "bold", it.body)
  ]
  show heading.where(level: 3): it => block(above: 9pt, below: 4pt)[
    #text(size: 11.5pt, fill: forest, weight: "bold", it.body)
  ]
  show link: set text(fill: rgb("#3b5d46"))
  set list(indent: 10pt, body-indent: 5pt, spacing: 4pt)
  set enum(indent: 11pt, body-indent: 5pt, spacing: 4pt)
  body
}
#let chapter(n, title) = {
  pagebreak(weak: true)
  chapter-name.update(title)
  block(below: 8pt)[#text(font: "Cinzel", size: 9pt, fill: gold)[CHAPTER #n]]
  heading(level: 1, title)
}
#let entry(title, key) = {
  [#heading(level: 2, title)#label(key)]
}
#let xref(key, body) = link(label(key), body)
#let pageref(key) = context link(label(key), str(counter(page).at(label(key)).first()))
#let twocol(body) = columns(2, gutter: 18pt, body)
#let note(body) = block(width: 100%, inset: 9pt, fill: ivory, stroke: (left: 2pt + gold), radius: 2pt, above: 6pt, below: 8pt, breakable: true)[
  #set text(size: 10pt)
  #body
]
#let art-files = json("generated/art-files.json")
#let illustration(asset, width: 100%, height: 160pt, fit: "contain") = block(width: width, height: height, above: 8pt, below: 14pt)[
  #layout(size => context { let pos=here().position(); [#metadata((asset:asset,page:pos.page,x:pos.x/1pt,y:pos.y/1pt,width:size.width/1pt,height:height/1pt)) <art-placement>] })
  #if asset in art-files {
    image("art/interior/" + asset + ".png", width: 100%, height: height, fit: fit, alt: asset.replace("-", " "))
  } else {
    rect(width: 100%, height: height, fill: ivory, stroke: gold)[#align(center+horizon)[Artwork in production]]
  }
]
// A fractional block gives the remaining page height without making a new page.
#let tail-art(asset) = block(height: 1fr, layout(size => {
  if size.height >= 110pt { align(center+horizon, illustration(asset, height: calc.min(size.height - 12pt, if asset in ("learned-relics","origins") {520pt} else {340pt}), fit:if asset=="origins" {"cover"} else {"contain"})) }
}))
#let rule-table(cols, head, rows, widths: auto, pad: 5pt, font-size: 9.3pt) = {
  set text(size: font-size)
  set par(leading: 0.28em, spacing: 3pt)
  let whole = table(columns: if widths == auto { cols } else { widths }, inset: (x: 5pt, y: pad),
    stroke: .3pt + rgb("#cfc7b3"),
    fill: (x,y) => if y == 0 { forest } else if calc.odd(y) { rgb("#ede6d4") } else { paper },
    table.header(repeat: true, ..head.map(c => text(fill: ivory, weight: "bold", c))),
    ..rows.flatten())
  layout(size => {
    let h = measure(block(width:size.width,whole)).height
    // Keep a short reference together. Long references retain repeated headers.
    block(breakable:h > 620pt,whole)
  })
}

#let signature-menu(body) = block(width:100%,stroke:.5pt+gold,inset:12pt,breakable:false)[
  #set text(size:11.3pt)
  #set par(leading:.4em,spacing:3pt)
  #set list(spacing:5pt)
  #show heading.where(level:2): it => block(above:0pt,below:4pt,text(size:12pt,weight:"bold",fill:forest,it.body))
  #body
]
#let cost-matrix(head,spellbooks,techniques) = {
  set text(size:11pt,hyphenate:false)
  set par(leading:.2em)
  table(columns:(75pt,)+(1fr,)*(head.len() - 1),inset:(x:1.5pt,y:9pt),align:(x,y)=>if x==0 {left} else {center},
    stroke:.4pt+rgb("#cfc7b3"),fill:(x,y)=>if y==0 {forest} else if calc.odd(y) {ivory} else {paper},
    table.header(..head.map(c=>block[
      #show link: set text(fill:ivory)
      #text(size:8.5pt,fill:ivory,weight:"bold",c)
    ])),
    table.cell(colspan:head.len(),fill:rgb("#d8dbc9"),align:left,inset:4pt)[*Spellbook disciplines*],
    ..spellbooks.flatten(),
    table.cell(colspan:head.len(),fill:rgb("#d8dbc9"),align:left,inset:4pt)[*Technique disciplines*],
    ..techniques.flatten())
}
#let ability-directory(rows) = {
  set text(size:9pt,hyphenate:false)
  set par(leading:.25em,spacing:3pt)
  table(columns:(125pt,105pt,77pt,1fr),inset:(x:5pt,y:5.5pt),stroke:.3pt+rgb("#cfc7b3"),
    fill:(x,y)=>if y==0 {forest} else if calc.odd(y) {ivory} else {paper},
    table.header(repeat:true,..([Ability],[Requirements],[Action],[What it does]).map(c=>text(fill:ivory,weight:"bold",c))),
    ..rows.flatten())
}
#let diamond(tier) = box(width: 23pt, height: 23pt)[
  #place(center + horizon, rotate(45deg, square(size: 17pt, fill: forest, stroke: .7pt + gold)))
  #place(center + horizon, text(size: 9pt, fill: ivory, weight: "bold", tier))
]
#let discipline-mark(name, rank, size: 29pt) = box(width: size + 2pt, height: size)[
  #let token-path = if name in ("elements","mentalism","divination","invocation","force","wards","spellcraft","fencing","tactics") {"art/tokens/"+name+".svg"} else {"art/interior/symbol-"+name+".png"}
  #place(center+horizon, image(token-path,width:size,height:size,fit:"contain"))
  #if rank != "" {
    // The offset numeral leaves each symbol's identifying upper contour visible.
    place(right+bottom, rect(width:12pt,height:13pt,radius:2pt,fill:ivory,stroke:.5pt+forest,
      align(center+horizon,text(size:11pt,weight:"bold",fill:forest,rank))))
  }
]
#let card-heading(title, key, tier: none, icons: [], title-size: 11pt) = block(width:100%,fill:forest,inset:7pt)[
  #set text(fill:ivory)
  #show heading.where(level:3): it => block(above:0pt,below:0pt,text(size:title-size,weight:"bold",fill:ivory,it.body))
  #grid(columns: if tier == none {(1fr,auto)} else {(24pt,1fr,auto)},gutter:6pt,
    ..if tier == none {()} else {(diamond(tier),)},
    [#heading(level:3,outlined:true,title)#label(key)],
    box(icons))
]
#let card(title, tier, req, action, attr, tags, price, key, body, icons: []) = {
  let featured = tier=="7" and ("Blade","Leader","Shadow").any(c=>req.contains("Class "+c))
  let roomy = req.contains("Class Shepherd") or (req.contains("Class Intellect") and tier != "7")
  let medium = tier=="7" and ("Intellect","Warden").any(c=>req.contains("Class "+c))
  let whole = block(width:100%,stroke:.7pt+gold,radius:3pt,clip:true,fill:rgb("#fbf8ef"),above:7pt,below:5pt)[
    #card-heading(title,key,tier:tier,icons:icons)
    #block(inset:(x:8pt,y:if featured {15pt} else if medium {9pt} else if roomy {10pt} else {5pt}))[
      #set text(size:if featured {11.5pt} else if medium {9.9pt} else if roomy {10.8pt} else {9.4pt})
      #set par(leading:if featured {.4em} else if medium {.31em} else if roomy {.36em} else {.27em},spacing:.45em)
      #set list(indent:9pt,body-indent:3pt,spacing:1.5pt)
      #text(size:8.6pt,weight:"bold")[#action · #attr]
      #h(1fr)#text(size:8pt,price)
      #linebreak()#text(size:8pt)[#tags · #req]
      #v(4pt)#line(length:100%,stroke:.4pt+gold)#v(3pt)
      #body
    ]
  ]
  layout(size => {
    let height = measure(block(width: size.width, whole)).height
    [#metadata((key: key, height: height / 1pt)) <card-size>]
    block(breakable: height > 675pt, whole)
  })
}
#let catalog-card(title,key,body,icons:[],extra:0pt) = block(width:100%,stroke:.7pt+gold,radius:3pt,clip:true,fill:rgb("#fbf8ef"),above:7pt,below:5pt,breakable:false)[
  #card-heading(title,key,icons:icons)
  #block(inset:(x:7pt,y:7pt + extra))[
    #set text(size:9.4pt)
    #set par(leading:.27em,spacing:.45em)
    #set list(indent:9pt,body-indent:3pt,spacing:1.5pt)
    #body
  ]
]
#let profile-pair(cards) = layout(size => {
  let selected = cards(0)
  for level in (1,2,3) {
    let candidate = cards(level)
    if measure(block(width:size.width,candidate)).height > 680pt {break}
    selected = candidate
  }
  selected
})
#let companion-card(title,key,asset,intro,body,spacious:0) = block(width:100%,stroke:.8pt+gold,radius:4pt,clip:true,fill:rgb("#fbf8ef"),breakable:false,above:6pt,below:8pt)[
  #card-heading(title,key,title-size:16pt)
  #block(inset:(7pt,11pt,14pt,17pt).at(spacious))[
    #show heading.where(level:3): it => block(above:3pt,below:2pt,text(size:10pt,weight:"bold",it.body))
    #set text(size:(9.5pt,10.6pt,11pt,11.4pt).at(spacious))
    #set par(leading:if spacious > 0 {.36em} else {.3em},spacing:.45em)
    #intro
    #v(5pt)#line(length:100%,stroke:.5pt+gold)#v(3pt)
    #body
  ]
]
#let form-field(title, height: 30pt) = block(width: 100%, height: height, stroke: .5pt + gold, inset: 5pt)[#text(size: 8pt, weight: "bold", title)]
#let sheet-page(title, body) = {
  pagebreak(weak: true)
  set page(fill: white)
  heading(level: 2, title)
  body
  pagebreak()
}

#let form-table(cols, head, rows) = {
  set text(size: 8pt)
  table(columns: (1fr,) * cols, rows: (auto,) + (17pt,) * rows.len(), inset: 4pt,
    stroke: .4pt + rgb("#a69c83"), fill: (x,y) => if y == 0 { ivory } else { white },
    table.header(..head.map(c => strong(c))), ..rows.flatten())
}

#let class-panel(title,key,body) = block(width:100%,stroke:.7pt+gold,radius:3pt,clip:true,breakable:false)[
  #card-heading(title,key,title-size:18pt)
  #block(inset:10pt)[
    #set text(size:10.8pt)
    #set par(leading:.36em,spacing:.5em)
    #show heading.where(level:2): it => block(above:7pt,below:4pt,text(size:11pt,weight:"bold",it.body))
    #body
  ]
]

// Prose pages are composed from paragraphs and intact short tables. The final
// page is split near its midpoint, instead of leaving one long left column.
// These directories have a fixed number of rows on one page. Splitting by
// count keeps live page references out of the paragraph measurement loop.
#let lookup-columns(items,gap:5pt) = {
  let split = calc.ceil(items.len()/2)
  let blocks = items.map(it => block(above:0pt,below:gap,it))
  grid(columns:(1fr,1fr),gutter:18pt,
    [#for it in blocks.slice(0,split) {it}],
    [#for it in blocks.slice(split) {it}])
}
#let reading-columns(items, gap:5pt) = context {
  let w = 255pt
  let blocks = items.map(it => block(above:0pt,below:gap,it))
  let heights = blocks.map(it => measure(block(width:w,it)).height + gap)
  let available = 742pt - here().position().y
  let cursor = 0
  while cursor < blocks.len() {
    let end = cursor
    let left = 0pt
    let right = 0pt
    let on-right = false
    while end < blocks.len() {
      let h = heights.at(end)
      if not on-right and left + h <= available {left += h}
      else {
        on-right = true
        if right + h > available {break}
        right += h
      }
      end += 1
    }
    if end == cursor {
      if available < 680pt {pagebreak(); available = 690pt}
      else {
        // An unusually long table retains its normal repeated-header flow.
        columns(2,gutter:18pt,blocks.at(cursor))
        cursor += 1
        if cursor < blocks.len() {pagebreak()}
      }
    } else {
      let best = cursor
      let best-gap = 100000pt
      for cut in range(cursor,end+1) {
        let a = heights.slice(cursor,cut).sum(default:0pt)
        let b = heights.slice(cut,end).sum(default:0pt)
        if a <= available and b <= available and calc.abs(a - b) <= best-gap {
          best = cut; best-gap = calc.abs(a - b)
        }
      }
      grid(columns:(1fr,1fr),gutter:18pt,
        [#for it in blocks.slice(cursor,best) {it}],
        [#for it in blocks.slice(best,end) {it}])
      cursor = end
      if cursor < blocks.len() {pagebreak();available=690pt}
    }
  }
}

// Keep each ready-to-play hero's changing resources on the same spread.
#let record-space(fields,notes) = block(height:1fr,layout(size=>{
  if size.height > 85pt {
    let h = calc.min(260pt,size.height - 20pt)
    v(10pt)
    grid(columns:(1fr,)*4,gutter:6pt,..fields.map(f=>form-field(f,height:36pt)))
    v(6pt)
    form-field(notes,height:h - 42pt)
  }
}))
