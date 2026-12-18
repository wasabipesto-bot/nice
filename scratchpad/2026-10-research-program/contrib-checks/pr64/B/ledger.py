# Own recomputation of the PR64 sec 1.1 ledger (exact rationals; sqrt/4th roots bounded by integer arithmetic).
from fractions import Fraction as F
from math import isqrt, pi
g, Q, tau, u, d = 4, 2, 16, 4, 8
rho, nu = F(3, 10000), F(6, 10000)
w, p, v = F(209999, 10**6), F(795, 1000), F(4, 100)
def check(m):
    alpha = F(1, 16); a1 = alpha - 2*rho - F(9, m); iota = alpha - F(5, m)
    gt = g*((1 - a1*u)/(2*Q) + F(u, 2*m) + nu)
    assert gt == 1 - 4*a1 + F(8, m) + 4*nu
    ok = {}
    ok['U fits address arc'] = w + v <= g*iota
    ok['P plateau covers forbidden arc'] = p - v >= gt + F(2*g, m)
    ok['P support < 1'] = p + v < 1 and gt < 1
    ok['complement is a trapezoid'] = v <= 1 - p
    T2 = (m * min(nu/u, rho/Q)).__floor__()
    # a+S0 <= sqrt(a/v) <= 2.3 for a in {w, 1-p}
    S = F(23, 10)
    ok['sqrt(a/v)<2.3'] = max(w, 1-p) < S*S*v
    # S_1/2 <= sqrt(13)*S + 4/(pi^2 v sqrt 13) ; pi^2 > 9.869, sqrt13 in (3.6055, 3.6056)
    s13hi, s13lo, pi2lo = F(36056, 10000), F(36055, 10000), F(9869, 1000)
    Shalf = s13hi*S + 4/(pi2lo*v*s13lo)
    B0 = S*S; B1 = 2*Shalf*S
    # sqrt2 (d/m)^(1/4): upper bound via rational q with q^4 >= 4 d/m
    q4 = F(4*d, m)
    # find small rational upper bound for q4^(1/4)
    lo, hi = F(0), F(1)
    for _ in range(80):
        mid = (lo+hi)/2
        if mid**4 >= q4: hi = mid
        else: lo = mid
    e1 = hi*B1
    # sqrt(m)/T2 upper bound
    sm = isqrt(m) + 1
    e2 = F(sm, T2)*B0
    mu = w*(1-p) - e1 - e2
    ok['mu > 0.5294/19'] = mu > F(5294, 10000)/19
    N0 = F(5294, 10000)/mu
    ok['resultant < m'] = 19**3 * Q**3 * tau * (tau**2 + Q**2 * g**3) < m
    return ok, float(mu), float(N0), float(Shalf), float(e1), float(e2)
for m in [10**16, 6*10**15, 56*10**14, 55*10**14]:
    ok, mu, N0, Sh, e1, e2 = check(m)
    print(m, 'mu=%.5f N0=%.3f Shalf=%.3f e1=%.5f e2=%.6f' % (mu, N0, Sh, e1, e2), all(ok.values()), [k for k, vv in ok.items() if not vv])
# sweep-side constraints at R <= 333 (r <= 333) and at the paper's H = 2*361^2
for H in (2*333**2, 2*361**2):
    N = 10**8
    print('H', H, '9H/N', 9*H/N, 'H/N<1/380', H*380 < N, '4(N-H)(N-2H)>N^2', 4*(N-H)*(N-2*H) > N*N)
