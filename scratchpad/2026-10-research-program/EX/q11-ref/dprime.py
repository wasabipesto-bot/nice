"""Referee check of Lemma D' of EX/Q-CT.md (independent code, pure Python, brute force from the definitions).

Two partial translates, Theorem D setting (independent corners F_1..F_4 on Z/M, M = b^(ell-mu), corners at n + h_c,
h = (0, r, u, r+u), u = s b^mu, corner c read as floor(Y_c / b^mu) mod M):
  nat : base point = (n^3 mod b^mu) + b^mu v, v uniform mod M (true carry from below mu, window resampled)
  blk : base point = n^3 with its digits at mu+varpi .. mu+varpi+h-1 replaced by a uniform t (only the block resampled)
corner c of either = (base + E_c(n)) with E_c = (n+h_c)^3 - n^3.
|D_Y| with the worst weight (w = conj phase) is E_n |inner(n)|; Gamma_Y = H^3 sum p_Y^2 with p_Y the law of
a(n,z) = (floor((z + E_c)/b^(mu+varpi)) mod H)_(c=2,3,4), z = base mod b^(mu+varpi) (block digits excluded).
Checks |D_Y| <= 4(2 + ln H) Gamma_Y^(1/2) max|A1^| for a flat corner-1 block e(d^2/b) and every other digit function
of every corner chosen by coordinate ascent on |D_Y| (and, separately, random).
Usage: dprime.py law b mu ell varpi h r s n0 X seed restarts sweeps
"""
import sys, cmath, math, random

def e(x): return cmath.exp(2j * math.pi * x)
def digits(x, b, k):
    out = []
    for _ in range(k): out.append(x % b); x //= b
    return out

def main():
    law = sys.argv[1]
    b, mu, ell, varpi, h, r, s, n0, X, seed, restarts, sweeps = [int(a) for a in sys.argv[2:14]]
    rng = random.Random(seed); k = ell - mu; M = b ** k; H = b ** h; Bm = b ** mu; Bmv = b ** (mu + varpi)
    u = s * Bm; hs = (0, r, u, r + u); ns = list(range(n0, n0 + X))
    # rows: list per n of list of (weight, corner digit lists)
    rows = {}; cnt = {}
    for n in ns:
        n3 = n ** 3; E = [(n + hc) ** 3 - n3 for hc in hs]; lst = []
        if law == "nat":
            z = n3 % Bm
            for v in range(M):
                base = z + Bm * v
                lst.append((1.0 / M, [digits(((base + E[c]) // Bm) % M, b, k) for c in range(4)]))
            for uu in range(b ** varpi):           # law of z = base mod b^(mu+varpi): z_true + b^mu * (low varpi digits of v)
                zz = z + Bm * uu
                a = tuple(((zz + E[c]) // Bmv) % H for c in (1, 2, 3))
                cnt[a] = cnt.get(a, 0) + 1.0 / (b ** varpi)
        else:
            beta = (n3 // Bmv) % H; core = n3 - beta * Bmv
            for t in range(H):
                base = core + t * Bmv
                lst.append((1.0 / H, [digits(((base + E[c]) // Bm) % M, b, k) for c in range(4)]))
            zz = n3 % Bmv
            a = tuple(((zz + E[c]) // Bmv) % H for c in (1, 2, 3))
            cnt[a] = cnt.get(a, 0) + 1.0
        rows[n] = lst
    G = H ** 3 * sum((v / X) ** 2 for v in cnt.values())
    flat = [e((d * d % b) / b) for d in range(b)]
    A1 = []
    for t in range(H):
        v = 1
        for d in digits(t, b, h): v *= flat[d]
        A1.append(v)
    mx = max(abs(sum(A1[t] * e(-xi * t / H) for t in range(H)) / H) for xi in range(H))
    bound = 4 * (2 + math.log(H)) * math.sqrt(G) * mx
    fixed = {(0, i) for i in range(varpi, varpi + h)}
    def inner_all(F):
        res = []
        for n in ns:
            acc = 0j
            for wgt, dg in rows[n]:
                p = 1
                for c in range(4):
                    f = 1; dd = dg[c]
                    for i in range(k): f *= F[c][i][dd[i]]
                    p *= f.conjugate() if c in (1, 2) else f
                acc += wgt * p
            res.append(acc)
        return res
    best = 0; rand_best = 0
    for rr in range(restarts):
        F = [[[1 if rr == 0 else e(rng.random()) for d in range(b)] for i in range(k)] for c in range(4)]
        for i in range(varpi, varpi + h): F[0][i] = list(flat)
        rand_best = max(rand_best, sum(abs(z) for z in inner_all(F)) / X)
        for sw in range(sweeps):
            for c in range(4):
                for i in range(k):
                    if (c, i) in fixed: continue
                    for d in range(b):
                        F[c][i][d] = 0; z0 = inner_all(F)
                        F[c][i][d] = 1; z1 = inner_all(F)
                        al = [z1[j] - z0[j] for j in range(X)]
                        bv, bx = -1, 1
                        for g in range(72):
                            x = e(g / 72); y = x.conjugate() if c in (1, 2) else x
                            val = sum(abs(al[j] * y + z0[j]) for j in range(X)) / X
                            if val > bv: bv, bx = val, x
                        F[c][i][d] = bx
        best = max(best, sum(abs(z) for z in inner_all(F)) / X)
    print("%s b=%d mu=%d ell=%d varpi=%d h=%d r=%d s=%d X=%d: Gamma_Y=%.4f max|A1^|=%.4f bound=%.4f  start/random |D|=%.4f  adversary |D|=%.6f  |D|/bound=%.4f"
          % (law, b, mu, ell, varpi, h, r, s, X, G, mx, bound, rand_best, best, best / bound))

main()
