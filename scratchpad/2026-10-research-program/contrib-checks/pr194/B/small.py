"""Referee B, PR 194: two small synthetic tests (run on ivory under timeout 20, a few seconds).
(i) T^3 | det for rows (j, 3jz1^2 + 6Tjr z1 + T^2 w1, 3jz2^2 + 6Tjr z2 + T^2 w2) with random integers (mutant T^4).
(ii) rank-two planes of vectors satisfying (3) with few columns: n L <= 48 q (mutant 12 q)."""
import itertools, math, random
rnd = random.Random(1940)
f3 = m4 = nz = 0
for _ in range(20000):
    T = rnd.randrange(2, 60); z1, z2 = rnd.randrange(T), rnd.randrange(T)
    rows = []
    for _ in range(3):
        j, r = rnd.randrange(1, 500), rnd.randrange(500)
        rows.append((j, 3*j*z1*z1 + 6*T*j*r*z1 + T*T*rnd.randrange(-50, 50), 3*j*z2*z2 + 6*T*j*r*z2 + T*T*rnd.randrange(-50, 50)))
    (a, b, c), (d, e, f), (g, h, i) = rows
    D = a*(e*i - f*h) - b*(d*i - f*g) + c*(d*h - e*g)
    nz += D != 0; f3 += D % T**3 != 0; m4 += D % T**4 != 0
print(f"(i) 20000 determinants ({nz} nonzero): T^3 failures {f3}; mutant T^4 violated {m4}")
def cen(v, M):
    v %= M; return v - M if 2*v > M else v
def rk(vs):
    M = [list(v) for v in vs]; r = 0
    for c in range(len(M[0])):
        p = next((i for i in range(r, len(M)) if M[i][c]), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        for i in range(len(M)):
            if i != r and M[i][c]:
                a, b = M[r][c], M[i][c]; M[i] = [a*x - b*y for x, y in zip(M[i], M[r])]
        r += 1
    return r
planes = fail = mut = 0; worst = 0
for T in (30, 36, 60):
    for trial in range(6):
        n = rnd.choice([2, 2, 3])
        while True:
            Z = sorted(rnd.sample(range(T), n))
            if math.gcd(T, *Z) == 1: break
        for dd in [x for x in range(1, T) if T % x == 0]:
            q = T // dd
            valid = set()
            for a in range(1, q):
                if math.gcd(a, q) != 1: continue
                for r in range(q):
                    U = tuple(cen(3*a*z*z + 6*a*r*T*z, T*q) for z in Z)
                    if all(abs(u) <= q for u in U): valid.add((a,) + U)
            valid = sorted(valid); seen = set()
            for v1, v2 in itertools.combinations(valid, 2):
                if rk([v1, v2]) < 2: continue
                pl = tuple(v for v in valid if rk([v1, v2, v]) == 2)
                if pl in seen: continue
                seen.add(pl); planes += 1; L = len(pl)
                fail += n*L > 48*q; mut += n*L > 12*q; worst = max(worst, n*L/q)
print(f"(ii) {planes} planes (g = 1, n = 2 or 3, T in 30, 36, 60): failures of nL <= 48q {fail}; mutant 12q violated {mut}; max nL/q {worst:.3f}")
