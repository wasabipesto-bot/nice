"""Referee B, PR 296: mutants (exact rationals), the falling-factorial grid, written from the recorded text."""
import sys
from fractions import Fraction as F
from math import ceil

LIMIT = 3_000_000
work = 0


def tick(n=1):
    global work
    work += n
    if work > LIMIT:
        print("SIZE LIMIT"); sys.exit(2)


def fl(x):
    return x.numerator // x.denominator


def letters(b, d, x):
    return tuple(fl(b ** (k + 1) * x) - b * fl(b ** k * x) for k in range(d))


def frac(x):
    return x - fl(x)


def dist(B, x):
    y = B * x
    lo = fl(y)
    return min(y - lo, lo + 1 - y) / B


def unst(b, d, q, t, h, nlet=None):
    nlet = d if nlet is None else nlet
    return letters(b, nlet, t ** q) != letters(b, nlet, (t + h) ** q)


def toy_g(b, d, s):
    g = None
    for gg in range(0, 4 * d + 4):
        if F(b) ** (s - d - gg) >= 4:
            g = gg
    return g


print("== M0: the notes' witness b = d = 3, t = 142/239, m = 1 (B = 3, R = 9), toy width 1/9")
b, d, t = 3, 3, F(142, 239)
for s in (3, 5, 6):
    h = F(1, b ** s)
    u = t + h
    print(" s=%d:" % s, "sq", letters(b, d, t * t), "->", letters(b, d, u * u),
          " cube", letters(b, d, t ** 3), "->", letters(b, d, u ** 3),
          " dist(frac(9t^2))=%s dist(frac(9t^3))=%s vs 1/9" % (dist(3, frac(9 * t * t)), dist(3, frac(9 * t ** 3))),
          " W4=4Rh=%s" % (4 * 9 * h))

print("== M1: s = d and s = 2d-1 with the toy width fixed at its s = 2d value; also containment in W4 = 4Rh")
for b in (2, 3, 4, 5, 7, 10):
    for d in (2, 3, 4):
        if b ** d > 20000:
            continue
        g = toy_g(b, d, 2 * d)
        if g is None:
            continue
        m = d // 2
        B, R = b ** m, b ** (d - m)
        rho = F(1, b ** (m + g))
        for s in (d, 2 * d - 1, 2 * d):
            h = F(1, b ** s)
            N = F(4 * b ** d + 1, 1)
            pts = [F(j, 1) / N for j in range(ceil(N / 2), ceil(3 * N / 4))]
            nf = nout = nW = 0
            first = None
            for t in pts:
                tick(2)
                fq = [q for q in (2, 3) if unst(b, d, q, t, h)]
                if fq:
                    nf += 1
                    if not any(dist(B, frac(R * t ** q)) <= rho for q in (2, 3)):
                        nout += 1
                        first = first or t
                    if any(dist(B, frac(R * t ** q)) > 4 * R * h for q in fq):
                        nW += 1
            print(" b=%d d=%d m=%d g=%d s=%d: #sample %d #fail %d outside rho-toy strip %d (first t=%s) outside W4 %d"
                  % (b, d, m, g, s, len(pts), nf, nout, first, nW))

print("== M2/M3: exact right-endpoint hits (t + h)^q = a/b^d; open window and strict carry both miss them")
cnt = dict(cases=0, closed_unstable=0, open_stable=0, strict_none=0, in_W4=0, dist_eq_W4=0)
examples = []
for b in (2, 3, 4, 5, 6, 7, 10):
    for d in (2, 3, 4, 5, 6):
        if b ** d > 10 ** 6:
            continue
        for q in (2, 3):
            e = d // q
            if e == 0:
                continue
            for k in range(1, b ** e):
                r = F(k, b ** e)
                h = F(1, b ** (2 * d))
                t = r - h
                if not (F(1, 2) <= t < F(3, 4)):
                    continue
                tick(4)
                cnt['cases'] += 1
                a = r ** q * b ** d
                assert a.denominator == 1
                closed = unst(b, d, q, t, h)
                cnt['closed_unstable'] += closed
                # open window [t, t+h): floor(b^d u^q) for u < t+h is at most a - 1; equal to floor at t?
                open_stable = fl(b ** d * t ** q) == a - 1
                cnt['open_stable'] += open_stable
                strict = any(b ** d * t ** q < aa < b ** d * r ** q for aa in range(fl(b ** d * t ** q), fl(b ** d * r ** q) + 2))
                cnt['strict_none'] += (not strict)
                m = d // 2
                B, R = b ** m, b ** (d - m)
                dd = dist(B, frac(R * t ** q))
                cnt['in_W4'] += dd <= 4 * R * h
                cnt['dist_eq_W4'] += dd == 4 * R * h
                if len(examples) < 4:
                    examples.append((b, d, q, str(t), str(r)))
