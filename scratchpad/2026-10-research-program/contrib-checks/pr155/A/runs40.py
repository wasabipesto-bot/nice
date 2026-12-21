#!/usr/bin/env python3
"""PR 155 referee A: actual work of §1 at the angle-F setting b = 40, s = 4, w = 1, o = 0, and at base 64, w = 1,
for random bottoms y: per (y, a) the step t found by the pigeonhole, the trajectories min(t, N) and the runs.
Compared with Q (angle F's criterion: amortised run cost per low residue below Q). Standard library only."""
import math, random, sys

def params(b):
    L = (b + 3) // 5; s = L // 2; e = L - 2 * s
    return L, s, e, b**s, b**(s + e)

def find_step(c, m, T):
    seen = {}
    for i in range(T + 1):
        z = c * i % m; k = (T * z) // m
        if k in seen:
            i0, z0 = seen[k]; return i - i0, z - z0
        seen[k] = (i, z)

def runs_for(b, y, a, o, w):
    L, s, e, B, U = params(b)
    C, Q = b**(L + o), b**w; m = C * Q
    d = b**((e + o + w + 1) // 2); N = U // d
    T = math.isqrt(N * Q); T += (T * T < N * Q)
    n0 = a * B + y; c = 3 * n0 * n0 * B * d
    t, r = find_step(c % m, m, T)
    total = 0
    for j in range(min(t, N)):
        A = n0**3 + c * j; k = (N - j + t - 1) // t
        lo, hi = (A // C), ((A + r * (k - 1)) // C)
        total += abs(hi - lo) + 1          # runs = number of distinct unwrapped values (monotone)
    return t, min(t, N), total, T, N, Q, d

b, o, w, ny = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
na = int(sys.argv[5]) if len(sys.argv) > 5 else None
rng = random.Random(40)
L, s, e, B, U = params(b)
tot_runs = tot_traj = cnt = 0; ts = []
for _ in range(ny):
    y = rng.randrange(B)
    d = b**((e + o + w + 1) // 2)
    alist = range(d) if na is None else [rng.randrange(d) for _ in range(na)]
    for a in alist:
        t, traj, runs, T, N, Q, d = runs_for(b, y, a, o, w)
        tot_runs += runs; tot_traj += traj; cnt += 1; ts.append(t)
print(f"b={b} o={o} w={w} L={L} s={s} e={e} d={d} N={N} Q={Q} T={T}; (y,a) samples {cnt}: mean t {sum(ts)/cnt:.1f}, "
      f"mean trajectories {tot_traj/cnt:.1f}, mean runs per (y,a) {tot_runs/cnt:.1f}; per y over all {d} values of a "
      f"(one mask, one residue v): {d*tot_runs/cnt:.4g} runs, against Q = {Q}")
