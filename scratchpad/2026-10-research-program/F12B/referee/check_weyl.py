#!/usr/bin/env python3
"""Referee check of bin_weyl (Freq) and shift_bound (Shift) on exhaustive small data.
Phase of bin j at position k (BLUEPRINT §5.5 step 1):  nu*qY(k)/m^3 = t*C(k,2)/m + k*(B'm - t)/m^2 + const,
t = nu*X (mod m^2 matters), B' = nu*beta (mod m).  The shift k1 only changes B' (absorbed).
For every m <= MMAX, every t mod m^2, every B' mod m and every N <= m:
  bin_weyl:   |S_N| <= m/A + A^2      for every A >= 1 with A^2 <= ord(t) = m/gcd(t,m)
  per-N form: A^2|S_N| <= sqrt(N m A^2) + A^4
  shift_bound (any H <= ord, not only squares): H |S_N| <= sqrt(N m H) + H^2
Usage: python3 -I check_weyl.py MMAX"""
import sys, math
MMAX = int(sys.argv[1])
worst_bw = (0.0, None); worst_sb = (0.0, None); fails = 0; cases = 0
for m in range(2, MMAX + 1):
    M2 = m * m
    cs = [math.cos(2 * math.pi * x / M2) for x in range(M2)]
    sn = [math.sin(2 * math.pi * x / M2) for x in range(M2)]
    C2m = [(k * (k - 1) // 2) * m for k in range(m)]
    for t in range(M2):
        ordt = m // math.gcd(t, m)
        Hs = list(range(1, ordt + 1)) if m <= 20 else sorted(h for h in {1, 2, 3, 5, ordt // 3 or 1, ordt // 2 or 1, ordt} if h <= ordt)
        As = [A for A in range(1, ordt + 1) if A * A <= ordt]
        for Bp in range(m):
            lin = (Bp * m - t) % M2
            re = im = 0.0
            for k in range(m):
                ph = (t * C2m[k] + k * lin) % M2
                re += cs[ph]; im += sn[ph]
                N = k + 1
                S = math.hypot(re, im)
                cases += 1
                for A in As:
                    bound = m / A + A * A
                    r = S / bound
                    if r > worst_bw[0]:
                        worst_bw = (r, (m, t, Bp, N, A))
                    if S > bound + 1e-9:
                        fails += 1
                        if fails < 20: print("FAIL bin_weyl", m, t, Bp, N, A, S, bound)
                for H in Hs:
                    bound = math.sqrt(N * m * H) + H * H
                    r = H * S / bound
                    if r > worst_sb[0]:
                        worst_sb = (r, (m, t, Bp, N, H))
                    if H * S > bound + 1e-9:
                        fails += 1
                        if fails < 20: print("FAIL shift", m, t, Bp, N, H, S, bound)
    print("m", m, "done; worst bin_weyl", round(worst_bw[0], 4), worst_bw[1],
          "worst shift", round(worst_sb[0], 4), worst_sb[1], flush=True)
print("cases (m,t,B',N):", cases, "failures:", fails)
