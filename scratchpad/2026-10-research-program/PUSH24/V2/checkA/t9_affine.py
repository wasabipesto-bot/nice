# Experiment 9: Lemma 7.2 on REAL integers: N(n) = V*alpha + sum x_j beta_j + E on a chamber, with alpha, beta_j computed
# from the formal polynomial n_0 alone (formal.py: Phi_mu, sign of kappa^(s*)), i.e. independent of the high part.
# usage: t9_affine.py b q seed
import sys, time, random
sys.path.insert(0, '.')
from formal import *
from root import *
from ra import *
from fractions import Fraction as Fr
tc = time.time()
b = int(sys.argv[1]); q = int(sys.argv[2]); seed = int(sys.argv[3]); m = 8
random.seed(seed)
p, d, ups = base_consts(b); P = mult_order(b, d ** 3)
strings = [[random.randrange(p) for _ in range(m)] for _ in range(q + 1)]
for l in range(q + 1): strings[l][random.randrange(2, m)] = 0
lifts = [random.randrange(4 * p) for _ in range(m)]
Hc = random.randrange(p)
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
units = {1: [10], 2: [20, 27], 3: [20, 23, 27]}[q]
F = Formal(b, m, q, C, Dm, Hc)
tau = [0] + units; den = 3 * units[-1] + 1
alpha, beta, info = F.slopes(tau, den)
def real_count(V, x, Hp, w):
    poly = root_poly(b, m, q, V, x, C, Dm, Hc, Hp)
    n = value(sorted(poly.items()), b, d)
    p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
    for j, pj in ((2, p2), (3, p3)):
        bad = Calc(b, d ** j, P, w).check(sorted(pj.items()))
        assert not bad, bad[:3]
    n2 = n * n; n3 = n2 * n
    N = digit_counts(n2, b); vadd(N, digit_counts(n3, b))
    return N, ndigits(n, b)
for trial, Hdesc in enumerate(['Atop only', 'Atop + extra monomials']):
    Atop = d * d * random.randint(1, 9)
    # find w for this high part
    w = P
    while True:
        T = 2 * w if trial == 0 else 7 * w
        Hp = {T: Atop}
        if trial == 1:
            Hp[w] = d * d * 3; Hp[3 * w] = d * d * 11           # two more positive monomials (integer multiples of d^2)
        unit = 3 * T + 2 * w + 6 * P
        x = [0] + [u * unit for u in units]; V = unit * den
        poly = root_poly(b, m, q, V, x, C, Dm, Hc, Hp)
        p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
        mx = max(max(abs(c) for c in p2.values()), max(abs(c) for c in p3.values()))
        if b ** w > 2 * mx: break
        w += P
    N0, nd = real_count(V, x, Hp, w)
    tests = 0
    for mv in ([1] + [0] * q, [0, 2] + [0] * (q - 1), [0] + [0] * (q - 1) + [-3], [2] + [1] * q, [-1] + [3, -2, 1][:q], [5] + [-2, 3, 2][:q]):
        V2 = V + mv[0] * P; x2 = [0] + [x[j] + mv[j] * P for j in range(1, q + 1)]
        N1, _ = real_count(V2, x2, Hp, w)
        pred = [N0[c] + mv[0] * P * alpha[c] + sum(mv[j] * P * beta[j][c] for j in range(1, q + 1)) for c in range(b)]
        assert all(x_.denominator == 1 for x_ in pred) and [int(x_) for x_ in pred] == N1, ('affine formula fails', mv, [N1[c] - pred[c] for c in range(b)])
        tests += 1
    print('b=%d q=%d m=%d P=%d w=%d T=%d (%s): n has %d digits; N(V+aP, x+P*move) = N + aP*alpha + sum move_j P beta_j exactly for %d moves  (%.0fs)' % (
        b, q, m, P, w, T, Hdesc, nd, tests, time.time() - tc), flush=True)
print('   P*alpha =', [str(P * a) for a in alpha])
for j in range(1, q + 1): print('   P*beta_%d =' % j, [str(P * x_) for x_ in beta[j]])
