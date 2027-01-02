"""Referee B, pull request 372: exact tests of Portion -> Trim -> Cover -> reference, and mutants.

Own code, standard library only.  Objects rebuilt from the Lean definitions as read:
  height q B x = B*(x/B)^q, slope q s = q*s^(q-1), depth a = 3/10*(1+1/a)+1/100,
  Portion q B P Q w: P <= lo, hi <= P+1, Q <= height(lo), height(hi) <= Q+1, lo <= hi,
      slope(x/B) in [2/3,1] for x in [lo,hi], lo + depth(slope(lo/B)) <= hi,
  beginAt = natceil(b*(lo-P)), endAt = natfloor(b*(hi-P)),
  Trim: u<=v, v<=b, b*lo <= b*P+u, b*P+v <= b*hi, b*depth(a)-2 <= v-u,
  Cover (368): Row q P B b, 10000 <= b*B, v <= b, Block (slope band on every unit of Ico u v),
      low: b*Q <= height q (bB) (bP+r), high: height q (bB) (bP+r+1) <= bQ+b  (r in Ico u v),
  reference: lo/B in [P/B,(P+1)/B], (lo/B)^q in [Q/B,(Q+1)/B], slope(lo/B) in [2/3,1].
Every decision is exact: powers compared through integer/rational powers, depth(a) through
the rational comparisons derived in FIRST/CHECK.
"""
import random
import sys
from fractions import Fraction as Fr
from math import floor, ceil, isqrt

THREE2, TWO3 = "3/2", "2/3"
random.seed(372)


def icbrt(n):
    lo, hi = 0, 1
    while hi ** 3 <= n:
        hi *= 2
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** 3 <= n:
            lo = m
        else:
            hi = m
    return lo


def h_ge(q, B, x, Y):
    """height q B x >= Y, exactly (x >= 0)."""
    if Y <= 0:
        return True
    if q == THREE2:               # height = sqrt(x^3/B)
        return Fr(x) ** 3 / B >= Fr(Y) ** 2
    return B * Fr(x) ** 2 >= Fr(Y) ** 3   # height = cbrt(B x^2)


def h_le(q, B, x, Y):
    if Y < 0:
        return False
    if q == THREE2:
        return Fr(x) ** 3 / B <= Fr(Y) ** 2
    return B * Fr(x) ** 2 <= Fr(Y) ** 3


def h_floor(q, B, x):
    if q == THREE2:
        r = Fr(x) ** 3 / B
    else:
        r = B * Fr(x) ** 2
    n = floor(r)
    return isqrt(n) if q == THREE2 else icbrt(n)


def slope_in(q, s):
    """slope q s in [2/3,1]  (s = x/B > 0)."""
    if q == THREE2:
        return Fr(16, 81) <= s <= Fr(4, 9)
    return Fr(8, 27) <= s <= 1


def depth_sign(q, s, R):
    """sign of depth(slope q s) - R, exactly."""
    c = Fr(R) - Fr(31, 100)
    if c <= 0:
        return 1
    if q == THREE2:   # depth = 31/100 + (1/5)/sqrt(s)
        d = Fr(1, 25) - c * c * s
    else:             # depth = 31/100 + (9/20) s^(1/3)
        d = Fr(9, 20) ** 3 * s - c ** 3
    return (d > 0) - (d < 0)


def depth_float(q, s):
    if q == THREE2:
        return 0.31 + 0.2 / float(s) ** 0.5
    return 0.31 + 0.45 * float(s) ** (1 / 3)


def is_portion(q, B, P, Q, lo, hi, drop=()):
    if "left" not in drop and not (P <= lo):
        return False
    if "right" not in drop and not (hi <= P + 1):
        return False
    if "bottom" not in drop and not h_ge(q, B, lo, Q):
        return False
    if "top" not in drop and not h_le(q, B, hi, Q + 1):
        return False
    if not lo <= hi:
        return False
    # slope is monotone in x, so the band on [lo,hi] is the band at both ends
    if "slopes" in drop:
        if not slope_in(q, Fr(lo) / B):
            return False
    elif not (slope_in(q, Fr(lo) / B) and slope_in(q, Fr(hi) / B)):
        return False
    if "wide" in drop:
        return hi - lo >= Fr(1, 2)
    return depth_sign(q, Fr(lo) / B, hi - lo) <= 0


def trim_uv(b, P, lo, hi, outward=False):
    X, Z = b * (lo - P), b * (hi - P)
    if outward:
        return floor(X), ceil(Z)
    return max(ceil(X), 0), max(floor(Z), 0)


def trim_ok(q, B, b, P, lo, hi, u, v, slack=2):
    """Trim with the length constant `slack` (2 in the Lean text)."""
    fails = []
    if not u <= v:
        fails.append("ordered")
    if not v <= b:
        fails.append("stop")
    if not b * lo <= b * P + u:
        fails.append("left")
    if not b * P + v <= b * hi:
        fails.append("right")
    # b*depth(a) - slack <= v-u  <=>  depth(a) <= (v-u+slack)/b
    if depth_sign(q, Fr(lo) / B, Fr(v - u + slack, b)) > 0:
        fails.append("length")
    return fails


