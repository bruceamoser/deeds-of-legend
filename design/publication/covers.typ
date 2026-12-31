#let front(player, style) = {
  let gold = rgb("#edc77f")
  let parchment = rgb("#f8eacb")
  let dark = if player {rgb("#112b23")} else {rgb("#331a19")}
  let art = if player {"ascent.png"} else {"crossing.png"}
  let title = if player {"Player’s Book"} else {"Dungeon Architect’s Guide & Bestiary"}
  let crest(w) = image("../player-book/art/dol-crest.png",width:w,alt:"Deeds of Legend")
  let linework(y,w) = place(top+center,dy:y,line(length:w,stroke:.9pt+gold))
  let centered(y,body) = place(top+center,dy:y,block(width:100%,align(center,body)))
  let subtitle(size) = text(font:"Cinzel",size:if player {size + 8pt} else {size},weight:"bold",fill:parchment,title)
  let author(color) = text(font:"Cinzel",weight:"bold",size:16pt,tracking:.13em,fill:color)[Bruce Moser]
  set page(width:612pt,height:792pt,margin:0pt,fill:dark,header:none,footer:none,background:none)
  if style=="A" {
    centered(0pt,image(art,width:612pt,height:792pt,fit:"cover"))
    centered(20pt,crest(82pt))
    centered(91pt,text(font:"Almendra",weight:"bold",size:73pt,fill:parchment)[Deeds of Legend])
    linework(154pt,400pt)
    centered(172pt,subtitle(21pt))
    centered(726pt,block(fill:dark,inset:(x:22pt,y:10pt),stroke:(top:.8pt+gold,bottom:.8pt+gold),author(gold)))
  } else if style=="B" {
    centered(17pt,rect(width:578pt,height:758pt,stroke:.9pt+gold))
    centered(23pt,rect(width:566pt,height:746pt,stroke:.45pt+gold))
    centered(49pt,text(font:"Cinzel",weight:"bold",size:49pt,fill:gold)[Deeds #text(size:27pt)[of] Legend])
    centered(110pt,block(stroke:1.2pt+gold,clip:true,radius:(top:245pt),image(art,width:504pt,height:520pt,fit:"cover")))
    centered(119pt,crest(97pt))
    centered(658pt,subtitle(21pt))
    linework(702pt,123pt)
    centered(724pt,author(gold))
  } else {
    centered(0pt,rect(width:612pt,height:792pt,fill:parchment,stroke:none))
    place(top+left,dx:37pt,dy:39pt,crest(123pt))
    place(top+left,dx:175pt,dy:52pt,text(font:"Almendra",weight:"bold",size:54pt,fill:dark)[Deeds of Legend])
    place(top+left,dx:177pt,dy:108pt,author(dark))
    centered(161pt,image(art,width:546pt,height:480pt,fit:"cover"))
    centered(641pt,block(width:546pt,height:95pt,fill:dark,align(center+horizon,subtitle(20pt))))
    centered(752pt,text(font:"Cinzel",size:9pt,tracking:.26em,fill:dark)[The Legend System])
  }
  pagebreak(weak:true)
}
