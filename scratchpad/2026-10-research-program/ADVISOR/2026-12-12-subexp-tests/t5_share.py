"""How many low residues y share a common denominator D with ||D*2y/M|| <= eps and ||D*3y^2/M|| <= eps?
Uniform model: about (2 eps)^2 M.  Exact count for sampled D (y over all residues mod M solving the first by
enumerating the allowed numerators, then testing the second).  usage: python3 -I t5_share.py"""
import random, math
random.seed(3)
for b, s, K in ((64, 4, 160000), (40, 4, 100000), (33, 4, 60000)):
    M = b ** s
    eps = K ** -0.5
    E = int(eps * M)
    rows = []
    for _ in range(12):
        D = random.randint(1, K)
        g = math.gcd(2 * D, M)
        m = M // g
        inv = pow((2 * D) // g, -1, m)
        cnt1 = cnt2 = 0
        for e in range(-E, E + 1):
            if e % g:
                continue
            y0 = (e // g) * inv % m
            for k in range(g):
                y = y0 + k * m
                cnt1 += 1
                r = (3 * D * y * y) % M
                if min(r, M - r) <= E:
                    cnt2 += 1
        rows.append((D, g, cnt1, cnt2))
    model1 = 2 * E + 1
    model2 = (2 * eps) ** 2 * M
    tot2 = sum(r[3] for r in rows)
    print(f"b={b} s={s} M={M} K={K} eps*M={E}: first-slope count model {model1}, both-slope model {model2:.1f}; "
          f"mean exact both {tot2/len(rows):.1f}; rows (D, gcd(2D,M), first, both): {rows}")
