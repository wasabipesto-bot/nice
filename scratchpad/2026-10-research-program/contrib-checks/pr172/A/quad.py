# Referee A, PR 172: section 3 on random rational quadratics, exact near-integer test.
# f(z) = (A z^2 + Bc z + C)/Den, selected z in [0, N) with ||f(z)|| < eps = 1/E.
import random, sys
from fractions import Fraction as Fr
random.seed(172)

def run(N, Den, A, Bc, C, E):
    alpha = Fr(A, Den); eps = Fr(1, E)
    R2 = 2 * eps / alpha                      # R^2
    sel = []
    for z in range(N):
        num = A * z * z + Bc * z + C
        n = (2 * num + Den) // (2 * Den)       # nearest integer
        if abs(num - n * Den) * E < Den:
            sel.append((z, n))
    nonflat = flat = 0
    lines = {}
    mids = []
    for (x, u), (y, v), (z, w) in zip(sel, sel[1:], sel[2:]):
        if (v - u) * (z - y) == (w - v) * (y - x):
            flat += 1
            sl = Fr(v - u, y - x)
            lines.setdefault(sl, set()).add(u - sl * x)
            mids.append(y)
        else:
            nonflat += 1
    return sel, nonflat, flat, lines, mids, alpha, eps, R2

viol = 0; tests = 0; maxflat = 0.0; maxnon = 0.0; maxslopes = 0; maxunion = 0.0
for it in range(3000):
    N = random.choice([200, 1000, 4000, 20000])
    E = random.choice([N, N, 2 * N, 4 * N, N // 2 if random.random() < .3 else N])
    Rt = random.choice([3, 8, 20, 50, 100, 300])
    # alpha ~ 2 eps / R^2
    Den = E * Rt * Rt * random.choice([1, 2, 3, 7]) * random.choice([1, 5, 11])
    A = max(1, 2 * Den // (E * Rt * Rt) + random.choice([0, 0, 1, -1]))
    v = random.choice([1, 2, 3, 5, 7, 12])
    u = random.randrange(0, v)
    Bc = (u * Den) // v + random.randrange(-Den // (E * 4) - 1, Den // (E * 4) + 2)
    z0 = random.randrange(0, N)
    Bc -= 2 * A * z0                          # vertex near z0
    C = random.randrange(0, Den)
    sel, nonflat, flat, lines, mids, alpha, eps, R2 = run(N, Den, A, Bc, C, E)
    if eps ** 2 * R2 * 576 > 1:               # need eps R <= 1/24
        continue
    tests += 1
    a3 = float(alpha) ** (1 / 3); R = float(R2) ** 0.5; Ne = N * float(eps)
    b1 = 2 ** (2 / 3) * N * a3 + 8 * N * float(eps)
    maxnon = max(maxnon, nonflat / b1 if b1 else 0)
    if nonflat > b1 + 1e-9:
        viol += 1; print("nonflat VIOL", N, Den, A, Bc, C, E, nonflat, b1)
    if Ne <= 1:
        b2 = 2 * R + 10 * Ne
        maxflat = max(maxflat, flat / b2)
        maxslopes = max(maxslopes, len(lines))
        if flat > b2 + 1e-9 or len(lines) > 6 or any(len(l) > 1 for l in lines.values()):
            viol += 1; print("flat VIOL", N, Den, A, Bc, C, E, flat, b2, len(lines))
        # (4) on random unions of p intervals
        for _ in range(5):
            p = random.randint(1, 6)
            ivs = []
            for _ in range(p):
                a = random.randrange(0, N); L = random.randint(0, max(1, N // 8)); ivs.append((a, min(N - 1, a + L)))
            ins = set(z for z, _ in sel if any(a <= z <= c for a, c in ivs))
            # union length after merging
            ivs.sort(); tot = 0; cur = None
            for a, c in ivs:
                if cur is None or a > cur[1]:
                    if cur: tot += cur[1] - cur[0]
                    cur = [a, c]
                else:
                    cur[1] = max(cur[1], c)
            tot += cur[1] - cur[0]
            b4 = 2 * p + 2 ** (2 / 3) * tot * a3 + 8 * tot * float(eps) + 2 * R + 10 * Ne
            maxunion = max(maxunion, len(ins) / b4)
            if len(ins) > b4 + 1e-9:
                viol += 1; print("(4) VIOL", len(ins), b4)
    else:
        # consequence 1: flat middles not crossing cuts lie within R of the ends of their line in the cell
        cell = int(1 / eps)
        cells = {}
        for z, n in sel:
            cells.setdefault(z // cell, []).append((z, n))
        for pts in cells.values():
            _, _, _, ln, _, _, _, _ = (None, None, None, {}, None, None, None, None)
            loc = {}
            for (x, u), (y, v), (z, w) in zip(pts, pts[1:], pts[2:]):
                if (v - u) * (z - y) == (w - v) * (y - x):
                    sl = Fr(v - u, y - x); lvl = u - sl * x
                    loc.setdefault((sl, lvl), []).append(y)
            slopes = set(k[0] for k in loc)
            if len(slopes) > 6 or len(loc) > len(slopes):
                viol += 1; print("cell VIOL slopes", len(slopes), len(loc))
            for (sl, lvl), ms in loc.items():
                col = [x for x, y in pts if y - sl * x == lvl]
                for y in ms:
                    if min(y - col[0], col[-1] - y) >= R:
                        viol += 1; print("cell VIOL far middle", y, col[0], col[-1], R)
print("tests", tests, "violations", viol, "max nonflat/bound", round(maxnon, 3),
      "max flat/bound", round(maxflat, 3), "max slopes", maxslopes, "max (4) ratio", round(maxunion, 3))
