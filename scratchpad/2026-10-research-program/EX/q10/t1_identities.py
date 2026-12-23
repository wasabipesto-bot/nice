# Exact checks of the identities of Q-CUBES-TWOSIDED.md (pure Python, integers/Fractions/complex).
# Run: nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I t1_identities.py'
import random, cmath, itertools
from fractions import Fraction

rng = random.Random(20261223)
def e(x): return cmath.exp(2j * cmath.pi * x)
out = []

# ---------- (E) exploration identity, fixed and adaptive orders ----------
def explore(pos, s, r, m, rule):
    """Sum of leaves of the adaptive expansion; returns (total, leaves) with leaves = list of (kind, I, value)."""
    leaves = []
    def rec(remaining, hist, k, acc):
        if k == m:
            val = acc
            for i in remaining: val *= (s[i] + r[i])
            leaves.append(('g', tuple(i for i, c in hist if c == 'r'), tuple(i for i, c in hist), val)); return
        if not remaining:
            leaves.append(('f', tuple(i for i, c in hist if c == 'r'), None, acc)); return
        i = rule(remaining, hist)
        rest = [x for x in remaining if x != i]
        rec(rest, hist + [(i, 's')], k, acc * s[i])
        rec(rest, hist + [(i, 'r')], k + 1, acc * r[i])
    rec(list(pos), [], 0, 1)
    return leaves

worst = 0.0
for trial in range(20):
    Lp, m = 9, rng.randint(1, 5)
    s = [complex(rng.uniform(-1, 1), rng.uniform(-1, 1)) for _ in range(Lp)]
    r = [complex(rng.uniform(-1, 1), rng.uniform(-1, 1)) for _ in range(Lp)]
    perm = list(range(Lp)); rng.shuffle(perm)
    rules = [lambda rem, h: min(rem, key=perm.index),                                   # fixed order pi
             lambda rem, h: (min(rem) if (not h or h[-1][1] == 's') else max(rem))]   # adaptive
    prod = 1
    for i in range(Lp): prod *= s[i] + r[i]
    for rule in rules:
        leaves = explore(range(Lp), s, r, m, rule)
        tot = sum(v for _, _, _, v in leaves)
        worst = max(worst, abs(tot - prod) / abs(prod))
        fsets = sorted(I for kind, I, _, _ in leaves if kind == 'f')
        allsmall = sorted(tuple(sorted(c)) for k in range(m) for c in itertools.combinations(range(Lp), k))
        assert sorted(tuple(sorted(I)) for I in fsets) == allsmall, "f-leaves are not the |I|<m terms"
        for kind, I, path, v in leaves:   # each f-leaf equals f_I, each g-leaf has the claimed form
            if kind == 'f':
                w = 1
                for i in range(Lp): w *= (r[i] if i in I else s[i])
                assert abs(w - v) <= 1e-12 * max(1, abs(w))
            else:
                J = set(I); P = set(path); w = 1
                for i in range(Lp):
                    w *= (r[i] if i in J else (s[i] if i in P else s[i] + r[i]))
                assert abs(w - v) <= 1e-12 * max(1, abs(w))
out.append("(E) exploration identity: 20 random instances x (fixed, adaptive) order, L'=9, m in 1..5: "
           "max rel. error %.2e; f-leaves = all |I|<m exactly once; g-leaves of the form s on P\\J, r on J, v after: OK" % worst)

# ---------- (5) the diagonal phase, exact integers (everything times Q) ----------
fails = 0
for trial in range(5000):
    n = rng.randint(1, 10**12); r = rng.randint(-10**4, 10**4) or 1; u = rng.randint(-10**8, 10**8) or 7
    i_, j_, e_ = (rng.randint(-10**6, 10**6) for _ in range(3))
    H1, H2, H3, H4 = i_ - e_, i_, j_ - e_, j_
    lhs = H1 * n**3 - H2 * (n + r)**3 - H3 * (n + u)**3 + H4 * (n + r + u)**3
    Yn = (n + r)**3 - n**3; Ynu = (n + u + r)**3 - (n + u)**3; Zn = (n + u)**3 - n**3
    Cn = 6 * n * r * u + 3 * r * u * (r + u)
    rhs = -i_ * Yn + j_ * Ynu + e_ * Zn
    if lhs != rhs or Ynu != Yn + Cn: fails += 1
out.append("(5) diagonal phase and Y(n+u) = Y(n) + C(n): 5000 random integer cases, failures %d" % fails)

