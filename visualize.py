from pathlib import Path
from html import escape
import math
import csv
import random

OUT=Path(__file__).resolve().parent/'figures'
OUT.mkdir(exist_ok=True)
COL=['#136e88','#db7342','#7156a5','#379572']
W,H=800,500
def txt(x,y,s,size=14,color='#294358',anchor='start',weight='normal'):
 return f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" text-anchor="{anchor}" font-weight="{weight}">{escape(str(s))}</text>'
def line(x1,y1,x2,y2,c='#dce5eb',w=1,dash=''):
 return f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{c}" stroke-width="{w}" stroke-dasharray="{dash}"/>'
def rect(x,y,w,h,c,r=0):
 return f'<rect x="{x}" y="{y}" width="{max(0,w)}" height="{max(0,h)}" rx="{r}" fill="{c}"/>'
def circle(x,y,r,c):
 return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>'
def save(name,s):
 (OUT/(name+'.svg')).write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" font-family="Segoe UI,Arial,sans-serif">'+rect(0,0,W,H,'#ffffff',12)+s+'</svg>',encoding='utf8')
def title(a,b):
 return txt(28,35,a,23,'#17354a',weight='bold')+txt(28,58,b,13,'#5a7180')
def axes(xmin,xmax,ymin,ymax,xlabel,ylabel,xticks,yticks):
 x=lambda v:85+(v-xmin)/(xmax-xmin)*665
 y=lambda v:410-(v-ymin)/(ymax-ymin)*325
 s=''
 for v in yticks:s+=line(85,y(v),750,y(v))+txt(75,y(v)+5,f'{v:g}',12,anchor='end')
 for v in xticks:s+=line(x(v),85,x(v),410,'#edf2f5')+txt(x(v),431,f'{v:g}',12,anchor='middle')
 s+=line(85,85,85,410,'#607887',1.5)+line(85,410,750,410,'#607887',1.5)
 s+=txt(415,467,xlabel,15,anchor='middle')+f'<g transform="translate(22 250) rotate(-90)">'+txt(0,0,ylabel,15,anchor='middle')+'</g>'
 return s,x,y
flows=[[30,35,30],[45,45,40],[55,55,50]]
def npv(cf,r,initial=100):
 return -initial+sum(v/(1+r)**(i+1) for i,v in enumerate(cf))
s=title('01  Discount-rate sensitivity','Hypothetical cash flows | Initial investment = 100')
a,x,y=axes(5,25,-45,55,'Discount rate (%)','NPV',range(5,26,5),range(-40,51,10));s+=a
s+=line(85,y(0),750,y(0),'#657b88',1.5,'5 4')
for j,cf in enumerate(flows):
 pts=' '.join(f'{x(r):.2f},{y(npv(cf,r/100)):.2f}' for r in [5+i*.2 for i in range(101)])
 s+=f'<polyline points="{pts}" fill="none" stroke="{COL[j]}" stroke-width="3"/>'
 s+=line(475+j*90,73,495+j*90,73,COL[j],3)+txt(500+j*90,77,['Low','Base','High'][j],12)
save('01_npv_sensitivity',s)
s=title('02  Investment scenarios','NPV at 10% discount rate | Hypothetical units')
a,x,y=axes(0,3,-25,35,'Scenario','NPV',[],range(-20,36,10));s+=a+line(85,y(0),750,y(0),'#607887',2)
for j,cf in enumerate(flows):
 v=npv(cf,.1);cx=x(.5+j)
 s+=rect(cx-62,min(y(0),y(v)),124,abs(y(v)-y(0)),COL[j],4)
 s+=txt(cx,y(v)-9 if v>=0 else y(v)+19,f'{v:.2f}',14,anchor='middle')+txt(cx,432,['Low','Base','High'][j],14,anchor='middle')
save('02_scenario_comparison',s)
s=title('03  Capital reinvestment cycle','Proposed decision process | Conceptual model')
nodes=[(400,110,'Creative intent'),(650,220,'Production'),(555,385,'Distribution'),(245,385,'Cash recovery'),(150,220,'Reinvestment')]
for i,(x1,y1,label) in enumerate(nodes):
 x2,y2,_=nodes[(i+1)%5];dx=x2-x1;dy=y2-y1;d=math.hypot(dx,dy)
 ax=x1+dx/d*58;ay=y1+dy/d*36;bx=x2-dx/d*70;by=y2-dy/d*40
 s+=line(ax,ay,bx,by,'#6c8796',2.5)
 ux=dx/d;uy=dy/d
 s+=f'<polygon points="{bx},{by} {bx-12*ux+5*uy},{by-12*uy-5*ux} {bx-12*ux-5*uy},{by-12*uy+5*ux}" fill="#6c8796"/>'
