# exact test: centre equation (2) with even M is solvable with step M/2 or M/4 under the stated parity hypotheses,
# and the short-test pair identity F(z+iqD)-F(z-iqD) = 2*eta*i*D*tau/m (mod m) holds at those centres.
import random
from fractions import Fraction as Fr
from math import comb
R=random.Random(52); ok=bad=0
for trial in range(3000):
    j=R.randint(5,9); m=4*3**j
    case=R.choice(["d1even","d27even","second"])
    if case=="d1even": d,D=1,9
    elif case=="d27even": d,D=27,1
    else: d,D=27,2
    M=m//(d*D); eta=R.choice([1,-1]); W=0 if d==1 else R.randint(-50,50)
    while True:
        Z=R.randrange(1,m)
        if Z%2 and Z%3: break
    X=d*Z
    if case=="second": q=2
    else: q=2*R.choice([1,5,7,11,13])
    H,t=divmod(q*Z,m)
    if t>m//2: t-=m; H+=1
    if case!="second" and (t%4!=2 or H%2==0): continue
    if case=="second" and t%2: continue
    sols=[z for z in range(M) if (t*(2*z-1)+2*(eta*H+q*W))%M==0]
    P = M//4 if case!="second" else M//2
    if not sols or any((s-sols[0])%P for s in sols) or len(sols)!=M//P:
        bad+=1
        if bad<6: print("SOL",case,j,q,t,H,W,len(sols),M//P)
        continue
    z=sols[0]+R.randint(0,3)*M
    F=lambda k: X*comb(k,2) if k>=0 else None
    def Ff(k): return Fr(X*k*(k-1),2)+d*W*k+Fr(eta*X*k,m)
    for i in (1,2):
        diff=Ff(z+i*q*D)-Ff(z-i*q*D)-Fr(2*eta*i*D*d*t,m)
        if diff.denominator!=1 or diff.numerator%m:
            bad+=1
            if bad<6: print("ID",case,j,q,t,H,i)
            break
    else: ok+=1
print("ok",ok,"bad",bad)
