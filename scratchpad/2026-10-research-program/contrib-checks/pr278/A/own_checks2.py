# Referee A, PR 278: complete progressions and fully resonant quadratic samples (own code; floats, error < 1e-12).
import cmath, math
from fractions import Fraction as Q
def dist(x):
    f = x - math.floor(x); return min(f, 1 - f)
def e(x):
    f = x - math.floor(x); return cmath.exp(2j * math.pi * float(f))
def cost(n, H, M, L):
    s = math.sqrt(H * L); return math.pi ** 2 / 4 * (n / H + 8 * M * s + 36 / s)
# complete progression of length qH: A_h = 0 for 1 <= h < H, so the count bound is pi^2 |S| / (4H)
for H in (1, 2, 3, 7, 16):
    for q in (1, 3):
        S = [Q(i, q * H) - 5 for i in range(q * H)]
        A = [abs(sum(e(h * x) for x in S)) for h in range(1, H)]
        assert all(a < 1e-9 for a in A)
        hits = sum(1 for x in S if dist(x) <= Q(1, 2 * H))
        b = math.pi ** 2 / (4 * H) * len(S)
        assert hits <= b
        print("progression H", H, "q", q, "hits", hits, "bound", round(b, 4))
# fully resonant: beta = 15, v = +-5: x_u = +-u^2 integer for every u; every u hits
for v in (5, -5):
    for J in (1, 2, 21, 200):
        for H in (1, 2, 4, 16):
            xs = [Q(15) * u * u / (3 * v) for u in range(-J, J + 1)]
            hits = sum(1 for x in xs if dist(x) <= Q(1, 2 * H))
            c = cost(2 * J + 1, H, 2 * J, 2 * 15 / (3 * abs(v)))
            assert hits == 2 * J + 1 and hits <= c
            if J == 21: print("resonant v", v, "J", J, "H", H, "hits", hits, "cost", round(c, 2))
print("all assertions hold")
