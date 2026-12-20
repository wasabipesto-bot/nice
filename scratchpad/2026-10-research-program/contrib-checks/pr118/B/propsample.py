# PR118 referee B, item (7): sampled proportion per class (mod b-1) of the length interval, b = 2^k.
import random, sys, math
def lenb(x,k): return (x.bit_length()+k-1)//k
def f(n,k): return lenb(n*n,k)+lenb(n*n*n,k)
def first(k,target):
    hi=1
    while f(hi,k)<target: hi*=2
    lo=hi//2 if hi>1 else 1
    while lo<hi:
        m=(lo+hi)//2
        if f(m,k)>=target: hi=m
        else: lo=m+1
    return lo
random.seed(118)
for k,per,ncls in [(6,40000,None),(7,20000,None),(9,6000,60),(10,4000,60),(11,3000,60)]:
    b=1<<k; c=b-1; lo=first(k,b); hi=first(k,b+1)
    mask=0
    for i in range(b+2): mask |= 1<<(i*k+k-1)
    classes=list(range(c)) if ncls is None else sorted(random.sample(range(c),ncls))
    sieve=[r for r in range(c) if (r*r*(r+1))%c==0]
    if ncls is not None: classes=sorted(set(classes)|set(sieve[:20]))
    res=[]
    for r in classes:
        n0 = lo + ((r-lo)%c); M=(hi-1-n0)//c+1
        h=0
        for _ in range(per):
            n=n0+c*random.randrange(M); s=n*n; t=s*n; ws=lenb(s,k); wt=lenb(t,k)
            high=(s & mask & ((1<<(ws*k))-1)).bit_count()+(t & mask & ((1<<(wt*k))-1)).bit_count()
            if ws+wt-high==b//2: h+=1
        p=h/per*math.sqrt(b); se=math.sqrt(h)/per*math.sqrt(b); res.append((p,se,r, r in sieve))
    allp=[x[0] for x in res]; sp=[x[0] for x in res if x[3]]
    print("b=%d (k=%d) interval size ~2^%.1f, %d classes sampled x %d: sqrt(b)P mean %.3f min %.3f (se~%.3f) max %.3f; sieve classes %d: mean %.3f min %.3f"%(
        b,k,math.log2(hi-lo),len(res),per,sum(allp)/len(allp),min(allp),min(res)[1],max(allp),len(sp),sum(sp)/max(1,len(sp)),min(sp) if sp else float('nan')),flush=True)
