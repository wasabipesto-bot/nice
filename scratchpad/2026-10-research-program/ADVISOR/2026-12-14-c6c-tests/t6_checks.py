# (a) the collision integrals of turn 1 (corrected in turn 2: 31/1200 total, 8/1125 uncovered);
# (b) Lemma 4 (Frobenius support) s3 >= 3 f3 on random sparse A with A(1)=0.
from fractions import Fraction as Fr
import random
def F(z):
    z=Fr(z)
    if z<=Fr(2,5): return Fr(0)
    if z<=Fr(1,2): return (z-Fr(2,5))/2
    if z<=Fr(4,5): return Fr(3,2)*z-Fr(7,10)
    if z<=Fr(9,10): return z-Fr(3,10)
    return Fr(3,5)
def integ(a,b,N=1):
    # F is piecewise linear; integrate F(0.6-F) exactly by Simpson on pieces (exact for quadratics)
    bk=[Fr(0),Fr(2,5),Fr(1,2),Fr(4,5),Fr(9,10),Fr(1)]
    pts=sorted(set([Fr(a),Fr(b)]+[x for x in bk if a<x<b]))
    g=lambda z: F(z)*(Fr(3,5)-F(z))
    return sum((y-x)/6*(g(x)+4*g((x+y)/2)+g(y)) for x,y in zip(pts,pts[1:]))
tot=integ(0,1); out=integ(Fr(8,15),Fr(3,5))+integ(Fr(4,5),Fr(9,10))
print("total",tot,float(tot),"uncovered",out,"D/b limit",Fr(19,25)-out,float(Fr(19,25)-out),"cube",float(Fr(3,5)-tot))
random.seed(2); bad=0
for _ in range(3000):
    s=random.randint(2,8); deg=random.randint(10,60)
    e=random.sample(range(deg+1),s); a=[random.randint(-9,9) or 1 for _ in range(s)]
    a[-1]-=sum(a)
    if a[-1]==0: continue
    A=[0]*(deg+1)
    for ei,ai in zip(e,a): A[ei]+=ai
    def mul(P,Q):
        R=[0]*(len(P)+len(Q)-1)
        for i,x in enumerate(P):
            if x:
                for j,y in enumerate(Q): R[i+j]+=x*y
        return R
    def div1mx(P):  # P/(1-X) partial sums, drop final zero tail
        out=[];s_=0
        for x in P: s_+=x; out.append(s_)
        assert out[-1]==0; return out
    G=div1mx(A); C=div1mx(mul(mul(A,A),A))
    f3=sum(1 for x in G if x%3); s3=sum(1 for x in C if x)
    if s3<3*f3: bad+=1
print("Frobenius lemma violations",bad)
