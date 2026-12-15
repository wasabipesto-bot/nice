# Referee A, PR 50: exact tests on real bases b = 4*3^j + 1 of the interior cube segments used in sections 4-5.
# For n = [a]^u [c]^v: digit of n^3 at position k in a segment equals floor(b*{F(k)/m}),
# F(k) = X*C(k,2) + c1*k - X*k/m + const (eta = -1), c1 = -sum_{f>k} Y_f (f-2); and the proof needs d | c1.
import random
from fractions import Fraction as Fr
from math import comb

def digits(N, b):
    out = []
    while N: out.append(N % b); N //= b
    return out

def Ycoef(a, c, u, v):
    L = u + v; Y = {}
    for e, y in ((0, -c**3), (v, 3*c*c*(c-a)), (2*v, -3*c*(c-a)**2), (3*v, (c-a)**3), (L, 3*a*c*c),
                 (L+v, -6*a*c*(c-a)), (L+2*v, 3*a*(c-a)**2), (2*L, -3*a*a*c), (2*L+v, 3*a*a*(c-a)), (3*L, a**3)):
        Y[e] = Y.get(e, 0) + y
    return Y

def check_segment(a, c, u, v, b, lo, hi, d):
    m = b - 1; Y = Ycoef(a, c, u, v); n = (a*b**(u+v) + (c-a)*b**v - c) // m
    assert m*n == a*b**(u+v) + (c-a)*b**v - c
    dg = digits(n**3, b)
    up = {f: y for f, y in Y.items() if f >= hi}   # exponents strictly above every k in [lo,hi)
    assert all(f <= lo or f >= hi for f in Y)
    X = sum(up.values()); W1 = sum(f*y for f, y in up.items())
    c1 = -sum(y*(f-2) for f, y in up.items()); c0 = sum(y*comb(f-1, 2) for f, y in up.items())
    const = c0 + Fr(W1 - X, m) + Fr(X, m*m)
    bad = 0
    for k in range(lo + 4, hi):
        Fk = X*comb(k, 2) + c1*k - Fr(X*k, m) + const
        q = Fk / m; frac = q - (q.numerator // q.denominator)
        if (b*frac).numerator // (b*frac).denominator != dg[k]: bad += 1
    return X, c1 % d == 0, bad, hi - lo - 4

random.seed(50)
tot = 0; badtot = 0; div_ok = {"designated": [0, 0], "other": [0, 0]}
for j in range(3, 8):
    m = 4*3**j; b = m + 1; L = -(-b // 5)
    for trial in range(60):
        kind = trial % 3
        if kind == 0:   # both odd multiples of 3 exactly once: d = 27 on both segments
            A = random.choice([x for x in range(1, m//3) if x % 2 and x % 3]); C = random.choice([x for x in range(1, m//3) if x % 2 and x % 3 and x != A])
            a, c = 3*A, 3*C; segs = [("X7", 27, True), ("X1", 27, True)]
        else:           # exactly one even digit prime to 3, other an odd multiple of 3
            x = random.choice([t for t in range(2, m, 2) if t % 3]); z = random.choice([t for t in range(3, m, 6) if t % 9])
            if kind == 1: a, c = x, z; segs = [("X7", 4, True), ("X1", 4, False)]
            else:         a, c = z, x; segs = [("X1", 4, True), ("X7", 4, False)]
        u = random.randint(max(6, L//4), L - 6); v = L - u
        for name, d, desig in segs:
            if u >= v: lo, hi = (2*L, 2*L+v) if name == "X7" else (v, 2*v)
            else:      lo, hi = (L+2*v, 2*L+v) if name == "X7" else (v, L)
            if hi - lo < 6: continue
            X, ok, bad, cnt = check_segment(a, c, u, v, b, lo, hi, d)
            Xf = a*a*(3*c-2*a) if name == "X7" else c*c*(3*a-2*c)
            assert X == Xf, (X, Xf)
            if desig: assert X % d == 0
            tot += cnt; badtot += bad
            key = "designated" if desig else "other"
            div_ok[key][0] += ok; div_ok[key][1] += 1
print("digits compared", tot, "mismatches", badtot)
print("d | linear coefficient: designated %d/%d, other segment %d/%d" % (*div_ok["designated"], *div_ok["other"]))
