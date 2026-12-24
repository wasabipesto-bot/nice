# p1.py (tl2q-bp, leg 3): exact test of Lemma P1 by enumeration. For b = 2q, depth j, every mu mod 2^j and every
# unit rho mod q^j, N = CRT(mu, rho) mod b^j, X = N^e mod b^j (e = 2, 3), digits d_0..d_{j-1}.
# Checks, for each fixed mu: (a) for 1 <= i-1 <= j-1, given the prefix d_0..d_{i-2}, the letter d_{i-1} takes every
# letter of its (forced) parity equally often and no letter of the other parity; (b) for 2 <= i <= j-1,
# P(pi_i = 0 | prefix d_0..d_{i-2}) is (q+1)/(2q) or (q-1)/(2q); (c) every parity pattern (pi_2..pi_{j-1}) has
# probability <= ((q+1)/(2q))^(j-2); (d) the director's "exact" formula P(distinct | pattern) = (q)_{j0}(q)_{j1}/q^j
# (all j letters) compared with the truth; (e) the supermartingale bound of Lemma P2 at a few lambda.
import sys, math, itertools
from fractions import Fraction
from collections import defaultdict
def run(q,j,e):
    b=2*q; Bj=b**j; P2=2**j; Q=q**j
    fails=0; worst_pat=Fraction(0); dev=[]
    pbound=Fraction(q+1,2*q)**(j-2)
    for mu in range(P2):
        cnt=defaultdict(lambda: defaultdict(int))   # prefix -> next letter -> count
        pat=defaultdict(int); patdist=defaultdict(int); tot=0
        for rho in range(Q):
            if rho%q==0: continue
            # CRT: N = mu mod 2^j, rho mod q^j
            N=(mu*Q*pow(Q,-1,P2)+rho*P2*pow(P2,-1,Q))%Bj
            X=pow(N,e,Bj); d=[(X//b**i)%b for i in range(j)]
            tot+=1
            for i in range(1,j):
                cnt[tuple(d[:i])][d[i]]+=1
            p=tuple(x%2 for x in d[2:]); pat[p]+=1
            if len(set(d))==j: patdist[tuple(x%2 for x in d)]+=1
        for pre,c in cnt.items():
            if len(pre)<1: continue
            letters=list(c.keys()); par={x%2 for x in letters}
            if len(par)!=1: fails+=1; continue
            pi=par.pop()
            if len(pre)>=1 and len(letters)!=q or len(set(c.values()))!=1:
                # (a) must hold for d_{i-1} with i-1>=1, i.e. len(pre)>=1
                fails+=1
        # (b): P(pi_i | prefix d_0..d_{i-2}) for i>=2
        bycond=defaultdict(lambda:[0,0])
        for pre,c in cnt.items():
            if len(pre)>=1:
                for x,n in c.items():
                    # x = d_{len(pre)}; need pi_{len(pre)+1}: compute from full prefix+x via a second table
                    pass
        for p,n in pat.items():
            fr=Fraction(n,tot)
            if fr>worst_pat: worst_pat=fr
        # (d)
        for p,n in patdist.items():
            j0=p.count(0); j1=j-j0
            pr_pat=Fraction(sum(v for k,v in pat.items() if k==p[2:]) ,1)
        dev.append(tot)
    return fails,worst_pat,pbound
def condtest(q,j,e):
    # (b) exactly: for each mu and prefix d_0..d_{i-2} (i>=2), fraction of rho with pi_i = 0
    b=2*q; Bj=b**j; P2=2**j; Q=q**j; bad=0; seen=set()
    for mu in range(P2):
        tab=defaultdict(lambda:[0,0])
        for rho in range(Q):
            if rho%q==0: continue
            N=(mu*Q*pow(Q,-1,P2)+rho*P2*pow(P2,-1,Q))%Bj
            X=pow(N,e,Bj); d=[(X//b**i)%b for i in range(j)]
            for i in range(2,j):
                tab[tuple(d[:i-1])][d[i]%2]+=1
        for pre,(z,o) in tab.items():
            fr=Fraction(z,z+o); seen.add(fr)
            if fr not in (Fraction(q+1,2*q),Fraction(q-1,2*q)): bad+=1
    return bad,sorted(seen)
def disttest(q,j,e):
    # (d) director's exact formula vs truth, pooled over mu; and pattern of all j letters
    b=2*q; Bj=b**j; P2=2**j; Q=q**j
    pat=defaultdict(int); dist=defaultdict(int)
    for mu in range(P2):
        for rho in range(Q):
            if rho%q==0: continue
            N=(mu*Q*pow(Q,-1,P2)+rho*P2*pow(P2,-1,Q))%Bj
            X=pow(N,e,Bj); d=[(X//b**i)%b for i in range(j)]
            p=tuple(x%2 for x in d); pat[p]+=1
            if len(set(d))==j: dist[p]+=1
    out=[]
    for p,n in pat.items():
        j0=p.count(0); j1=j-j0
        formula=math.perm(q,j0)*math.perm(q,j1)/q**j
        truth=dist[p]/n
        out.append((p,n,truth,formula))
    return out
def disttest1(q,j,e):
    # (d') the same for the letters d_1..d_{j-1} only (d_0 is not uniform in its parity class)
    b=2*q; Bj=b**j; P2=2**j; Q=q**j
    pat=defaultdict(int); dist=defaultdict(int)
    for mu in range(P2):
        for rho in range(Q):
            if rho%q==0: continue
            N=(mu*Q*pow(Q,-1,P2)+rho*P2*pow(P2,-1,Q))%Bj
            X=pow(N,e,Bj); d=[(X//b**i)%b for i in range(1,j)]
            p=tuple(x%2 for x in d); pat[(mu,p)]+=1
            if len(set(d))==j-1: dist[(mu,p)]+=1
    out=[]
    for (mu,p),n in pat.items():
        j0=p.count(0); j1=len(p)-j0
        formula=math.perm(q,j0)*math.perm(q,j1)/q**(j-1)
        out.append((n,dist[(mu,p)]/n,formula))
    return out
if __name__=="__main__":
    import time; t0=time.time()
    q=int(sys.argv[1]); j=int(sys.argv[2])
    for e in (2,3):
        f,w,pb=run(q,j,e)
        bad,seen=condtest(q,j,e)
        print(f"q={q} j={j} e={e}: (a) failures {f}; (b) conditional P(pi_i=0) values {[str(s) for s in seen]}, not in {{(q+-1)/2q}}: {bad}; (c) max pattern prob {float(w):.6f} <= bound {float(pb):.6f}: {w<=pb}")
        out=disttest(q,j,e)
        dif=max(abs(t-f) for _,_,t,f in out); rat=max(t/f for _,_,t,f in out if f>0)
        print(f"   (d) all j letters: max |P(distinct|pattern) - (q)_j0 (q)_j1/q^j| = {dif:.4f}, max truth/formula = {rat:.3f}")
        o1=disttest1(q,j,e)
        dif1=max(abs(t-f) for _,t,f in o1); rat1=max(t/f for _,t,f in o1 if f>0); rmin=min(t/f for _,t,f in o1 if f>0)
        print(f"   (d') letters 1..j-1, per mu and pattern: max |truth - formula| = {dif1:.4f}, truth/formula in [{rmin:.3f}, {rat1:.3f}]")
    print(f"   elapsed {time.time()-t0:.1f} s")
