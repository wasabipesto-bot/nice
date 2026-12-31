"""Referee A, pull request 296: own exact checks (standard library only; written from the definitions).

Exact rationals everywhere except section 6 (sizes), where floats are used for base-10 logarithms
(relative error below 1e-12; every figure there is stated to at most four decimals of an exponent).
"""
from fractions import Fraction as F
from math import floor, ceil, log10, log, pi, prod
import itertools

LIMIT = 200000  # size limit: at most this many grid points per section


def letter(b, k, x):  # Lean: floor(b^(k+1) x) - b*floor(b^k x)
    return floor(b ** (k + 1) * x) - b * floor(b ** k * x)


def digits(b, d, x):  # textbook first d fractional digits of x (x >= 0), floor convention
    out, y = [], x - floor(x)
    for _ in range(d):
        y = b * y
        out.append(floor(y))
        y -= floor(y)
    return out


def agrees(b, d, x, y):
    return all(letter(b, k, x) == letter(b, k, y) for k in range(d))


def close_to(B, delta, x):  # exists integer a with |x - a/B| <= delta
    a0 = floor(B * x)
    return any(abs(x - F(a, B)) <= delta for a in range(a0 - 1, a0 + 3))


def frac(x):
    return x - floor(x)


report = []

# 1. letter = textbook digit, for x in [0,1) and at x = 1, on b-adic rationals and others
n1 = 0
for b in (2, 3, 5, 10):
    for d in (1, 2, 3, 4):
        for num in range(0, b ** d + 1):
            for x in (F(num, b ** d), F(num, b ** d) + F(1, 7 * b ** (d + 2))):
                if x > 1:
                    continue
                assert [letter(b, k, x) for k in range(d)] == digits(b, d, x), (b, d, x)
                n1 += 1
report.append(f"1. letter k<d equals the textbook first d fractional digits (x in [0,1], b-adic hits incl.): {n1} cases")

# 2. carry: for x <= y in [0,1], not agrees => exists integer a, b^d x < a <= b^d y; and the converse
n2 = hit = per = 0
for b in (2, 3, 4):
    d = 3
    pts = sorted(set(F(i, b ** d * 4) for i in range(0, 4 * b ** d + 1)))
    for x, y in itertools.combinations_with_replacement(pts, 2):
        na = not agrees(b, d, x, y)
        ex = floor(b ** d * y) > floor(b ** d * x)  # some integer in (b^d x, b^d y]
        assert (not na) or ex, (b, x, y)
        if y < 1:
            assert na == ex, (b, x, y)
        elif na != ex:
            per += 1  # letters depend on fract only: y = 1 reads as 0.000...
        if na and (b ** d * y).denominator == 1 and floor(b ** d * x) == b ** d * y - 1:
            hit += 1  # the only integer is a = b^d y: the weak right inequality is needed
        n2 += 1
report.append(f"2. carry (and its converse) on {n2} ordered pairs; {hit} pairs where a = b^d y exactly (weak <= needed); converse fails only at y = 1: {per} pairs")

# 3. failed_digit / to_strip: closeTo(b^m, b^(d-m)(y-x), fract(b^(d-m) x)), wrap-around counted
n3 = wrap = 0
for b in (2, 3, 4):
    d = 3
    for m in (0, 1, 2, 3):
        B, R = b ** m, b ** (d - m)
        pts = [F(i, b ** d * 3) for i in range(0, 3 * b ** d + 1)]
        for x, y in itertools.combinations_with_replacement(pts, 2):
            if agrees(b, d, x, y):
                continue
            fx = frac(R * x)
            assert close_to(B, R * (y - x), fx), (b, m, x, y)
            if fx + R * (y - x) >= 1 and fx > 1 - F(1, B):
                wrap += 1  # the lattice point reached is a = B (the integer above)
            n3 += 1
report.append(f"3. failed_digit on {n3} pairs with a letter change; {wrap} of them reach the lattice point a = B (wrap-around)")