# ---------- (88) alternating sum of the four words ----------
fails = 0
for trial in range(5000):
    b = rng.choice([2, 3, 5, 7, 10, 11, 13]); L = rng.randint(3, 8); Dd = rng.randint(1, 3); mu = rng.randint(0, L)
    ell = 2 * L + 4 * Dd; M = b**(ell - mu); k = rng.randint(0, ell); V = rng.randint(0, b**(ell - k))
    n = rng.randint(b**(L - 1), b**L); r = rng.randint(1, b**Dd); S = rng.randint(-b**Dd, b**Dd) or 1; u = S * b**mu
    X = [((n + h)**3 + b**k * V) // b**mu % M for h in (0, r, u, r + u)]
    if (X[0] - X[1] - X[2] + X[3] - (6 * r * S * n + 3 * r * S * (r + u))) % M != 0: fails += 1
out.append("(88) X1-X2-X3+X4 = 6rSn + 3rS(r+u) mod M (with the translate b^k V): 5000 cases, failures %d" % fails)

# ---------- block decomposition of a translated word (proof of Theorem D, step 1) ----------
fails = 0
for trial in range(20000):
    b = rng.choice([2, 3, 5, 7]); Wd = rng.randint(3, 9); p = rng.randint(0, Wd - 1); h = rng.randint(1, Wd - p)
    M = b**Wd; Hh = b**h; P = b**p
    vlow, t, vhigh = rng.randrange(P), rng.randrange(Hh), rng.randrange(b**(Wd - p - h))
    theta = Fraction(rng.randrange(1000), 1000)
    Delta = Fraction(rng.randint(-10**7, 10**7), rng.randint(1, 10**4))   # = M * Delta_k, any real (rational)
    xi = vlow + P * t + P * Hh * vhigh + theta
    word = (xi + Delta).__floor__() % M
    zeta = (vlow + theta) / P; delta = Delta / P
    ap = (zeta + delta).__floor__()                         # a'_k, not reduced
    low_pred = (vlow + theta + Delta).__floor__() % P
    blk_pred = (t + ap) % Hh
    up_pred = (vhigh + (t + ap) // Hh) % (b**(Wd - p - h))
    if (word % P, word // P % Hh, word // (P * Hh)) != (low_pred, blk_pred, up_pred): fails += 1
out.append("block decomposition (lower part independent of t; block = t + a_k mod H; upper = v_high + carry): "
           "20000 random cases, failures %d" % fails)

# ---------- A_ell = B, A_0 = D (two ways), and the telescoping (67), b = 3 and b = 2 ----------
def telescope_check(b, L, Dd, r, S, seed):
    R = random.Random(seed)
    mu = L - Dd; ell = 2 * L + 4 * Dd; Q = b**ell; M = b**(ell - mu); u = S * b**mu
    F = [[e(R.random()) * R.uniform(0.3, 1) for _ in range(M)] for _ in range(4)]
    conj = [False, True, True, False]
    hs = (0, r, u, r + u)
    ns = [n for n in range(b**(L - 1), b**L) if n + r + u < b**L and n + u >= b**(L - 1)]
    def prodF(vals):
        pr = 1
        for c in range(4):
            x = F[c][vals[c]]; pr *= x.conjugate() if conj[c] else x
        return pr
    def A(k):
        tot = 0
        for n in ns:
            cubes = [(n + h)**3 for h in hs]
            for V in range(b**(ell - k)):
                tot += prodF([(cb + b**k * V) // b**mu % M for cb in cubes])
        return tot / (len(ns) * b**(ell - k))
    def T(k, a):
        tot = 0
        for n in ns:
            cubes = [(n + h)**3 for h in hs]
            for V in range(b**(ell - k)):
                tot += e(Fraction(a * V, b)) * prodF([(cb + b**k * V) // b**mu % M for cb in cubes])
        return tot / (len(ns) * b**(ell - k))
    Bx = sum(prodF([(n + h)**3 // b**mu % M for h in hs]) for n in ns) / len(ns)
    A0 = A(0); Al = A(ell)
    # D by the continuous formula: x uniform; word_k = v + c_k(n, theta), pieces in theta
    Dc = 0
    for n in ns:
        Ek = [(n + h)**3 - n**3 for h in hs]
        cuts = sorted(set([0, b**mu] + [b**mu - (E % b**mu) for E in Ek if E % b**mu]))
        for lo, hi in zip(cuts, cuts[1:]):
            cks = [E // b**mu + (1 if (E % b**mu and lo >= b**mu - E % b**mu) else 0) for E in Ek]
            corr = sum(prodF([(v + c) % M for c in cks]) for v in range(M)) / M
            Dc += Fraction(hi - lo, b**mu) * corr
    Dc /= len(ns)
    tel = sum(T(k, a) for k in range(ell) for a in range(1, b))
    return abs(Al - Bx), abs(A0 - Dc), abs((Al - A0) - tel), abs(Bx), abs(A0), len(ns)

for (b, L, Dd, r, S, seed) in [(3, 3, 1, 1, 1, 1), (3, 3, 1, 2, 1, 2), (2, 4, 2, 1, 1, 3), (2, 4, 2, 1, -1, 4)]:
    d1, d2, d3, aB, aD, nn = telescope_check(b, L, Dd, r, S, seed)
    out.append("A_ell=B, A_0=D(continuous form), A_ell-A_0 = sum T_{k,a}: b=%d L=%d D=%d r=%d S=%d (#n=%d, random F on Z/M): "
               "|A_ell-B|=%.1e |A_0-D|=%.1e |telescoping defect|=%.1e  (|B|=%.3f, |D|=%.4f)" % (b, L, Dd, r, S, nn, d1, d2, d3, aB, aD))

print("\n".join(out))
