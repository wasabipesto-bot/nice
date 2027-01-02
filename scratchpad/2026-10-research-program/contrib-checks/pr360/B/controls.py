"""Referee B, pull request 360: the controls the notes report (30 shared endpoints, 30 non-strict failures,
355 sampled portions: 95 fast-only, 119 slow-only, 5 at the split; 2,048 masks), rebuilt from the notes'
description in exact rationals, plus the abstract mutants of FCSpan (exact instances).
"""
from fractions import Fraction as Q
from math import floor
import random

H = Q(1, 2)


def nfloor(x):
    return floor(x)


# ---- 30 shared endpoints: two spans of width > 1/2 meeting at an integer; and the weak-width failure
shared = fails = 0
for k in range(30):
    s_lo, s_hi, t_lo, t_hi = k + Q(1, 5), Q(k + 1), Q(k + 1), k + 1 + Q(3, 5)
    fits_s = s_lo + H < s_hi and s_hi <= nfloor(s_lo) + 1
    fits_t = t_lo + H < t_hi and t_hi <= nfloor(t_lo) + 1
    if fits_s and fits_t and s_hi <= t_lo and nfloor(s_lo) < nfloor(t_lo):
        shared += 1
    # weak widths: [k, k+1/2] and [k+1/2, k+1], both weakly wide, share the floor k
    a_lo, a_hi, c_lo, c_hi = Q(k), k + H, k + H, Q(k + 1)
    weak = a_lo + H <= a_hi and c_lo + H <= c_hi and a_hi <= nfloor(a_lo) + 1 and c_hi <= nfloor(c_lo) + 1
    if weak and a_hi <= c_lo and not (nfloor(a_lo) < nfloor(c_lo)):
        fails += 1
print("shared endpoints passing:", shared, " weak-width failures of `ordered`:", fails)