# 4. powers: 0 <= u^q - t^q <= C (u - t) on 0 <= t <= u <= 1: largest ratio seen
pts = [F(i, 64) for i in range(65)]
mx = {2: F(0), 3: F(0)}
for t, u in itertools.combinations(pts, 2):
    for q in (2, 3):
        mx[q] = max(mx[q], (u ** q - t ** q) / (u - t))
report.append(f"4. powers: largest (u^q - t^q)/(u - t) on a 1/64 mesh: q=2: {mx[2]}, q=3: {mx[3]} (sup 2 and 3; Lean uses 4)")

# 5. unstable containment on small grids, real windows [t, t+b^-s], width R*4*b^-s and the tight width
#    (the record's width rho = b^(-m-gamma d/2) is replaced by the width 4 R b^(-s) itself: what this leaves
#    untested is the inequality 4Rb^(-s) <= rho, checked separately in section 7)
n5 = fails = earlier = 0
for b, d in ((2, 4), (3, 3), (4, 3), (5, 3), (7, 3)):
    for s in (2 * d, 2 * d + 1, d):
        for m in (1, 2):
            B, R = b ** m, b ** (d - m)
            for N in (F(33), F(239, 2), F(257)):
                for xi in (F(0), F(-2, 3), F(1, 2), F(27)):
                    js = range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))
                    assert len(js) <= LIMIT
                    for j in js:
                        t = (j + xi) / N
                        e = F(1, b ** s)
                        u = t + e
                        unst = False
                        cov = False
                        for q in (2, 3):
                            # letters k<d constant on [t,u] iff floor(b^d x) constant (monotone powers)
                            ch = floor(b ** d * u ** q) != floor(b ** d * t ** q)
                            assert ch == (not agrees(b, d, t ** q, u ** q))
                            if ch:
                                unst = True
                                if not all(letter(b, k, t ** q) == letter(b, k, u ** q) for k in range(d - 1)):
                                    earlier += 1
                            if close_to(B, R * 4 * e, frac(R * t ** q)):
                                cov = True
                        if s >= 2 * d:
                            assert not unst or cov, (b, d, s, m, t)
                        elif unst and not cov:
                            fails += 1
                        n5 += 1
report.append(f"5. unstable => in a strip of width 4Rb^-s: {n5} sample points (s = 2d, 2d+1 and d); "
              f"prefix changes before the last letter: {earlier}; containment failures only at s = d: {fails}")

# 6. the notes' rejected-shortcut witness b = d = 3, t = 142/239, s = d, m = 1, toy width 1/9
t = F(142, 239)
u = t + F(1, 27)
w = [digits(3, 3, t ** 2), digits(3, 3, u ** 2), digits(3, 3, t ** 3), digits(3, 3, u ** 3)]
dist = [min(abs(frac(9 * t ** q) - F(a, 3)) for a in range(4)) for q in (2, 3)]
report.append(f"6. witness t=142/239: digits {w}; distances of fract(9t^q) to thirds {dist} (both > 1/9: {all(x > F(1, 9) for x in dist)})")

# 7. scale: b^(d-m)*4*b^(-s) <= b^(-m-gamma d/2) <=> 4 <= b^(s-d-gamma d/2); at s = 2d the exponent is d(1-gamma/2)
worst = []
for b in (2, 3):
    for d in range(1, 12):
        if not 16 <= b ** d:  # gamma = 1: 4 <= b^(d/2)
            worst.append((b, d, 1))
        if not 256 <= b ** (3 * d):  # gamma = 1/2: 4 <= b^(3d/4)
            worst.append((b, d, F(1, 2)))
report.append(f"7. scale at s = 2d fails only for small d: failing (b, d, gamma) for gamma in (1, 1/2), b in (2, 3), d <= 11: {worst}")