print(" ", cnt)
print("  examples (b,d,q,t,t+h):", examples)

print("== M4: one power only: points with a cube change, no square change, whose square coordinate is NOT in the strip")
tot = dict(cube_only=0, sq_only=0, cube_only_sq_out=0, sq_only_cube_out=0)
ex = None
for b in (2, 3, 4, 5, 7, 10):
    for d in (2, 3, 4):
        if b ** d > 20000:
            continue
        g = toy_g(b, d, 2 * d)
        if g is None:
            continue
        m = d // 2
        B, R = b ** m, b ** (d - m)
        rho = F(1, b ** (m + g))
        h = F(1, b ** (2 * d))
        N = F(4 * b ** d + 1, 3)
        for j in range(ceil(N / 2), ceil(3 * N / 4)):
            t = F(j) / N
            tick(2)
            u2, u3 = unst(b, d, 2, t, h), unst(b, d, 3, t, h)
            if u3 and not u2:
                tot['cube_only'] += 1
                if dist(B, frac(R * t * t)) > rho:
                    tot['cube_only_sq_out'] += 1
                    ex = ex or (b, d, str(t))
            if u2 and not u3:
                tot['sq_only'] += 1
                if dist(B, frac(R * t ** 3)) > rho:
                    tot['sq_only_cube_out'] += 1
print(" ", tot, "first cube-only witness with square coordinate outside:", ex)

print("== M5: letters k < d-1 only: failures at depth d that the mutant calls stable (it is not the record's event)")
for b, d in ((3, 3), (10, 3), (2, 4)):
    h = F(1, b ** (2 * d))
    N = F(10 * b ** d + 7, 3)
    full = mut = 0
    for j in range(ceil(N / 2), ceil(3 * N / 4)):
        t = F(j) / N
        tick(2)
        f1 = any(unst(b, d, q, t, h) for q in (2, 3))
        f2 = any(unst(b, d, q, t, h, d - 1) for q in (2, 3))
        full += f1
        mut += f1 and not f2
        assert not (f2 and not f1)
    print(" b=%d d=%d: #fail(d letters) %d, of which stable under d-1 letters %d" % (b, d, full, mut))

print("== M6: t allowed up to 1 (u may exceed 1): containment in W4 = 4Rh with the Lean letters")
for b, d, s in ((2, 2, 2), (2, 3, 6), (3, 2, 2), (3, 3, 6), (10, 2, 4), (2, 1, 2)):
    h = F(1, b ** s)
    N = F(997)
    bad = n = over1 = 0
    m = d // 2
    B, R = b ** m, b ** (d - m)
    for j in range(ceil(3 * N / 4), int(N) + 1):
        t = F(j) / N
        tick(2)
        for q in (2, 3):
            if (t + h) ** q >= 1:
                over1 += 1
            if unst(b, d, q, t, h):
                n += 1
                if dist(B, frac(R * t ** q)) > 4 * R * h:
                    bad += 1
    print(" b=%d d=%d s=%d: t in [3/4,1]: unstable slots %d, outside W4 %d, slots with (t+h)^q >= 1: %d" % (b, d, s, n, bad, over1))

print("== M7: the constant 4 of `powers` lowered")
# on [0,1]: (u^q - t^q)/(u - t) sup
best = {2: F(0), 3: F(0)}
for i in range(0, 101):
    for k in range(i + 1, 101):
        t, u = F(i, 100), F(k, 100)
        tick()
        for q in (2, 3):
            r = (u ** q - t ** q) / (u - t)
            best[q] = max(best[q], r)
