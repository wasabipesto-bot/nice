# Referee B, PR 42: margins of S7 (PR 32) as functions of P, with S7's own constants.
# Exact: Fraction for rationals; square roots by integer isqrt with directed rounding.
from fractions import Fraction as F
from math import isqrt, ceil
import sys

def T_of(P):
    m = 7*P; E = -(-m//10); return (E-5)//2

def sqrt_up(fr, scale=10**30):
    # upper bound for sqrt(fr) as a Fraction
    n = fr.numerator*scale*scale; d = fr.denominator
    v = isqrt(n//d) + 1
    return F(v, scale)

def sqrt_dn(fr, scale=10**30):
    n = fr.numerator*scale*scale; d = fr.denominator
    v = isqrt(n//d)
    return F(v, scale)

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def C1(P):
    # nonprincipal + edge cost with the median choice: (sqrt(m)/T)(2b/T) + 8/b^3
    m = 7*P; b = m+1; T = T_of(P)
    return sqrt_up(F(m))/T * F(2*b, T) + F(8, b**3)

def C1_sin2(P):
    # S7 section 3 nonprincipal + edge cost with the sin^2 weight: (sqrt m/T)(1.5 m/T) + 8/b^3
    m = 7*P; b = m+1; T = T_of(P)
    return sqrt_up(F(m))/T * F(3*m, 2*T) + F(8, b**3)

def items(P):
    m = 7*P; b = m+1; T = T_of(P)
    H = (16*P)//1000; S = (349*P)//1000; R = (122*P)//1000
    out = {}
    out['T/P'] = F(T, P)
    out['sqrt(m)/T (S7 bar .004)'] = sqrt_up(F(m))/T
    out['C1 median (S7 bar .161)'] = C1(P)
    out['C1 + 13*.026 (<.5)'] = C1(P) + 13*F(26,1000)
    out['C1 + .68*.379 (q>=6, <.5)'] = C1(P) + F(68,100)*F(379,1000)
    out['C1 + .379*(45/64)^2*1.5 (<.5)'] = C1(P) + F(379,1000)*F(45,64)**2*F(3,2)
    out['sep3: 16*45^3+8^3*64^2 - P (<0)'] = 16*45**3 + 8**3*64**2 - P
    out['sep3 with 63: (<0)'] = 16*45**3 + 8**3*63**2 - P
    out['C1sin2 (S7 bar .121)'] = C1_sin2(P)
    out['C1 + 1.5*(.911/2)^2 (|t|>=2, <.5)'] = C1(P) + F(3,2)*F(911,2000)**2
    out['.911 check: P/(3.14T) (<.911)'] = F(P*100, 314*T)
    out['45 check: 7m/(3.14T) (<45)'] = F(7*m*100, 314*T)
    out['t-bound P/(3.14T sqrt(.026)) (<6)'] = F(P*100,314*T)/sqrt_dn(F(26,1000))
    out['sep4: 144*26^3+7*40^3 - P (<0)'] = 144*26**3 + 7*40**3 - P
    d0 = F(7,2)*(F(1,2) - F(T-1,P)) + F(7*H,P) + F(7,P)
    out['|d0| bound (<=.639)'] = d0
    # mass M lower bound as in S7 4
    Mlb = F(R,P) - (F(P, 2*27*S))**2 - F(P*P, 4*R*S*1600)
    out['M lower bound (S7 .114)'] = Mlb
    cnt = F(H,P)*F(S,P)*F(114,1000)*sqrt_dn(F(P)) - 1 - 8/sqrt_dn(F(P))
    out['LemmaR count with M=.114 (>0)'] = cnt
    cnt2 = F(H,P)*F(S,P)*Mlb*sqrt_dn(F(P)) - 1 - 8/sqrt_dn(F(P))
    out['LemmaR count with own M (>0)'] = cnt2
    out['oddwall 9100*245 - P (<=0)'] = 9100*245 - P
    out['oddwall end: 553/P+sqrt(182/P) (<.2)'] = F(553,P) + sqrt_up(F(182,P))
    return out

def least(pred, lo, hi):
    # least P in [lo,hi] with pred true, assuming monotone; returns it
    while lo < hi:
        mid = (lo+hi)//2
        if pred(mid): hi = mid
        else: lo = mid+1
    return lo

if __name__ == '__main__':
    Ps = [int(a) for a in sys.argv[1:]]
    for P in Ps:
        print(f"P = {P} prime={isprime(P)} m={7*P} T={T_of(P)}")
        for k, v in items(P).items():
            print(f"   {k:45s} {float(v):.6f}")
    print("least P (S7 constants), bisection over [1e6, 1e7], then local monotonicity check +-2000:")
    preds = {
      'sqrt(m)/T < .004': lambda P: sqrt_up(F(7*P))/T_of(P) < F(4,1000),
      'C1 < .161': lambda P: C1(P) < F(161,1000),
      'C1 + 13*.026 < .5': lambda P: C1(P) + 13*F(26,1000) < F(1,2),
      'C1 < .189 (|t|>=2, C1 + 1.5*(.911/2)^2 < .5)': lambda P: C1(P) + F(3,2)*F(911,2000)**2 < F(1,2),
      'C1sin2 < .121': lambda P: C1_sin2(P) < F(121,1000),
      'LemmaR count (M=.114)': lambda P: items(P)['LemmaR count with M=.114 (>0)'] > 0,
    }
    for name, pr in preds.items():
        L = least(pr, 10**6, 10**7)
        bad = [Q for Q in range(L, L+2000) if not pr(Q)]
        print(f"   {name:50s} least P = {L}  (failures in [L, L+2000): {len(bad)}; pred(L-1)={pr(L-1)})")
    print("   sep3 (64): P > 3,555,152; sep3 (63): P >", 16*45**3+8**3*63**2, "; sep4: P >", 144*26**3+7*40**3,
          "; odd wall 9100*245 =", 9100*245)
    P0 = 2285715
    while not isprime(P0): P0 += 1
    print("smallest prime >= 2,285,715:", P0, " 7*P0 =", 7*P0, "; 2285741 prime:", isprime(2285741),
          "; smallest prime >= 3,603,600:", next(p for p in range(3603600, 3604000) if isprime(p)))