for i,(cx,cy,label) in enumerate(nodes):
 s+=rect(cx-75,cy-24,150,48,COL[i%4],10)+txt(cx,cy+5,label,15,'white','middle','bold')
s+=txt(400,248,'Review evidence',18,'#294358','middle','bold')+txt(400,270,'at each stage',15,'#5a7180','middle')
save('03_capital_cycle',s)
data=[(i,2+0.75*i+8*math.sin(i*0.7)) for i in range(10,101,5)]
s=title('04  Creativity and financial outcome','Synthetic observations | Relationship imposed by assumption')
a,x,y=axes(0,100,-10,90,'Creative assessment (assumed score)','NPV (synthetic)',range(0,101,20),range(-10,91,20));s+=a
for a,b in data:s+=circle(x(a),y(b),5,COL[0])
s+=line(x(0),y(2),x(100),y(77),COL[1],2,'6 4')
save('04_creativity_scatter',s)
s=title('05  Portfolio allocation','Illustrative capital allocation | Total budget = 100')
categories=['Established IP','Growth projects','Experiments'];vals=[55,30,15];xx=45
for j,v in enumerate(vals):
 s+=rect(xx,115,710*v/100,80,COL[j],3)+txt(xx+710*v/200,161,f'{v}%',20,'white','middle','bold');xx+=710*v/100
for j,(label,v) in enumerate(zip(categories,vals)):
 yy=245+j*55;s+=rect(55,yy,18,18,COL[j],3)+txt(90,yy+15,label,17)+txt(730,yy+15,f'{v} units',17,anchor='end')
s+=txt(45,455,'Allocation is an example, not a Disney policy.',13,'#5a7180')
save('05_portfolio',s)
s=title('06  Integrated strategy surface','Illustrative NPV model | Assumed return varies with creative score')
def surface(q,inv):
 # Yearly cash inflows proportional to investment and assumed creative score.
 return npv([inv*(.28+.003*q),inv*(.30+.003*q),inv*(.25+.003*q)],.1,inv)
def proj(q,inv,z):
 u=q/100;v=(inv-50)/150
 zmin=surface(0,200);zmax=surface(100,50)
 h=(z-zmin)/(zmax-zmin)
 return (125+320*u+190*v,340-95*u+60*v-130*h)
polys=[]
for i in range(10):
 for j in range(10):
  q0=i*10;q1=(i+1)*10;c0=50+j*15;c1=c0+15
  points=[(q0,c0),(q1,c0),(q1,c1),(q0,c1)]
  z=[surface(q,c) for q,c in points]
  color= '#'+''.join(f'{int(a):02x}' for a in (35+110*i/10,105+60*i/10,145+35*i/10))
  coords=' '.join(f'{a:.1f},{b:.1f}' for a,b in [proj(q,c,zz) for (q,c),zz in zip(points,z)])
  polys.append((i+j,f'<polygon points="{coords}" fill="{color}" stroke="#e0edf1" stroke-width=".7"/>'))
s+=''.join(v for _,v in sorted(polys,reverse=True))
s+=line(125,340,445,245,'#294358',1.5)+line(125,340,315,400,'#294358',1.5)+line(125,340,125,210,'#294358',1.5)
s+=txt(55,195,'NPV',15)+txt(455,235,'Score 100',14)+txt(115,360,'0',13)+txt(320,413,'Investment 200',14)
s+=txt(130,440,'Creative score: 0–100',15)+txt(28,475,'Height = NPV at 10%; assumed relationship only.',13,'#5a7180')
save('06_integrated_surface',s)
with (OUT/'scenario_data.csv').open('w',newline='',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow(['scenario','initial','year1','year2','year3','discount_rate','npv'])
 for label,cf in zip(['Low','Base','High'],flows):w.writerow([label,100,*cf,.1,round(npv(cf,.1),4)])
print('Saved',len(list(OUT.glob('*.svg'))),'figures to',OUT)
