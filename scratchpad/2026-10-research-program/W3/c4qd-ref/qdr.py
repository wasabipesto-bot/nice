# Own checks of C4-QD: Lemma D, forced cases P = 2, 3, Lemma X2, suffix-tree counts T_d. Pinned definitions.
import random, sys
from math import gcd
def params(b):
    L=(b+3)//5; s=L//2; e=L-2*s; g=(s+e)//2; gam=-(-(2*s+e-g)//2); return L,s,e,g,gam
def digits(n,b,k):  # k low digits, zeros counted
    return [(n//b**i)%b for i in range(k)]
def lemmaD(b,P,trials=2000):
    Q=b//P; L,s,e,g,gam=params(b); fails=0; rnd=random.Random(1)
    for _ in range(trials):
        eta=rnd.randrange(P**s*Q**(s-gam)); y=Q**gam*eta
        for pw in (2,3):
            Y=y**pw
            for k in range(s):
                mk=(pow(Q,-(k+1),P**(k+1))*Y)%(P**(k+1))
                a=mk//P**k; c=(Q*(mk%P**k))//P**k
                if (Y//b**k)%b != c+Q*a or (Y % b**(k+1)) != Q**(k+1)*mk: fails+=1
    return fails
def forced(b,P):
    Q=b//P; L,s,e,g,gam=params(b); n=0; rep=0; surv=set(); lagfail=0
    for eta in range(P**s):
        y=Q**gam*eta; E=digits(y*y,b,s)+digits(y**3,b,s); n+=1
        if E[0]==E[s]: rep+=1
        else: surv.add(y%P)
    if P==3:
        for eta in range(3**s):
            y=Q**gam*eta
            for k in range(1,s):
                y2=Q**gam*(eta+3**k*1)
                if (y**3//b**k)%b != (y2**3//b**k)%b: lagfail+=1
    return n,rep,sorted(surv),lagfail
def commonTop(u,v,cap,b):
    du=[];dv=[]
    while u: du.append(u%b); u//=b
    while v: dv.append(v%b); v//=b
    if len(du)!=len(dv): return []
    du.reverse(); dv.reverse(); out=[]
    for a,c in zip(du,dv):
        if a!=c or len(out)>=cap: break
        out.append(a)
    return out
def lemmaX2(b,P,trials=3000):
    Q=b//P; L,s,e,g,gam=params(b); assert e==0 and s%2==0
    B=b**s; Mx=P**(2*s)*Q**(s//2); lo=b**(s-1); hi=(B-1)//2
    jlo=-(-lo//Mx); jhi=hi//Mx; fails=0; inl=0; rnd=random.Random(2)
    for _ in range(trials):
        j=rnd.randint(jlo,jhi); x=Mx*j; N=P**(3*s)*j*j
        if N<b**(s-1): continue
        inl+=1; ct=commonTop((x*B)**2,(x*B+B-1)**2,s,b)
        dN=[]; t=N
        while t: dN.append(t%b); t//=b
        dN.reverse()
        if ct!=dN[:s]: fails+=1
    return jlo,jhi,inl,fails
def tree(b,P,d):
    Q=b//P; L,s,e,g,gam=params(b); T=0
    for eta in range(P**d):
        y=Q**gam*eta; E=digits(y*y,b,d)+digits(y**3,b,d)
        if len(set(E))==2*d: T+=1
    model=P**d
    for i in range(2*d): model*= (b-i)/b
    return T, T/model
print("lemmaD fails:",{(b,P):lemmaD(b,P) for (b,P) in [(57,3),(60,5),(70,7),(91,7)]})
for (b,P) in [(58,2),(57,3),(60,3),(70,7)]:
    print("forced",(b,P),"n,repeat at level 0,surviving y mod P,P=3 cube-lag fails:",forced(b,P))
for (b,P) in [(57,3),(60,3),(141,3)]:
    print("X2",(b,P),"j range, in lemma, fails:",lemmaX2(b,P))
for (b,P,d) in [(57,3,6),(60,3,6),(60,5,6),(93,3,9)]:
    print("tree",(b,P,d),"T_d, ratio:",tree(b,P,d))