# 8. normaliser: b^k <= 2^k (n)_k  (k = 2d) under 3b <= 4n, d <= b//10; and two weakened variants
n8 = 0
for b in range(2, 161):
    for d in range(1, b // 10 + 1):
        for n in range(ceil(F(3 * b, 4)), b + 1):
            assert b ** (2 * d) <= 4 ** d * prod(n - j for j in range(2 * d))
            n8 += 1
fail_2b = None
for b in range(2, 161):
    for d in range(1, b // 10 + 1):
        n = ceil(F(2 * b, 4))
        if b ** (2 * d) > 4 ** d * prod(max(n - j, 0) for j in range(2 * d)):
            fail_2b = (b, d, n)
            break
    if fail_2b:
        break
fail_b4 = None
for b in range(2, 161):
    for d in range(1, b // 4 + 1):
        n = ceil(F(3 * b, 4))
        if b ** (2 * d) > 4 ** d * prod(max(n - j, 0) for j in range(2 * d)):
            fail_b4 = (b, d, n)
            break
    if fail_b4:
        break
# boundary 5k = b, k = 2d: d = b/10 exactly, smallest n
edge = [(b, b // 10, ceil(F(3 * b, 4)),
         float(F(4 ** (b // 10) * prod(ceil(F(3 * b, 4)) - j for j in range(2 * (b // 10))), b ** (2 * (b // 10)))))
        for b in (10, 20, 100, 160)]
report.append(f"8. normaliser p_d >= 4^-d on {n8} triples (2 <= b <= 160, 1 <= d <= b//10, ceil(3b/4) <= n <= b); "
              f"first failure with 2b <= 4n: {fail_2b}; with d <= b/4: {fail_b4}; 4^d p_d at 10d = b, n = ceil(3b/4): {edge}")

# 9. sizes (floats; log10 relative error < 1e-12)
L9 = log10(9 * pi ** 2)
inf_all = 500 * log10(16)
g = F(1, 501)
d_min = ceil(100 / g)
least_dmin = 1002 * (log10(4) + L9 / d_min)
least_dmax = 1002 * log10(4)
thr = 1002 * log10(4 + 36 * pi ** 2)
e1 = 10000 * log(9 * pi ** 2)
report.append(f"9. sizes: no admissible (gamma, d) gives a bound < 1 at b <= 16^500 = 10^{inf_all:.4f}; with d = b//10 and gamma "
              f"-> 1/500 the least b is 16^500 + e, e ~ {e1:.0f} to first order; at gamma = 1/501: d = {d_min}: least b ~ 10^{least_dmin:.4f}, "
              f"d -> b/10: b just above 16^501 = 10^{least_dmax:.4f}; threshold(1/501, 1) = ceil((4+36 pi^2)^1002) ~ 10^{thr:.4f}; "
              f"general: threshold(gamma,1) ~ 10^({2*log10(4+36*pi**2):.4f}/gamma)")

print("\n".join(report))

# 10. the contributed controls' counts, recomputed with own code (same parameter lists as the notes state)
cases = sparse = 0
sq = cu = pre = 0
for b in (3, 4, 5, 7):
    for d in (3, 4):
        for xi in (F(0), F(-2, 3), F(1, 2), F(27)):
            for N in (F(33), F(239, 2), F(257)):
                js = range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))
                for s in (2 * d, 2 * d + 1):
                    cases += 1
                    sparse += b ** d > len(js)
                    for j in js:
                        t = (j + xi) / N
                        u = t + F(1, b ** s)
                        for q in (2, 3):
                            if floor(b ** d * u ** q) != floor(b ** d * t ** q):
                                if q == 2:
                                    sq += 1
                                else:
                                    cu += 1
                            if floor(b ** (d - 1) * u ** q) != floor(b ** (d - 1) * t ** q):
                                pre += 1
nf = sum(1 for b in range(10, 121) for d in range(1, b // 10 + 1) for n in range(ceil(F(3 * b, 4)), b + 1))
print(f"10. contributed controls: {cases} windows, {sparse} with b^d > sample count; square changes {sq}, cube changes {cu}, "
      f"changes within the first d-1 letters (both slots) {pre}; falling-factorial triples for 10 <= b <= 120: {nf}")
