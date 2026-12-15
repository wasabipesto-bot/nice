# Referee B, PR 20: exact checks of the local lemmas and numerics, written from the mathematics.
# (1) square words; (2) cube grid; §2 offsets/laws/derivative; (9) collision; lattice; §6 table and residue.
import sys, random
from fractions import Fraction as Fr
from itertools import combinations_with_replacement
from math import gcd

random.seed(20)
out = []
def say(*a):
    s = " ".join(str(x) for x in a); print(s); sys.stdout.flush()

def digits_hi(x, b, n):
    """n base-b digits of x, most significant first (x < b**n)."""
    ds = []
    for _ in range(n):
        ds.append(x % b); x //= b
    return ds[::-1]

def law_of_fraction(num, den, b, period):
    """digit law over `period` steps of the expansion of num/den (0<=num<den)."""
    cnt = [0] * b
    x = num
    for _ in range(period):
        x *= b
        dgt = x // den
        cnt[dgt] += 1
        x -= dgt * den
    return cnt

# ---------- (1) square words, all b in 2..19, smallest admissible L and L+6p ----------
fail = 0; tested = 0
for b in range(2, 20):
    p = b - 1
    for L in (6 * p + 1, 12 * p + 1):
        d = (b ** L - 1) // p
        assert b ** L == 1 + p * d
        assert gcd(d, 6 * p * b) == 1, (b, L)
        inv2 = pow(2, -1, d)
        for a in range(b):
            # word: L-3 copies of a then 3 digits encoding r in [p, 2p-1], N = 0 mod p
            hi = a * (b ** L - b ** 3) // p          # value of the L-3 high digits a
            rs = [r for r in range(p, 2 * p) if (hi + r) % p == 0]
            if len(rs) != 1:
                fail += 1; say("no unique r", b, L, a, rs); continue
            r = rs[0]
            N = hi + r
            assert 0 < N and N + 2 * p < b ** L - 1
            h = (N // p) * inv2 % d
            for c, NN in ((h, N), ((h + 1) % d, N + 2 * p)):
                # fraction {2c/d} must equal NN/(b^L - 1)
                if Fr(2 * c, d) - (2 * c) // d != Fr(NN, b ** L - 1):
                    fail += 1; say("fraction mismatch", b, L, a); continue
                cnt = law_of_fraction(NN, b ** L - 1, b, L)
                l1 = sum(abs(Fr(cnt[x], L) - (1 if x == a else 0)) for x in range(b))
                tested += 1
                if l1 > Fr(6, L):
                    fail += 1; say("purity", b, L, a, l1)
                # the word itself: L-3 digits a on top
                w = digits_hi(NN, b, L)
                if w[:L - 3] != [a] * (L - 3):
                    fail += 1; say("word top", b, L, a, w)
say("(1) square words: tested", tested, "failures", fail)

# ---------- (2) cube grid: law of xi/d^2 over the full period P = L d^2, gcd(xi,d)=1 ----------
fail = 0; tested = 0; worst = {}
cases = [(2, 7), (2, 13), (3, 5), (3, 13), (4, 4), (5, 5), (6, 6), (7, 7)]  # gcd(d,6pb)=1 checked
for b, L in cases:
    p = b - 1
    d = (b ** L - 1) // p
    if gcd(d, 6 * p * b) != 1:
        say("skip", b, L); continue
    P = L * d * d
    if P > 3_000_000:
        say("skip large P", b, L, P); continue
    assert pow(b, P, p * d ** 3) == 1
    units = [x for x in range(1, d * d) if gcd(x, d) == 1]
    sample = random.sample(units, min(6, len(units)))
    for xi in sample:
        cnt = law_of_fraction(xi, d * d, b, P)
        l1 = sum(abs(Fr(cnt[c], P) - Fr(1, b)) for c in range(b))
        tested += 1
        worst[(b, L)] = max(worst.get((b, L), 0), l1 / Fr(2 * b, d))
        if l1 > Fr(2 * b, d):
            fail += 1; say("grid bound fails", b, L, xi, float(l1), 2 * b / d)
say("(2) cube grid: tested", tested, "failures", fail,
    "worst l1/(2b/d):", {k: round(float(v), 4) for k, v in worst.items()})
# orbit statement itself (exact): residues b^(j+Li) xi mod d^2, i<d, = grid x mod d + d*{0..d-1}
fail = 0
for b, L in [(2, 7), (3, 5), (5, 5), (2, 13)]:
    p = b - 1; d = (b ** L - 1) // p
    for xi in random.sample([x for x in range(1, d * d) if gcd(x, d) == 1], 3):
        for j in range(L):
            x = pow(b, j, d * d) * xi % (d * d)
            S = sorted(pow(b, j + L * i, d * d) * xi % (d * d) for i in range(d))
            if S != [x % d + d * t for t in range(d)]:
                fail += 1
say("(2') orbit grid identity failures:", fail)

# ---------- §2: offsets, separation, laws, derivative, for q = p = 1..39 ----------
fail = 0
for b in range(2, 41):
    q = b - 1
    e = Fr(1, 100 * 4 ** q)
    rho = e / 12
    t = [None] + [Fr(1, 5) + e * 4 ** (j - 1) for j in range(1, q + 1)]
    sums = {}
    for r in range(0, 4):
        for S in combinations_with_replacement(range(1, q + 1), r):
            sums[S] = sum((t[j] for j in S), Fr(0))
    vals = sorted(sums.values())
    gap = min(vals[i + 1] - vals[i] for i in range(len(vals) - 1))
    if gap < e:
        fail += 1; say("separation at centre", b, gap / e)
    # worst-case movement: each sum moves by <= 3 rho = e/4, so pairwise >= e - e/2 = e/2
    if not (t[q] + rho < 2 * (t[1] - rho)):
        fail += 1; say("tq<2t1", b)
    if not (3 * (t[q] + rho) < 1 - e / 2):
        fail += 1; say("3tq", b)
    tt = [Fr(0)] + t[1:] + [Fr(1)]
    w = [tt[l + 1] - tt[l] for l in range(q + 1)]
    assert sum(w) == 1 and min(w) > 0
    u = [Fr(1, b)] * b
    v = [[u[c] + ((1 if c == l else 0) - w[c]) / (2 * b) for c in range(b)] for l in range(q + 1)]
    if min(min(x) for x in v) < Fr(1, 2 * b):
        fail += 1; say("v entry", b)
    if any(sum(v[l]) != 1 for l in range(q + 1)):
        fail += 1; say("v sum", b)
    mix = [sum(w[l] * v[l][c] for l in range(q + 1)) for c in range(b)]
    if mix != u:
        fail += 1; say("sum w v != u", b)
    # derivative of G at any t: column j = 2(v_{j-1} - v_j) = (e_{j-1} - e_j)/b
    for j in range(1, q + 1):
        col = [2 * (v[j - 1][c] - v[j][c]) for c in range(b)]
        exp = [Fr((1 if c == j - 1 else 0) - (1 if c == j else 0), b) for c in range(b)]
        if col != exp:
            fail += 1; say("derivative", b, j)
    # inverse: random sum-zero y, tau_j = b * sum_{a<j} y_a solves J tau = y; |tau|_inf <= b |y|_1
    for _ in range(5):
        y = [Fr(random.randint(-9, 9), 7) for _ in range(b - 1)]
        y.append(-sum(y))
        tau = [b * sum(y[:j]) for j in range(1, q + 1)]
        Jt = [sum(tau[j - 1] * ((1 if c == j - 1 else 0) - (1 if c == j else 0)) for j in range(1, q + 1)) / b
              for c in range(b)]
        if Jt != y or max(abs(x) for x in tau) > b * sum(abs(x) for x in y):
            fail += 1; say("inverse", b)
    # m divisible by twice all denominators of v_l: exact group counts m v_l(a) even
    den = 1
    for l in range(q + 1):
        for c in range(b):
            den = den * v[l][c].denominator // gcd(den, v[l][c].denominator)
    m = 2 * den
    if any((m * v[l][c]).denominator != 1 or (m * v[l][c]).numerator % 2 for l in range(q + 1) for c in range(b)):
        fail += 1; say("group counts", b)
say("(§2) offsets/laws/derivative b=2..40 failures:", fail)

# ---------- (9) collision counts, with the real L0 (multiple of p d^2, = 1 mod b^2), compressed padding ----------
def count(x, b, width):
    c = [0] * b
    n = 0
    while x:
        c[x % b] += 1; x //= b; n += 1
    assert n <= width
    c[0] += width - n
    return c

fail = 0; tested = 0
for b in range(2, 20):
    p = b - 1
    L = 6 * p + 1
    d = (b ** L - 1) // p
    D0 = p * d * d
    # least positive multiple of D0 congruent to 1 mod b^2
    k0 = pow(D0, -1, b * b) % (b * b)
    L0 = D0 * (k0 if k0 else b * b)
    assert L0 % D0 == 0 and L0 % (b * b) == 1
    X = L0 ** 3
    assert X % b == 1 and (X // b) % b == 0
    for Pc in (1, 2, 5):       # compressed stand-in for 3P (any shift >= 1)
        h = 1
        while b ** h <= 6 * X:
            h += 1
        for c in range(1, p + 1):
            a = -(-c * b ** h // (6 * X))
            r = 6 * X * a - c * b ** h
            assert 0 <= r < 6 * X < b ** h
            Kal = (X + c) * b ** h + r
            Ksep = X * b ** (h + 3 * Pc) + c * b ** h + r
            width = h + 3 * Pc + len(digits_hi(X, b, 1)) + 4 * 0
            width = max(len(str(Ksep)) * 4, 1)  # generous padding, same for both
            wdt = 0; y = Ksep
            while y: y //= b; wdt += 1
            wdt += 3
            diff = [x - y for x, y in zip(count(Kal, b, wdt), count(Ksep, b, wdt))]
            exp = [0] * b
            if c < p:
                exp[c + 1] += 1; exp[c] -= 1; exp[1] -= 1; exp[0] += 1
            else:
                exp[0] += 1; exp[p] -= 1
            tested += 1
            if diff != exp:
                fail += 1; say("collision", b, c, diff, exp)
            # merged coefficient identity: X b^{h+3eta} + 6 X a_c
            assert X * b ** h + 6 * X * a == Kal and X * b ** (h + 3 * Pc) + 6 * X * a == Ksep
say("(9) collision tested", tested, "failures", fail)

# ---------- lattice decomposition with the new d_p = e_0 - e_p, b = 2..19 ----------
fail = 0; tested = 0
for b in range(2, 20):
    p = b - 1
    def gen(c):
        g = [0] * b
        if c < p:
            g[c + 1] += 1; g[c] -= 1; g[1] -= 1; g[0] += 1
        else:
            g[0] += 1; g[p] -= 1
        return g
    for _ in range(300):
        while True:
            v = [random.randint(-20, 20) for _ in range(b - 1)]
            v = [-sum(v)] + v
            if sum(i * v[i] for i in range(b)) % p == 0:
                break
        M = max(abs(x) for x in v)
        ap = Fr(-sum(i * v[i] for i in range(b)), p)
        assert ap.denominator == 1
        ap = int(ap)
        vp = [v[i] - ap * gen(p)[i] for i in range(b)]
        coef = {p: ap}
        for c in range(1, p):
            coef[c] = sum(vp[i] for i in range(c + 1, b))
        rec = [sum(coef[c] * gen(c)[i] for c in coef) for i in range(b)]
        tested += 1
        if rec != v:
            fail += 1; say("lattice", b, v)
        if abs(ap) > b * M / 2 or any(abs(coef[c]) > b * (b + 1) * M for c in coef):
            fail += 1; say("lattice bound", b)
say("lattice tested", tested, "failures", fail)

# ---------- §6: table rows and residue choice ----------
table = {3: ([2, 12, 17], None), }
rows = [([2, 12, 17], 3, False), ([7], 3, True), ([3], 2, True), ([8, 13, 18], 2, False),
        ([4, 9, 14], 4, False), ([19], 4, True), ([5, 10], None, False), ([15], None, True),
        ([6, 16], 1, False), ([11], 1, True)]
seen = []
fail = 0
for bases, ex, even in rows:
    for b in bases:
        seen.append(b)
        exk = [k for k in range(5) if (k * b) % 5 == 1]
        if exk != ([] if ex is None else [ex]):
            fail += 1; say("table excl", b, exk, ex)
        if (b % 4 == 3) != even:
            fail += 1; say("table even", b)
if sorted(seen) != list(range(2, 20)):
    fail += 1; say("table bases", sorted(seen))
# residue: allowed (b,k) -> r = 0 (kb even) or r = p/2 - 1 (kb odd) solves r^2(r+1) = k b p / 2 mod p
for b in range(2, 200):
    p = b - 1
    for k in range(1, 41):
        if (k * b) % 5 == 1 or (b % 4 == 3 and k % 2):
            continue
        T = (k * b * p // 2) % p if p > 1 else 0
        r = 0 if (k * b) % 2 == 0 else p // 2 - 1
        if p > 1 and (r * r * (r + 1) - T) % p:
            fail += 1; say("residue", b, k)
say("§6 table and residue failures:", fail)
say("(11/10)^6 =", float(Fr(11, 10) ** 6), "< 2:", Fr(11, 10) ** 6 < 2)
