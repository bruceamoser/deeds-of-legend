// Wrap base. The approved reader cover is placed at trim size on the right.
#let player = sys.inputs.at("book") == "player"
#let spine = float(sys.inputs.at("spine")) * 1pt
#let kdp = sys.inputs.at("printer") == "kdp"
#let title = if player {"Player’s Book"} else {"Dungeon Architect’s Guide & Bestiary"}
#let dark = if player {rgb("#112b23")} else {rgb("#331a19")}
#let gold = rgb("#edc77f")
#let cream = rgb("#f8eacb")
#set page(width:1242pt + spine,height:810pt,margin:0pt,fill:dark)
#set text(font:"EB Garamond",size:18pt,fill:cream,lang:"en",hyphenate:false)
#set par(leading:.53em)
#let at(x,y,body) = place(top+left,dx:x,dy:y,body)
#at(26pt,26pt,rect(width:578pt,height:758pt,stroke:.9pt+gold))
#at(32pt,32pt,rect(width:566pt,height:746pt,stroke:.45pt+gold))
#at(85pt,78pt,block(width:460pt)[
  #align(center)[
    #image("../player-book/art/dol-crest.png",width:121pt)
    #v(24pt)
    #text(font:"Cinzel",weight:"bold",size:19pt,fill:gold,title)
    #v(18pt)
    #line(length:138pt,stroke:.8pt+gold)
    #v(16pt)
  ]
  #if player [
    #text(font:"Almendra",weight:"bold",size:32pt)[Who will you bring #linebreak() to the crossing?]

    Borin Bridgekeeper can step between a friend and a blade.
    Who will stand beside him when the bell rings across the river?

    Choose one of six heroes or make your own. Pick two traits from your ancestry,
    choose a class and decide what to learn. Any class can study magic. Open a
    spellbook and see what your hero could do with the wind at their back.

    Take your hero from level 1 to 10. The rules for travel, combat and recovery
    are here, along with the sheets you’ll use at the table.
  ] else [
    #text(font:"Almendra",weight:"bold",size:32pt)[The ferryman pulls #linebreak() his boat ashore.]

    A bell sounds across the misty river. Someone on the far bank needs help.
    What will it take to get the heroes across?

    Run _The Bell at the Crossing_ with the maps in this book. When the heroes
    leave the river behind, plan their next encounter with a bestiary of 192
    illustrated creatures. Each entry puts the creature’s actions, defenses and
    habits on one page.

    Bring the _Player’s Book_ for the rules of play. This guide gives you the
    hazards, rewards and campaign records for levels 1 to 10.
  ]
])
#at(85pt,635pt,line(length:460pt,stroke:.8pt+gold))
#at(85pt,674pt,image("publisher-logo.png",width:57pt))
#at(156pt,688pt,text(size:13pt,weight:"bold")[OmniscientForge LLC #linebreak() omniscientforge.com])
#at(621pt,0pt,rect(width:spine,height:810pt,fill:rgb("#121c19"),stroke:none))
#at(621pt,9pt,block(width:spine,height:792pt,align(center+horizon,
  rotate(90deg,reflow:true,text(font:"Cinzel",weight:"bold",size:14pt,fill:gold)[Deeds of Legend   ·   #title   ·   Bruce Moser]))))
// Amazon supplies its own opaque backing. Only the DriveThru SKU needs a box.
#if not kdp {
  at(518pt,699pt,rect(width:54pt,height:36pt,fill:white,stroke:none))
}
