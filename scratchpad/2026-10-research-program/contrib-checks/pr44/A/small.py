# Find index conventions on small real bases with exact big-int arithmetic (own code).
import sys, math
from fractions import Fraction as Fr
def digits(x,b):
    out=[]
    while x: x,r=divmod(x,b); out.append(r)
    return out
def run(P,a,c,u,v):
    m=8*P; b=m+1; L=-(-b//5); assert u+v==L
    n=0
    for d in [a]*u+[c]*v: n=n*b+d
    d2=digits(n*n,b); d3=digits(n**3,b)
    return m,b,L,d2,d3
def sqformula(P,ys,end):
    m=8*P; N=2*P; x=2*ys; s=(x*x)%m; B2=(x*x)//m; sp=ys*ys
    if end=='low': t=s-B2-1; sig=s//4
    else: t=B2-s; sig=N-s//4
    c1,rho=divmod(t,4)
    return lambda p: 4*((c1+p*sp)%N)+rho+(1 if (c1+p*sp)%N>=sig else 0)
def cubeformula(P,y):
    m=8*P; b=m+1; X=(2*y)**3
    def f(k):
        Fm=Fr(X*k*(k-1),2*m)+Fr(X*k,m*m)+Fr(X,m**3)   # F(k)/m
        fr=Fm-math.floor(Fm); return math.floor(b*fr)
    return f
P=int(sys.argv[1]); a=int(sys.argv[2]); c=int(sys.argv[3]); u=int(sys.argv[4])
m=8*P;b=m+1;L=-(-b//5); v=L-u
m,b,L,d2,d3=run(P,a,c,u,v)
# low square window: positions; match formula p -> pos = p + off
for end,dig,pos0,cnt in (('low',c,0,v),('high',a,None,u)):
    f=sqformula(P,dig//2,end)
    found=[]
    for off in range(-6,7):
        ok=0;tot=0
        for p in range(2,min(cnt-3,300)):
            pos = p+off if end=='low' else 2*L-1-p+off
            if 0<=pos<len(d2):
                tot+=1; ok+= (d2[pos]==f(p))
        if tot and ok==tot: found.append(off)
    print("square",end,"offsets matching all:",found)
for end,dig,cnt in (('low',c,v),('high',a,u)):
    g=cubeformula(P,dig//2)
    found=[]
    for off in range(-8,9):
        for sgn in (1,-1):
            ok=tot=0
            for i in range(5,min(cnt-6,200)):
                pos = i if end=='low' else 3*L-1-i
                k = sgn*i+off
                tot+=1; ok+=(d3[pos]==g(k))
            if ok==tot: found.append((sgn,off))
    print("cube",end,"(sign,off) k = sign*i+off with pos=i (low) or 3L-1-i (high):",found)
