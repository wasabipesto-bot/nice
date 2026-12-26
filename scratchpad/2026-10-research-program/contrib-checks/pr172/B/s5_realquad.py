# Section 3 / (4) on REAL column sets: closed (W*) rectangles at small (b,s) from the definition;
# for prefix pairs (x,x') the function z -> P_y(x')-P_y(x), y = y0 + M z, P_y(x)=(x+y/B)^3/b, is within 1/B of an
# integer at every column (checked), quadratic with alpha = 3 d M^2/(b B^2). Where eps R <= 1/24 and N eps <= 1
# (N = B/M, eps = 1/B) test: nonflat <= 2^(2/3) N alpha^(1/3) + 8 N eps, flat <= 2R + 10 N eps, slopes <= 6,
# one line per slope; also combinations k a - j c of a triple (eps = (k+j)/B) where the hypotheses hold.
import sys, math, itertools, random
from math import gcd
from fractions import Fraction as Fr
b=int(sys.argv[1]); s=int(sys.argv[2]); B=b**s; den=b*B*B; bB=b*B
X=range(B,b*B)
def col(y): return [((x*B+y)**3//den)%B for x in X]
random.seed(5)
rects=set()
c0=col(0)
for y1 in range(1,B):
    c1=col(y1); d={}
    for i,k in enumerate(zip(c0,c1)): d.setdefault(k,[]).append(B+i)
    for v in d.values():
        if len(v)>=3: rects.add(tuple(v))
rects=sorted(rects,key=len,reverse=True)[:20]
st=dict(rects=0,funcs=0,near_fail=0,applicable=0,nf_fail=0,fl_fail=0,sl_fail=0,line_fail=0,maxn=0,maxfl=0.0,maxnf=0.0,m_fl=0)
def analyse(coef,Z,eps,M):
    # coef: function z -> Fraction value
    vals=[(z,coef(z)) for z in Z]
    pts=[]
    for z,v in vals:
        k=round(v); 
        if abs(v-k)>=eps: st['near_fail']+=1; return
        pts.append((z,k))
    return pts
for Xc in rects:
    clo=[y for y in range(B) if len({((x*B+y)**3//den)%B for x in Xc})==1]
    y0=clo[0]; G=0
    for y in clo: G=gcd(G,3*(y-y0))
    G=gcd(G,bB); M=G//gcd(G,3); Z=[(y-y0)//M for y in clo]; N=Fr(B,M)
    st['rects']+=1; st['maxn']=max(st['maxn'],len(clo))
    if len(clo)<3: continue
    combos=[]
    for x,xp in itertools.combinations(Xc[:15],2): combos.append(([(1,x,xp)],1))
    for x1,x2,x3 in itertools.islice(itertools.combinations(Xc[:8],3),56):
        a=x2-x1;c=x3-x2
        for k in range(1,4):
            for j in range(0,4):
                if k*a!=j*c: combos.append(([(k,x1,x2),(-j,x2,x3)],k+j))
    for terms,wsum in combos:
        ell=abs(sum(k*(xp-x) for k,x,xp in terms))
        sign=1 if sum(k*(xp-x) for k,x,xp in terms)>0 else -1
        f=lambda z,terms=terms,sign=sign: sign*sum(k*(Fr((xp*B+y0+M*z)**3-(x*B+y0+M*z)**3,b*B**3)) for k,x,xp in terms)
        eps=Fr(wsum,B); alpha=Fr(3*ell*M*M,b*B*B)
        st['funcs']+=1
        pts=analyse(f,Z,eps,M)
        if pts is None: continue
        R=math.sqrt(2*eps/alpha)
        if not (eps*R<=1/24 and N*eps<=1): continue
        st['applicable']+=1
        nf=0;flat=[]
        for i in range(len(pts)-2):
            (z1,k1),(z2,k2),(z3,k3)=pts[i:i+3]
            if (z2-z1)*(k3-k1)==(z3-z1)*(k2-k1): flat.append(i)
            else: nf+=1
        bnf=2**(2/3)*float(N)*float(alpha)**(1/3)+8*float(N*eps); bfl=2*R+10*float(N*eps)
        if nf>bnf+1e-9: st['nf_fail']+=1; print("NF",Xc[:3],clo[:5],terms)
        if len(flat)>bfl+1e-9: st['fl_fail']+=1; print("FL",Xc[:3],clo[:5],terms)
        if len(flat)>R+10*float(N*eps)+1e-9: st['m_fl']+=1
        st['maxfl']=max(st['maxfl'],len(flat)/bfl); st['maxnf']=max(st['maxnf'],nf/bnf if bnf else 0)
        lines={}
        for i in flat:
            (z1,k1),(z3,k3)=pts[i],pts[i+2]; g=gcd(k3-k1,z3-z1); sl=((k3-k1)//g,(z3-z1)//g)
            lines.setdefault(sl,set()).add(Fr(k1)-Fr(sl[0],sl[1])*z1)
        if len(lines)>6: st['sl_fail']+=1
        if any(len(v)>1 for v in lines.values()): st['line_fail']+=1; print("LINE",Xc[:3])
print(b,s,st)
