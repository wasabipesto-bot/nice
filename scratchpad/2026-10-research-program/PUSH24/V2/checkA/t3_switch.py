# Experiment 3b: Lemma 6.5 (site structure: S1-S4 checked directly on the sparse polynomials n^2, n^3 with the
# proof's own parameters of Definition 6.1, P = d^3) and Lemma 6.6 (switch effect) via the count formula.
# The numbers are far too long for real digits here; Lemma 1.2 is tested on real digits in t1/t2/t5.
import sys, time, random
sys.path.insert(0, '.')
from high import *
from itertools import product
t0 = time.time()
b = int(sys.argv[1]); ns = int(sys.argv[2]); q = int(sys.argv[3]); seed = int(sys.argv[4]) if len(sys.argv) > 4 else 1
m = int(sys.argv[5]) if len(sys.argv) > 5 else 8
random.seed(seed)
p, d, ups = base_consts(b)
P = d ** 3
strings = [[random.randrange(p) for _ in range(m)] for _ in range(q + 1)]
for l in range(q + 1):
    strings[l][random.randrange(2, m)] = 0
lifts = [random.randrange(4 * p) for _ in range(m)]
Hc = random.randrange(p)
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
types = [random.randint(1, p) for _ in range(ns)]
if ns >= 2: types[0] = p; types[1] = 1          # include the special generator d_p
jmax = 3
Atop = d * d * random.randint(1, (b ** (jmax + 1) - 1) // (d * d))
Hh = High(b, P, m, q, C, Dm, Hc, jmax, Atop, types)
w, h, T, Theta = Hh.w, Hh.h, Hh.T, Hh.Theta
units = {1: [10], 2: [20, 27], 3: [20, 23, 27]}[q]
unit = -(-Theta // P) * P
x = [0] + [u * unit for u in units]
V = unit * (3 * units[-1] + 1)
M = (m + 1) * V
print('b=%d d=%d P=%d m=%d q=%d types=%s  h=%d w=%d G=%d T=%.3e Theta=%.3e V=%.3e' % (b, d, P, m, q, types, h, w, Hh.G, T, Theta, V))
calc = {2: Calc(b, d ** 2, P, w), 3: Calc(b, d ** 3, P, w)}
results = {}
for etav in product([P, 0], repeat=ns):
    eta = {nu + 1: etav[nu] for nu in range(ns)}
    poly = root_poly(b, m, q, V, x, C, Dm, Hc, Hh.Hplus(eta))
    p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
    tot = [0] * b; lens = []
    for j, pj in ((2, p2), (3, p3)):
        sites = sorted(pj.items())
        groups = merge_close(sites, w)
        # Lemma 6.5(a),(b): the only close pairs are the designed pairs of the cube at 3M + 3 s_nu - h
        if j == 2:
            assert not groups, ('unexpected close sites in n^2', groups[:2])
        else:
            assert len(groups) == ns and all(len(g) == 2 for g in groups), ('designed pairs', len(groups))
            got = {}
            for g in groups:
                (e1, a1), (e2, a2) = g
                got[e1] = (e2 - e1, a1, a2)
            sd = dict(sites)
            for nu in range(1, ns + 1):
                c = types[nu - 1]
                s_nu = Hh.G * Hh.code[('s', nu)]
                e1 = 3 * M + 3 * s_nu - h
                assert e1 in got, 'designed pair position'
                dist, a1, a2 = got[e1]
                assert dist == h + 3 * eta[nu]
                D3 = d ** 3
                assert a1 == D3 * (c * b ** h + Hh.r[c]) and a2 == D3 * Hh.X, 'designed pair coefficients'
                K = Hh.X * b ** (h + 3 * eta[nu]) + c * b ** h + Hh.r[c]
                Kal = (Hh.X + c) * b ** h + Hh.r[c]; Ksep = Hh.X * b ** (h + 3 * P) + c * b ** h + Hh.r[c]
                assert K == (Kal if eta[nu] == 0 else Ksep)
                del sd[e1 + dist]
                sd[e1] = D3 * K
            sites = sorted(sd.items())
        bad = calc[j].check(sites)
        assert not bad, ('S1-S4 violated', j, bad[:4])
        N, L = calc[j].count(sites)
        # Lemma 6.5(d)
        assert L == j * M + j * T + ndigits(Atop ** j, b), 'length'
        vadd(tot, N); lens.append(L)
        nsites = len(sites)
    results[etav] = (tot, lens, nsites)
ref = results[tuple([P] * ns)]
okc = 0
for etav, (tot, lens, nsites) in results.items():
    pred = list(ref[0])
    for nu in range(ns):
        if etav[nu] == 0: vadd(pred, dvec(b, types[nu]))
    assert lens == ref[1], 'lengths differ between settings'
    assert tot == pred, ('switch effect', etav, [tot[i] - pred[i] for i in range(b)])
    okc += 1
print('  %d settings: S1-S4 hold for n^2 and n^3 (cube: %d sites), only the %d designed pairs are close;'
      ' N(setting) - N(all separated) = sum of d_c over aligned switches; lengths fixed  (%.1fs)' % (okc, ref[2], ns, time.time() - t0))
