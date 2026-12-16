"""t2: law (16) excess  2Q + (E/m)|tau| - g  for the m/10 database, by decade of m; and excess*m/|tau| in positions."""
import sys
from math import gcd, sqrt
from collections import defaultdict
F='/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII11/data/elines_1001_1e6.txt'
D=defaultdict(lambda:[0,0,-9,None])
for ln in open(F):
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);E=int(e)
    g=gcd(x*x,m); X=x**3; M=g*m; best=None
    for Q in range(1,9):
        t=(Q*X)%M; t=t-M if t>M//2 else t
        A=(Q*X-t)//M
        if t==0 or gcd(Q,A)!=1: continue
        if best is None or Q*abs(t)<best[0]*abs(best[1]): best=(Q,t)
    Q,t=best
    # excess in positions: E - (g-2Q)m/|tau|
    exc=E-(g-2*Q)*m/abs(t)
    k=(len(str(m)),g,Q,abs(t))
    r=D[k]; r[0]+=1; r[1]+= exc>0
    if exc/sqrt(m)>r[2]: r[2]=exc/sqrt(m); r[3]=(m,x,s,E,round(exc,1))
for k in sorted(D): print(k, 'n',D[k][0],'viol',D[k][1],'max excess/sqrt(m) %.3f'%D[k][2], D[k][3])
