# Referee A, PR 288: the left side of display (2) evaluated directly from the record's definitions on small
# shifted grids, against the sum over the clipped dyadic shells and against the stated bounds.
# Grid positions, interval indices, counts and weights exact (Fractions); phases reduced mod 1 exactly before a
# double-precision exp (each term error < 1e-15), so each |S_J|^2 has error < 1e-12; tolerance 1e-9.
from fractions import Fraction as F
from math import ceil, floor, pi, fsum
import cmath

def depth(n): return n.bit_length()

def grid(N, xi, m):
    w = F(1, 4 * m)
    rows = [[] for _ in range(m)]
    j = ceil(N / 2 - xi)
    while (j + xi) / N < F(3, 4):
        t = (j + xi) / N
        assert F(1, 2) <= t < F(3, 4)
        i = floor((t - F(1, 2)) / w)
        rows[i].append(t)
        j += 1
    tot = sum(len(r) for r in rows)
    return w, rows, [F(len(r), tot) for r in rows]

def S(R, row, u, v):
    if not row: return 0.0
    s = sum(cmath.exp(2j * pi * float((R * (u * t * t + v * t ** 3)) % 1)) for t in row)
    return abs(s / len(row)) ** 2

def rate(m, R, w, x):        # rate(m, R, w, x^(1/3), R^(1/3)) with H_m
    Hm = sum(F(1, k) for k in range(1, m + 1))
    return ((32448 + 194688 * float(Hm)) / float(w * w * R) + 6912 * x ** (5 / 3) / float(w * R * R)
            + 61406100 * pi * pi / (float(w) * float(R) ** (2 / 3)))

def upper(m, L, R, w):
    return 2 * L * ((32448 + 194688 * depth(m)) / float(w * w * R) + 6912 * L ** (5 / 3) / float(w * R * R)
                    + 61406100 * pi * pi / (float(w) * float(R) ** (2 / 3)))

out = []
for D in (0, 1, 2, 3):
    L = 2 * D
    for (beta, xi, extra) in ((F(3, 5), F(5, 9), F(3, 7)), (F(1, 7), F(-1500, 1), F(0)), (F(1), F(0), None)):
        m = max(1, 12 * L)
        w0 = F(1, 4 * m)
        N = 8 * m + extra if extra is not None else 10 * m + F(1, 3)
        R = beta * N
        w, rows, P = grid(N, xi, m)
        assert w == w0 and m * w == F(1, 4) and N * w >= 2 and R / N <= 1 and R > 0 and 48 * D * w <= 1
        assert sum(P) == 1
        freq = [(u, v) for u in range(-L, L + 1) for v in range(-L, L + 1) if (u, v) != (0, 0)]
        E = {p: fsum(float(P[i]) * S(R, rows[i], *p) for i in range(m)) for p in freq}
        lhs = fsum(E.values())                                 # left side of (2), record's definitions
        assert lhs <= len(freq) + 1e-9                         # trivial bound: |S_J| <= 1, sum P = 1
        pieces = []
        for jj in range(depth(L)):
            K = 2 ** jj
            pc = fsum(E[p] for p in freq if K <= max(abs(p[0]), abs(p[1])) < 2 * K)
            assert pc <= K * rate(m, R, w, K) + 1e-9 and K * rate(m, R, w, K) <= K * rate(m, R, w, L)
            pieces.append(pc)
        assert abs(fsum(pieces) - lhs) < 1e-9
        b1 = (2 ** depth(L) - 1) * rate(m, R, w, L) if L else 0.0
        assert lhs <= b1 + 1e-9 and b1 <= upper(m, L, R, w) + 1e-6
        # unreduced phase gives the same S (integer frequencies): spot check one frequency
        if freq:
            u, v = freq[-1]
            row = rows[0]
            a = sum(cmath.exp(2j * pi * float(R * (u * t * t + v * t ** 3))) for t in row) / len(row)
            assert abs(abs(a) ** 2 - S(R, row, u, v)) < 1e-9
        out.append(f"D={D} L={L} beta={beta} xi={xi} N={N} m={m}: points={sum(len(r) for r in rows)} "
                   f"unequal_weights={len(set(P)) > 1} #freq={len(freq)} lhs={lhs:.6f} pieces={[round(x, 6) for x in pieces]} "
                   f"upper={upper(m, L, R, w):.3e}")
print("\n".join(out))
print("all assertions passed: direct left side of (2) = sum over clipped shells; each shell <= K rate(K) <= K rate(L);",
      "total <= (2^d-1) rate(L) <= upper(m, 2D, R, w)")
