#import "template.typ": *
#show: setup
#let release = json("../../release/version.json")
#{
 set page(width:612pt,height:792pt,margin:0pt,fill:black,header:none,footer:none)
 include "cover.typ"
 pagebreak()
}
#set document(title:"Deeds of Legend — Dungeon Architect’s Guide & Bestiary",author:"Bruce A. Moser")
#import "../publication.typ": publication
#publication([Dungeon Architect’s Guide & Bestiary], [
  Run The Bell at the Crossing, a rescue at a ferry crossing, or prepare an adventure
  of your own. The bestiary gives you 192 creatures with their defenses, actions and
  reasons to meet the heroes.
], (
  ([Run the introductory adventure], "The Bell at the Crossing"),
  ([Plan the opposition], "Building Encounters"),
  ([Read a creature’s defenses and actions], "Using the Bestiary"),
  ([Find a creature by name, CV or habitat], "Creature Indexes"),
), release)
#pagebreak()
#block[
 #set text(size:12pt)
 #show outline.entry: it => block(below:6pt,it)
 #outline(title:[Contents],depth:1)
]
#pagebreak()
#include "generated/body.typ"
