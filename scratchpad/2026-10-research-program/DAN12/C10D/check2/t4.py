# residue law (Lemma nu^P) exact, and law of s_P vs the theorem's model as edge width E grows
from fractions import Fraction as Fr
import math, sys
def UN(N,b):
    dist=[1]
    for _ in range(N):
        nd=[0]*(len(dist)+b-1)
        for i,x in enumerate(dist):
            for d in range(b): nd[i+d]+=x
        dist=nd
    t=float(b**N); return [x/t for x in dist]
def nu_check(b,P,I):
    M=len(I); R={}
    for x in range(b-1): R[P(x)%(b-1)]=R.get(P(x)%(b-1),0)+1
    worst=0
    for s in range(b-1):
        cnt=sum(1 for n in I if (P(n)-s)%(b-1)==0)
        lhs=Fr((b-1)*cnt,M); Rs=R.get(s,0)
        if Rs==0: assert cnt==0
        else:
            assert Rs*(1-Fr(b-1,M))<=lhs<=Rs*(1+Fr(b-1,M))
            worst=max(worst,abs(lhs/Rs-1)/Fr(b-1,M))
    return float(worst)
def law(b,P,m,Es):
    vals=[P(n) for n in range(m)]
    w=1
    while b**w<=max(vals): w+=1
    digs=[]
    for v in vals:
        dd=[];x=v
        for _ in range(w): dd.append(x%b); x//=b
        digs.append(dd)
    S=[sum(d) for d in digs]
    smax=w*(b-1)
    act=[0.0]*(smax+1)
    for s in S: act[s]+=1/m
    out=[]
    for E in Es:
        N=w-2*E
        U=UN(N,b)
        # joint counts (residue of P, edge sum)
        joint={}
        naive={}
        for v,dd in zip(vals,digs):
            ed=sum(dd[:E])+sum(dd[w-E:])
            k=(v%(b-1),ed); joint[k]=joint.get(k,0)+1
            naive[ed]=naive.get(ed,0)+1
        mod=[0.0]*(smax+1); nv=[0.0]*(smax+1)
        for (r,ed),c in joint.items():
            for x,u in enumerate(U):
                s=ed+x
                if s%(b-1)==r: mod[s]+=(b-1)*c/m*u
        for ed,c in naive.items():
            for x,u in enumerate(U): nv[ed+x]+=c/m*u
        tv=0.5*sum(abs(a-c) for a,c in zip(act,mod))
        tvn=0.5*sum(abs(a-c) for a,c in zip(act,nv))
        out.append((E,round(tv,4),round(tvn,4)))
    # full uniform (E=0) with residue factor
    return w,out
cases=[(5,lambda n:n*n+n+1,'n^2+n+1'),(7,lambda n:2*n**3-n+3,'2n^3-n+3'),(8,lambda n:n**4+3,'n^4+3'),
       (9,lambda n:3*n*n+2,'3n^2+2'),(5,lambda n:5*n**3,'b n^3'),(5,lambda n:4*n*n+1,'(b-1)n^2+1'),
       (7,lambda n:n**5+n,'n^5+n'),(9,lambda n:n**2+1000*n+5,'n^2+1000n+5'),(8,lambda n:3*n**3-50*n*n+900,'3n^3-50n^2+900 nonmono')]
for b,P,lab in cases:
    for I in [range(0,1000),range(1,1001),range(37,37+b*b+3),range(5,5+10*(b-1))]:
        nu_check(b,P,list(I))
print('Lemma nu^P bracket: all cases OK')
m=int(sys.argv[1]) if len(sys.argv)>1 else 200000
for b,P,lab in cases:
    if min(P(n) for n in range(m))<0: print(lab,'negative'); continue
    w,out=law(b,P,m,[0,1,2,3,4,5])
    print(lab,'b',b,'m',m,'w',w,'(E, TV theorem model, TV naive)',out)
