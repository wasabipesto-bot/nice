import sys; sys.path.insert(0,'.')
from digits import *
# (1) label vs definition of high/low cube digits at small bases
bad=0; n=0
for b in range(3,140):
    m=b-1
    for x in range(1,m):
        X=x**3; M3=m**3
        for j in range(1,9):
            hd=(X*b**j//M3)%b
            if hd!=zlabel(m,x,j-1): bad+=1
            n+=1
        J=10; mod=b**J
        v=(-X*pow(M3,-1,mod))%mod
        for j in range(0,J):
            ld=(v//b**j)%b
            if ld!=zlabel(m,x,-j-1): bad+=1
            n+=1
print("label-vs-definition checks",n,"bad",bad)
# (2) class digits vs brute force at moderate m
tot=0;bad=0
for m in list(range(1000,1400))+[16*3*7*11, 4*7*7*13,8*9*11*7]:
    if m%5==0 or m%4==2: continue
    for (g,Q,T) in ROWS:
        got=set(class_digits(m,g,Q,T,cap=10**9))
        want={x for x in range(1,m) if math.gcd(x*x,m)==g and ((Q*x**3-T)%(g*m)==0 or (Q*x**3+T)%(g*m)==0)}
        tot+=1
        if got!=want: bad+=1; print("MISMATCH",m,g,Q,T,len(got),len(want))
print("class-digit sets compared",tot,"bad",bad)
# (3) big-prime cube roots
random.seed(1)
for _ in range(200):
    p=random.randrange(10**8,10**9)
    while not is_prime(p): p+=1
    c=random.randrange(p)
    r=cube_roots_mod_p(c,p)
    expect = 1 if p%3==2 else (3 if pow(c,(p-1)//3,p)==1 else 0)
    assert len(r)==expect,(p,c,r)
print("cube roots ok")
