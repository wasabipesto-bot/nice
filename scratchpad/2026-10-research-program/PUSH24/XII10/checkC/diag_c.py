import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sys
from probe_c import *
M=int(sys.argv[1]); x=int(sys.argv[2]); end=sys.argv[3]
m=9*M; b=m+1; E=E_of(m)
q2,s=divmod(x*x,m)
# square digit table in window via formula, spot-checked definitionally
sq={}
if end=='hi':
    for j in range(2,E-2):
        N=(q2+(j-1)*s)%m; sq.setdefault(N+(1 if N+s>=m else 0),j)
    rng=range(3,E-3)
else:
    for p in range(2,E):
        N=((p+1)*s-q2-1)%m; sq.setdefault(N+(1 if N>=s else 0),p)
    rng=range(0,E)
cnt=0
for jc in rng:
    d=cube_digit(b,m,x,end,jc); cnt+=1
    if d in sq:
        print('first cube idx',jc,'sq',sq[d],'digit',d,'verify',verify(b,m,x,end,jc,sq[d],E),'E',E); break
    if cnt>2000000: print('none'); break
