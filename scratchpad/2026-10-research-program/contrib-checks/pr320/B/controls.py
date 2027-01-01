#!/usr/bin/env python3
"""PR 320 referee B: the contributed controls (check.py, read not run) reproduced with own code.

(1) word tests over the contributor's range: alphabet sizes 1..4, lengths n, l in 0..3 each, every forbidden set:
    count of cases, common-colouring identity failures (must be 0), independent-colouring disagreements.
(2) sample tests over the contributor's 40 examples: (b, r, m) in (2,0,1),(3,1,1),(4,1,1),(6,1,2),(8,2,1),
    N in {32, 103/2}, xi in {-2, -1/4}, F in {{}, {0}}: boundary hits (sample points with b^m z_c an integer for some c,
    summed over the examples) and the number of examples with delta(clean) != 0; delta computed directly
    and through the common-colouring signed route.
"""
import itertools
from fractions import Fraction as Fr

try:
    import resource
    resource.setrlimit(resource.RLIMIT_CPU, (240, 240))
except Exception:
    pass

def ok(F, w):
    return len(set(w)) == len(w) and all(a not in F for a in w)

def clean(F, x, y):
    return 1 if ok(F, x) and ok(F, y) and not (set(x) & set(y)) else 0

cases = afail = indep = 0
for k in range(1, 5):
    D = range(k)
    cols = list(itertools.product((1, -1), repeat=k))
    words = [w for n in range(4) for w in itertools.product(D, repeat=n)]
    for r in range(k + 1):
        for Fs in itertools.combinations(D, r):
            F = set(Fs)
            for x in words:
                for y in words:
                    c = clean(F, x, y)
                    okk = ok(F, x) and ok(F, y)
                    common = sum(1 for s in cols if okk and all(s[a] == 1 for a in x) and all(s[a] == -1 for a in y))
                    if Fr(2 ** (len(x) + len(y)) * common, len(cols)) != c:
                        afail += 1
                    gx = sum(1 for s in cols if all(s[a] == 1 for a in x)) if ok(F, x) else 0
                    fy = sum(1 for s in cols if all(s[a] == -1 for a in y)) if ok(F, y) else 0
                    if Fr(2 ** (len(x) + len(y)) * gx * fy, len(cols) ** 2) != c:
                        indep += 1
                    cases += 1
print("word tests (contributor's range): cases", cases, "common-colouring failures", afail,
      "independent-colouring disagreements", indep)

def fl(x):
    return x.numerator // x.denominator

def cl(x):
    return -((-x.numerator) // x.denominator)

def digs(X, b, k):
    X %= b ** k
    return tuple((X // b ** (k - 1 - s)) % b for s in range(k))

def inter(u, v):
    out = []
    for a, c in zip(u, v):
        out += [a, c]
    return tuple(out)

hits = nonzero = ex = 0
signfail = 0
for (b, r, m) in ((2, 0, 1), (3, 1, 1), (4, 1, 1), (6, 1, 2), (8, 2, 1)):
    for N in (Fr(32), Fr(103, 2)):
        for xi in (Fr(-2), Fr(-1, 4)):
            for F in (set(), {0}):
                ex += 1
                R = Fr(b ** r)
                js = range(cl(N / 2 - xi), cl(N * 3 / 4 - xi))
                tot = Fr(0)
                signed = Fr(0)
                cols = list(itertools.product((1, -1), repeat=b))
                for j in js:
                    t = (j + xi) / N
                    cv = (R * t * t, R * t ** 3)
                    kf = (fl(cv[0]), fl(cv[1]))
                    z = (cv[0] - kf[0], cv[1] - kf[1])
                    obs = (fl(b ** m * z[0]), fl(b ** m * z[1]))
                    u = (fl(b ** (m - 1) * z[0]), fl(b ** (m - 1) * z[1]))
                    if any((b ** m * zc).denominator == 1 for zc in z):
                        hits += 1
                    x = inter(digs(kf[0], b, r), digs(kf[1], b, r))
                    qo = inter(digs(obs[0], b, m), digs(obs[1], b, m))
                    kids = [inter(digs(a1 + b * u[0], b, m), digs(a2 + b * u[1], b, m)) for a1 in range(b) for a2 in range(b)]
                    tot += clean(F, x, qo) - Fr(sum(clean(F, x, yk) for yk in kids), b * b)
                    def sg(y):
                        return sum(1 for s in cols if ok(F, x) and ok(F, y) and all(s[a] == 1 for a in x) and all(s[a] == -1 for a in y))
                    signed += sg(qo) - Fr(sum(sg(yk) for yk in kids), b * b)
                d = tot / len(js)
                if signed * Fr(4 ** (r + m), len(cols)) / len(js) != d:
                    signfail += 1
                if d != 0:
                    nonzero += 1
print("sample tests (contributor's 40 examples): examples", ex, "boundary hits", hits, "nonzero gaps", nonzero,
      "signed-route mismatches", signfail)
print("DONE")
