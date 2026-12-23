# Q_j(b) for (n^2, n^3) at small b, by the Lean definitions (Basic.lean): A_b = sieveRoots b 2 3.
import sys
def digits(x,b):
    d=[]
    while x: d.append(x%b); x//=b
    return d
def q_counts(b):
    rb=(b-2)//5+1; Q={}; nA=0
    for n in range(b**rb):
        w=digits(n*n,b)+digits(n**3,b)
        if len(w)!=b: continue
        if (n*n+n**3-b*(b-1)//2)%(b-1): continue
        nA+=1
        c=[w.count(x) for x in range(b)]
        m=b//2
        if any(c[2*i]+c[2*i+1]!=2 for i in range(m)): continue
        ev=sum(1 for i in range(m) if c[2*i]==2); od=sum(1 for i in range(m) if c[2*i+1]==2)
        if ev==od: Q[ev]=Q.get(ev,0)+1
    return nA,Q
for b in map(int,sys.argv[1:]):
    print(b, *q_counts(b))