def cover_ok(q, B, b, P, Q, u, v, closed=False):
    fails = []
    if not (0 < b and b <= B and Fr(B, 8) <= P and P + 1 <= B):
        fails.append("row")
    if not 10000 <= b * B:
        fails.append("size")
    if not v <= b:
        fails.append("last")
    m = b * B
    rng = range(u, v + 1) if closed else range(u, v)
    for r in rng:
        k = b * P + r
        if not (slope_in(q, Fr(k, m)) and slope_in(q, Fr(k + 1, m))):
            fails.append("slopes")
            break
    for r in rng:
        if not h_ge(q, m, b * P + r, b * Q):
            fails.append("low")
            break
    for r in rng:
        if not h_le(q, m, b * P + r + 1, b * Q + b):
            fails.append("high")
            break
    return fails


def reference_ok(q, B, P, Q, lo):
    z = Fr(lo) / B
    ok1 = Fr(P, B) <= z <= Fr(P + 1, B)
    # z^q in [Q/B,(Q+1)/B]  <=>  Q <= height(lo) <= Q+1
    ok2 = h_ge(q, B, lo, Q) and h_le(q, B, lo, Q + 1)
    return ok1 and ok2 and slope_in(q, z)


def rand_portion(q, B, tie_b=None, tight=False, tries=4000):
    """A random Portion at scale B; tie_b forces endpoints on the 1/tie_b grid sometimes."""
    smin, smax = (Fr(16, 81), Fr(4, 9)) if q == THREE2 else (Fr(8, 27), Fr(1))
    for _ in range(tries):
        if tight:
            # lo/B a rational square (3/2) or cube (2/3): depth rational, width exactly depth
            den = random.randint(20, 400)
            if q == THREE2:
                t = Fr(random.randint(int(den * 4 / 9) + 1, int(den * 2 / 3)), den)
                s = t * t
                d = Fr(31, 100) + Fr(1, 5) / t
            else:
                t = Fr(random.randint(int(den * 2 / 3) + 1, den), den)
                s = t ** 3
                d = Fr(31, 100) + Fr(9, 20) * t
            lo = B * s
            hi = lo + d
        else:
            P0 = random.randint(int(B * smin), int(B * smax))
            if tie_b and random.random() < 0.5:
                lo = P0 + Fr(random.randint(0, tie_b // 4), tie_b)
            else:
                lo = P0 + Fr(random.randint(0, 10 ** 6), 10 ** 6 * random.randint(3, 9))
            if tie_b and random.random() < 0.5:
                k = random.randint(0, tie_b)
                hi = P0 + Fr(k, tie_b)
            else:
                hi = lo + Fr(61, 100) + Fr(random.randint(0, 10 ** 6), 10 ** 6) * Fr(39, 100)
        P = floor(lo)
        if not (Fr(B, 8) <= P and P + 1 <= B):
            continue
        Q = h_floor(q, B, lo)
        if is_portion(q, B, P, Q, lo, hi):
            return P, Q, lo, hi
    return None


def main():
    out = []
    pr = out.append
    stats = {}
    worst = {}
    nport = 0
    for q in (THREE2, TWO3):
        for (B, blist) in ((300, [40, 41, 50, 60]), (1000, [10, 11, 12, 16, 37, 50, 64, 100, 999, 1000]),
                           (2500, [4, 5, 7, 8, 9, 13, 30]), (10007, [4, 6, 97, 1001, 10007])):
            for b in blist:
                for mode in ("plain", "tie", "tight"):
                    for _ in range(25):
                        pt = rand_portion(q, B, tie_b=b if mode == "tie" else None, tight=(mode == "tight"))
                        if pt is None:
                            continue
                        P, Q, lo, hi = pt
                        nport += 1
                        u, v = trim_uv(b, P, lo, hi)
                        f1 = trim_ok(q, B, b, P, lo, hi, u, v)
                        f2 = cover_ok(q, B, b, P, Q, u, v) if b <= B and b * B >= 10000 else ["hyp"]
                        f3 = reference_ok(q, B, P, Q, lo)
                        key = (q, "trim:" + ",".join(f1) if f1 else "trim ok")
                        stats[key] = stats.get(key, 0) + 1
                        if f2 != ["hyp"]:
                            key = (q, "cover:" + ",".join(f2) if f2 else "cover ok")
                            stats[key] = stats.get(key, 0) + 1
                        key = (q, "reference ok" if f3 else "reference FAIL")
                        stats[key] = stats.get(key, 0) + 1
                        X, Z = b * (lo - P), b * (hi - P)
                        tl, tr = X == ceil(X), Z == floor(Z)
                        key = (q, "ties left/right/both", tl, tr)
                        stats[key] = stats.get(key, 0) + 1
                        # exact loss: (v-u) - b*(hi-lo) in (-2,0]; record min over cases
                        loss = b * (hi - lo) - (v - u)
                        assert 0 <= loss < 2, (q, B, b, lo, hi)
                        if tl and tr:
                            assert loss == 0
                        worst[q] = max(worst.get(q, Fr(0)), loss)
                        # the Lean length inequality is in fact strict
                        if depth_sign(q, Fr(lo) / B, Fr(v - u + 2, b)) >= 0:
                            stats[(q, "length EQUALITY or fail")] = stats.get((q, "length EQUALITY or fail"), 0) + 1
    pr(f"portions tested: {nport}")
    for k in sorted(stats, key=str):
        pr(f"  {k}: {stats[k]}")
    for q in worst:
        pr(f"  largest rounding loss b(hi-lo)-(v-u) seen, q={q}: {float(worst[q]):.6f} (< 2 required)")
    print("\n".join(out))


if __name__ == "__main__":
    main()
