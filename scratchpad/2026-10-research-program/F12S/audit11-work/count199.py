import re, glob, math
rowTbl={(3,3):(3,[24,15,9]),(4,4):(2,[28,22,16,10]),(4,8):(2,[30,24,18,10]),(7,7):(7,[28,21,21,14,14,7,7,7]),
(8,8):(8,[24,24,16,16,16,8,8,8]),(9,9):(3,[27,24,21,18,18,15,12,9,9,6]),(9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
E=[(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)]
Rz=[(3,1,6),(4,1,6),(9,4,3)]
tab=set()
for g in range(0,30):
  for d in range(0,30):
    for Q in range(0,15):
      for t in range(0,50):
        ok = (g==4 and d in (4,8) and Q==6 and t==12)
        if (g,d) in rowTbl:
          s,bs=rowTbl[(g,d)]
          ok = ok or (1<=Q<=len(bs) and t>0 and t%s==0 and t<= bs[Q-1])
        if ok: tab.add((g,d,Q,t))
print('table quadruples',len(tab),'triples',len({(g,Q,t) for g,d,Q,t in tab}))
inE=[q for q in tab if (q[0],q[2],q[3]) in E]; inR=[q for q in tab if (q[0],q[2],q[3]) in Rz]
rest=[q for q in tab if (q[0],q[2],q[3]) not in E+Rz]
div=[q for q in rest if q[3]%math.gcd(q[0],q[2]*rowTbl[(q[0],q[1])][0])!=0]
need=sorted(q for q in rest if q not in div)
print('eleven',len(inE),'resid',len(inR),'div-excluded',len(div),'required',len(need))
rows=[]
for f in sorted(glob.glob('r6-work/gen/lean2/R6Rows69D_*.lean')):
  s=open(f).read()
  for m in re.finditer(r'def row69_(\d+) : Row69 where\s*\n\s*g := (\d+)\s*\n\s*d := (\d+)\s*\n\s*Q := (\d+)\s*\n\s*t := (\d+)',s):
    rows.append((int(m.group(1)),tuple(int(m.group(i)) for i in range(2,6))))
print('rows found',len(rows),'distinct idx',len({i for i,_ in rows}),'distinct quads',len({q for _,q in rows}))
print('missing',sorted(set(need)-{q for _,q in rows}),'extra',sorted({q for _,q in rows}-set(need)))
