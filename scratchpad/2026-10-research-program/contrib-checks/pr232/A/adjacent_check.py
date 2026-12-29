"""Referee A, pull request 232: an independent exact check of `adjacent` (as a measure on the 2q shared
letters, per lower root), of Z = short mass - long mass against 0 <= Z <= M_j and the slack, and of the
mutant 'last-pair survival imposed before comparing'.  Objects built from O §2 and §3.2/§3.4 (CRT words,
refresh of the top l pairs in their classes), not from the contributed script or the Lean code.
Standard library only; the total enumeration is bounded before it starts."""
from fractions import Fraction as Q
from collections import defaultdict

LIMIT = 3_000_000

def weight(path, p, R):
    cnt = {}
    for a in path:
        cnt[a % R] = cnt.get(a % R, 0) + 1
    if 0 in path or len(set(path)) < len(path) or (cnt and max(cnt.values()) > p // 2):
        return Q(0)
    w = Q(1)
    for c, v in cnt.items():
        m = p - (1 if c == 0 else 0)
        for t in range(v):
            w *= Q(p, m - t)
    return w

def rep(p, R, d, y, e):
    return R**d * ((pow(R**d, -1, p**d) * pow(y, e, p**d)) % p**d)

def refreshed_paths(p, R, d, w, l, y):
    """All p^l x p^l refreshed (square, cube) word pairs at depth d, width w; yields digit paths."""
    b = p * R
    r = d - w
    lows, ups = [], []
    for e in (2, 3):
        v = rep(p, R, d, y, e)
        lows.append(v % b**r)
        ups.append(v // b**r)
    step = b**(w - l) * R**l
    cols = []
    for e in range(2):
        cols.append([lows[e] + b**r * ((ups[e] + a * step) % b**w) for a in range(p**l)])
    for v2 in cols[0]:
        d2 = [v2 // b**t % b for t in range(d)]
        for v3 in cols[1]:
            d3 = [v3 // b**t % b for t in range(d)]
            yield tuple(x for t in range(d) for x in (d2[t], d3[t]))

def case(p, R, j, n, m, m2, a0):
    b = p * R
    i, q, h = j + n + 1, j + n, n + 1
    assert h <= m <= i and n <= m2 <= q
    cost = p**(j - 1) * (p**(2 * h) + p**(2 * n))
    assert cost <= LIMIT, cost
    eq_all = True; mut_differs = 0; zs = []; slack_pos = 0; slack_ok = True; bounds_ok = True
    for y in range(a0 % p, p**j, p):
        pre = tuple(x for t in range(j) for x in
                    (rep(p, R, j, y, 2) // b**t % b, rep(p, R, j, y, 3) // b**t % b))
        Mj = weight(pre, p, R)
        muL = defaultdict(Q); muM = defaultdict(Q); muS = defaultdict(Q)
        longmass = Q(0)
        for path in refreshed_paths(p, R, i, m, h, y):
            assert path[:2 * j] == pre
            s = path[:2 * q]
            muL[s] += weight(s, p, R) / p**(2 * h)
            wf = weight(path, p, R) / p**(2 * h)
            muM[s] += wf
            longmass += wf
        for path in refreshed_paths(p, R, q, m2, n, y):
            assert path[:2 * j] == pre
            muS[path] += weight(path, p, R) / p**(2 * n)
        keys = set(muL) | set(muS)
        if any(muL[k] != muS[k] for k in keys):
            eq_all = False
        if any(muM[k] != muS[k] for k in keys):
            mut_differs += 1
        shortmass = sum(muS.values())
        Z = shortmass - longmass
        zs.append(Z)
        if not (0 <= Z <= Mj):
            bounds_ok = False
        cnt = {}
        for x in pre:
            cnt[x % R] = cnt.get(x % R, 0) + 1
        if all(cnt.get(c, 0) + 2 * (n + 1) <= p // 2 for c in range(R)):
            slack_pos += Mj > 0
            if Z != 0:
                slack_ok = False
    print((p, R, j, n, m, m2, a0), "adjacent equal on every root:", eq_all,
          "| mutant differs on", mut_differs, "roots | 0<=Z<=M_j:", bounds_ok,
          "| roots with loss", sum(1 for z in zs if z > 0),
          "| slack roots (M_j>0)", slack_pos, "Z=0 there:", slack_ok,
          "| mean Z", sum(zs) / p**(j - 1), flush=True)

for c in ((5, 4, 2, 1, 2, 2, 2), (5, 4, 2, 1, 3, 2, 2), (5, 6, 2, 1, 4, 1, 2), (7, 4, 2, 1, 2, 1, 2),
          (5, 3, 1, 0, 1, 0, 2), (13, 4, 1, 1, 2, 2, 2), (5, 6, 1, 2, 3, 2, 2),
          (5, 4, 2, 1, 2, 2, 3), (7, 6, 2, 1, 3, 2, 3), (7, 1, 1, 0, 1, 0, 2), (11, 3, 1, 1, 2, 2, 4)):
    case(*c)
print("done")
