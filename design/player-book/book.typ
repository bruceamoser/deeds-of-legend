#import "template.typ": *
#show: setup
#let release = json("../../release/version.json")
// Preserve the approved native cover composition without rasterizing its title.
#{
  set page(width: 612pt, height: 792pt, margin: 0pt, fill: black, header: none, footer: none)
  include "cover.typ"
  pagebreak()
}
#set document(title: "Deeds of Legend — Player’s Book", author: "Bruce A. Moser")
#import "../publication.typ": publication
#publication([Player’s Book], [
  Build a hero from ancestry, culture, background and class. Spend development points
  on techniques and spellbooks, or take one of the six ready-to-play heroes to your first session.
], (
  ([Build your first character], "Create Your Hero"),
  ([Compare discipline costs], "Classes"),
  ([Look up a turn or defense roll], "Playing the Game"),
  ([Choose a hero with a completed sheet], "Ready-to-Play Heroes"),
), release, before: include "generated/before-first-game.typ")
#pagebreak()
#outline(title: [Contents], depth: 1)
#tail-art("journey")
#pagebreak()
#include "generated/body.typ"
