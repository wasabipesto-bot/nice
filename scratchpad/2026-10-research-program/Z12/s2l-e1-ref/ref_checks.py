"""Referee checks for S2L-E1 (own programs; arithmetic only, seconds)."""
from decimal import Decimal as D, getcontext
from math import comb, log, exp
getcontext().prec = 60
getcontext().Emin = -10**9
getcontext().Emax = 10**9

def ln(x): return x.ln()

print("== 1. Rate arithmetic of Prop 2.1: rho = 1e-6 eta^2, kappa = 1/8")
print("   t(rho) = (rho/2) ln(2/rho) + rho ;  r = (0.6 kappa eta - rho/2) ln 2 ; report t/r")
two = D(2); L2 = ln(two)
for e10 in [D(1)/20, D('1e-2'), D('1e-3'), D('1e-6'), D('1e-12'), D('1e-30'), D('1e-100'),
            D('1e-1000'), D('1e-22600'), D('1e-100000'), D('1e-1000000')]:
    eta = e10
    rho = D('1e-6') * eta * eta
    t = (rho/2) * ln(2/rho) + rho
    r = (D('0.075') * eta - rho/2) * L2
    bound = (rho/2).sqrt() + rho
    print(f"   eta=1e{int(eta.log10()) if eta < D('0.02') else '-1.3'}: t/r = {t/r:.3E}  t<=sqrt(rho/2)+rho: {t <= bound}  t<r: {t < r}")
print("   alternative rho = 2e-6 eta (largest of Theorem 20'): t/r at small eta")
for k in [10, 1000, 20000, 22500, 22570, 22580, 30000]:
    eta = D(10) ** (-k)
    rho = D('2e-6') * eta
    t = (rho/2) * ln(2/rho) + rho
    r = (D('0.075') * eta - rho/2) * L2
    print(f"   eta=1e-{k}: t/r = {float(t/r):.5f}  t<r: {t < r}")

print("== 2. Lemma 3.1 by enumeration: W(b,s) = sum_{j<=s b} C(b,j) 2^j <= exp((s ln(1/s)+2s) b)")
worst = 0.0; cnt = 0
for b in range(1, 121):
    for s in [0.001, 0.01, 0.05, 0.1, 0.2, 0.3, 0.5, 0.7, 0.9, 1.0]:
        J = int(s*b + 1e-12)
        W = sum(comb(b, j) * 2**j for j in range(J+1))
        lhs = log(W)
        rhs = (s*log(1/s) + 2*s) * b
        worst = max(worst, lhs - rhs); cnt += 1
        assert lhs <= rhs + 1e-9, (b, s, lhs, rhs)
print(f"   {cnt} cases b<=120, 10 densities: all hold; max(ln W - exponent) = {worst:.4f}")

print("== 3. Prop 4.1: count #{x < b^(k+1): b^(k+1) | 2 p1 x + 3 p2 x^2} at p = (l^(k+1), 0)")
for l in [7, 11, 17, 19, 29, 31]:
    b = 2*l
    for k in [1, 2, 3]:
        B = b**(k+1)
        if B > 3_000_000: continue
        p1 = l**(k+1)
        adm = not (B % (b**k * p1) == 0 or (p1 * b**k) % B == 0)
        c = sum(1 for x in range(B) if (2*p1*x) % B == 0)
        print(f"   b={b} k={k}: admissible={adm} count={c} 2l^(k+1)={2*l**(k+1)} max S={2*B//c} 2^(k+1)={2**(k+1)}")
print("   exhaustive over all admissible p mod B at b=6,10,14, k=1: best admissible S = min_p floor(2B/count_p)")
for l in [3, 5, 7]:
    b = 2*l; k = 1; B = b**2; K = b
    best = None
    sq = [x*x % B for x in range(B)]
    for p1 in range(B):
        for p2 in range(B):
            if (p1*K) % B == 0 and (p2*K) % B == 0: continue
            c = sum(1 for x in range(B) if (2*p1*x + 3*p2*sq[x]) % B == 0)
            S = 2*B // c
            best = S if best is None else min(best, S)
    print(f"   b={b}: largest S with ActiveCount(b^2, b, S) = {best}; 2^(k+1) = {2**(k+1)}")
print("   the chosen triple (12,191,960):", 12 >= 12, 80*12 <= 960, 960 + 16*12 <= 192*12, 191 + 1 == 16*12,
      " 4(r+k+1) =", 4*(960+191+1), " 111*20^4608 > 2^192:", 111*20**4608 > 2**192)

print("== 4. Depth arithmetic of the start lemma (q = l): 8(1000(2T+10)^2+1) <= 2^floor(s/30)")
vals = [8*(1000*(2*T+10)**2+1) for T in range(974, 1153)]
print(f"   T=974..1152: max LHS = {max(vals)} (T=1152), min = {min(vals)}; 2^36 = {2**36}; all <= 2^36: {max(vals) <= 2**36}")
print(f"   2^35 = {2**35}: all <= 2^35: {max(vals) <= 2**35}  -> s >= 1080 suffices, s >= 1050 does not")
print(f"   N8 needs b >= 2^8192: floor(8192/30) = {8192//30} >= 36")
print("   exterior sites: 2^120000 <= b gives s >= 120000 >= 8192 and >= 1080")
