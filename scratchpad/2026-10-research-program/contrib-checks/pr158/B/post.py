#!/usr/bin/env python3
# Referee B, PR 158: exact checks of the counts in out/ against the three claims (Fractions throughout).
import os, re, sys
from fractions import Fraction as Fr
from math import floor
D = sys.argv[1]

def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def F(b, j, u):
    r = Fr(1)
    for i in range(1, j): r *= 1 - Fr(2 * i - u, b)
    return r

def vsum(b, k):
    """b^k * E[F_k(sigma)/F_t(sigma)] (the contribution's (3)), from my own reading of the definitions."""
    fac = factor(b); ps = sorted(fac)
    dists = []
    for p in ps:
        e = fac[p]; cap = k * e
        dists.append([(v, (1 - Fr(1, p)) * Fr(1, p ** v)) for v in range(cap)] + [(cap, Fr(1, p ** cap))])
    tot = Fr(0)
    def rec(idx, mass, mx, sig):
        nonlocal tot
        if idx == len(ps):
            t = min(k, 1 + mx)
            tot += mass * F(b, k, sig) / F(b, t, sig)
            return
        p = ps[idx]; e = fac[p]; dl = 1 if p == 2 else 0
        for v, m in dists[idx]:
            rec(idx + 1, mass * m, max(mx, (2 * v + 2 * dl) // e), sig or (p == 2 and v == 0))
    rec(0, Fr(1), 0, False)
    return tot * b ** k

files = {}
for fn in os.listdir(D):
    m = re.match(r"b(\d+)_K(\d+)\.txt$", fn)
    if m:
        b, K = int(m.group(1)), int(m.group(2))
        if K > files.get(b, (0,))[0]: files[b] = (K, fn)
viol = []
pp_rows, grp_rows, err_rows = [], [], []
for b in sorted(files):
    K, fn = files[b]
    T, G, brute = {}, [], {}
    for line in open(os.path.join(D, fn)):
        w = line.split()
        if w[0] == "T": T[int(w[2])] = int(w[3])
        elif w[0] == "G": G.append(tuple(int(x) for x in w[1:]))
        elif w[0] == "brute": brute[int(w[2])] = int(w[3])
    for k, v in brute.items():
        if T[k] != v: viol.append("brute mismatch b=%d k=%d" % (b, k))
    fac = factor(b)
    pi = Fr(1, 2) if b % 2 == 0 else Fr(0)
    t1 = b
    prod = 1
    for p, a in fac.items(): prod *= 1 + p ** (a // 2)
    if T[1] != b - prod: viol.append("T1 formula fails b=%d: %d vs %d" % (b, T[1], b - prod))
    L = (b + 3) // 5
    isPP = len(fac) == 1
    for k in sorted(T):
        if 2 * k > b:
            if T[k] != 0: viol.append("T_k nonzero beyond b/2: b=%d k=%d" % (b, k))
            continue
        tb = (b - 2)
        for i in range(1, k): tb *= b - 2 * i
        if T[k] > tb: viol.append("prime-style bound (b-2)prod exceeded: b=%d k=%d T=%d bound=%d" % (b, k, T[k], tb))
        if isPP:
            (p, a), = fac.items()
            ppb = b - p ** (a // 2) - 1
            for i in range(1, k): ppb *= b - 2 * i
            if T[k] > ppb: viol.append("PP bound exceeded b=%d k=%d T=%d bound=%d" % (b, k, T[k], ppb))
            pp_rows.append((b, k, T[k], ppb, float(Fr(T[k], ppb)) if ppb else None))
        B3 = vsum(b, k)
        if T[k] > B3: viol.append("valuation sum (3) exceeded b=%d k=%d T=%d B3=%s" % (b, k, T[k], float(B3)))
        if k <= L:
            Mk = b ** k * ((1 - pi) * F(b, k, 0) + pi * F(b, k, 1))
            scale = Fr(b ** k) * F(b, k, 0) / b
            err_rows.append((b, k, L, float(Fr(T[k]) / Mk), float((T[k] - Mk) / scale), float((B3 - Mk) / scale)))
    for (bb, k, g, n, ch, mx, ov) in G:
        lim = b - 2 * k
        grp_rows.append((b, k, g, n, ch, float(Fr(ch, n * lim)) if lim > 0 else None, mx, lim, ov, isPP))
        if isPP and ch > lim * n: viol.append("PP grouped ratio fails b=%d k=%d g=%d: %d > %d*%d" % (b, k, g, ch, lim, n))

out = open(os.path.join(D, "..", "post_out.txt"), "w")
def P(*a): print(*a, file=out)
P("bases and max depth:", " ".join("%d:%d" % (b, files[b][0]) for b in sorted(files)))
P("VIOLATIONS (%d):" % len(viol)); [P("  " + v) for v in viol]
P("\n# prime powers: b k T_k PPbound T/PPbound")
for r in pp_rows: P("%d %d %d %d %s" % (r[0], r[1], r[2], r[3], "%.6f" % r[4] if r[4] is not None else "-"))
P("\n# groups (g = gcd(r mod b, b)) at transition k -> k+1: b k g nodes children children/(nodes*(b-2k)) maxchild b-2k nodes_over primepower")
for r in grp_rows: P("%d %d %d %d %d %s %d %d %d %s" % (r[0], r[1], r[2], r[3], r[4], "%.6f" % r[5] if r[5] is not None else "-", r[6], r[7], r[8], "PP" if r[9] else ""))
P("\n# every base, k <= L: b k L T/M  b(T-M)/(b^k F_k(0))  b(B3-M)/(b^k F_k(0))   (M = main term, B3 = valuation sum)")
for r in err_rows: P("%d %d %d %.6f %.4f %.4f" % r)
out.close()
print("violations:", len(viol))
for v in viol[:40]: print(v)
