"""Referee B, pull request 284: mutants that must fail (or are reported as room). Standard library only.
Uses wave(), partition() from b284.py (70-digit sums, exact rationals)."""
import sys
sys.path.insert(0, '.')
from fractions import Fraction as F
from decimal import Decimal as Dm
from math import floor
import b284
from b284 import wave, partition, H

MAXN = 6000
Dd = lambda f: Dm(f.numerator) / Dm(f.denominator)

def sums(m, N, xi, R, u, v):
    w, I, xs, pieces, closed = partition(m, N, xi)
    nI = len(I); Pw = [F(len(p), nI) for p in pieces]; a2 = []
    for p in pieces:
        re = im = Dm(0)
        for j in p:
            t = F(j) / N + xi / N
            c, s = wave(R * (u * t * t + v * t ** 3)); re += c; im += s
        a2.append((re * re + im * im) / (len(p) ** 2))
    return w, xs, Pw, a2

print("== M1: 16*beta*K*w <= 1 dropped (RK/N^2 <= 1/4 kept)")
for (m, N, u, v, K, R) in [(1, F(800), 1, 0, F(1), F(800) ** 2 / 4),
                           (4, F(3200), 1, 0, F(1), F(3200) ** 2 / 4),
                           (1, F(1200), 2, 0, F(2), F(1200) ** 2 / 8)]:
    assert N <= MAXN
    w, xs, Pw, a2 = sums(m, N, F(0), R, u, v)
    assert R * K / N ** 2 <= F(1, 4) and m * w == F(1, 4) and N * w >= 2 and K <= max(abs(u), abs(v)) < 2 * K
    hs = R / N * w * 16 * K
    tot = sum(Dd(Pw[i]) * a2[i] for i in range(m))
    b = Dd(F(2704) / (w * w * R * K))
    print(f"m={m} N={N} u={u} v={v} K={K} R={R}: RK/N^2={R*K/N**2} 16bKw={hs} sumE={float(tot):.6f} bound2704={float(b):.6f} FAILS={tot > b}")

print("== M1b: same mutant at a vertex (far + per_mode), search")
found = 0
for (u, v) in [(-3, 2), (-6, 4), (-9, 4), (-3, 1)]:
    K = F(max(abs(u), abs(v)))
    for m in (4, 8):
        for N in (F(16 * m * 25), F(16 * m * 50)):
            R = N * N / (4 * K)            # RK/N^2 = 1/4 exactly
            w, xs, Pw, a2 = sums(m, N, F(0), R, u, v)
            c = F(-u, 3 * v)
            far = [i for i in range(m) if xs[i] + 2 * w <= c or c + w <= xs[i]]
            fe = sum(Dd(Pw[i]) * a2[i] for i in far)
            fb = Dd(16224 * H(m) / (w * w * R * K))
            if fe > fb: found += 1
            print(f"  u={u} v={v} m={m} N={N}: 16bKw={float(R/N*w*16*K):.1f} far={float(fe):.3e} bound={float(fb):.3e} FAILS={fe > fb}")
print("  far failures:", found)

print("== M2: 12w lowered: supremum of P_i/w over a fine scan (exact)")
best = (F(0), None)
cnt = 0
for m in range(1, 7):
    w = F(1, 4 * m)
    for k in range(0, 400):
        N = F(8 * m) + F(k, 37)             # Nw from 2 upward, non-integral steps
        for xi in (F(0), F(1, 3), F(1, 2), F(5, 7), F(36, 37), F(-1, 11)):
            _, I, xs, pieces, _ = partition(m, N, xi)
            cnt += 1
            for i, p in enumerate(pieces):
                q = F(len(p), len(I)) / w
                if q > best[0]: best = (q, (m, str(N), str(xi), i, len(p), len(I)))
print("cases", cnt, "max P_i/w =", best[0], float(best[0]), "at (m,N,xi,i,n_i,n_I) =", best[1])
for lim in (12, 8, 6, 5, 4):
    print(f"  mutant P_i <= {lim}w fails: {best[0] > lim}")

print("== M3: closed J_i (double counting at cuts)")
dbl = 0; tot = 0
for m in (2, 3, 4, 8):
    for N in (F(8 * m), F(16 * m), F(40 * m), F(8 * m) + F(1, 3)):
        for xi in (F(0), F(1, 2), F(1, 3)):
            w, I, xs, pieces, closed = partition(m, N, xi)
            tot += 1
            sP = F(sum(len(p) for p in closed), len(I))
            if sP > 1: dbl += 1
print(f"partitions {tot}, with sum of closed weights > 1: {dbl}")

print("== M4: weights by the interval's own count (P_i = 1), vertex and exterior, at the allowed edge")
fails = 0; n = 0
for (u, v) in [(1, 0), (-3, 2), (-15, 8), (2, 1), (-3, 1)]:
    K = F(max(abs(u), abs(v)))
    for m in (2, 8, 24):
        N = F(8 * m) * 2
        w = F(1, 4 * m)
        R = N / (16 * K * w) / 17
        _, xs, Pw, a2 = sums(m, N, F(1, 3), R, u, v)
        own = sum(a2)
        b = Dd((2704 + 16224 * H(m)) / (w * w * R * K)) + Dd(36 * w) * max(a2)
        n += 1
        if own > b: fails += 1
        print(f"  u={u} v={v} m={m}: sum|S_i|^2={float(own):.4f} per_mode-bound(T=max|S|)={float(b):.4f} sumP_own={m} FAILS(bound)={own > b}")
print("own-count mutant: sum of weights = m != 1 in every case with m >= 2; bound failures", fails, "of", n)
print("DONE")
