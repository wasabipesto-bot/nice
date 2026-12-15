# Referee B (second agent in the role), PR 18: an independent re-derivation, sharing no code with v2lib/newcheck.
# u from the COSET definition (Def 2.3 + Lemma 2.5 average) by direct enumeration of xi, for b in [20, 70];
# from the floor law for b in [71, 400]. New marginals from the contribution's §2 formulas; S from V2 Def 5.3
# formulas literally (not the psi-mixture). Exact Fractions.  Usage: python3 -I indep.py
from fractions import Fraction as F
from math import gcd
import time
T0 = time.time()


def u_coset(b, kp):
    p = b - 1
    d = p if p % 2 else 2 * p
    dd = d * d
    g = gcd(3 * kp, dd // p)
    gp = g * p
    cnt = [0] * b
    tot = 0
    for delta in range(1, p):
        r0 = (3 * kp * delta) % gp
        for xi in range(r0, dd, gp):
            cnt[(b * xi) // dd] += 1
            tot += 1
    return [F(c, tot) for c in cnt]


def u_floor(b, kp):
    p = b - 1
    d = p if p % 2 else 2 * p
    U = d * d // gcd(3 * kp, d * d // p)
    cnt = [0] * b
    for R in range(U):
        if R % p:
            cnt[(b * R) // U] += 1
    tot = sum(cnt)
    return [F(c, tot) for c in cnt]


fails = []
worst = (F(10), 0)
for b in range(20, 216):
    p = b - 1
    q = p + 1
    f = u_coset if b <= 70 else u_floor
    U1, U2 = f(b, 1), f(b, 2)
    # contribution's (1) per band
    for v in (U1, U2):
        if not all((p - 1) * x <= 1 for x in v): fails.append((b, "(1a)"))
        if not p * (p - 1) * v[0] >= p - 3: fails.append((b, "(1b)"))
    u = [(2 * x + y) / 3 for x, y in zip(U1, U2)]
    assert u[0] == u[p]
    # offsets (Def 5.1)
    N1 = (5 * p) // 4
    sig = F(3, 20) / (N1 + F(1, 4))
    e0 = sig / 4 ** (q + 2)
    t = [None] + [F(3, 20) + (j - 1) * sig + e0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    z = t[q]
    t1 = F(3, 20)
    s = z - t1
    w = [(t[l + 1] - t[l]) / s for l in range(1, p + 1)]      # w[c] = w_{c+1}, residue c
    eps = F(1, 20)
    Q = F(5, b) - 3 * u[0]
    Ab = [Q] + [(F(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    X = 10 * Q / 17
    Y = (Q - (1 - s) * X) / s
    Ap = [Y] + [(1 - Y) / (p - 1)] * (p - 1)
    As = [(Ab[c] - s * Ap[c]) / (1 - s) for c in range(p)]
    thr = F(1, 2 * (p - 1))
    # A_l entries: min over l of (A_l)_a is A'_a - eps*w_a (attained at l != a+1); also check l = a+1 trivially larger
    mins_inner = min(Ap[a] - eps * w[a] for a in range(p))
    mo = min(As)
    m = min(mins_inner, mo)
    if m < thr: fails.append((b, "IC-new"))
    if sum(As) != 1 or sum(Ap) != 1 or sum(Ab) != 1: fails.append((b, "sums"))
    if (p - 1) * m < worst[0]: worst = ((p - 1) * m, b)
    if not (b <= 80 or b in (100, 150, 215)): continue
    # Def 5.3 literally at t0, with A_l = A' + eps(e_{l-1} - w)
    S = [None] * b
    S[0] = (1 - t1) * As[0]
    for c in range(1, p):
        acc = (1 + t1 - z) * As[c]
        for l in range(1, p + 1):
            acc += (t[l + 1] - t[l]) * (Ap[c] + eps * ((c == l - 1) - w[c]))
        S[c] = acc
    acc = (2 * t1 - z) * As[0]
    for l in range(1, p + 1):
        acc += (t[l + 1] - t[l]) * (Ap[0] + eps * ((0 == l - 1) - w[0]))
    S[p] = acc
    if any(2 * S[c] + 3 * u[c] != F(5, b) for c in range(b)): fails.append((b, "mean"))
    if True:
        print(b, "min (p-1)*entry = %.6f" % float((p - 1) * m), "X=%.5f Y=%.5f" % (float(X), float(Y)))
print("FAILURES:", fails if fails else "none")
print("worst (p-1)*min entry over b in [20,215]:", worst[0], "= %.6f at b = %d" % (float(worst[0]), worst[1]))
print("elapsed %.1f s" % (time.time() - T0))
