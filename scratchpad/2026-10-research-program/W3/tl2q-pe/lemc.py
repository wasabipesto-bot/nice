# Check of Lemma C (the involution identity) and of lead 1, by brute force.  Plain Python, no imports of ours.
import sys, random, itertools
def mu(a,h,b):
    k=a>>(h-1)
    if k%2==0:
        return a+(1<<(h-1)) if a+(1<<(h-1))<b else None
    return a-(1<<(h-1))
def lower(b,S,n,c2,c3):
    """all lower configurations (x_0..x_{n-2}; y_0..y_{n-2}), order of choice y_0,x_0,y_1,x_1,..."""
    out=[]
    def rec(l,xs,ys,X,Y):
        if l==n-1:
            out.append((tuple(xs),tuple(ys),X,Y)); return
        py=((c3-Y)>>l)&1; px=((c2-X)>>l)&1   # forced parities: (c-X)/2^l mod 2, exact division checked below
        assert (c3-Y)%(1<<l)==0 and (c2-X)%(1<<l)==0
        used=set(xs)|set(ys)
        for y in S:
            if y%2!=py or y in used: continue
            for x in S:
                if x%2!=px or x in used or x==y: continue
                rec(l+1,xs+[x],ys+[y],X+x*b**l,Y+y*b**l)
    rec(0,[],[],0,0)
    return out
def check(b,U,n,c2,c3):
    q=b//2; S=[a for a in range(b) if a not in U]; Sset=set(S)
    low=lower(b,S,n,c2,c3)
    Fp=b-len(U)-2*(n-1)
    tot_e2D=fix_e2D=0; tot_e23=fix_e23=0; nfix=0; G=0
    for xs,ys,X,Y in low:
        r2=((c2-X)>>(n-1))&1; r3=((c3-Y)>>(n-1))&1
        e2=1-2*r2; e3=1-2*r3
        rem=set(U)|set(xs)|set(ys)
        f=[sum(1 for a in range(b) if a%2==p and a not in rem) for p in (0,1)]
        D=f[0]-f[1]
        G+=f[r2]*(f[r3]-(1 if r2==r3 else 0))
        isfix=True
        for l in range(n-1):
            m=mu(xs[l],n-l,b)
            if m is not None and m in Sset and m not in xs[:l] and m not in ys[:l+1]:
                isfix=False; break
        tot_e2D+=e2*D; tot_e23+=e2*e3*(D*D-Fp)
        if isfix:
            nfix+=1; fix_e2D+=e2*D; fix_e23+=e2*e3*(D*D-Fp)
    # direct count of G_n
    return dict(N=len(low),nfix=nfix,ok1=(tot_e2D==fix_e2D),ok2=(tot_e23==fix_e23),G=G,Fp=Fp,tot_e2D=tot_e2D)
def Gdirect(b,U,n,c2,c3):
    S=[a for a in range(b) if a not in U]; cnt=0
    for t in itertools.permutations(S,2*n):
        X=sum(t[i]*b**i for i in range(n)); Y=sum(t[n+i]*b**i for i in range(n))
        if (X-c2)%(1<<n)==0 and (Y-c3)%(1<<n)==0: cnt+=1
    return cnt
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
bad=0; runs=0
for b,n,js in ((10,2,(1,2)),(14,2,(1,2,3)),(14,3,(1,2)),(22,2,(2,4)),(22,3,(2,4)),(26,3,(3,)),(22,4,(3,))):
    for j in js:
        for trial in range(3):
            if trial==0: U=set(random.sample(range(b),2*j))
            elif trial==1: U=set(random.sample(range(0,b,2),min(2*j,b//2-n-1)))   # adversarial: all even
            else: U=set(a for a in range(b) if a%4==1)                # adversarial: one class mod 4
            if len([a for a in range(b) if a%2==0 and a not in U])<n+1 or len([a for a in range(b) if a%2==1 and a not in U])<n+1: continue
            c2=random.randrange(1<<n); c3=random.randrange(1<<n)
            r=check(b,U,n,c2,c3); runs+=1
            gd=None
            if b<=14 and n==2: gd=Gdirect(b,U,n,c2,c3)
            ok=r['ok1'] and r['ok2'] and (gd is None or gd==r['G'])
            if not ok: bad+=1
            print(b,n,len(U),trial,(c2,c3),'N',r['N'],'fix',r['nfix'],'sum_e2D',r['tot_e2D'],'ok',ok,'Gdirect',gd,'G',r['G'])
print('runs',runs,'bad',bad)
# lead 1: class of the next block from the previous block's integer
bad1=0
for _ in range(2000):
    b=random.choice((22,26,34)); q=b//2; j=random.randrange(3,9); M=random.randrange(1,j); n=random.randrange(1,5)
    N=random.randrange(b**(j+n))
    for p in (2,3):
        Z=(N**p)//b**(j-M); V=Z%b**M; kap=Z%(1<<(M+n)); w=(V-(kap%(1<<M)))>>M
        assert (V-kap)%(1<<M)==0 and 0<=w<q**M
        cl=((N**p)//b**j)%(1<<n)
        pred=(pow(q,-M,1<<n)*((kap>>M)-w))%(1<<n) if n>0 else 0
        if cl!=pred: bad1+=1
print('lead1 violations',bad1,'of 4000')
