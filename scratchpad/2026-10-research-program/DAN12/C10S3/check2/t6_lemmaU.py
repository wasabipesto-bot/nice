# Test 6: Lemma U* against exact distributions (integer counts), N << b and N >> b, odd N included.
import math, sys
def epsU(N): return 0.2001/N + (1+0.7237*math.sqrt(N))*math.exp(-0.4111*N) + 0.7237*math.sqrt(N)*2**(1-N)/(N-1)
def run(b, Ns):
    Ns=sorted(Ns); c=[1]; N=0; worst_ratio=0; rows=[]
    while N<Ns[-1]:
        pref=[0]
        for v in c: pref.append(pref[-1]+v)
        L=len(c); new=[0]*(L+b-1)
        for x in range(L+b-1):
            lo=x-b+1
            if lo<0: lo=0
            hi=x if x<L-1 else L-1
            new[x]=pref[hi+1]-pref[lo]
        c=new; N+=1
        if N in Ns:
            cN=N*(b-1)/2; s2=N*(b*b-1)/12; sc=math.sqrt(2*math.pi*s2)
            tot=b**N
            err=0; arg=None
            for x,v in enumerate(c):
                y=x-cN
                d=abs(sc*(v/tot) - math.exp(-y*y/(2*s2)))
                if d>err: err=d; arg=y
            # also outside the support: U=0, gaussian tail
            y=(len(c))-cN; err=max(err, math.exp(-y*y/(2*s2)))
            e=epsU(N); worst_ratio=max(worst_ratio, err/e)
            rows.append(f"N={N}: N*err={N*err:.4f} N*epsU*={N*e:.4f} ratio={err/e:.3f} at y={arg}")
    print(f"b={b}: max err/epsU* = {worst_ratio:.4f} (>1 falsifies)")
    for r in rows: print("   "+r)
    sys.stdout.flush()
run(256, list(range(4,17))+[24,31,32,47,48,63,64])
run(1024, [4,5,6,7,8,9,12,16,17,24,31,32,33,48,63,64])
run(64, [4,5,63,64,65,127,128,200,257,400])
run(2**15, [4,5,6])
print("epsU*(64)*64 =", 64*epsU(64), " <= 0.21?", 64*epsU(64)<=0.21)
