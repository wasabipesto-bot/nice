"""Auditor's independent exact check of the F5C design (PR 18 marginals) for 20 <= b <= 300.

Reads the definitions as written in F5C/Design.lean and F5C/Interior.lean (not the prover's scripts):
  dd = p (p odd) else 2p, p = b-1; gg(k') = gcd(3k', dd^2/p); csz = dd^2/(gg*p);
  u^(k')_c = #{i < p*r : p does not divide i, floor((p+1) i/(p r)) = c} / ((p-1) r)   (floor law, uk_band)
  uu = (2 u1 + u2)/3; Q = 5/b - 3 uu_0; Abar; X = 10Q/17; Y = (Q-(1-s)X)/s; s = z - 3/20
  A*_0 = X, A*_c = (Abar_c - s(1-Y)/(p-1))/(1-s); A' = (Abar - (1-s)A*)/s; A_l = A' + (1/20)(e_{l-1} - w)
  IC(b): for c < p: 1/(2(p-1)) <= A*_c and for 1 <= l <= p: 1/(2(p-1)) <= A_l,c
Also the old (conj5f) design's A* for comparison: A*_0 = Q/(2(1-t1)), A*_c uniform on c != 0 (old IC).
"""
from fractions import Fraction as F
from math import gcd
import sys


def ceil_div(a, b):
    return -((-a) // b)


def bin_count(p, r, c):
    # integers i in [0, p r) with floor((p+1) i / (p r)) = c, minus multiples of p
    lo = ceil_div(c * p * r, p + 1)
    hi = min(ceil_div((c + 1) * p * r, p + 1), p * r)
    if hi <= lo:
        return 0
    n = hi - lo
    mult = (hi - 1) // p - (lo - 1) // p if lo > 0 else (hi - 1) // p + 1
    return n - mult


def design(b):
    p = b - 1
    dd = p if p % 2 == 1 else 2 * p
    u = {}
    for kp in (1, 2):
        g = gcd(3 * kp, dd * dd // p)
        r = dd * dd // (g * p)
        assert dd * dd % (g * p) == 0 and p <= 3 * r
        cnt = [bin_count(p, r, c) for c in range(p + 1)]
        assert sum(cnt) == (p - 1) * r
        u[kp] = [F(x, (p - 1) * r) for x in cnt]
    uu = [(2 * u[1][c] + u[2][c]) / 3 for c in range(p + 1)]
    assert uu[0] == uu[p]
    N1 = 5 * p // 4
    sig = F(3, 20) / (N1 + F(1, 4))
    eps0 = sig / F(4) ** (b + 2)
    t0 = lambda j: F(3, 20) + j * sig + eps0 * (F(4) ** j - 1)
    z = t0(p)
    s = z - F(3, 20)
    w = {l: (t0(l) - t0(l - 1)) / s for l in range(1, p + 1)}
    Q = F(5, b) - 3 * uu[0]
    Abar = [Q] + [(F(5, b) - 3 * uu[c]) / 2 for c in range(1, p)]
    X = 10 * Q / 17
    Y = (Q - (1 - s) * X) / s
    Ast = [X] + [(Abar[c] - s * (1 - Y) / (p - 1)) / (1 - s) for c in range(1, p)]
    Apr = [(Abar[c] - (1 - s) * Ast[c]) / s for c in range(p)]
    floor_ = F(1, 2 * (p - 1))
    minA = min(Ast)
    minAl = min(Apr[c] + F(1, 20) * ((1 if c == l - 1 else 0) - w[c + 1])
                for l in range(1, p + 1) for c in range(p))
    # old design (conj5f): A*_0 = Q/(2(1-t1)) = X, A*_c uniform (1-X)/(p-1)
    oldAst = [X] + [(1 - X) / (p - 1)] * (p - 1)
    oldApr = [(Abar[c] - (1 - s) * oldAst[c]) / s for c in range(p)]
    oldminAl = min(oldApr[c] + F(1, 20) * ((1 if c == l - 1 else 0) - w[c + 1])
                   for l in range(1, p + 1) for c in range(p))
    old_ok = min(oldAst) >= floor_ and oldminAl >= floor_
    checks = dict(
        sum_Ast=sum(Ast) == 1, sum_Apr=sum(Apr) == 1,
        Apr_is_central=(Apr[0] == Y and all(Apr[c] == (1 - Y) / (p - 1) for c in range(1, p))),
        s_lo=s >= F(237, 2000), s_hi=s <= F(1, 8),
        w_ok=max((p - 1) * w[l] for l in range(1, p + 1)) <= F(67, 64),
        IC_new=(minA >= floor_ and minAl >= floor_),
    )
    ratio = min(minA, minAl) / floor_
    return checks, float(ratio), old_ok, float(s)


def main():
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    fails, old_exc = [], []
    worst = (9.0, None)
    for b in range(lo, hi + 1):
        ch, ratio, old_ok, s = design(b)
        if not all(ch.values()):
            fails.append((b, {k: v for k, v in ch.items() if not v}))
        if not old_ok:
            old_exc.append(b)
        if ratio < worst[0]:
            worst = (ratio, b)
    print(f"bases {lo}..{hi}: new-design check failures: {fails if fails else 'none'}")
    print(f"min over bases of (min state probability)/(1/(2(p-1))): {worst[0]:.6f} at b = {worst[1]}")
    print(f"old (conj5f uniform-tail) IC fails at {len(old_exc)} bases: {old_exc}")


if __name__ == "__main__":
    main()
