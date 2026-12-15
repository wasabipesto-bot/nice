# Referee A, PR 42: every threshold-dependent inequality of seven-bridge/PROOF.md, recomputed with exact
# integer floors (E, T, H, S, R) and Fractions; sqrt bounded by isqrt; pi only through 3.14 as in the text,
# except where noted. Own code, stdlib only.
import sys
from fractions import Fraction as F
from math import isqrt, sqrt, sin, pi

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def floors(P):
    m = 7 * P; b = m + 1
    E = -(-m // 10)
    T = (E - 5) // 2
    H = 16 * P // 1000; S = 349 * P // 1000; R = 124 * P // 1000
    return m, b, E, T, H, S, R

def sqrt_up(n):   # rational upper bound for sqrt(n), within 1e-6 relative
    k = 10**6
    r = isqrt(n * k * k)
    return F(r + 1, k)

def sqrt_lo(n):
    k = 10**6
    return F(isqrt(n * k * k), k)

def checks(P):
    m, b, E, T, H, S, R = floors(P)
    out = []
    def c(name, lhs, rhs, strict=True):
        ok = lhs < rhs if strict else lhs <= rhs
        out.append((name, ok, float(lhs), float(rhs)))
    c("T > .3499P", F(3499, 10000) * P, T)
    c("T < .35P", T, F(35, 100) * P)
    c("b/T < 20.01", F(b, T), F(2001, 100))
    c("sqrt(m)/T < .005001", sqrt_up(m) / T, F(5001, 10**6))
    # median cost with v a probability: |U| <= sqrt(m)/T, sum W|V| <= 2b/T
    med = sqrt_up(m) / T * 2 * F(b, T) + F(8, b**3)
    c("P-not-dividing cost (median) < .201", med, F(201, 1000))
    c(".201 + 6.51*.045 < .5", F(201, 1000) + F(651, 100) * F(45, 1000), F(1, 2))
    c("sqrt(.045) > .21", F(21, 100)**2, F(45, 1000))
    c("theta first: 4.31/(2T*.21) < .001", F(431, 100) / (2 * T * F(21, 100)), F(1, 1000))
    c("7^(3/4) < 4.31", F(7**3), F(431, 100)**4)
    tau = F(431, 100) * m / (F(314, 100) * T * F(21, 100))
    c("|tau| bound 4.31m/(3.14T.21) < 132", tau, 132)
    tb = F(P) / (F(314, 100) * T * F(21, 100))
    c("|t| bound P/(3.14T.21) < 5", tb, 5)
    c("odd wall 100*7*13*196 <= P", 100 * 7 * 13 * 196, P, strict=False)
    c("odd wall P/2+553+sqrt(182P) < .7P", F(P, 2) + 553 + sqrt_up(182 * P), F(7, 10) * P)
    c("7m/(3.14T) < 45", F(7 * m) / (F(314, 100) * T), 45)
    c("(1-13*180/m)/12 > .08", F(8, 100), (1 - F(13 * 180, m)) / 12)
    c("q>=6: .201+.68*.379+1e-6 < .5", F(201, 1000) + F(68, 100) * F(379, 1000) + F(1, 10**6), F(1, 2))
    c("tau>=64: .201+.379(45/64)^2*1.5+1e-6 < .5", F(201, 1000) + F(379, 1000) * F(45, 64)**2 * F(3, 2) + F(1, 10**6), F(1, 2))
    c("sep unit: 16*45^3+5^3*64^2 < P", 16 * 45**3 + 5**3 * 64**2, P)
    dt46 = (F(m) / (F(314, 100) * 46 * T))**2
    c("D_T at 46/m: (m/(3.14*46T))^2 < .020", dt46, F(20, 1000))
    c("V(0) > .49", F(49, 100), (1 - dt46) / 2)
    cost = F(3, 2) * F(m, T) * sqrt_up(m) / T + F(8, b**3)
    c("sine-weight cost 1.5(m/T)sqrt(m)/T + 8/b^3 < .151", cost, F(151, 1000))
    c("tail .4(4^-3+1/32) < .019", F(4, 10) * (F(1, 64) + F(1, 32)), F(19, 1000))
    vj = F(19, 1000) + F(3, 2) * F(20, 1000) + (F(7) / (2 * T))**2
    c("|V(jP)| < .050", vj, F(50, 1000))
    c(".151+3.01*.379*.050+1e-6 < .245", F(151, 1000) + F(301, 100) * F(379, 1000) * F(50, 1000) + F(1, 10**6), F(245, 1000))
    c("P/(3.14T) < .911", F(P) / (F(314, 100) * T), F(911, 1000))
    c("7|x, |t|>=3: .201+1.5(.911/3)^2+1e-6 < .5", F(201, 1000) + F(3, 2) * (F(911, 1000) / 3)**2 + F(1, 10**6), F(1, 2))
    c("2(T-1) >= .699P", F(699, 1000) * P, 2 * (T - 1), strict=False)
    c("(.699-24*.016)P > 12 [interval length > q]", 12, 2 * (T - 1) - 24 * H)
    c("7*.301/4+.112+7/P < .639", F(7 * 301, 4000) + F(112, 1000) + F(7, P), F(639, 1000))
    d0 = max(max(F(0), F(7, 2 * q) - F(7 * (T - 1 - q * H), q * P)) + F(7, P) for q in range(2, 13, 2))
    c("exact |d0| bound (max over even q) <= .639", d0, F(639, 1000), strict=False)
    c("7H/P <= .112", F(7 * H, P), F(112, 1000), strict=False)
    c("arc: .249P-8 > 2R", 2 * R, F(249, 1000) * P - 8)
    c("S <= T", S, T, strict=False)
    c("sep M: 144*22^3+7*45^3 < P", 144 * 22**3 + 7 * 45**3, P)
    Mlo = F(R, P) - (F(P) / (F(314, 100) * 23 * S))**2 - F(P * P) / (F(314, 100)**2 * 45**2 * R * S)
    c("M lower bound > .120", F(120, 1000), Mlo)
    c("R/P > .123999", F(123999, 10**6), F(R, P))
    c("S/P > .348999", F(348999, 10**6), F(S, P))
    c("H/P > .015999", F(15999, 10**6), F(H, P))
    sq = sqrt_lo(P)
    c("count, stated: .015999*.348999*.120*sqrtP > 1+8/sqrtP", 1 + 8 / sq, F(15999, 10**6) * F(348999, 10**6) * F(120, 1000) * sq)
    c("count, true floors and true M bound", 1 + 8 / sq, F(H, P) * F(S, P) * Mlo * sq)
    return out

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "at":
        for P in map(int, sys.argv[2:]):
            print(f"== P={P} prime={isprime(P)} 7P={7*P} floors(m,b,E,T,H,S,R)={floors(P)}")
            for name, ok, l, r in checks(P):
                print(f"  {'OK ' if ok else 'FAIL'} {name}: lhs={l:.9g} rhs={r:.9g} rel.margin={(r-l)/abs(r) if r else 0:.3e}")
    elif mode == "least":
        # least P (integer) from which each check holds on [P, hi], by bisection; then spot-check monotonicity
        lo0, hi = int(sys.argv[2]), int(sys.argv[3])
        names = [n for n, *_ in checks(hi)]
        for i, name in enumerate(names):
            if not checks(hi)[i][1]:
                print(f"  {name}: FAILS at hi"); continue
            if checks(lo0)[i][1]:
                print(f"  {name}: holds already at {lo0}"); continue
            lo, h = lo0, hi
            while h - lo > 1:
                mid = (lo + h) // 2
                if checks(mid)[i][1]: h = mid
                else: lo = mid
            # monotonicity spot-check on [h, hi]
            bad = [p for p in range(h, min(h + 200, hi)) if not checks(p)[i][1]]
            print(f"  {name}: first holds at P={h} (fails at {lo}); failures in next 200: {len(bad)}")
    elif mode == "prime":
        p = int(sys.argv[2])
        while not isprime(p): p += 1
        print(p)
