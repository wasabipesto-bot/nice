# envelope sweep (float): all rows, coprime (L,N) L<=7 N<=8, every r<=340: rem - line, then off for the tight ones
import sys; sys.path.insert(0,'.')
exec(open('spot.py').read().split('rem={')[0])
from math import gcd
rem={(3,3):13681,(4,4):14342,(4,8):14994,(7,7):15473,(8,8):15485,(9,9):15679,(9,27):15485}
out=[]
for (g,d),R in rem.items():
    for L in range(1,8):
        for N in range(1,9):
            if gcd(L,N)!=1: continue
            for r in range(1,341):
                li=line(g,d,L,N,r)*1e6
                if R-li<2500: out.append((R-li,g,d,L,N,r,li))
out.sort()
print(len(out),"triples with rem-line<2500")
res=[]
for v,g,d,L,N,r,li in out:
    if (g,d,L,N,r)==(3,3,1,1,1): continue
    o=off(g,d,L,N,r)*1e6; res.append((v-o,g,d,L,N,r,o,li))
res.sort()
for x in res[:12]: print("diff %.0f row (%d,%d) (L,N,r)=(%d,%d,%d) off %.0f line %.0f"%x)
