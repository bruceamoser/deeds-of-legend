#let forest = rgb("#15221c")
#let gold = rgb("#b39253")
#let ivory = rgb("#f1e6ce")
#let paper = rgb("#f7f3e9")
#let ink = rgb("#28251c")
#let setup(body) = {
 set document(title:"Deeds of Legend — Dungeon Architect’s Guide & Bestiary",author:"Bruce Moser")
 set text(font:"EB Garamond",size:10.5pt,fill:ink,lang:"en",hyphenate:true)
 set par(leading:.4em,spacing:.6em,justify:false)
 set page(width:612pt,height:792pt,margin:(left:42pt,right:42pt,top:52pt,bottom:46pt),fill:paper,
 header-ascent:22%,footer-descent:25%,header:context {
  grid(columns:(1fr,1fr),text(font:"Cinzel",size:8pt)[Deeds of Legend],align(right,text(size:8pt,{
   let hs=query(heading.where(level:1)).filter(h=>h.location().page() <= here().page())
   if hs.len()>0 {hs.last().body} else {[Dungeon Architect’s Guide]}
  })))
  v(4pt);line(length:100%,stroke:.5pt+gold)
 },footer:context {
  line(length:100%,stroke:.5pt+gold);v(4pt)
  grid(columns:(1fr,auto),text(size:8pt)[Dungeon Architect’s Guide & Bestiary],text(font:"Cinzel",size:9pt,counter(page).display()))
 })
 set heading(numbering:none)
 show heading.where(level:1): it=>block(above:0pt,below:12pt)[#text(font:"Cinzel",size:25pt,weight:"bold",fill:forest,it.body)#v(6pt)#line(length:100%,stroke:1pt+gold)]
 show heading.where(level:2): it=>block(above:11pt,below:5pt,text(font:"Cinzel",size:13pt,weight:"bold",fill:forest,it.body))
 show heading.where(level:3): it=>block(above:7pt,below:4pt,text(size:11pt,weight:"bold",fill:forest,it.body))
 show link:set text(fill:rgb("#3b5d46"))
 set list(indent:9pt,body-indent:4pt,spacing:3pt)
 set enum(indent:12pt,body-indent:4pt,spacing:3pt)
 body
}
#let chapter(number,title,key) = {
 pagebreak(weak:true)
 text(font:"Cinzel",size:9pt,fill:gold,number)
 v(7pt)
 [#heading(level:1,title)#label(key)]
}
#let xref(key,body)=link(label(key),body)
// During release pagination, use fixed-width folios so the index cannot move its own targets.
#let folios = if "folios" in sys.inputs { json(bytes(sys.inputs.folios)) }
#let pageref(key) = box(width: 15pt, align(right, link(label(key),
  if folios == none { context str(counter(page).at(label(key)).first()) }
  else { str(folios.at(key, default: "000")) })))
