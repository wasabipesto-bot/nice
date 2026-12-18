import sys; sys.path.insert(0,'.')
from digits import *
tot=bad=0
for m in [3*7001*1,4*7019,8*3*3011,3*4*3109,7*4*3121,7*3*3001*1,3*61*61*1+0,4*3*7*101*1, 9*2**12, 7*2**12, 3*4001, 8*4003, 7*4007, 4*59*59*3]:
    if m%5==0 or m%4==2: continue
    for (g,Q,T) in ROWS:
        got=set(class_digits(m,g,Q,T,cap=10**9))
        want={x for x in range(1,m) if math.gcd(x*x,m)==g and ((Q*x**3-T)%(g*m)==0 or (Q*x**3+T)%(g*m)==0)}
        tot+=1
        if got!=want: bad+=1; print("MISMATCH",m,g,Q,T,len(got),len(want))
print("larger class-digit sets compared",tot,"bad",bad)
