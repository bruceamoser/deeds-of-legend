#import "template.typ": forest, gold, ink, paper, ivory, chapter, map-notes

#let brass = rgb("#edcd88")
#let moss = rgb("#355848")
#let copper = rgb("#823b26")
#let small(t, color:forest, size:9pt) = text(font:"Cinzel",weight:"bold",size:size,fill:color,t)
#let track(src) = {
  [#metadata((path:"../da-book/maps/"+src)) <art-placement>]
}
#let token(code, size:17pt, foe:false) = box(width:size,height:size)[
  #let edge = .95pt+white
  #place(center+horizon, if foe {
    if code == "A" {rotate(45deg,square(size:size*.82,fill:copper,stroke:edge))}
    else {circle(radius:size*.5,fill:copper,stroke:edge)}
  } else {circle(radius:size*.5,fill:forest,stroke:.95pt+brass)})
  #place(center+horizon,dy:-.5pt,small(code,color:white,size:size*.61))
]
#let keyline(left,right) = grid(columns:(auto,1fr,auto),gutter:8pt,align:horizon,
  small(left,color:copper),line(length:100%,stroke:.6pt+gold),small(right))
#let sub(t) = block(above:10pt,below:6pt,small(t,size:12.5pt))
#let mast(t,info,kind) = {
  keyline(kind,info)
  v(10pt)
  block(above:0pt,below:12pt)[
    #show heading.where(level:2): h=>small(h.body,size:20pt)
    #heading(level:2,t)
  ]
}
#let two(a,b) = grid(columns:(1fr,1fr),gutter:16pt,a,b)
#let run(..items) = items.pos().join(parbreak())
#let band(body) = block(width:100%,fill:ivory,inset:(x:9pt,y:6pt),
  stroke:(left:2pt+gold),above:4pt,below:5pt,body)

#let vista() = block(width:528pt,height:330pt,above:0pt,below:0pt)[
  #track("crossing.png")
  #place(top+left,image("maps/crossing.png",width:528pt,height:330pt,fit:"cover",
    alt:"From the ferry shelter, take the causeway to the toll yard or the boat to the far landing. A bank path leads to the service hatch below the station."))
  #let destinations = (none,<ferry>,<yard-map>,<rescue>,<rescue>,<room-map>)
  #let pin(x,y,id,title) = place(top+left,dx:x,dy:y,
    box(fill:forest,stroke:.7pt+brass,inset:(x:5pt,y:4pt),radius:2pt,[
      #if id != "" {small(id,color:brass,size:10pt);h(4pt)}
      #let item = text(fill:white,size:10.5pt,weight:"bold",title)
      #if id=="" {item} else {link(destinations.at(int(id)),item)}
    ]))
  #pin(388pt,261pt,"1","Ferry shelter")
  #pin(36pt,82pt,"2","Toll yard")
  #pin(195pt,68pt,"3","Bell loft")
  #pin(296pt,135pt,"4","Service hatch")
  #pin(411pt,26pt,"5","Signal room")
  #pin(423pt,148pt,"","Far landing")
  #pin(81pt,209pt,"","Causeway")
]

#let yard = (name:"toll-yard",w:12,h:10,alt:"Yard with toll rails and a handcart across C6–J6, two short walls toward the north, steps north and the causeway south.",
  marks:(("B",3,4),("B",8,4),("B",5,7),("A",10,1)))
#let room = (name:"signal-room",w:8,h:8,alt:"Signal winch on the north wall, two broken benches and a red line across the south doorway.",
  marks:(("S",2,2),("S",5,2),("S",4,5)))
// All coordinates count from the northwest. Only the Guide shows the opposition.
#let plan(m, u, marked:true) = {
  let w=m.w*u
  let h=m.h*u
  let edge=if marked {13pt} else {16pt}
  let at(x,y,thing)=place(top+left,dx:edge+x*u,dy:edge+y*u,thing)
  let cell(x,y,thing)=at(x,y,box(width:u,height:u,align(center+horizon,thing)))
  let tick(t,a,b)=box(width:a,height:b,align(center+horizon,small(t,size:8pt,color:brass)))
  let source=m.name+".png"
  block(width:w+edge*2,height:h+edge*2,fill:forest,above:0pt,below:0pt)[
    #track(source)
    #at(0,0,image("maps/"+source,width:w,height:h,fit:"stretch",alt:m.alt))
    #if m==yard {
      track("toll-blockade.svg")
      at(2,5,image("maps/toll-blockade.svg",width:8*u,height:u,fit:"stretch",alt:"The handcart occupies F6–G6 between two timber toll rails. Two squares stay clear at each end."))
    } else {
      at(3,7.86,line(length:u*2,stroke:2.2pt+rgb("#de4827")))
    }
    #for x in range(m.w) {
      let rail=tick("ABCDEFGHIJKL".at(x),u,edge)
      at(x,-edge/u,rail);at(x,m.h,rail)
    }
    #for y in range(m.h) {
      let rail=tick(str(y+1),edge,u)
      at(-edge/u,y,rail);at(m.w,y,rail)
    }
    #for stroke in (1.2pt+rgb("#17140daa"),.5pt+rgb("#fffcdece")) {
      for x in range(1,m.w) {at(x,0,line(angle:90deg,length:h,stroke:stroke))}
      for y in range(1,m.h) {at(0,y,line(length:w,stroke:stroke))}
    }
    #if marked {
      if m==room {
        for (x,y) in ((1,3),(5,4)) {
          at(x,y,rect(width:2*u,height:u,stroke:(paint:brass,thickness:1pt,dash:"dashed")))
        }
      }
      for (label,x,y) in m.marks {
        assert(x < m.w and y < m.h)
        cell(x,y,token(label,size:18pt,foe:true))
      }
    }
  ]
}
#let keyitem(code,desc) = grid(columns:(auto,1fr),gutter:6pt,align:horizon,
  token(code,size:14pt,foe:true),text(size:10.5pt,weight:"bold",desc))
