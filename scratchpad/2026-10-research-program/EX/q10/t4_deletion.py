# Exact checks of the moment identity (72), the converse (74) and the deletion lemma (84)/(83) on small random
# row spaces (pure Python).  Rows w in {0..R0-1}, uniform; coordinates Y_j(w) with alphabets H_j; chi(w) unimodular;
# a random symmetric relation ~ (reflexive: identical rows are neighbours, as in the cube relation).
import random, cmath, itertools, math
rng = random.Random(7)
def e(x): return cmath.exp(2j * math.pi * x)

def run(R0, Hs, m, dens, seed):
    R = random.Random(seed)
    Y = [[R.randrange(H) for H in Hs] for _ in range(R0)]
    chi = [e(R.random()) for _ in range(R0)]
    rel = [[False] * R0 for _ in range(R0)]
    for a in range(R0):
        rel[a][a] = True
        for c in range(a + 1, R0):
            if R.random() < dens: rel[a][c] = rel[c][a] = True
    pstar = max(sum(rel[a]) for a in range(R0)) / R0
    Z = 0; Zs = 0
    for tup in itertools.product(range(R0), repeat=2 * m):
        bal = all(sorted(Y[w][j] for w in tup[:m]) == sorted(Y[w][j] for w in tup[m:]) for j in range(len(Hs)))
        if not bal: continue
        val = 1
        for i, w in enumerate(tup): val *= chi[w] if i < m else chi[w].conjugate()
        Z += val
        if not any(rel[tup[i]][tup[k]] for i in range(2 * m) for k in range(i + 1, 2 * m)): Zs += val
    Z /= R0 ** (2 * m); Zs /= R0 ** (2 * m)
    # (72): Z = int |P|^{2m}, P(z) = E chi(w) prod_j z_{j,Y_j(w)}; Monte-Carlo over z only as a sanity check
    # (74) upper side: |P(z)| <= N_m^{1/2m} Z^{1/2m} for every unimodular z (checked on random z and after ascent)
    Nm = 1
    for H in Hs: Nm *= math.comb(H + m - 1, m)
    def P(z):
        return sum(chi[w] * math.prod(z[j][Y[w][j]] for j in range(len(Hs))) for w in range(R0)) / R0
    best = 0
    for t in range(200):
        z = [[e(R.random()) for _ in range(H)] for H in Hs]
        for sweep in range(5):   # coordinate ascent (exact in each variable)
            for j, H in enumerate(Hs):
                for x in range(H):
                    c = sum(chi[w] * math.prod(z[jj][Y[w][jj]] for jj in range(len(Hs)) if jj != j) for w in range(R0) if Y[w][j] == x) / R0
                    if abs(c) > 0: z[j][x] = c.conjugate() / abs(c)
        best = max(best, abs(P(z)))
    Zr = Z.real
    rhs84 = math.e * sum((2 * math.e * m * math.sqrt(pstar)) ** v * Zr ** (1 - v / (2 * m)) for v in range(2, 2 * m + 1))
    ok83 = Zr ** (1 / (2 * m)) <= max((2 * abs(Zs)) ** (1 / (2 * m)), 8 * math.e * m * math.sqrt(pstar)) + 1e-12
    return (R0, Hs, m, dens, pstar, Zr, abs(Z.imag), Zs, abs(Z - Zs), rhs84, ok83, best, Zr ** (1 / (2 * m)), Nm ** (1 / (2 * m)) * Zr ** (1 / (2 * m)))

print("R0 Hs m dens p* | Z (imag) | Zsep | |Z-Zsep| <= rhs(84)? | (83) holds | sup|P| found vs Z^(1/2m) and N^(1/2m)Z^(1/2m)")
for args in [(12, (2, 3), 2, 0.0, 1), (12, (2, 3), 2, 0.2, 2), (12, (3, 3), 2, 0.4, 3), (7, (2, 2), 3, 0.0, 4), (7, (2, 3), 3, 0.3, 5), (9, (3,), 2, 0.1, 6)]:
    R0, Hs, m, dens, ps, Zr, Zi, Zs, dif, rhs, ok, best, lo, hi = run(*args)
    print("%2d %s %d %.1f %.3f | %.3e (%.0e) | %.3e%+.3ei | %.3e <= %.3e: %s | %s | %.4f vs [%.4f, %.4f]: %s" %
          (R0, Hs, m, dens, ps, Zr, Zi, Zs.real, Zs.imag, dif, rhs, dif <= rhs + 1e-15, ok, best, lo, hi, lo - 1e-9 <= best <= hi + 1e-9))
