# Negative control for Experiment 3b: remove the lower copies b^(s - Z) from H+ (everything else as in Definition 6.1)
# and see whether "N(aligned) - N(separated) = d_c" survives.  Count formula; hypotheses S1-S4 still checked.
import sys, time, random
sys.path.insert(0, '.')
from high import *
t0 = time.time()
b = 8; m = 8; q = 2
p, d, ups = base_consts(b); P = d ** 3
broken = 0; tried = 0
for seed in range(1, 13):
    random.seed(seed)
    strings = [[random.choice([0, 0, random.randrange(p)]) for _ in range(m)] for _ in range(q + 1)]   # many zero residues
    lifts = [random.randrange(4 * p) for _ in range(m)]
    Hc = random.randrange(p)
    C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
    c = random.randint(1, p)
    Atop = d * d * random.randint(1, 50)
    Hh = High(b, P, m, q, C, Dm, Hc, 3, Atop, [c])
    w, h, T = Hh.w, Hh.h, Hh.T
    unit = -(-Hh.Theta // P) * P
    x = [0, 20 * unit, 27 * unit]; V = unit * 82; M = (m + 1) * V
    res = {}
    for variant in ('design', 'nolower'):
        for eta1 in (P, 0):
            Hp = Hh.Hplus({1: eta1})
            if variant == 'nolower':
                s = Hh.G * Hh.code[('s', 1)]
                del Hp[s - Hh.Z[1]]
            poly = root_poly(b, m, q, V, x, C, Dm, Hc, Hp)
            p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
            tot = [0] * b
            for j, pj in ((2, p2), (3, p3)):
                sites = sorted(pj.items()); sd = dict(sites)
                for g in merge_close(sites, w):
                    (e1, a1), (e2, a2) = g
                    sd[e1] = a1 + a2 * b ** (e2 - e1); del sd[e2]
                sites = sorted(sd.items())
                cc = Calc(b, d ** j, P, w)
                assert not cc.check(sites)
                N, L = cc.count(sites); vadd(tot, N)
            res[(variant, eta1)] = tot
    dv = dvec(b, c)
    for variant in ('design', 'nolower'):
        diff = [res[(variant, 0)][i] - res[(variant, P)][i] for i in range(b)]
        ok = diff == dv
        if variant == 'design': assert ok, 'Lemma 6.6 fails'
        else:
            tried += 1
            if not ok:
                broken += 1
                if broken <= 3: print('  seed %d type %d: WITHOUT lower copies N(al)-N(sep) - d_c = %s' % (seed, c, [diff[i] - dv[i] for i in range(b)]))
print('design: Lemma 6.6 held in all %d seeds; negative control (no lower copies): effect differs from d_c in %d of %d seeds  (%.0fs)' % (tried, broken, tried, time.time() - t0))
