#import "template.typ": *
#show: setup
#set document(title: "Deeds of Legend — Player’s Book", author: "Bruce Moser")
#import "../publication.typ": publication, title-leaf, edition
#import "../publication/covers.typ": front
#let player = true
#if sys.inputs.at("binding",default:"reader") == "paperback" {
  title-leaf(if player {[Player’s Book]} else {[Dungeon Architect’s Guide & Bestiary]})
} else {
  front(player,sys.inputs.at("cover",default:edition.cover))
}
#publication([Player’s Book], [
  Build a hero from ancestry, culture, background and class. Spend development points
  on techniques and spellbooks, or take one of the six ready-to-play heroes to your first session.
], (
  ([Build your first character], "Create Your Hero"),
  ([Compare discipline costs], "Classes"),
  ([Look up a turn or defense roll], "Playing the Game"),
  ([Choose a hero with a complete record], "Ready-to-Play Heroes"),
), edition, before: include "generated/before-first-game.typ")
#include "generated/body.typ"
