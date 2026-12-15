# Referee A, PR 52: the finite local table of §6, from the mathematics (§§3-4 bound (9)), own code.
from fractions import Fraction as Fr
from math import gcd, sin, pi
m0 = 4*3**19
def f(x):
    x=abs(x); return 0.0 if x>=2 else (2-x+sin(pi*x)/pi)/4
def v3(n):
    n=abs(n); k=0
    while n%3==0: n//=3; k+=1
    return k
def gcdqm(q): # gcd(q, m) for m = 4*3^j, j >= 19 (q <= 430)
    g2 = 1
    while q%(2*g2)==0 and g2<4: g2*=2
    return g2*3**v3(q)
idx=[]
for i in range(1,216):
    r = 4//gcd(i,4); N = i*r//4; C = {1:1.0,2:0.708,4:0.5}[r]
    idx.append((i,r,N,C))
def A(q,t):
    s=0.0
    for (i,r,N,C) in idx:
        num = 2*N + (q if r>1 else 0)   # active iff N/q + [r>1]/2 integral iff q | 2N + q[r>1]  ... check: (2N + q[r>1])/(2q) integral
        if num % (2*q): continue
        w=min(1.0, 2*f(i/108)+2/m0)
        s+= w*C*min(1.0,(7.18*4*q/(i*t))**2)
    return s
pairs=[]; near=[]
for q in range(3,431,3):
    G=3**v3(q)
    for t in range(1,340):
        if gcd(q,t)!=gcdqm(q) or v3(t)!=v3(q): continue
        a=A(q,t)
        if abs(a-0.30)<1e-6: near.append((q,t,a))
        if a>=0.30-1e-9: pairs.append((q,t))
print("retained pairs", len(pairs), "near-threshold", near)
res=set()
for q,t in pairs:
    G=3**v3(q); u=(t//G)*pow(q//G,-1,6561)%6561
    res.add(u); res.add((-u)%6561)
print("residues mod 6561:", len(res))
roots=[x for x in range(2187) if x%3 and pow(x,3,6561) in res]
print("roots mod 2187:", len(roots))
P1=[(a,c) for a in roots for c in roots if (a-c)%3==0 and (a-c)%9!=0]
print("ordered pairs agree mod 3, differ mod 9:", len(P1))
P2=[(a,c) for a,c in P1 if (3*c-2*a)*a*a%6561 in res]
print("after (3C-2A)A^2:", len(P2))
P3=[(a,c) for a,c in P2 if (3*a-2*c)*c*c%6561 in res]
print("after (3A-2C)C^2:", len(P3))
open("pairs.txt","w").write("\n".join(f"{q} {t}" for q,t in pairs)+"\n")
open("residues.txt","w").write(" ".join(map(str,sorted(res)))+"\n")
# sanity: is A(q,t) monotone in t and what is the smallest gap to .30 among all candidates
gaps=sorted((abs(A(q,t)-0.30),q,t) for q in range(3,431,3) for t in range(1,340) if gcd(q,t)==gcdqm(q) and v3(t)==v3(q))[:5]
print("closest to .30:", gaps)
