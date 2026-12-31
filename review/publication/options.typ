#import "../../design/publication/covers.typ": front
#for style in ("A","B","C") {
  for player in (true,false) {front(player,style)}
}