# ---- sampled portions at rational t = j/m
def sample(b, m):
    out = []
    j = -((-m) // 2)
    while Q(j, m) < Q(199, 200):
        t = Q(j, m)
        j += 1
        if t < Q(2, 3):
            p, tl, th, a = 2, H, Q(2, 3), Q(3, 2) * t
        else:
            p, tl, th, a = 3, Q(2, 3), Q(199, 200), Q(2, 3) / t
        f, s = b * t ** p, b * t ** (5 - p)
        k, l = nfloor(f), nfloor(s)
        if not (b * tl ** p <= k and k + 1 <= b * th ** p):
            continue
        fb, sb = (f == k), (s == l)
        if not (fb or sb):
            continue
        g = f + Q(31, 100) + Q(3, 10) / a
        if g > k + 1:
            continue
        if b ** p * (g / b) ** (5 - p) > (l + 1) ** p:     # slow end above l + 1
            continue
        # spans: fast [f, g), slow [s, S(g)); strict half widths checked through p-th powers
        assert g - f > H and b ** p * (g / b) ** (5 - p) > (s + H) ** p
        sq, cb = (f, s) if p == 2 else (s, f)
        assert sq - cb >= 1 and 0 <= nfloor(cb) < nfloor(sq) < b
        out.append(dict(piece=p, k=k, D2=nfloor(sq), D3=nfloor(cb), fast=fb, slow=sb, split=(t == Q(2, 3))))
    return out


tot = fo = so = sp = masks = worst = 0
rnd = random.Random(360)
for b, m in ((10800, 180), (14400, 120), (27000, 300), (43200, 360), (64000, 400), (108000, 600),
             (216000, 600), (1000000, 1000)):
    rows = sample(b, m)
    D2 = [r["D2"] for r in rows]
    D3 = [r["D3"] for r in rows]
    assert len(set(D2)) == len(D2) and len(set(D3)) == len(D3)
    tot += len(rows)
    fo += sum(r["fast"] and not r["slow"] for r in rows)
    so += sum(r["slow"] and not r["fast"] for r in rows)
    sp += sum(r["split"] for r in rows)
    letters = sorted(set(D2) | set(D3))
    pick = rnd.sample(letters, 8)
    for mask in range(256):
        D = {pick[i] for i in range(8) if mask >> i & 1}
        lost = sum(r["D2"] in D or r["D3"] in D for r in rows)
        assert lost <= 2 * len(D)
        worst = max(worst, lost - len(D))
        masks += 1
    print(b, m, "portions", len(rows), "both boundaries", sum(r["fast"] and r["slow"] for r in rows))
print("total", tot, "fast-only", fo, "slow-only", so, "split", sp, "masks", masks)

# ---- abstract mutants of FCSpan (exact instances)
# M-top: Fits without `top`: span [1/5, 13/10] is wide, x = 11/10 has floor 1 != digit 0
lo, hi, x = Q(1, 5), Q(13, 10), Q(11, 10)
print("M-top (constant_digit without top) fails:", lo + H < hi and nfloor(x) != nfloor(lo))
# M-gap: s.lo + 1 <= t.lo weakened to s.lo + 1/2 < t.lo: s.lo = 0, t.lo = 3/5 share digit 0
print("M-gap (gap with 1 -> 1/2) fails:", 0 + H < Q(3, 5) and nfloor(Q(0)) == nfloor(Q(3, 5)))


# M-b: slow_width at b = 5000: a Model with a = 2/3, eps = 16/b, F = a + eps, r = 1/10,
# Y piecewise linear through (0,0), (r, a r + eps), (r + D, a (r + D) - eps), (1, a - eps), D = depth(F r)
def depth(s):
    return Q(31, 100) + Q(3, 10) / s


def slow_width_instance(b):
    a, e = Q(2, 3), Q(16, b)
    F = a + e
    r = Q(1, 10)
    D = depth(F)
    pts = [(Q(0), Q(0)), (r, a * r + e), (r + D, a * (r + D) - e), (Q(1), a - e)]
    # Model fields: slopes in [2/3,1]; |F - a| <= e; Y strictly increasing; Y1 <= Y0 + 1; affine within e at
    # breakpoints (piecewise linear, so everywhere); r + D <= 1
    ok = (Q(2, 3) <= F <= 1 and abs(F - a) <= e and all(p[1] < q[1] for p, q in zip(pts, pts[1:]))
          and pts[-1][1] <= pts[0][1] + 1 and all(abs(y - (pts[0][1] + a * t)) <= e for t, y in pts)
          and r + D <= 1)
    concl = pts[1][1] + H < pts[2][1]
    return ok, concl, pts[2][1] - pts[1][1]


for b in (5000, 5876, 5877, 7200, 10000):
    ok, concl, span = slow_width_instance(b)
    print("slow_width instance b=%d: hypotheses hold %s, conclusion %s, slow span %.10f" % (b, ok, concl, span))
# exact threshold: 2 e^2 + (122/75) e - 1/225 = 0 ; b* = 16/e
import decimal
decimal.getcontext().prec = 50
Dm = decimal.Decimal
A, B, C = Dm(2), Dm(122) / 75, -Dm(1) / 225
eps = (-B + (B * B - 4 * A * C).sqrt()) / (2 * A)
print("slow_width construction: conclusion fails iff b <= b* =", 16 / eps)
# the contribution's own margin: a d(a) - 3 eps > 1/2 at a = 2/3 iff 48/b < 1/150 iff b > 7200
print("a d(a) at a=2/3:", Q(2, 3) * depth(Q(2, 3)), " minus 48/10000:", Q(2, 3) * depth(Q(2, 3)) - Q(48, 10000))
print("within-pair: min t^2(1-t) on piece 1 =", Q(1, 8), "; on piece 2 =", Q(199, 200) ** 2 / 200,
      "; b(199/200)^2/200 >= 1 iff b >=", 200 * Q(200, 199) ** 2, "=", float(200 * Q(200, 199) ** 2))
print("threshold =", (700 * (10000 ** 2) ** 4) ** 2, "; 615/1000 - 2*3/10 =", Q(615, 1000) - 2 * Q(3, 10))
w = Q(2, 5) * (Q(4, 9) - Q(1, 4)) + Q(19, 50) * (Q(8, 27) - Q(1, 8)) \
    + Q(2, 5) * (Q(199, 200) ** 3 - Q(8, 27)) + Q(19, 50) * (Q(199, 200) ** 2 - Q(4, 9))
print("358 weight sum:", w, "=", float(w), "; minus 100/K at K=10000:", float(w - Q(1, 100)))
