# Referee A, PR 22: own exact tests (stdlib only). Not derived from contributed scripts.
import random, math
from fractions import Fraction as Fr
from math import comb, gcd
random.seed(22)
out=[]
def say(*a): print(*a, flush=True)

# 1. digit model (2) on trimmed gaps of the change-sum clusters
def digits(x,b):
    d=[]
    while x: d.append(x%b); x//=b
    return d  # low first
def test_model(b, word, k_sel):
    # word: high-first digits a_1..a_L ; k_sel: list of (s,t) selected intervals (positions s+1..t, 1-based high)
    m=b-1; L=len(word); a=[0]+word+[0]
    n=0
    for d in word: n=n*b+d
    c={j:a[j+1]-a[j] for j in range(L+1)}
    zero=set()
    for (s,t) in k_sel:
        for j in range(s+1,t): zero.add(j)
    pot=[j for j in range(L+1) if j not in zero]
    assert all(c[j]==0 for j in zero)
    stats=[0,0,0]
    for p in (2,3):
        # Z_e of (mn)^p in exponent coords e = sum (L-j)
        Z={}
        def rec(depth,e,coef):
            if depth==p:
                Z[e]=Z.get(e,0)+coef; return
            for j in pot:
                if c[j]!=0 or True:
                    rec(depth+1,e+L-j,coef*c[j])
        rec(0,0,1)
        assert sum(v*b**e for e,v in Z.items())==(m*n)**p
        pexp=sorted(Z)  # all potential exponents
        # potential sums as a set; clusters = maximal runs of consecutive potential exponents? use sum intervals:
        # build intervals of potential indices
        ivs=[]; cur=[pot[0],pot[0]]
        for j in pot[1:]:
            if j==cur[1]+1: cur[1]=j
            else: ivs.append(tuple(cur)); cur=[j,j]
        ivs.append(tuple(cur))
        from itertools import combinations_with_replacement as cwr
        sums=[]
        for comb_ in cwr(ivs,p):
            lo=sum(L-iv[1] for iv in comb_); hi=sum(L-iv[0] for iv in comb_)
            sums.append((lo,hi))
        assert len(sums)<=comb(len(ivs)+p-1,p)
        sums.sort(); merged=[]
        for lo,hi in sums:
            if merged and lo<=merged[-1][1]: merged[-1][1]=max(merged[-1][1],hi)
            else: merged.append([lo,hi])
        assert set(pexp)<=set(e for lo,hi in merged for e in range(lo,hi+1))
        assert merged[0][0]==0 and merged[-1][1]==p*L
        dig=digits(n**p,b); dig+= [0]*(p*L-len(dig))
        assert len(dig)==p*L
        for (lo1,hi1),(lo2,hi2) in zip(merged,merged[1:]):
            A0=hi1; C0=lo2
            for i in range(A0+2*p+1, C0):
                X=sum(v for e,v in Z.items() if e>i); W=sum(e*v for e,v in Z.items() if e>i)
                if p==2: F=Fr(X,m)+W-(i+1)*X
                else:
                    P0=sum(v*comb(e-i-1,2) for e,v in Z.items() if e>i)
                    F=P0+Fr(W-(i+1)*X,m)+Fr(X,m*m)
                ph=(F/m)%1
                model=math.floor(b*ph)
                if ph==0:
                    stats[1]+=1; assert dig[i] in (0,m), (b,word,p,i)
                else:
                    stats[0]+=1; assert dig[i]==model,(b,word,p,i,dig[i],model)
    return stats
