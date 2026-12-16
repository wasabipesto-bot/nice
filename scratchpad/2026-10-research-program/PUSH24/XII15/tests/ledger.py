#!/usr/bin/env python3
"""XII-15 ledger: every inequality of PROOF.md in which the size of m is used, with the least m at which it holds.

Usage: ledger.py [N]      (N = number of terms in the Fourier partial sums, default 200000)
Output: one line per inequality:  tag | case | parameters | least m (bisection to 0.1 %, monotone in m) | holds at M?
M_A = 1e16 is the declared threshold for digits with g >= 2, M_B = 2e17 for unit digits (g = 1).
"""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger_lib import *
from math import gcd

N = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
NS = 5000          # partial sums used in the bisections (rigorous, slightly conservative: larger tail bounds)
M_A, M_B = 1e16, 2e17
Q1, KAPPA = 60, 300
A0, BETA1, GAMMA1 = 0.035, 0.016, 0.012            # pass 1
RHO, C1, C2 = 0.0005, 0.26, 0.03                   # pass 2: beta = gamma = C1*S, nu = C2*S
BETA3, GAMMA3, NU3 = 0.01, 0.04, 0.002             # 2D step (g = 1)
ok_all = True
worst = {'A': 0.0, 'B': 0.0}

def report(tag, case, par, mm, M):
    global ok_all
    ok = mm is not None and mm <= M
    ok_all &= ok
    cls = 'B' if M == M_B else 'A'
    if mm: worst[cls] = max(worst[cls], mm)
    print('%-4s | %-34s | %-44s | least m %-10s | at M=%.0e: %s' % (tag, case, par, ('%.3e' % mm) if mm else 'none', M, 'OK' if ok else 'FAIL'), flush=True)

print('constants: Q1 = %d, kappa = %d, pass 1 (a0, beta, gamma) = (%g, %g, %g); pass 2 rho = %g, beta = gamma = %g S, nu = %g S; N = %d' % (Q1, KAPPA, A0, BETA1, GAMMA1, RHO, C1, C2, N))

# ---- L0: elementary size conditions (exact) ----
print('L0   | g <= 10 needs m > 440; tau != 0 needs m > d*Q1 = %d; non-axial line needs m >= Q1^2 * max(d, g^4/d) <= %d' % (27 * Q1, Q1 * Q1 * 10**4))

# ---- L1: pass 1 ----
for g in range(1, 11):
    M = M_B if g == 1 else M_A
    f = lambda m: (lambda r: r[0] > r[1])(pass1(g, m, A0, BETA1, GAMMA1, Q1, KAPPA, 20000))
    mm = min_m(f, 1e6, 1e30)
    mg, er = pass1(g, M, A0, BETA1, GAMMA1, Q1, KAPPA, N)
    report('L1', 'pass 1, g = %d (d <= %d)' % (g, DMAX[g]), 'margin %.3e > error %.3e at M' % (mg, er), mm, M)

# ---- L2: pass 2 ----
QR = [(q, q) for q in range(1, 10)] + [(10, 14), (15, 24), (25, Q1)]
skipped = []
ncase = 0
for g in range(1, 11):
    M = M_B if g == 1 else M_A
    us = [u for u in range(1, 13) if u % RAD[g] == 0]
    UR = [(u, u) for u in us] + [(13, KAPPA)]
    wcase = None
    for (Qa, Qb) in QR:
        for (ulo, uhi) in UR:
            if Qa == Qb and ulo == uhi and 2 * Qa + ulo <= 10: continue          # allowed by (S) (for g = 1: goes to the 2D step)
            if g == 1 and Qa == Qb and ulo == uhi and Qa <= 5 and ulo <= 8 and Qa != ulo:
                skipped.append((Qa, ulo)); continue      # g = 1, box, Q != |tau|: left to the 2D step (Proposition 3)
            def f(m):
                S = slack(m, Qa, ulo, uhi, RHO)
                if S <= 0: return False
                r = pass2(g, m, Qa, Qb, ulo, uhi, C1 * S, C1 * S, C2 * S, RHO, NS)
                return r[0] > r[1]
            mm = min_m(f, 1e6, 1e30)
            S = slack(M, Qa, ulo, uhi, RHO)
            r = pass2(g, M, Qa, Qb, ulo, uhi, C1 * S, C1 * S, C2 * S, RHO, N if (mm is None or mm > M / 100) else NS)
            if not (r[0] > r[1]): ok_all = False; print('FAIL at M:', g, Qa, Qb, ulo, uhi, r)
            ncase += 1
            if wcase is None or (mm or 1e99) > wcase[0]:
                wcase = (mm or 1e99, Qa, Qb, ulo, uhi, S, r)
            if mm is None or mm > M / 30:
                report('L2', 'pass 2, g=%d Q in [%d,%d] u in [%d,%d]' % (g, Qa, Qb, ulo, uhi), 'S %.4f tbar %.4f margin %.3e > err %.3e' % (S, r[2], r[0], r[1]), mm, M)
    mmw, Qa, Qb, ulo, uhi, S, r = wcase
    report('L2*', 'pass 2, g=%d WORST: Q [%d,%d] u [%d,%d]' % (g, Qa, Qb, ulo, uhi), 'S %.4f tbar %.4f margin %.3e > err %.3e' % (S, r[2], r[0], r[1]), mmw if mmw < 1e98 else None, M)
print('L2   | %d cases checked at M; g = 1 pairs (Q,|tau|) with 2Q+|tau| >= 11 left to the 2D step:' % ncase, skipped)

