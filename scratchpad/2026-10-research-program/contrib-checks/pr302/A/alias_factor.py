"""Referee A, PR 302: for f constant on the half-open cells of side 1/B with B | q, the sampled coefficient is
s_q(k) = fhat(k) * rho(k1) * rho(k2), rho(0) = 1, rho(n) = (pi n/q)/sin(pi n/q) * e(n/(2q)) for 0 < |n| < q.
Own derivation (geometric sums per cell); checked here in double precision (error well below 1e-12 at these sizes).
fhat is the exact integral of the cell function (closed form per cell)."""
import cmath, math, random
from itertools import product

random.seed(5)
worst = 0.0
for B, q in ((2, 4), (3, 12), (4, 20), (5, 15)):
    vals = {c: complex(random.randint(-4, 4), random.randint(-4, 4)) / 3 for c in product(range(B), repeat=2)}
    M = q // B

    def e(x):
        return cmath.exp(2j * math.pi * x)

    def cellint(n, c):  # integral over [c/B, (c+1)/B) of e(-n x)
        if n == 0:
            return 1 / B
        return (e(-n * c / B) - e(-n * (c + 1) / B)) / (2j * math.pi * n)

    def rho(n):
        if n == 0:
            return 1
        return (math.pi * n / q) / math.sin(math.pi * n / q) * e(n / (2 * q))

    for k in product(range(-(q // 2), q // 2 + 1), repeat=2):
        if abs(k[0]) >= q or abs(k[1]) >= q:
            continue
        s = sum(vals[(j1 // M, j2 // M)] * e(-(k[0] * j1 + k[1] * j2) / q) for j1 in range(q) for j2 in range(q)) / q**2
        fh = sum(v * cellint(k[0], c[0]) * cellint(k[1], c[1]) for c, v in vals.items())
        worst = max(worst, abs(s - fh * rho(k[0]) * rho(k[1])))
print(f"B,q in (2,4),(3,12),(4,20),(5,15), all k with |k|_inf <= q/2: max |s_q - fhat*rho*rho| = {worst:.2e}")
print(f"|rho(n)| in [1, pi/2] for 0 < |n| <= q/2: so |s_q(k)| <= (pi/2)^2 |fhat(k)| there; pi^2/4 = {math.pi**2/4:.6f}")
