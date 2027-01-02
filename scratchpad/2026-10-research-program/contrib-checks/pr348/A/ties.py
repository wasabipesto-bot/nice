"""Referee A, PR 348: near ties of the maximizing cut in the contributed script's largest case
(b = 35, B = 1225, L = 4, h = +-2, q = 3/2, full mask): for each parent, the gap between the largest and the
second largest |S_v - S_u| over cuts with a different (u, v)."""
from math import cos, sin, pi

b, B = 35, 1225
A = (B + 7) // 8
n = B - A
m = b * B
for h in (2, -2):
    gaps = []
    for j in range(n):
        pref = [0j]
        for r in range(b):
            t = 2 * pi * (h * m * ((b * (A + j) + r) / m) ** 1.5)
            pref.append(pref[-1] + complex(cos(t), sin(t)))
        vals = sorted(((abs(pref[v] - pref[u]), u, v) for v in range(b + 1) for u in range(v + 1)),
                      reverse=True)
        gaps.append((vals[0][0] - vals[1][0], j, vals[0][1:], vals[1][1:]))
    gaps.sort()
    print(f"h = {h}: smallest five top-two gaps:")
    for g in gaps[:5]:
        print(f"  gap {g[0]:.3e} parent {g[1]} cuts {g[2]} vs {g[3]}")
