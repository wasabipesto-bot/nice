# Section 3 statements on exact rational quadratics f(z)=(a z^2 + c1 z + c0)/K, selected = ALL z in [0,N) with ||f||<eps.
# eps = E/L. Checks: nonflat <= 2^(2/3) N alpha^(1/3) + 8 N eps (any N);
# if N eps<=1 and eps R<=1/24: flat <= 2R+10N eps; slopes <= 1+4.8 N eps and <=6; one line per slope;
# flat middles within R of that line's first/last selected point; (4) on random unions.
# Mutants (reported): flat <= R + 10N eps ; slopes <= 1 ; nonflat with 8N eps dropped and 2^(2/3)->1.
import sys, random, math
from fractions import Fraction as Fr
random.seed(int(sys.argv[1])); T=int(sys.argv[2])
def run(a,c1,c0,K,E,L,N):
    pts=[]
    for z in range(N):
        P=a*z*z+c1*z+c0; r=P%K; d=min(r,K-r)
        if d*L< E*K:
            k=(P+K//2)//K if r<=K-r else (P+K-1)//K  # nearest integer
            if r<=K-r: k=(P-r)//K
            else: k=(P+(K-r))//K
            pts.append((z,k))
    return pts
st=dict(cases=0,nf_fail=0,fl_fail=0,sl_fail=0,line_fail=0,mid_fail=0,u4_fail=0,m_fl=0,m_sl=0,m_nf=0,maxfl=0.0,maxnf=0.0,maxsl=0,flatcases=0)
for it in range(T):
    K=random.choice([random.randint(50,5000), random.randint(2,60)**2, 2**random.randint(4,14)])
    a=random.randint(1,K-1); c1=random.randint(0,K-1); c0=random.randint(0,K-1)
    fam=random.random()
    if fam<0.4: c1=0; c0=0
    if random.random()<0.3: a=1
    alpha=Fr(a,K)
    # pick eps with eps R <= 1/24: eps^3 *2/alpha <= 1/576
    emax=(float(alpha)/1152)**(1/3)
    L=10**6; E=max(1,int(emax*L*random.uniform(0.3,1.0)))
    eps=Fr(E,L)
    if eps*eps*eps*2/alpha>Fr(1,576): continue
    if eps>=Fr(1,2): continue
    short = random.random()<0.7
    N= int(L//E) if short else random.randint(1,int(4*L//E)+1)
    N=min(N,60000)
    if N<3: continue
    if fam>=0.4 and fam<0.7:  # vertex family: f=(z-z0)^2/K, N about 3R, z0 central
        K=random.randint(10**4,10**9); a=1; alpha=Fr(1,K)
        emax=(float(alpha)/1152)**(1/3); E=max(1,int(emax*L*0.999)); eps=Fr(E,L)
        if eps*eps*eps*2/alpha>Fr(1,576): continue
        Rv=math.sqrt(2*float(eps)/float(alpha)); N=int(3*Rv)+3; z0=N//2+random.randint(-1,1)
        c1=(-2*z0)%K; c0=(z0*z0)%K
    pts=run(a,c1,c0,K,E,L,N); st['cases']+=1
    R=math.sqrt(2*float(eps)/float(alpha))
    nf=0; flat=[]
    for i in range(len(pts)-2):
        (z1,k1),(z2,k2),(z3,k3)=pts[i],pts[i+1],pts[i+2]
        if (z2-z1)*(k3-k1)==(z3-z1)*(k2-k1): flat.append(i)
        else: nf+=1
    bnf=2**(2/3)*N*float(alpha)**(1/3)+8*N*float(eps)
    if nf>bnf+1e-9: st['nf_fail']+=1; print("NF FAIL",a,c1,c0,K,E,L,N,nf,bnf)
    if nf>N*float(alpha)**(1/3)+1e-9: st['m_nf']+=1
    if nf>0: st['maxnf']=max(st['maxnf'],nf/bnf)
    if N*eps<=1:
        st['flatcases']+= (len(flat)>0)
        bfl=2*R+10*N*float(eps)
        if len(flat)>bfl+1e-9: st['fl_fail']+=1; print("FL FAIL",a,c1,c0,K,E,L,N,len(flat),bfl)
        if len(flat)>R+10*N*float(eps)+1e-9: st['m_fl']+=1
        if flat: st['maxfl']=max(st['maxfl'],len(flat)/bfl)
        lines={}
        for i in flat:
            (z1,k1),(z3,k3)=pts[i],pts[i+2]
            g=math.gcd(k3-k1,z3-z1); sl=((k3-k1)//g,(z3-z1)//g)
            icpt=Fr(k1,1)-Fr(sl[0],sl[1])*z1
            lines.setdefault(sl,set()).add(icpt)
        nsl=len(lines); st['maxsl']=max(st['maxsl'],nsl)
        if nsl>min(6,1+4.8*N*float(eps))+1e-9: st['sl_fail']+=1; print("SL FAIL",nsl)
        if nsl>1: st['m_sl']+=1
        if any(len(v)>1 for v in lines.values()): st['line_fail']+=1; print("LINE FAIL",a,K,N)
        # middles within R of line ends
        for sl,ic in lines.items():
            icpt=next(iter(ic))
            onl=[z for (z,k) in pts if Fr(k,1)-Fr(sl[0],sl[1])*z==icpt]
            lo,hi=onl[0],onl[-1]
            for i in flat:
                (z1,k1),(z3,k3)=pts[i],pts[i+2]; g=math.gcd(k3-k1,z3-z1)
                if ((k3-k1)//g,(z3-z1)//g)!=sl: continue
                zm=pts[i+1][0]
                if not (zm-lo<R or hi-zm<R): st['mid_fail']+=1; print("MID FAIL")
        # (4) on random unions
        for _ in range(5):
            p=random.randint(1,6); ivs=[]
            for _ in range(p):
                s0=random.randint(0,N-1); ln=random.randint(0,max(1,N//p)); ivs.append((s0,min(N,s0+ln)))
            V=sum(h-l for l,h in ivs)
            inside=sum(1 for (z,k) in pts if any(l<=z<=h for l,h in ivs))
            b4=2*p+2**(2/3)*V*float(alpha)**(1/3)+8*V*float(eps)+2*R+10*N*float(eps)
            if inside>b4+1e-9: st['u4_fail']+=1; print("U4 FAIL",inside,b4)
print(st)