#let note(body)=block(width:100%,inset:8pt,fill:ivory,stroke:(left:2pt+gold),above:5pt,below:7pt,breakable:false)[#set text(size:10pt)
#body]
#let rule-table(cols,head,rows,widths:auto,font-size:9.3pt,pad:4pt,blank:false,compact:false)={
 set text(size:font-size)
 set par(leading:.23em,spacing:2pt)
 let t=table(columns:if widths==auto {cols} else {widths},inset:(x:5pt,y:pad),stroke:if blank {.55pt+rgb("#8d8a80")} else {.3pt+rgb("#cfc7b3")},
 fill:(x,y)=>if y==0 {forest} else if blank {white} else if calc.odd(y) {rgb("#ede6d4")} else {paper},
 table.header(repeat:true,..head.map(c=>text(hyphenate:not blank,fill:ivory,weight:"bold",c))),
 ..rows.flatten().map(c=>if blank {block(above:3pt,below:3pt,c)} else {c}))
 layout(size=>{let h=measure(block(width:size.width,t)).height;block(breakable:h>650pt,above:if compact {2pt} else {4pt},below:if compact {3pt} else {6pt},t)})
}
#let picture(path,height:150pt,fit:"contain",caption:[]) = block(above:8pt,below:14pt,breakable:false)[
 #metadata((path:path)) <art-placement>
 #image(path,width:100%,height:height,fit:fit)
 #if caption!=[] {v(3pt);text(size:8.5pt,fill:forest,caption)}
]
#let balanced(items,width:255pt) = context {
 let hs=items.map(it=>measure(block(width:width,it)).height+2pt)
 let best=0;let gap=100000pt
 for i in range(0,items.len()+1) {let a=hs.slice(0,i).sum(default:0pt);let b=hs.slice(i).sum(default:0pt);if calc.abs(a - b) <= gap {best=i;gap=calc.abs(a - b)}}
 grid(columns:(1fr,1fr),gutter:16pt,[#for it in items.slice(0,best) {block(below:2pt,it)}],[#for it in items.slice(best) {block(below:2pt,it)}])
}
#let reference-columns(items) = columns(2, gutter:18pt)[
 #set text(size:10pt)
 #set par(leading:.27em,spacing:.42em)
 #show heading.where(level:3): h => block(above:5pt,below:3pt,text(size:11pt,weight:"bold",fill:forest,h.body))
 #for it in items { it; parbreak() }
]
#let reading-columns(items,reference:false)=context {
 // Keep this context at the call site when its first grid needs a new page.
 block(height:0pt,above:0pt,below:0pt)[#metadata(none)]
 let w=255pt
 let blocks=items.map(it=>block(above:0pt,below:5pt,it))
 let heights=blocks.map(it=>measure(block(width:w,it)).height+5pt)
 let available=742pt-here().position().y
 let cursor=0
 while cursor < blocks.len() {
  let end=cursor;let left=0pt;let right=0pt;let on-right=false
  while end < blocks.len() {
   let h=heights.at(end)
   if not on-right and left+h <= available {left+=h}
   else {on-right=true;if right+h>available {break};right+=h}
   end+=1
  }
  if end==cursor {
   if available < 680pt {pagebreak();available=690pt}
   else {columns(2,gutter:18pt,blocks.at(cursor));cursor+=1;if cursor < blocks.len(){pagebreak()}}
  } else {
   let best=cursor;let gap=100000pt
   for cut in range(cursor,end+1) {
    let a=heights.slice(cursor,cut).sum(default:0pt);let b=heights.slice(cut,end).sum(default:0pt)
    if a <= available and b <= available and calc.abs(a - b) <= gap {best=cut;gap=calc.abs(a - b)}
   }
   let column(lo,hi) = {
    let free = available - heights.slice(lo,hi).sum(default:0pt)
    let gap = if reference and hi - lo >= 3 and end < blocks.len() {calc.min(20pt,calc.max(5pt,free/(hi - lo)))} else {5pt}
    for it in items.slice(lo,hi) {block(above:0pt,below:gap,it)}
   }
   grid(columns:(1fr,1fr),gutter:18pt,column(cursor,best),column(best,end))
   cursor=end
   if cursor < blocks.len(){pagebreak();available=690pt}
  }
 }
}
#let summon-mark(category,tier,key)=link(label(key))[
 #metadata((key:key)) <summon-marker>
 #grid(columns:(16pt,auto),gutter:4pt,align:horizon,
  circle(radius:7pt,stroke:.7pt+gold,align(center+horizon,text(size:12pt,fill:gold)[✧])),
  text(size:8.5pt,fill:ivory,weight:"bold",category+" "+tier))
]
#let creature-notes(items)={
 line(length:100%,stroke:.5pt+gold)
 v(4pt)
 text(font:"Cinzel",size:9pt,weight:"bold",fill:forest)[In the world]
 v(4pt)
 balanced(items,width:248pt)
}
#let card-title(title,key,small:false,badge:none) = block(width:100%,fill:forest,inset:(x:9pt,y:7pt))[
 #show heading.where(level:2): it=>block(above:0pt,below:0pt,text(font:"Cinzel",size:if small {11pt} else {16pt},fill:ivory,weight:"bold",it.body))
 #grid(columns:(1fr,auto),gutter:9pt,align:horizon,[#heading(level:2,title)#label(key)],if badge==none {[]} else {badge})
]
// Keep both profiles and their attack tables together at the largest size that fits.
#let summon-pair(cards,count:2)=layout(size=>{
 let selected = cards(0)
 if count==2 {
  for room in (1,2,3,4) {
   let pair = cards(room)
   if measure(block(width:size.width,pair)).height > 682pt {break}
   selected = pair
  }
 }
 selected
})
#let creature(title,key,top,actions,details,art:none,notes:none,badge:none,room:0)= {
 set text(size:10pt + room*0.4pt)
 set par(leading:.2em + room*.04em,spacing:.4em)
 show heading.where(level:2):set text(size:12pt)
 show heading.where(level:3):it=>block(above:4pt,below:3pt,text(size:10pt,weight:"bold",fill:forest,it.body))
 let head=[#metadata((key:key,edge:"start")) <card-edge>#card-title(title,key,badge:badge)#block(inset:(x:8pt,y:8pt + room*2pt))[#top#actions]]
 let body=block(inset:(x:8pt,y:5pt + room*2pt))[#balanced(details,width:248pt)#if notes!=none {v(5pt);notes}]
 let whole=block(width:100%,stroke:.7pt+gold,radius:3pt,fill:rgb("#fbf8ef"),breakable:false,below:8pt)[#head#body#metadata((key:key,edge:"end")) <card-edge>]
 layout(size=>{
  let h=measure(block(width:size.width,whole)).height
  [#metadata((key:key,height:h/1pt,kind:"creature"))  <card-size>]
  if h <= 686pt {
   if art!=none {
    block(breakable:false)[
     #whole
     #v(8pt)
     #metadata((path:art)) <art-placement>
     #align(center,image(art,height:661pt - h,width:100%,fit:"contain"))
    ]
   } else {whole}
  } else {
   block(width:100%,stroke:.7pt+gold,breakable:false,head)
   text(size:8pt,fill:forest)[Details continue on the following page.]
   pagebreak()
   card-title(title+" — Details",key+"-details")
   body
  }
 })
}
#let reference-card(title,key,body)=block(width:100%,stroke:.6pt+gold,fill:rgb("#fbf8ef"),radius:2pt,breakable:false,above:5pt,below:6pt)[
 #metadata((key:key,edge:"start")) <card-edge>
 #card-title(title,key,small:true)
 #block(inset:7pt)[
 #set text(size:9.2pt)
 #set par(leading:.23em,spacing:.4em)
 #show heading.where(level:3):it=>block(above:4pt,below:3pt,text(size:10pt,weight:"bold",it.body))
 #body]
 #metadata((key:key,edge:"end")) <card-edge>
]

#let map-notes(title) = {
  v(14pt)
  text(font:"Cinzel",size:10pt,weight:"bold",fill:forest,title)
  for i in range(6) {
    v(20pt)
    line(length:100%,stroke:.4pt+rgb("#b9b2a2"))
  }
}
