# Covering lemma (2), exhaustive: max |S|, S subset of integers in [0,V] (interval of length V),
# with Q | Delta(a,c)=ac(a+c)/gcd(a,c) for every triple of S. Claim: |S| <= 2V/sqrt(Q) + 2^omega(Q).
# Mutants: leading constant 1 (V/sqrt Q + 2^w); additive 2^w - 1.
import sys, math
from math import gcd
def omega(n):
    w=0;p=2
    while p*p<=n:
        if n%p==0:
            w+=1
            while n%p==0: n//=p
        p+=1
    return w+(1 if n>1 else 0)
def D(a,c): return a*c*(a+c)//gcd(a,c)
def maxset(V,Q):
    best=[0,None]
    # translation: WLOG 0 in S
    def rec(S,start):
        if len(S)>best[0]: best[0]=len(S); best[1]=list(S)
        for w in range(start,V+1):
            if len(S)+(V-w+1)<=best[0]: return
            ok=True
            for i in range(len(S)):
                for j in range(i+1,len(S)):
                    if D(S[j]-S[i],w-S[j])%Q: ok=False;break
                if not ok: break
            if ok:
                S.append(w); rec(S,w+1); S.pop()
    rec([0],1)
    return best
Vmax=int(sys.argv[1]); Qmax=int(sys.argv[2])
cases=fail=fm1=fm2=0; worst=(0,None)
for V in range(2,Vmax+1):
    for Q in range(1,Qmax+1):
        w=omega(Q)
        bound=2*V/math.sqrt(Q)+2**w
        if bound>=V+1 and Q>1 and V>8: 
            continue  # vacuous: whole interval fits
        k,S=maxset(V,Q); cases+=1
        if k>bound+1e-9: fail+=1; print("FAIL",V,Q,k,S)
        if k>V/math.sqrt(Q)+2**w+1e-9: fm1+=1
        if k>2*V/math.sqrt(Q)+2**w-1+1e-9: fm2+=1
        r=k/bound
        if r>worst[0]: worst=(r,(V,Q,k,S))
print("cases",cases,"fail",fail,"mutant_lead1_fails",fm1,"mutant_add_minus1_fails",fm2,"worst ratio",worst)
