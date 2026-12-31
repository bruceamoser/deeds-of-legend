from pathlib import Path
from html import escape
D=Path(__file__).resolve().parent/'art';D.mkdir(exist_ok=True)
forest='#15221c';gold='#b39253';paper='#f7f3e9';ink='#28251c'
def svg(name,w,h,body):
 (D/(name+'.svg')).write_text(f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}"><rect width="100%" height="100%" fill="{paper}"/>'+body+'</svg>')
def text(x,y,s,size=14,anchor='middle',fill=ink):return f'<text x="{x}" y="{y}" font-family="serif" font-size="{size}" text-anchor="{anchor}" fill="{fill}">{escape(s)}</text>'
def rect(x,y,w,h,fill=paper):return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="3" fill="{fill}" stroke="{gold}" stroke-width="1.2"/>'
def line(x,y,a,b,dash=''):return f'<path d="M{x} {y} L{a} {b}" fill="none" stroke="{gold}" stroke-width="2"'+(f' stroke-dasharray="{dash}"' if dash else '')+'/>'
# Explicit accounting diagram, avoids implying a new packing rule.
b=text(270,28,'FORCED MOVEMENT: APPLY EACH COST ONCE',17)
for x,n,title,lines in [(12,'5','Printed push',['Target Stability 1','5 − 1 = 4']),(147,'4','Movement begins',['One normal square','4 − 1 = 3']),(282,'3','Contact',['Both take 3 damage*','then Stability 2']),(417,'1','Group continues',['3 − 2 = 1','One square remains'])]:
 b+=rect(x,52,112,145)+text(x+56,88,n,30)+text(x+56,115,title,12)+text(x+56,148,lines[0],11)+text(x+56,172,lines[1],11)
 if x<417:b+=text(x+123,128,'›',22)
b+=text(270,222,'*Apply matching damage resistance. Stability reduces movement, not damage.',12)
svg('stability-sequence',540,245,b)
# Nearest-square tether.
s=43;ox=60;oy=55;b=text(270,25,'THE SIX-SQUARE TETHER',17)
for x in range(10):b+=line(ox+x*s,oy,ox+x*s,oy+3*s)
for y in range(4):b+=line(ox,oy+y*s,ox+9*s,oy+y*s)
b+=rect(ox,oy+s,s,s,forest)+text(ox+s/2,oy+1.65*s,'C',18,fill=paper)
b+=rect(ox+6*s,oy,2*s,2*s,'#d3c29e')+text(ox+7*s,oy+s,'SUMMON',12)
for x in range(1,7):b+=text(ox+(x+.5)*s,oy+2.65*s,str(x),14)
b+=text(270,212,'Nearest occupied squares are 6 apart: the form remains.',14)
b+=text(270,235,'If the nearest distance becomes 7, it immediately disappears.',13)
svg('summon-tether',540,260,b)
