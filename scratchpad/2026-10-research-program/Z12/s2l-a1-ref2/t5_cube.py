# t5_cube.py -- second referee of S2L-A1: Part 5(a)'s identity |gamma_3(F)| = 2^(-F/3) (F = 0 mod 3),
# 2^(-(F+1)/3) (F = 2 mod 3), 0 (F = 1 mod 3), gamma_3(F) = E_(n mod 2^F) e(-n^3/2^F). Exact integer phases.
import cmath, math
for F in range(0, 19):
    M = 2 ** F
    g = sum(cmath.exp(-2j * math.pi * ((n ** 3) % M) / M) for n in range(M)) / M
    pred = 2 ** (-F / 3) if F % 3 == 0 else (2 ** (-(F + 1) / 3) if F % 3 == 2 else 0.0)
    print(f"F={F:2d} |gamma3| = {abs(g):.12f} predicted {pred:.12f} diff {abs(abs(g) - pred):.1e}")
