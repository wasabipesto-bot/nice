"""Referee B, PR 92, control (iii): the row-weight maximisation of §2.
(a) exhaustive subset enumeration vs my own O(n^2) dynamic program, on the real weights x_j, all (d, e, jmin);
(b) real gcd rows at small moduli: the actual weight of {j : 1 <= |j| <= J, r(i,j) < T} never exceeds the
    spaced maximum with d = floor(m/T^2) + 1 and e = least integer with e^3 T^3 > 4 m^2 (i.e. (5) with t^2 = 1/T, M = m);
    also checks the spacing (5) itself on every real row.
Usage: python3 -I rows.py"""
import math, random
from math import gcd
from itertools import combinations

w, hh = 0.07, 0.029999
def xj(j):
    if j == 0: return w
    return abs(math.sin(math.pi * w * j) * math.sin(math.pi * hh * j)) / (math.pi ** 2 * hh * j * j)

def dp(pos, wt, d, e):
    """max sum of wt over subsets of sorted pos with consecutive gaps >= d and consecutive-triple spans >= e."""
    n = len(pos); best = 0.0
    # f[a][b]: best sequence whose last two are pos[b] < pos[a]; single[a]
    f = [[-1.0] * n for _ in range(n)]
    pm = [[-1.0] * (n + 1) for _ in range(n)]  # pm[b][k] = max_{c<k} f[b][c]
    for a in range(n):
        best = max(best, wt[a])
        for b in range(a):
            if pos[a] - pos[b] < d: continue
            v = wt[a] + wt[b]
            # third-last c: pos[b]-pos[c] >= d (already in f[b][c]) and pos[a]-pos[c] >= e
            k = 0
            while k < b and pos[a] - pos[k] >= e: k += 1
            if k > 0 and pm[b][k] >= 0: v = max(v, wt[a] + pm[b][k])
            f[a][b] = v
            best = max(best, v)
        run = -1.0
        for c in range(n + 1):
            pm[a][c] = run
            if c < n and c < a: run = max(run, f[a][c])
    return best

def brute(pos, wt, d, e):
    n = len(pos); best = 0.0
    for mask in range(1, 1 << n):
        sel = [k for k in range(n) if mask >> k & 1]
        ok = all(pos[sel[i + 1]] - pos[sel[i]] >= d for i in range(len(sel) - 1)) and \
             all(pos[sel[i + 2]] - pos[sel[i]] >= e for i in range(len(sel) - 2))
        if ok: best = max(best, sum(wt[k] for k in sel))
    return best

def part_a():
    n = 0; bad = 0
    for Jt in range(1, 8):
        for jmin in range(1, Jt + 1):
            pos = list(range(-Jt, -jmin + 1)) + list(range(jmin, Jt + 1))
            wt = [xj(abs(p)) for p in pos]
            for d in range(1, 2 * Jt + 2):
                for e in range(1, 2 * Jt + 2):
                    a, b = dp(pos, wt, d, e), brute(pos, wt, d, e)
                    n += 1
                    if abs(a - b) > 1e-15: bad += 1; print('MISMATCH', Jt, jmin, d, e, a, b)
    # random weights too (the DP must not depend on the shape of x_j)
    rng = random.Random(7)
    for _ in range(300):
        Jt = rng.randint(2, 7); jmin = rng.randint(1, Jt)
        pos = list(range(-Jt, -jmin + 1)) + list(range(jmin, Jt + 1))
        wt = [rng.random() for _ in pos]
        d = rng.randint(1, 2 * Jt + 1); e = rng.randint(1, 2 * Jt + 1)
        a, b = dp(pos, wt, d, e), brute(pos, wt, d, e); n += 1
        if abs(a - b) > 1e-12: bad += 1; print('MISMATCH rand', Jt, jmin, d, e, a, b)
    print('part (a): %d instances, %d mismatches' % (n, bad))

def part_b():
    J = 128
    pos = list(range(-J, 0)) + list(range(1, J + 1))
    wt = [xj(abs(p)) for p in pos]
    cache = {}
    rng = random.Random(11)
    moduli = [2003, 4096, 5040, 6561, 7919, 9240, 12167, 15015, 30030, 32768, 49999, 65536, 104729, 120120]
    nrows = 0; viol_sp = 0; viol_w = 0; worst = 0.0; tight = []
    for m in moduli:
        for _ in range(6):
            while True:
                x = rng.randrange(2, m)
                if gcd(x, m) == 1: break
            x2 = x * x % m
            for i in list(range(1, 9)) + [rng.randrange(9, 513) for _ in range(4)]:
                u0 = i * x2 % m
                r = {j: m // gcd(m, (u0 + j) % m) for j in pos}
                for T in sorted(set([2, 3, 4, 5, 8, 12, 20, 30, 50, 80, 120, 200, 400, 1000] + [rng.randrange(2, m) for _ in range(4)])):
                    if T > m: continue
                    sel = [j for j in pos if r[j] < T]
                    d = m // (T * T) + 1
                    e = 1
                    while e ** 3 * T ** 3 <= 4 * m * m: e += 1
                    # spacing (5) on the real row: with t^2 = 1/T, any two have gap > m/T^2 ... exact form m | r1 r2 (q-p)
                    for k in range(len(sel) - 1):
                        if sel[k + 1] - sel[k] < d: viol_sp += 1
                    for k in range(len(sel) - 2):
                        if sel[k + 2] - sel[k] < e: viol_sp += 1
                    actual = sum(xj(abs(j)) for j in sel)
                    dd, ee = min(d, 2 * J + 1), min(e, 2 * J + 1)
                    if (dd, ee) not in cache: cache[(dd, ee)] = dp(pos, wt, dd, ee)
                    bound = cache[(dd, ee)]
                    nrows += 1
                    if actual > bound + 1e-12: viol_w += 1; print('WEIGHT VIOLATION', m, x, i, T, actual, bound)
                    if bound > 0 and actual / bound > worst: worst = actual / bound; tight = (m, x, i, T, actual, bound, d, e)
    print('part (b): %d real rows x heights, spacing violations %d, weight violations %d, tightest actual/bound %.4f at %s'
          % (nrows, viol_sp, viol_w, worst, tight))

part_a()
part_b()