print("  on 0<=t<u<=1 (grid 1/100): max (u^q-t^q)/(u-t): q=2 %s, q=3 %s" % (best[2], best[3]))
t, u = F(9, 10), F(1)
print("  constant 2, cube, t=9/10, u=1: u^3-t^3 = %s > 2(u-t) = %s: %s" % (u ** 3 - t ** 3, 2 * (u - t), u ** 3 - t ** 3 > 2 * (u - t)))
# end to end on I with a large h: distance / (R h) above 2 for a cube failure?
for b, d, s in ((2, 1, 2), (3, 1, 2), (2, 2, 3), (2, 2, 4)):
    h = F(1, b ** s)
    m = 0
    B, R = 1, b ** d
    mx = F(0); arg = None
    for j in range(500, 750):
        t = F(j, 1000)
        tick()
        for q in (2, 3):
            if unst(b, d, q, t, h):
                r = dist(B, frac(R * t ** q)) / (R * h)
                if r > mx:
                    mx, arg = r, (q, str(t))
    print("  b=%d d=%d s=%d (h=%s): max dist/(Rh) over failures, t=j/1000 in I: %s = %.4f at %s; exceeds 2: %s, exceeds 3: %s"
          % (b, d, s, h, mx, float(mx), arg, mx > 2, mx > 3))

print("== M8: normaliser: b^k <= 2^k (n)_k (5k<=b, 3b<=4n) and p_d >= 4^-d (d <= b//10, 3b <= 4n): full grid")
cnt_f = cnt_p = 0
fail_f = fail_p = 0
for b in range(2, 401):
    for n in range(ceil(3 * b / 4), b + 6):
        df = 1
        for k in range(0, b // 5 + 1):
            if k > 0:
                df *= (n - (k - 1))
            tick()
            cnt_f += 1
            if not b ** k <= 2 ** k * df:
                fail_f += 1
            if k % 2 == 0 and k // 2 <= b // 10:
                dd = k // 2
                cnt_p += 1
                if not 4 ** dd * df >= b ** k:
                    fail_p += 1
print("  factors: %d cases b<=400, all k<=b/5, n in [ceil(3b/4), b+5]: failures %d" % (cnt_f, fail_f))
print("  normalizer_lower: %d cases, all d<=b//10: failures %d" % (cnt_p, fail_p))
# boundary rows 5k = b at the least n, b up to 2000 (worst case: least n, largest k)
bad = 0
for b in range(5, 2001, 5):
    n = ceil(3 * b / 4)
    k = b // 5
    df = 1
    for j in range(k):
        df *= (n - j)
    tick(k)
    if not b ** k <= 2 ** k * df:
        bad += 1
print("  boundary 5k=b at n=ceil(3b/4), b<=2000: failures %d" % bad)
# room: the largest k with b^k <= 2^k (n)_k at n = ceil(3b/4)
roomrows = []
for b in (20, 100, 400, 1000):
    n = ceil(3 * b / 4)
    df, k = 1, 0
    while True:
        df2 = df * (n - k)
        if b ** (k + 1) <= 2 ** (k + 1) * df2:
            df, k = df2, k + 1
            tick()
        else:
            break
    roomrows.append((b, n, k, b // 5))
print("  room (b, n, largest k that holds, b//5):", roomrows)
# mutant 2b <= 4n
first = None
for b in range(2, 200):
    n = ceil(b / 2)
    for d in range(1, b // 10 + 1):
        df = 1
        for j in range(2 * d):
            df *= (n - j) if n - j > 0 else 0
        if not 4 ** d * df >= b ** (2 * d):
            first = first or (b, n, d, str(F(df, b ** (2 * d))), str(F(1, 4 ** d)))
print("  mutant 2b<=4n (n=ceil(b/2)): first failure of p_d >= 4^-d (b,n,d,p_d,4^-d):", first)
first = None
for b in range(2, 400):
    n = ceil(3 * b / 4)
    for d in range(1, b // 4 + 1):
        df = 1
        for j in range(2 * d):
            df *= max(n - j, 0)
        tick()
        if not 4 ** d * df >= b ** (2 * d):
            first = first or (b, n, d)
print("  mutant d<=b/4 (n=ceil(3b/4)): first failure (b,n,d):", first)

print("== M9: threshold exponent 1/gamma in `small` (d = 1): gamma = 1, eta = 1")
# pi^2 in [9.8696, 9.8697]
lo, hi = F(98696, 10000), F(98697, 10000)
thr = ceil(4 + 36 * hi)           # >= ceil(4 + 36 pi^2), the mutant threshold at gamma = 1
# 9 pi^2 * 4 / sqrt(thr) > 1  iff (36 pi^2)^2 > thr
print("  mutant threshold ceil(4+36pi^2) <= %d; (36 pi^2)^2 >= %s > %d: bound 9pi^2*4/sqrt(b) > 1 at b = %d: %s"
      % (thr, (36 * lo) ** 2, thr, thr, (36 * lo) ** 2 > thr))
print("work", work)
