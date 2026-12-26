# Real (W*) windows at e=1 from the definition: W(x,y)=floor((xB+y)^3/(bB^2)) mod B, X in [B,bB), Y in [0,B).
# Closed classes for column sets; on every class with >=3 prefixes test:
#  (6)   ||3*Delta*(y-y0)/(bB)|| < 2P/B for every triple and column (mutant: < P/B)
#  (2x)  Sec.2 extra step: pair y<y', A/Q=3(y'-y)/(bB), D=den(A*sigma/B): if 2QD<B then f const mod 1 on X and Q|Delta
#        for all triples (mutant: drop 2QD<B)
#  (cov) covering lemma (2) on X with Q (when Q|Delta on all triples): m <= 2V/sqrt Q + 2^omega(Q)
#  (gcd) G, q, M from the definition; one class mod M (trivial); report pairwise vs joint gcd for the (30,2) example
#  (5ap) Sec.5 pigeonhole: for every triple, some 1<=k<=b, 0<=j<=b with |ka-jc|<c/b
import sys, math, random, itertools
from math import gcd
from fractions import Fraction as Fr
b=int(sys.argv[1]); s=int(sys.argv[2]); mode=sys.argv[3]
B=b**s; bB=b*B; den=b*B*B
X=range(B,b*B)
def col(y): return [((x*B+y)**3//den)%B for x in X]
def omega(n):
    w=0;p=2
    while p*p<=n:
        if n%p==0:
            w+=1
            while n%p==0:n//=p
        p+=1
    return w+(n>1)
def classes(cols):
    d={}
    for i,key in enumerate(zip(*cols)):
        d.setdefault(key,[]).append(B+i)
    return [v for v in d.values() if len(v)>=2]
st=dict(classes=0,triples=0,f6=0,m6=0,pairs2x=0,f2x=0,m2x=0,fQ=0,cov=0,fcov=0,f5=0,qdiv=0,qdiv_tot=0)
def Delta(a,c): return a*c*(a+c)//gcd(a,c)
def test(Ys,Xc):
    Ys=sorted(Ys); y0=Ys[0]; st['classes']+=1
    trip=list(itertools.combinations(Xc,3))
    if len(trip)>3000: trip=random.sample(trip,3000)
    for (x1,x2,x3) in trip:
        a=x2-x1;c=x3-x2;g=gcd(a,c);P=(a+c)//g;D=Delta(a,c); st['triples']+=1
        for y in Ys:
            r=(3*D*(y-y0))%bB; dd=min(r,bB-r)
            if not dd*B<2*P*bB: st['f6']+=1; print("F6",b,s,Ys,x1,x2,x3,y)
            if not dd*B<P*bB: st['m6']+=1
        aa,cc=min(a,c),max(a,c); ok=False
        for k in range(1,b+1):
            j=(k*aa)//cc
            for jj in (j,j+1):
                if 0<=jj<=b and abs(k*aa-jj*cc)*b<cc: ok=True;break
            if ok:break
        if not ok: st['f5']+=1; print("F5",aa,cc)
        if all((3*D*(y-y0))%bB==0 for y in Ys): st['qdiv']+=1
        st['qdiv_tot']+=1
    for y,yp in itertools.combinations(Ys,2):
        A,Q=Fr(3*(yp-y),bB).numerator,Fr(3*(yp-y),bB).denominator
        sig=y+yp; Dd=Fr(A*sig,B).denominator
        # f(x)*Q*B = A*B*x^2 + A*sig*x  (mod Q*B)
        vals={(A*B*x*x+A*sig*x)%(Q*B) for x in Xc}
        const=len(vals)==1; st['pairs2x']+=1
        if 2*Q*Dd<B and not const: st['f2x']+=1; print("F2X",Ys,y,yp)
        if not const: st['m2x']+=1
        if const:
            if any(Delta(x2-x1,x3-x2)%Q for (x1,x2,x3) in itertools.combinations(Xc[:60],3)): st['fQ']+=1; print("FQ")
            V=Xc[-1]-Xc[0]; st['cov']+=1
            if len(Xc)>2*V/math.sqrt(Q)+2**omega(Q)+1e-9: st['fcov']+=1; print("FCOV",Ys,len(Xc),V,Q)
if mode=="example":
    Ys=[4,548,629]; cols=[col(y) for y in Ys]
    G=gcd(bB,gcd(3*(548-4),3*(629-4))); print("G",G,"q",bB//G,"M",G//gcd(G,3),"pairwise",[gcd(bB,3*(v-u)) for u,v in itertools.combinations(Ys,2)])
    cl=classes(cols); print("classes>=2:",[c for c in cl])
    for c in cl:
        clo=[y for y in range(B) if len({((x*B+y)**3//den)%B for x in c})==1]
        print("closure",c,len(clo),clo[:20])
        Gc=0
        for y in clo: Gc=gcd(Gc,3*(y-clo[0]))
        Gc=gcd(Gc,bB); print(" closure G",Gc,"M",Gc//gcd(Gc,3))
        test(clo,c)
elif mode=="pairs":
    # Y={y0,y1}: y0 in a list, y1 all (or sampled); then closure of every class with >=3 prefixes (capped)
    random.seed(1); nmax=int(sys.argv[4]); y0s=[0]+random.sample(range(1,B),2)
    base={y0:col(y0) for y0 in y0s}; ncl=0
    ys=range(B) if B<=nmax else random.sample(range(B),nmax)
    big=[]
    for y0 in y0s:
        for y1 in ys:
            if y1==y0: continue
            c1=col(y1)
            for c in classes([base[y0],c1]):
                test([y0,y1],c)
                if len(c)>=3: big.append((len(c),y0,y1,tuple(c)))
    big.sort(reverse=True); seen=set()
    for (L,y0,y1,c) in big[:40]:
        if c in seen: continue
        seen.add(c)
        clo=[y for y in range(B) if len({((x*B+y)**3//den)%B for x in c})==1] if B<=2000 else [y0,y1]
        test(clo,list(c)); print("closed rect m",L,"n",len(clo),"mn/(b^(1/3)B)",round(L*len(clo)/(b**(1/3)*B),4))
print(b,s,mode,st)
