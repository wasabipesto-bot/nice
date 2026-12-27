# Cross-reading B of N12.1: the chain "k small (not `high`) => NearGrid with the coprime spectrum" at toy sizes.
# small: exists 1<=q<=H, z with |q*k - z*A| <= H, A = b^(2a+m).  NearGrid: exists theta=j/d, d<=H, gcd(d,b)=1, z with
# |k/b^(a+m) - theta - z| * b^m <= H/b^a.  Prediction (N6.1/N12.1): all small k pass iff floor(log_p H) <= a*v_p(b) for p|b.
from fractions import Fraction as Fr
from math import gcd
import bisect
def run(b, a, m, H):
    A = b**(2*a+m); tol = Fr(H, b**(a+m))
    S = sorted({Fr(j, d) for d in range(1, H+1) if gcd(d, b) == 1 for j in range(d)} | {Fr(1)})
    small = set()
    for q in range(1, H+1):
        for z in range(q+1):
            lo = -((-(z*A - H)) // q); hi = (z*A + H) // q
            for k in range(max(lo, 0), min(hi, A-1)+1): small.add(k)
    fails = 0; ex = None
    for k in small:
        x = Fr(k, b**(a+m)); x -= x.numerator // x.denominator
        i = bisect.bisect_left(S, x)
        best = min(abs(x - S[j]) for j in (i-1, i) if 0 <= j < len(S))
        if best > tol: fails += 1; ex = ex or k
    pred = all(_flog(p, H) <= a*_v(p, b) for p in _primes(b))
    return len(small), fails, ex, pred
def _primes(n):
    ps=[]; d=2
    while d*d<=n:
        if n%d==0: ps.append(d)
        while n%d==0: n//=d
        d+=1
    if n>1: ps.append(n)
    return ps
def _v(p,n):
    k=0
    while n%p==0: n//=p; k+=1
    return k
def _flog(p,H):
    e=0
    while p**(e+1)<=H: e+=1
    return e
for b, a, m, Hs in [(65,1,1,[4,24,25,40,64]), (77,1,1,[6,48,49,70]), (33,1,1,[8,9,30])]:
    for H in Hs:
        n, f, ex, pred = run(b, a, m, H)
        print(f"b={b} a={a} m={m} H={H} small_k={n} NearGrid_failures={f} first_fail_k={ex} predicted_all_pass={pred} {'agree' if (f==0)==pred else 'DISAGREE'}")