tot=[0,0,0]; nw=0
for b in [7,11,13,16,23,31,40,61]:
    m=b-1; L=-(-b//5)
    for trial in range(40):
        k=random.randint(1,3)
        # random k runs with u perturbed positions
        cuts=sorted(random.sample(range(1,L),min(k-1,L-1))) if L>1 else []
        bounds=[0]+cuts+[L]
        vals=[random.choice([random.randrange(b),0,m]) for _ in range(len(bounds)-1)]
        word=[]
        for (x,y),v in zip(zip(bounds,bounds[1:]),vals): word+=[v]*(y-x)
        u=random.randint(0,max(0,L//6))
        pos=random.sample(range(L),u)
        for q in pos: word[q]=random.randrange(b)
        if word[0]==0: word[0]=random.randrange(1,b)
        # selected intervals: maximal runs among non-perturbed blocks: take the k longest maximal runs
        runs=[]; s=0
        for i in range(1,L+1):
            if i==L or word[i]!=word[s]: runs.append((s,i)); s=i
        runs.sort(key=lambda r:r[0]-r[1]); sel=sorted(runs[:k])
        st=test_model(b,word,[(x,y) for x,y in sel])
        tot=[x+y for x,y in zip(tot,st)]; nw+=1
say("T1 digit model: words",nw,"nonzero-phase digits matched",tot[0],"zero-phase digits in {0,m}",tot[1])

# 2. gcd(x^3,m) <= gcd(x^2,m)^2, and gcd identity d_nu = q/gcd(nu,q)
bad=0
for m in range(2,1500):
    for x in range(0,m+1):
        if gcd(x**3,m)>gcd(x**2,m)**2: bad+=1
say("T2 gcd(x^3,m)<=gcd(x^2,m)^2 for m<1500, 0<=x<=m: violations",bad)
bad=0;cnt=0
for m in range(2,300):
    for X in range(1,m):
        g=gcd(X,m); q=m//g
        for nu in range(-40,41):
            d=m//gcd(nu*X,m)
            cnt+=1
            if d!=q//gcd(nu,q): bad+=1
say("T3 m/gcd(nu X,m)=q/gcd(nu,q):",cnt,"cases, violations",bad)
# |2pX|_m >= g when q does not divide 2p ; nonzero iff q !| 2p
bad=0
for m in range(2,300):
    for X in range(1,m):
        g=gcd(X,m); q=m//g
        for p in range(-30,31):
            r=(2*p*X)%m; dist=min(r,m-r)
            if (q % 1==0) and ((2*p)%q!=0):
                if dist<g: bad+=1
            else:
                if dist!=0: bad+=1
say("T4 |2pX|_m>=g iff q!|2p: violations",bad)

# 5. linear block label map injective on one period, labels in [0,m]
bad=0
for m in range(2,120):
    for beta in [Fr(0),Fr(1,3),Fr(m-1,m),Fr(999,1000)]:
        lab=[Y+math.floor(beta+Fr(Y,m)+beta/m) for Y in range(m)]
        if any(lab[i]>=lab[i+1] for i in range(m-1)) or lab[0]<0 or lab[-1]>m: bad+=1
say("T5 linear-block lift strictly increasing in [0,m]: violations",bad)

# 6. binomial difference on classes mod 2r
bad=0
for r in range(1,30):
    for x in range(-50,80):
        dd=comb(x-2*r,2) if x-2*r>=0 else (x-2*r)*(x-2*r-1)//2
        cx=x*(x-1)//2
        if dd-cx!=r*(2*r+1-2*x): bad+=1
say("T6 C(x-2r,2)-C(x,2)=r(2r+1-2x): violations",bad)

# 7. orderOrAligned: q|d(h+j), d=q/gcd(h+jb,q), lift R h=-P+l b ; small exact search
bad=0;al=0;cnt=0
for b in range(5,60):
    m=b-1
    for q in [d for d in range(2,m+1) if m%d==0]:
        for h in range(-(b//2),b//2+1):
            if h%b==0: continue
            for R in range(1,5):
                P=-(R*h)%b
                if P>b//2: P-=b
                l=(R*h+P)//b; assert R*h==-P+l*b
                for j in range(-4,5):
                    nu=h+j*b; d=q//gcd(nu,q)
                    assert (d*(h+j))%q==0
                    assert (d*(-P+l+R*j))%q==0
                    cnt+=1
                    if abs(d*(-P+l+R*j))<q:
                        al+=1
                        if R*nu!=P*m: bad+=1
say("T7 small-multiple => aligned R nu = P m:",cnt,"cases,",al,"aligned, violations",bad)

# 8. Fejer kernel facts
bad=0
for n in [2,3,5,8,13,40]:
    for i in range(1,2001):
        t=Fr(i,2000)/(2*n)
        tt=float(t)
        K=(math.sin(math.pi*n*tt)**2)/(n*math.sin(math.pi*tt)**2)
        if K<4*n/math.pi**2-1e-12: bad+=1
    # tail mass beyond 1/(2R0) for K_{J0}, R0=n, J0=n^3 : numeric
    J0=n**3; R0=n; N=200000
    s=0.0
    for i in range(N):
        tt=(i+0.5)/N - 0.5
        if abs(tt)>1/(2*R0):
            s+=(math.sin(math.pi*J0*tt)**2)/(J0*math.sin(math.pi*tt)**2)/N
    if s>R0/J0: bad+=1
say("T8 Fejer lower bound on ||t||<=1/(2n) and tail<=R0/J0: violations",bad)

# 9. prefix recurrence bound: worst case f_{i+1}=5 f_i + a
bad=0
for k in range(1,12):
    for u in [0,1,7]:
        for a in [1,8,100]:
            f=u
            for _ in range(k): f=5*f+a
            if Fr(f)+Fr(a,4) > 5**k*(Fr(u)+Fr(a,4)): bad+=1
say("T9 prefix recurrence: violations",bad)
