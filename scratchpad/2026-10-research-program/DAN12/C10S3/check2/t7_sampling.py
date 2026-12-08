# Test 7: sampled law of s3(n) vs (b-1) nu(s) U_w(s) at small parameters; TV should shrink with w; lattice exact.
import random, math, sys
random.seed(7)
def icbrt_ceil(X):  # smallest n with n^3 >= X
    lo,hi=0,1
    while hi**3<X: hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if m**3>=X: hi=m
        else: lo=m+1
    return lo
def Ucounts(b,w):
    c=[1]
    for _ in range(w):
        pref=[0]
        for v in c: pref.append(pref[-1]+v)
        L=len(c); new=[0]*(L+b-1)
        for x in range(L+b-1):
            lo=max(0,x-b+1); hi=min(L-1,x); new[x]=pref[hi+1]-pref[lo]
        c=new
    return c
def run(b,w,S):
    k=b.bit_length()-1; mask=b-1
    N1=icbrt_ceil(b**(w-1)); N2=icbrt_ceil(b**w); M=N2-N1
    m=b-1
    cls=[0]*m
    base=M//m; rem=M%m
    for t in range(m): cls[(N1+t)%m]+= base + (1 if t<rem else 0)
    nu=[0.0]*m
    for x in range(m): nu[pow(x,3,m)]+=cls[x]/M
    c=Ucounts(b,w); tot=b**w
    model={s:(m*nu[s%m]*(c[s]/tot)) for s in range(len(c)) if nu[s%m]>0}
    Zm=sum(model.values())
    plain={s:c[s]/tot for s in range(len(c))}
    hist={}
    off=0
    for _ in range(S):
        n=random.randrange(N1,N2); x=n**3; s=0
        for i in range(w):
            s+=x&mask; x>>=k
        hist[s]=hist.get(s,0)+1
        if nu[s%m]==0: off+=1
    keys=set(hist)|set(model)
    tv=0.5*sum(abs(hist.get(s,0)/S-model.get(s,0.0)) for s in keys)
    tvp=0.5*sum(abs(hist.get(s,0)/S-plain.get(s,0.0)) for s in set(hist)|set(plain))
    # noise floor: a sample of the same size drawn from the model itself
    ks=list(model); ws=[model[s] for s in ks]
    dr=random.choices(ks,weights=ws,k=S); h2={}
    for s in dr: h2[s]=h2.get(s,0)+1
    tv0=0.5*sum(abs(h2.get(s,0)/S-model.get(s,0.0)) for s in set(h2)|set(model))
    mean=sum(s*v for s,v in hist.items())/S - w*(b-1)/2
    ncr=sum(1 for x in nu if x>0)
    print(f"b={b} w={w} M_w={M} samples={S}: model mass {Zm:.6f}; cube residues {ncr}/{m}; samples off-lattice {off} (>0 falsifies Lemma 2.0); "
          f"TV(sample,model)={tv:.4f}  noise floor {tv0:.4f}  sqrt(w)*TV={math.sqrt(w)*tv:.3f}; TV(sample,U_w alone)={tvp:.4f}; mean(s3-c_w)/(b-1)={mean/(b-1):.3f}")
    sys.stdout.flush()
#run(64,30,100000) (done in first run, see above)
#run(64,120,100000)
run(64,480,30000)
run(32,50,100000)
run(32,200,60000)