#let detail(name,body) = block(above:8pt,below:0pt)[
  #small(name,color:copper)
  #v(3pt)
  #body
]
#let side(body) = block(width:100%,above:0pt,below:0pt)[
  #set par(leading:.35em,spacing:.48em)
  #set text(size:10.6pt,hyphenate:false)
  #body
]
#let adventure(key,s) = {
  let (intro,truth,people,routes) = (s.intro,s.truth,s.people,s.routes)
  let (ferry,toll,loft,hatch,guard) = (s.ferry,s.toll,s.loft,s.hatch,s.guard)
  let (clues,delay,reward) = (s.clues,s.delay,s.reward)
  set text(size:10.7pt)
  set par(leading:.36em,spacing:.58em)
  chapter("Adventure     /     Level 1     /     80 coins for the company",intro.first(),key)
  block(width:100%,inset:(x:12pt),text(size:13pt,style:"italic",intro.at(1)))
  v(10pt)
  vista()
  v(10pt)
  keyline(truth.first(),[Dungeon Architect’s map])
  v(7pt)
  two(run(truth.at(1),truth.at(2)),run(truth.at(3),intro.at(2)))
  v(9pt)
  text(style:"italic",intro.at(3))
  v(1fr)
  let jump(dest,what) = context link(dest,strong([#what · #counter(page).at(dest).first()]))
  band(grid(columns:(1fr,1fr,1fr,1fr),align:center,
    jump(<ferry>,"Shelter"),jump(<rescue>,"Rescue"),
    jump(<yard-map>,"Toll yard"),jump(<room-map>,"Signal room")))

  pagebreak()
  [#mast(ferry.first(),[The offer and the routes],[At the table]) <ferry>]
  two(run(ferry.at(1),ferry.at(3)),ferry.at(2))
  sub(people.first())
  people.at(1)
  people.at(2)
  sub(routes.first())
  routes.at(1)
  routes.at(2)
  sub(clues.first())
  clues.at(1)
  clues.at(2)

  pagebreak()
  set par(leading:.33em,spacing:.52em)
  [#mast([The rescue], [Bell loft and service hatch],[Across the river]) <rescue>]
  [#metadata((path:"../player-book/art/interior/bell-loft.png")) <art-placement>]
  image("../player-book/art/interior/bell-loft.png",width:100%,height:221pt,fit:"cover",alt:"Nera sounds the bell with a broken spar above the crossing.")
  v(6pt)
  two([
    #sub(loft.first())
    #run(loft.at(1),loft.at(2))
  ],[
    #sub(hatch.first())
    #run(hatch.at(1),hatch.at(2))
  ])
  v(9pt)
  two([
    #sub([Tovin and the keeper log])
    #band(hatch.at(3))
  ],[
    #sub(delay.first())
    #run(delay.at(1),delay.at(2))
  ])
  v(1fr)
  line(length:100%,stroke:.7pt+gold)
  sub(reward.first())
  two(reward.at(1),reward.at(2))

  pagebreak()
  set par(leading:.34em,spacing:.5em)
  set text(size:10.5pt)
  [#mast(toll.first(),[12 × 10 squares    ·    CV 37],[Toll yard    /    Battle map]) <yard-map>]
  grid(columns:(auto,1fr),gutter:14pt,plan(yard,30pt),side([
    #small([Suggested positions])
    #v(7pt)
    #keyitem("B",[3 Road Bandits])
    #v(4pt)
    #keyitem("A",[1 Bandit Bow])
    #detail([Brin’s crew],toll.at(1))
    #detail([The yard],toll.at(2))
    #detail([West exit],[A8 · Bank path to the hatch])
  ]))
  v(7pt)
  two([
    #sub([The demand])
    #run(toll.at(3),toll.at(5))
  ],[
    #sub([If violence starts])
    #toll.at(4)
  ])
  v(1fr)
  map-notes([Reinforcements, routes and cover])

  pagebreak()
  [#mast(guard.first(),[8 × 8 squares    ·    CV 24],[Signal room    /    Battle map]) <room-map>]
  grid(columns:(auto,1fr),gutter:16pt,plan(room,41pt),side([
    #small([Suggested positions])
    #v(7pt)
    #keyitem("S",[3 Skeleton Sentries])
    #detail([The warning],guard.at(1))
    #detail([The signal room],guard.at(2))
    #detail([Difficult terrain],[B4–C4 and F5–G5 · Broken benches])
  ]))
  v(7pt)
  two([
    #sub([The way around])
    #guard.at(3)
  ],[
    #sub([A second fight])
    #guard.at(4)
  ])
  v(1fr)
  map-notes([Sentries, stores and the rescue route])
}