# ---- L3: 2D step for g = 1 ----
def twoD(m, Q, u, beta=BETA3, gamma=GAMMA3, nu=NU3, rho=RHO):
    iota = min(0.1 - 5.0 / m, 0.1 - 1e-9); alpha1 = 0.1 - 2 * rho - 9.0 / m
    T2 = m * min(nu / u, rho / Q) - 1
    tbar = max(0.0, 1 - alpha1 * u) / (2 * Q) + u / (2.0 * m) + nu
    w = iota - beta; p = tbar + 2.0 / m + gamma
    assert p + gamma < 1 and tbar < 1
    B0, B1 = norms(w, beta, p, gamma, N)
    err = (sqrt(Q) * m ** -0.25 * B1 + sqrt(m) / T2 * B0) * UP
    return w, beta, p, gamma, w * (1 - p) - err, tbar

pairs = [(Q, u) for Q in range(1, 6) for u in range(1, 9)]
print('L3   | 2D step (g = 1), pairs (Q, |tau|):', pairs)
resmax = 0.0
for (Q, u) in pairs:
    w, beta, p, gamma, mu, tbar = twoD(M_B, Q, u)
    mm = None
    for mt in (1e12, 1e13, 1e14, 1e15, 1e16, 1e17, 2e17):
        if twoD(mt, Q, u)[4] > 0.5 * mu: mm = mt; break
    Nb = 0.5294 / mu                         # |l0 n0| <= Nb
    res = Nb ** 3 * Q ** 3 * u * (u * u + Q * Q)
    resmax = max(resmax, res)
    report('L3', '2D, (Q,|tau|) = (%d,%d)' % (Q, u), 'tbar %.4f p %.4f mu\' %.4f |l0 n0| <= %.2f resultant < %.2e' % (tbar, p, mu, Nb, res), mm, M_B)
print('L3   | resultant condition m > N^3 Q^3 |tau| (tau^2 + Q^2): largest right side %.3e  (M_B = %.0e)' % (resmax, M_B))
cube = [(Q, u) for (Q, u) in pairs if any(c**3 * Q == e**3 * u for c in range(1, 9) for e in range(1, 9))]
print('L3   | pairs with Q/|tau| a rational cube:', cube)

# ---- L4: refined projection for (Q, |tau|) = (1, 8), line (1, -4) ----
def refined(m, beta=0.01, gamma=0.01, nu=0.002, rho=RHO):
    Q, u = 1, 8
    iota = min(0.1 - 5.0 / m, 0.1 - 1e-9); alpha1 = 0.1 - 2 * rho - 9.0 / m
    T2 = m * min(nu / u, rho / Q) - 1
    tbar = max(0.0, 1 - alpha1 * u) / (2 * Q) + u / (2.0 * m) + nu
    w = iota - beta; p = tbar + 2.0 / m + gamma
    B0, B1 = norms(w, beta, p, gamma, N)
    err = (sqrt(Q) * m ** -0.25 * B1 + sqrt(m) / T2 * B0) * UP
    return w - p * (iota + 0.25), err, tbar, p
r = refined(M_B)
mm = None
for mt in (1e12, 1e13, 1e14, 1e15, 1e16, 1e17, 2e17):
    rr = refined(mt)
    if rr[0] > rr[1]: mm = mt; break
report('L4', 'refined projection, (1,8), line (1,-4)', 'tbar %.4f p %.4f margin %.4f > err %.2e' % (r[2], r[3], r[0], r[1]), mm, M_B)

# ---- L5: surviving denominators r0 on the line (1,-1) for (Q,Q), Q = 1, 2, 3 ----
def line_exact(aU, bU, aP, bP, r0, J=20000):
    s = 0.0
    for j in range(1, J + 1):
        s += hatU(aU, bU, j) * hatU(aP, bP, j) * sqrt(gcd(j, r0) / float(r0))
    return (2 * s + 2.0 / (pi * pi * J)) * UP          # tail: sum_{j>J} 2/(pi^2 j^2) <= 2/(pi^2 J)
for Q in (1, 2, 3):
    best = None
    for beta in (0.006, 0.01, 0.015, 0.02):
        for gamma in (0.01, 0.02, 0.04, 0.08):
            w, b_, p, g_, mu, tbar = twoD(M_B, Q, Q, beta, gamma)
            if mu <= 0: continue
            surv = [r0 for r0 in range(1, 200) if line_exact(w, b_, p, g_, r0, 3000) >= mu]
            if best is None or len(surv) < len(best[0]): best = (surv, beta, gamma, mu)
    surv, beta, gamma, mu = best
    w, b_, p, g_, mu, tbar = twoD(M_B, Q, Q, beta, gamma)
    surv = [r0 for r0 in range(1, 400) if line_exact(w, b_, p, g_, r0, 20000) >= mu]
    lam1 = line_sum(w, b_, p, g_, 1, 1)
    print('L5   | (Q,|tau|) = (%d,%d): beta %.3f gamma %.3f mu\' %.4f; general bound r0 <= (Lambda/mu\')^2 = %.2f; surviving r0 (exact gcd weights, r0 < 400): %s' % (Q, Q, beta, gamma, mu, (lam1 / mu) ** 2, surv), flush=True)

print('worst least-m: class A (g >= 2) %.3e, class B (g = 1) %.3e' % (worst['A'], worst['B']))
print('ALL LINES HOLD' if ok_all else 'SOME LINE FAILS')
