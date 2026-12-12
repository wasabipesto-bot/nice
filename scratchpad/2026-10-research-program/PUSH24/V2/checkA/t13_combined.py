# Experiment 13: Lemma 7.2 + Lemma 6.6 together, with the proof's own high part (Definition 6.1, P = d^3, switches):
#   N(V + aP, x + P*move; setting) = N(V, x; all separated) + aP*alpha + sum_j move_j P beta_j + sum_{aligned} d_c ,
# alpha, beta_j computed from the formal polynomial n_0 only (no high part).  Count formula (numbers ~1e15+ digits).
import sys, time, random
sys.path.insert(0, '.')
from high import *
from formal import Formal
from itertools import product
t0 = time.time()
b = int(sys.argv[1]); ns = int(sys.argv[2]); q = int(sys.argv[3]); seed = int(sys.argv[4]); m = 8
random.seed(seed)
p, d, ups = base_consts(b); P = d ** 3
strings = [[random.choice([0, random.randrange(p), random.randrange(p)]) for _ in range(m)] for _ in range(q + 1)]
lifts = [random.randrange(4 * p) for _ in range(m)]
Hc = random.randrange(p)
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
types = [random.randint(1, p) for _ in range(ns)]
Atop = d * d * random.randint(1, (b ** 4 - 1) // (d * d))
Hh = High(b, P, m, q, C, Dm, Hc, 3, Atop, types)
w, h, T, Theta = Hh.w, Hh.h, Hh.T, Hh.Theta
units = {1: [10], 2: [20, 27], 3: [20, 23, 27]}[q]
unit = -(-Theta // P) * P + 12 * P
x0 = [0] + [u * unit for u in units]; den = 3 * units[-1] + 1; V0 = unit * den
F = Formal(b, m, q, C, Dm, Hc)
alpha, beta, info = F.slopes([0] + units, den)
calc = {2: Calc(b, d ** 2, P, w), 3: Calc(b, d ** 3, P, w)}
def count(V, x, eta):
    poly = root_poly(b, m, q, V, x, C, Dm, Hc, Hh.Hplus(eta))
    p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
    tot = [0] * b
    for j, pj in ((2, p2), (3, p3)):
        sites = sorted(pj.items()); sd = dict(sites)
        gr = merge_close(sites, w)
        assert len(gr) == (ns if j == 3 else 0)
        for g in gr:
            (e1, a1), (e2, a2) = g
            sd[e1] = a1 + a2 * b ** (e2 - e1); del sd[e2]
        sites = sorted(sd.items())
        assert not calc[j].check(sites)
        N, L = calc[j].count(sites); vadd(tot, N)
    return tot
ref = count(V0, x0, {nu: P for nu in range(1, ns + 1)})
n = 0
for mv in ([0] + [0] * q, [1] + [0] * q, [0, 2, -1, 1][:q + 1], [3, -2, 4, -1][:q + 1], [-2, 5, 1, 3][:q + 1]):
    for etav in product([P, 0], repeat=ns):
        eta = {nu + 1: etav[nu] for nu in range(ns)}
        V = V0 + mv[0] * P; x = [0] + [x0[j] + mv[j] * P for j in range(1, q + 1)]
        N = count(V, x, eta)
        pred = [ref[c] + mv[0] * P * alpha[c] + sum(mv[j] * P * beta[j][c] for j in range(1, q + 1)) for c in range(b)]
        for nu in range(ns):
            if etav[nu] == 0:
                dv = dvec(b, types[nu]); pred = [pred[c] + dv[c] for c in range(b)]
        assert all(v.denominator == 1 for v in pred) and [int(v) for v in pred] == N, (mv, etav)
        n += 1
print('b=%d ns=%d q=%d types=%s w=%d T=%.2e V=%.2e: %d (move, setting) combinations: exact affine + switch prediction holds  (%.0fs)' % (b, ns, q, types, w, T, V0, n, time.time() - t0))
