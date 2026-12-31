#import "../template.typ": setup, forest, gold, ivory, ink, catalog-card, discipline-mark, reading-columns, illustration, pageref, xref
#show: setup
// The standalone review uses the real book style, without its full-book art map.
#set page(background: none)
#set document(title: "Deeds of Legend - Nonmagical Disciplines", author: "Bruce A. Moser")
#let prose = json("procedures.json")
#let starts = prose.enumerate().filter(((i,item)) => item.kind == "page").map(((i,item)) => i)
#for (j,start) in starts.enumerate() {
 pagebreak(weak: true)
 heading(level: 1,prose.at(start).text)
 let end = if j+1 < starts.len() {starts.at(j+1)} else {prose.len()}
 let items = prose.slice(start+1,end).map(item => if item.kind == "heading" {heading(level:2,item.text)} else {item.text})
 block[#set text(size:11pt)
 #reading-columns(items)]
 illustration("practice",height:184pt,fit:"cover")
}
#let path(p, discipline, advanced: false, spacious:0) = catalog-card(p.name + if advanced {" · Advanced practice"} else {" · Foundations"},p.id + if advanced {":advanced"} else {""},icons: discipline-mark(discipline,"",size:22pt))[
 #for (i,e) in (if advanced {p.entries.slice(3)} else {p.entries.slice(0,3)}).enumerate() {
  if i > 0 {let gap = if spacious==2 {7pt} else {5pt}; v(gap); line(length:100%,stroke:.4pt+gold); v(gap)}
  [#metadata(e.id)#label(e.id)]
  grid(columns: (1fr,auto),gutter:5pt,
   text(size:10pt,weight:"bold",fill:forest,e.name),
   text(size:8.5pt,str(e.dp)+" DP"))
  if e.level >= 3 {text(size:8.5pt,weight:"bold")[Level #e.level]}
  v(3pt)
  text(size:(9.5pt,10.4pt,11pt).at(spacious),e.effect)
 }
]
#for d in json("generated.json") {
 pagebreak()
 heading(level:1,d.name)
 text(size:11pt,style:"italic",d.theme)
 v(6pt)
 text(size:10pt,d.intro)
 v(5pt)
 for (i,pair) in d.paths.chunks(2).enumerate() {
  if i > 0 {pagebreak(weak:true)}
  let panels(spacious) = pair.map(p => [
   #path(p,d.id,spacious:spacious)
   #v(5pt)
   #path(p,d.id,advanced:true,spacious:spacious)
  ])
  layout(size=>{
   let spread(room) = grid(columns:(1fr,1fr),gutter:18pt,..panels(room))
   let selected = spread(0)
   if i > 0 {
    for level in (1,2) {
     let candidate = spread(level)
     if measure(block(width:size.width,candidate)).height >= size.height - 10pt {break}
     selected = candidate
    }
   }
   selected
  })
 }
}
