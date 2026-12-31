#import "template.typ": *
#show: setup
#set document(title:"Deeds of Legend — Dungeon Architect’s Guide & Bestiary",author:"Bruce Moser")
#import "../publication.typ": publication, title-leaf, edition
#import "../publication/covers.typ": front
#let player = false
#if sys.inputs.at("binding",default:"reader") == "paperback" {
  title-leaf(if player {[Player’s Book]} else {[Dungeon Architect’s Guide & Bestiary]})
} else {
  front(player,sys.inputs.at("cover",default:edition.cover))
}
#publication([Dungeon Architect’s Guide & Bestiary], [
  Run The Bell at the Crossing, a rescue at a ferry crossing, or prepare an adventure
  of your own. The bestiary gives you 192 creatures with their defenses, actions and
  reasons to meet the heroes.
], (
  ([Run the introductory adventure], "The Bell at the Crossing"),
  ([Plan the opposition], "Building Encounters"),
  ([Read a creature’s defenses and actions], "Using the Bestiary"),
  ([Find a creature by name, CV or habitat], "Creature Indexes"),
), edition)
#include "generated/body.typ"
