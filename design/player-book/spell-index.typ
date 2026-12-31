#import "template.typ": *
#let spells = json("generated/spellbooks.json").map(b=>b.spells).flatten().sorted(key:e=>lower(e.name))
#for (i,part) in spells.chunks(160).enumerate() {
  pagebreak(weak:true)
  if i==0 {heading(level:2)[Spell index]} else {text(font:"Cinzel",size:14pt,weight:"bold")[Spell index · continued]}
  v(8pt)
  grid(columns:(1fr,)*3,gutter:13pt,..part.chunks(54).map(group=>block[
    #set text(size:9.8pt,hyphenate:false)
    #set par(leading:.22em)
    #for spell in group {
      block(width:100%,above:0pt,below:4.6pt,grid(columns:(1fr,17pt),gutter:3pt,
        xref(spell.id,spell.name),align(right,pageref(spell.id))))
    }
  ]))
}
