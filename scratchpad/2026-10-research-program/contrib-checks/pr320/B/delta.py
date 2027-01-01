#!/usr/bin/env python3
"""PR 320 referee B: the functional `delta` computed directly on small exact samples (own code).

Definitions rebuilt from the printed Lean definitions (not from check.py):
  window xi N = integers j with ceil(N/2 - xi) <= j < ceil(3N/4 - xi); t_j = (j + xi)/N
  curve R t = (R t^2, R t^3); digits = componentwise floor; torus = componentwise fractional part
  address P z = (floor(P z1), floor(P z2)); combine L u a = (a1 + L u1, a2 + L u2); nodes b = [0,b)^2
  delta K = mean_j [ K(p(digits), q(address b^m z)) - b^-2 sum_a K(p(digits), q(combine b u a)) ],
            u = address b^(m-1) z  (natural subtraction m - 1)
  differenceTest b m phi z = phi z - b^-2 sum_a phi(point (b^(m-1) b) (combine b u a))  (z in [0,1)^2)
  decode b m q f z = f(q(address b^m z))
These small cases are OUTSIDE the large-scale hypotheses of `redraw`: they test conventions, identities and
linearity only, never the bound itself.
"""
import itertools, random, sys
from fractions import Fraction as Fr
from math import floor, ceil

try:
    import resource
    resource.setrlimit(resource.RLIMIT_CPU, (400, 400))
except Exception:
    pass

random.seed(320)

def fl(x):  # exact floor of a Fraction
    return x.numerator // x.denominator

