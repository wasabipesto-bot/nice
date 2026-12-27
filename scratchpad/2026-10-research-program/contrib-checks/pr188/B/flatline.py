# Referee B, PR 188, §3: the cited ingredients of "keeping just the last slope" on exact integer cells.
# f(z) = (A z^2 + Bt z + G)/Q, ||f|| < E/Q, cell [0, V), hypotheses V*eps <= 1, eps*R <= 1/24 (R^2 = 2 eps/alpha).
# Checks: (i) each slope of flat consecutive triples lies on ONE line; (ii) its reduced denominator v < R;
# (iii) every flat middle y of that slope has (y - first)(last - y) < R^2 for the first/last selected points of the line;
# (iv) sum over all slopes but the one of largest slope of their flat middles <= (48/5) V eps;
# (v) the refinement: |S| - (points in two intervals of length R) <= 2 + 2^(2/3) V alpha^(1/3) + 18 V eps.
# Mutant: (iv) with the bound (1/2)V eps ("one slope per cell") must fail somewhere.
import random, time
from fractions import Fraction as F
random.seed(1887); t0=time.time(); cells=fails=mfail=multi=0; worst4=F(0)
def check(A,Bt,G,Q,E,V):
    global cells,fails,mfail,multi,worst4
    eps=F(E,Q); alpha=F(A,Q); R2=2*eps/alpha
    if V*eps>1 or eps*eps*R2*576>1: return
    cells+=1; pts=[]
    for z in range(V):
        fq=A*z*z+Bt*z+G; o=(2*fq+Q)//(2*Q)
        if abs(fq-o*Q)<E: pts.append((z,o))
    by={}
    for (x,u),(y,v),(w,t) in zip(pts,pts[1:],pts[2:]):
        if (v-u)*(w-y)==(t-v)*(y-x):
            sl=F(v-u,y-x); by.setdefault(sl,[]).append((x,u,y))
    if len(by)>1: multi+=1
    ok=True; other=0
    for sl,tr in by.items():
        lines={u-sl*x for x,u,_ in tr}
        if len(lines)!=1: ok=False
        if sl.denominator**2>=R2: ok=False
        c=lines.pop(); online=[z for z,o in pts if o==sl*z+c]
        lo,hi=online[0],online[-1]
        for _,_,y in tr:
            if (y-lo)*(hi-y)>=R2: ok=False
        if sl!=max(by): other+=len(tr)
    if other>F(48,5)*V*eps: ok=False
    if other>F(1,2)*V*eps: mfail+=1
    if V*eps>0 and other/(V*eps)>worst4: worst4=other/(V*eps)
    import math
    R=math.sqrt(R2); zs=[z for z,_ in pts]; n=len(zs); cov=[0]*n; j=0
    for i in range(n):
        while j<n and zs[j]-zs[i]<=R: j+=1
        cov[i]=j-i
    suf=[0]*(n+1)
    for i in range(n-1,-1,-1): suf[i]=max(cov[i],suf[i+1])
    best=0; j=0
    for i in range(n):
        while j<n and zs[j]-zs[i]<=R: j+=1
        best=max(best,cov[i]+suf[j])
    if n-best > 2+(4**(1/3))*V*float(alpha)**(1/3)+18*V*float(eps)+1e-9: ok=False
    if not ok: fails+=1
while time.time()-t0<1.5:
    if random.random()<0.7:   # two consecutive reciprocal slopes 1/(q+1) at V/4 and 1/q at 3V/4, both on lattice points
        q=random.randint(2,9); k=random.randint(1,3); V=4*q*(q+1)*k
        alpha=F(1,q*(q+1)*V); z1=V//4; beta=F(1,q+1)-2*alpha*z1
        Q=q*(q+1)*V*(q+1)*q*10**6; A=int(alpha*Q); Bt=int(beta*Q); G=(-(A*z1*z1+Bt*z1))%Q
        G=(G-Q//(2*V)+random.randint(-Q//(20*V),Q//(20*V)))%Q   # f(z1) = -eps/2: both tangent lines carry flat triples
        E=Q//V
    else:
        V=random.randint(30,400); Q=10**12; A=random.randint(1,10**9); E=random.randint(1,Q//V)
        Bt=random.randrange(Q); G=random.randrange(Q)
    check(A,Bt,G,Q,E,V)
print("cells",cells,"multi-slope cells",multi,"failures",fails,"| max other-middles/(V eps) = %.3f (claim <= 9.6)"%float(worst4),"| mutant (1/2)V eps fails",mfail)
