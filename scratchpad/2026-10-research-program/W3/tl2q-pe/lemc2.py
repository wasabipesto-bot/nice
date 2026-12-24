# Lemma C with the history-dependent maximum matching (the form stated in the report), brute force.
import sys, random
# the enumeration of lower configurations, copied from lemc.py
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
def partner(a,h,Sl):
    P=sorted(s for s in Sl if (s-a)%(1<<h)==0); M=sorted(s for s in Sl if (s-a-(1<<(h-1)))%(1<<h)==0)
    i=P.index(a); return M[i] if i<len(M) else None
def imb(Sl,h,par):
    return sum(abs(sum(1 for s in Sl if s%(1<<h)==a)-sum(1 for s in Sl if s%(1<<h)==a+(1<<(h-1)))) for a in range(1<<(h-1)) if a%2==par)
random.seed(int(sys.argv[1])); runs=bad=0; worst=0.0
for b,n,js in ((10,2,(1,2)),(14,2,(1,2,3)),(14,3,(1,2)),(22,2,(2,4)),(22,3,(2,4)),(26,3,(3,5)),(22,4,(3,)),(34,3,(3,))):
    q=b//2
    for j in js:
        for trial in range(3):
            if trial==0: U=set(random.sample(range(b),2*j))
            elif trial==1: U=set(random.sample(range(0,b,2),min(2*j,q-n-1)))
            else: U=set(a for a in range(b) if a%4==1)
            S=[a for a in range(b) if a not in U]; f=[sum(1 for a in S if a%2==p) for p in (0,1)]
            if min(f)<2*n: continue
            c2=random.randrange(1<<n); c3=random.randrange(1<<n)
            low=lower(b,S,n,c2,c3); Fp=b-len(U)-2*(n-1)
            t1=x1=t2=x2=0; nfix=0; G=0
            for xs,ys,X,Y in low:
                r2=((c2-X)>>(n-1))&1; r3=((c3-Y)>>(n-1))&1; e2=1-2*r2; e3=1-2*r3
                rem=set(xs)|set(ys); ff=[sum(1 for a in S if a%2==p and a not in rem) for p in (0,1)]; D=ff[0]-ff[1]
                G+=ff[r2]*(ff[r3]-(r2==r3))
                fix=True
                for l in range(n-1):
                    H=set(xs[:l])|set(ys[:l+1]); Sl=[s for s in S if s not in H]
                    if partner(xs[l],n-l,Sl) is not None: fix=False; break
                t1+=e2*D; t2+=e2*e3*(D*D-Fp)
                if fix: nfix+=1; x1+=e2*D; x2+=e2*e3*(D*D-Fp)
            N=len(low); runs+=1
            # the bound of Lemma C on |Fix|/N
            lam=1.0
            for l in range(n-1):
                I=max(imb(S,n-l,0),imb(S,n-l,1)); lam*=max(f)*(I+2*l+1)/((min(f)-2*l)*(min(f)-2*l-1))
            ok=(t1==x1 and t2==x2 and (N==0 or nfix<=lam*N+1e-9))
            bad+= (not ok)
            theta=(G/(N*Fp*(Fp-1)/4)-1) if N else 0.0
            print(b,n,len(U),trial,'N',N,'fix',nfix,'ratio',round(nfix/N,4) if N else None,'bound',round(lam,4),'theta',round(theta,5),'ok',ok)
print('runs',runs,'bad',bad)
