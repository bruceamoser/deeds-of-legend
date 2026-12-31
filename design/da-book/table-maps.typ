#import "crossing.typ": plan, yard, room
#set document(title:"The Bell at the Crossing — Player maps",author:"Bruce Moser")
#set text(font:"EB Garamond",size:10pt)
#let letter = sys.inputs.at("paper",default:"tabloid") == "letter"
#set page(width:if letter {8.5in} else {17in},height:11in,margin:0pt)
// Letter sheets divide the yard between F and G. Use the same one-inch
// cells as the single-sheet edition and remove the side rails at the seam.
#if letter {
  for half in range(2) {
    pagebreak(weak:true)
    align(center+horizon,block(width:6in + 16pt,height:10in + 32pt,clip:true)[
      #place(top+left,dx:-half *(6in + 16pt),plan(yard,1in,marked:false))
    ])
  }
  pagebreak()
  // Drop just the side rails to give home printers a quarter-inch margin.
  align(center+horizon,block(width:8in,height:8in + 32pt,clip:true)[
    #place(top+left,dx:-16pt,plan(room,1in,marked:false))
  ])
} else {
  for m in (yard,room) {
    pagebreak(weak:true)
    align(center+horizon,plan(m,1in,marked:false))
  }
}
