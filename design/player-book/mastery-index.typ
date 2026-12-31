#import "template.typ": *
#heading(level:2)[Mastery spells]
Each spellbook ends with a single spell. Once you reach level 7 and learn the first six sections of that book, you can spend 5 DP to learn its mastery spell.
#v(10pt)
#let books = json("generated/spellbooks.json")
#rule-table(4,([Mastery spell],[Discipline],[Spellbook],[Page]),
  books.sorted(key:b=>b.spells.last().name).map(b=>{
    let e=b.spells.last()
    (xref(e.id,e.name),b.Discipline,xref(b.key,b.title),pageref(e.id))
  }),widths:(1.1fr,76pt,1.45fr,34pt),pad:5.7pt,font-size:10pt)