def cl(x):
    return -((-x.numerator) // x.denominator)

def frac(x):
    return x - fl(x)

def window(xi, N):
    return range(cl(N / 2 - xi), cl(N * 3 / 4 - xi))

def sample(xi, N, j):
    return (j + xi) / N

def natsub(a, b):
    return a - b if a >= b else 0

def address(P, z):
    return (fl(P * z[0]), fl(P * z[1]))

def combine(L, u, a):
    return (a[0] + L * u[0], a[1] + L * u[1])

def nodes(b):
    return [(a1, a2) for a1 in range(b) for a2 in range(b)]

def base_digits(X, b, k):
    """k base-b digits of the integer X mod b^k, most significant first (leading zeros kept)."""
    X %= b ** k
    return tuple((X // b ** (k - 1 - s)) % b for s in range(k))

def frac_digits(x, b, k):
    """first k fractional base-b digits of x in [0,1) by direct slicing (floors at terminating expansions)."""
    out = []
    y = x
    for _ in range(k):
        y = y * b
        d = fl(y)
        out.append(d)
        y = y - d
    return tuple(out)

def interleave(u, v):
    w = []
    for a, c in zip(u, v):
        w += [a, c]
    return tuple(w)

def make_p(b, r):
    return lambda k: interleave(base_digits(k[0], b, r), base_digits(k[1], b, r))

def make_q(b, m):
    return lambda idx: interleave(base_digits(idx[0], b, m), base_digits(idx[1], b, m))

def ok(F, w):
    return len(set(w)) == len(w) and all(a not in F for a in w)

def clean_k(F):
    def K(x, y):
        return Fr(1) if (ok(F, x) and ok(F, y) and not (set(x) & set(y))) else Fr(0)
    return K

def points(b, m, R, N, xi):
    """per sample point: (x-key floor pair, observed fine index, list of child indices, z)"""
    out = []
    for j in window(xi, N):
        t = sample(xi, N, j)
        c = (R * t * t, R * t * t * t)
        dg = (fl(c[0]), fl(c[1]))
        z = (frac(c[0]), frac(c[1]))
        u = address(b ** natsub(m, 1), z)
        obs = address(b ** m, z)
        kids = [combine(b, u, a) for a in nodes(b)]
        out.append((dg, obs, kids, z))
    return out

def delta(pts, b, p, q, K):
    if not pts:
        return Fr(0)
    s = Fr(0)
    for dg, obs, kids, z in pts:
        x = p(dg)
        s += K(x, q(obs)) - sum(K(x, q(kk)) for kk in kids) / Fr(b * b)
    return s / len(pts)

def delta_mixed(pts, b, p, q, K1, K2):
    """observed term with K1, refreshed term with K2 (mutant: different forbidden sets)"""
    if not pts:
        return Fr(0)
    s = Fr(0)
    for dg, obs, kids, z in pts:
        x = p(dg)
        s += K1(x, q(obs)) - sum(K2(x, q(kk)) for kk in kids) / Fr(b * b)
    return s / len(pts)

def diff_test(b, m, phi, z):
    P = b ** natsub(m, 1)
    if not (0 <= z[0] < 1 and 0 <= z[1] < 1):
        return Fr(0)
    u = address(P, z)
    tot = Fr(0)
    for a in nodes(b):
        cc = combine(b, u, a)
        pt = (Fr(cc[0], P * b), Fr(cc[1], P * b))
        tot += phi(pt)
    return phi(z) - tot / Fr(b * b)

def atom_rhs(pts, b, m, p, q, g, f):
    if not pts:
        return Fr(0)
    phi = lambda zz: f(q(address(b ** m, zz)))
    s = Fr(0)
    for dg, obs, kids, z in pts:
        s += g(p(dg)) * diff_test(b, m, phi, z)
    return s / len(pts)

def inf_to_one(M, rows, cols):
    """max over g in {+-1}^rows, f in {+-1}^cols of |g^T M f| (exact); rows <= 16"""
    best = Fr(0)
    R = list(rows)
    for signs in itertools.product((1, -1), repeat=len(R) - 1):
        g = (1,) + signs
        val = Fr(0)
        for c in cols:
            sc = sum(g[i] * M.get((R[i], c), 0) for i in range(len(R)))
            val += abs(sc)
        best = max(best, val)
    return best

def coeff_matrix(pts, b, p, q):
    """delta(K) = sum_{x,y} M[x,y] K(x,y)"""
    M = {}
    n = len(pts)
    for dg, obs, kids, z in pts:
        x = p(dg)
        M[(x, q(obs))] = M.get((x, q(obs)), 0) + Fr(1, n)
        for kk in kids:
            key = (x, q(kk))
            M[key] = M.get(key, 0) - Fr(1, n * b * b)
    return M

def rand_fun():
    table = {}
    def f(w):
        if w not in table:
            table[w] = Fr(random.randint(-6, 6), 6)
        return table[w]
    return f

stats = dict(cases=0, slicing_fail=0, corner_fail=0, sign_fail=0, atom_fail=0, lin_fail=0,
             indep_equal=0, indep_diff=0, transfer_fail=0, ratio_over_half=0, boundary_hits=0,
             empty_words_nonzero=0, transfer_checked=0, matrix_fail=0)
maxratio = (Fr(0), None)
lines = []
indep_lines = []

configs = []
for b in (2, 3, 4, 5):
    for m in (1, 2):
        for r in (0, 1, 2):
            if b ** (2 * m) > 700 or b ** r > 30:
                continue
            for R in (Fr(b ** r), Fr(7, 2)):
                for (N, xi) in ((Fr(40), Fr(0)), (Fr(97), Fr(1, 3)), (Fr(250, 3), Fr(-5, 7)), (Fr(64), Fr(-3))):
                    configs.append((b, m, r, R, N, xi))

for (b, m, r, R, N, xi) in configs:
    pts = points(b, m, R, N, xi)
    p = make_p(b, r)
    q = make_q(b, m)
    n, l = 2 * r, 2 * m
    # direct digit slicing vs floor formulas; corners in their own child; boundary hits
    for dg, obs, kids, z in pts:
        for c in (0, 1):
            ds = frac_digits(z[c], b, m)
            if sum(d * b ** (m - 1 - s) for s, d in enumerate(ds)) != obs[c]:
                stats['slicing_fail'] += 1
            if (z[c] * b ** m).denominator == 1:
                stats['boundary_hits'] += 1
        for kk in kids:
            pt = (Fr(kk[0], b ** m), Fr(kk[1], b ** m))
            if address(b ** m, pt) != kk or address(b ** (m - 1), pt) != address(b ** (m - 1), z):
                stats['corner_fail'] += 1
            # direct slicing of the corner: first m-1 digits of z kept, last digit = a
            for c in (0, 1):
                dz = frac_digits(z[c], b, m)
                dk = frac_digits(pt[c], b, m)
                if dz[:m - 1] != dk[:m - 1] or dk[m - 1] != kk[c] % b:
                    stats['corner_fail'] += 1
    for Z in (set(range(b)), set(range(1, b)), set(range(b)) - {b // 2}, {0, b - 1}):
        F = frozenset(range(b)) - Z
        K = clean_k(F)
        stats['cases'] += 1
        dv = delta(pts, b, p, q, K)
        M = coeff_matrix(pts, b, p, q)
        dM = sum(v * K(k[0], k[1]) for k, v in M.items())
        if dM != dv:
            stats['matrix_fail'] += 1
        # sign route: common colourings, through the coefficient matrix (delta is linear in K)
        cols = list(itertools.product((1, -1), repeat=b))
        acc = Fr(0)
        for s in cols:
            acc += sum(v for k, v in M.items()
                       if ok(F, k[0]) and ok(F, k[1]) and all(s[a] == 1 for a in k[0]) and all(s[a] == -1 for a in k[1]))
        sv = Fr(2 ** (n + l)) * acc / len(cols)
        if sv != dv:
            stats['sign_fail'] += 1
        # independent colourings (control): mean_s G_s(x) * mean_s2 Phi_s2(y)
        gx = {}
        acc_ind = Fr(0)
        for k, v in M.items():
            x, y = k
            if not (ok(F, x) and ok(F, y)):
                continue
            a1 = Fr(sum(1 for s in cols if all(s[a] == 1 for a in x)), len(cols))
            a2 = Fr(sum(1 for s in cols if all(s[a] == -1 for a in y)), len(cols))
            acc_ind += v * a1 * a2
        iv = Fr(2 ** (n + l)) * acc_ind
        if iv == dv:
            stats['indep_equal'] += 1
        else:
            stats['indep_diff'] += 1
            if len(indep_lines) < 6:
                indep_lines.append("b=%d m=%d r=%d R=%s Z=%s: delta(clean)=%s, independent-colouring value=%s" % (b, m, r, R, sorted(Z), dv, iv))
        # transfer inequality on the actual coefficient matrix, and its ratio against 2^(n+l-1)
        rows = sorted({k[0] for k in M})
        colsY = sorted({k[1] for k in M})
        if len(pts) > 0 and len(rows) <= 11 and (2 ** len(rows)) * len(colsY) * len(rows) <= 2000000:
            norm = inf_to_one(M, rows, colsY)
            stats['transfer_checked'] += 1
            if norm > 0:
                ratio = abs(dv) / norm
                if abs(dv) > 2 ** (n + l) * norm:
                    stats['transfer_fail'] += 1
                if ratio > Fr(2 ** (n + l), 2):
                    stats['ratio_over_half'] += 1
                if ratio > maxratio[0]:
                    maxratio = (ratio, (b, m, r, str(R), str(N), str(xi), sorted(Z), n + l, str(dv), str(norm)))
        if len(lines) < 40:
            lines.append("b=%d m=%d r=%d R=%s N=%s xi=%s Z=%s #W=%d delta(clean)=%s" %
                         (b, m, r, R, N, xi, sorted(Z), len(pts), dv))
    # atom identity and linearity on random product / general kernels
    for _ in range(3):
        g, f = rand_fun(), rand_fun()
        lhs = delta(pts, b, p, q, lambda x, y: g(x) * f(y))
        rhs = atom_rhs(pts, b, m, p, q, g, f)
        if lhs != rhs:
            stats['atom_fail'] += 1
        K1, K2 = rand_fun(), rand_fun()
        al, be = Fr(random.randint(-5, 5), 3), Fr(random.randint(-5, 5), 7)
        KK1 = lambda x, y: K1((x, y))
        KK2 = lambda x, y: K2((x, y))
        lhs = delta(pts, b, p, q, lambda x, y: al * KK1(x, y) + be * KK2(x, y))
        rhs = al * delta(pts, b, p, q, KK1) + be * delta(pts, b, p, q, KK2)
        if lhs != rhs:
            stats['lin_fail'] += 1
    # empty words: n = l = 0
    e = delta(pts, b, lambda k: (), lambda i: (), clean_k(frozenset()))
    if e != 0:
        stats['empty_words_nonzero'] += 1

print("configs", len(configs))
for k, v in stats.items():
    print(k, v)
print("max |delta(clean)| / ||M||_(inf->1) =", maxratio[0], "=", float(maxratio[0]), "at", maxratio[1])
print("--- independent-colouring control, examples")
for s in indep_lines:
    print(s)
print("--- first lines")
for s in lines:
    print(s)

# ---------------- mutants ----------------
print("--- mutants")
# M-forbidden: different forbidden sets in the two terms (n = 0, l = 1, q constant letter 0)
b, m = 3, 1
pts = points(b, m, Fr(9), Fr(97), Fr(1, 3))
v_same = delta(pts, b, lambda k: (), lambda i: (0,), clean_k(frozenset()))
v_mixed = delta_mixed(pts, b, lambda k: (), lambda i: (0,), clean_k(frozenset()), clean_k(frozenset({0})))
print("forbidden-set mutant: same F delta =", v_same, "; F1 = {} observed, F2 = {0} refreshed:", v_mixed)
# with the record's decoders: b = 4, m = 1, r = 1, Z = all vs Z minus {2}
b, m, r = 4, 1, 1
pts = points(b, m, Fr(4), Fr(97), Fr(1, 3))
p, q = make_p(b, r), make_q(b, m)
print("  record decoders b=4 m=1 r=1: same F={} :", delta(pts, b, p, q, clean_k(frozenset())),
      "; F1={} F2={2}:", delta_mixed(pts, b, p, q, clean_k(frozenset()), clean_k(frozenset({2}))),
      "; F1={2} F2={}:", delta_mixed(pts, b, p, q, clean_k(frozenset({2})), clean_k(frozenset())))
# M-m0: m = 0, atom identity
for (b, r) in ((3, 1), (4, 1), (2, 2)):
    pts0 = points(b, 0, Fr(b ** r), Fr(97), Fr(1, 3))
    p = make_p(b, r)
    q = lambda idx: (idx[0] % b, idx[1] % b)  # any decoder of the index
    g, f = rand_fun(), rand_fun()
    lhs = delta(pts0, b, p, q, lambda x, y: g(x) * f(y))
    rhs = atom_rhs(pts0, b, 0, p, q, g, f)
    print("m=0 mutant b=%d r=%d: delta(g f) = %s, atom right side = %s, equal: %s" % (b, r, lhs, rhs, lhs == rhs))
# M-fine: decoder reading digit m+1 (not constant on the small squares); corners have that digit 0
for b in (3, 5):
    m = 1
    pts = points(b, m, Fr(b), Fr(997), Fr(1, 3))
    F = frozenset({0})
    s = Fr(0)
    for dg, obs, kids, z in pts:
        y_obs = (frac_digits(z[0], b, m + 1)[m],)
        s += (1 if ok(F, y_obs) else 0)
        for kk in kids:
            pt = Fr(kk[0], b ** m)
            y = (frac_digits(pt, b, m + 1)[m],)
            s -= Fr(1 if ok(F, y) else 0, b * b)
    print("fine-decoder mutant b=%d m=1 N=997: delta = %s = %.4f (1 - 1/b = %.4f)" % (b, s / len(pts), float(s / len(pts)), 1 - 1 / b))
# M-nonlinear: 2x2 minor vanishes on products, equals 1 on clean
D = [0, 1, 2]
F = frozenset()
x0, y0, x1, y1 = (0,), (1,), (1,), (0,)
def minor(K):
    return K(x0, y0) * K(x1, y1) - K(x0, y1) * K(x1, y0)
worst = 0
for gv in itertools.product((-1, Fr(-1, 2), 0, Fr(1, 2), 1), repeat=2):
    for fv in itertools.product((-1, Fr(-1, 2), 0, Fr(1, 2), 1), repeat=2):
        gg = {x0: gv[0], x1: gv[1]}
        ff = {y0: fv[0], y1: fv[1]}
        worst = max(worst, abs(minor(lambda x, y: gg[x] * ff[y])))
print("non-linear functional (2x2 minor): max over products", worst, "; on clean:", minor(clean_k(F)))
print("DONE")
