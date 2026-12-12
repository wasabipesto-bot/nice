# Experiment 5: switches on REAL integers (base 8, P = 49 = ord of 8 mod 7^3, small searched label codes,
# guards Z, G by the formulas of Definition 6.1).  Hypotheses S1-S4 are checked directly on the sparse polynomials.
# usage: t5_real_switch.py ns m q seed [nolower]
import sys, time, random
sys.path.insert(0, '.')
from high import *
from itertools import product
t0 = time.time()
ns = int(sys.argv[1]); m = int(sys.argv[2]); q = int(sys.argv[3]); seed = int(sys.argv[4])
nolower = len(sys.argv) > 5 and sys.argv[5] == 'nolower'
random.seed(seed)
b = 8; p, d, ups = base_consts(b); P = mult_order(b, d ** 3)
L0, X, h, acoef, rcoef = collision_consts(b, P)
CODES = {1: {('s', 1): 19, ('u', 1): 3, ('v', 1): 21, ('w', 1): 33, ('T', 0): 62}}
CODES[2] = {('s', 1): 19, ('u', 1): 3, ('v', 1): 21, ('w', 1): 33, ('s', 2): 295, ('u', 2): 126, ('v', 2): 351, ('w', 2): 408, ('T', 0): 473}
ONLY = None
for a_ in sys.argv:
    if a_.startswith('only='): ONLY = tuple(int(c) * 49 for c in a_[5:])
codes = CODES[ns]
strings = [[random.randrange(p) for _ in range(m)] for _ in range(q + 1)]
lifts = [random.randrange(4 * p) for _ in range(m)]
Hc = random.randrange(p)
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
types = [random.randint(1, p - 1) for _ in range(ns)]
if ns == 2: types[1] = p
Atop = d * d * random.randint(1, 60)

def hplus(w, eta):
    Z0 = w + 2 * h + 3 * P
    Z = {nu: Z0 * 4 ** (nu - 1) for nu in range(1, ns + 1)}
    need = w + 4 * h + 3 * Z[ns] + 3 * P
    G = -(-need // P) * P
    T = G * codes[('T', 0)]
    Hp = {T: Atop}
    for nu in range(1, ns + 1):
        c = types[nu - 1]; s = G * codes[('s', nu)]
        Hp[G * codes[('u', nu)]] = L0
        Hp[G * codes[('v', nu)]] = L0
        Hp[G * codes[('w', nu)] - h] = L0 * acoef[c]
        if not nolower: Hp[s - Z[nu]] = L0
        Hp[s + eta[nu]] = L0
    return Hp, G, T

def build(w, eta, tight):
    Hp, G, T = hplus(w, eta)
    if not tight:
        unit = 3 * T + 2 * w
        x = [0] + [unit * u for u in ([1] if q == 1 else [5, 7])][:q + 1]
        V = unit * (3 * (x[-1] // unit) + 1)
    else:
        # minimal separation for m = 1, q = 1 (derived for this mini-root; S1 is verified below anyway)
        assert m == 1 and q == 1
        x = [0, -(-(2 * T + 2 * w) // P) * P]
        V = -(-(5 * T + 6 * w) // (2 * P)) * P
    poly = root_poly(b, m, q, V, x, C, Dm, Hc, Hp)
    return poly, V, x, G, T

tight = (ns == 2)
w = P
while True:
    eta = {nu: P for nu in range(1, ns + 1)}
    poly, V, x, G, T = build(w, eta, tight)
    p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
    mx = max(max(abs(c) for c in p2.values()), max(abs(c) for c in p3.values()), d ** 3 * 2 * X * b ** (h + 3 * P))
    if b ** w > 2 * mx: break
    w += P
M = (m + 1) * V
print('b=8 P=%d h=%d w=%d G=%d T=%d V=%d x=%s m=%d q=%d types=%s  %s' % (P, h, w, G, T, V, x[1:], m, q, types, 'NO LOWER COPIES (negative control)' if nolower else ''))
out = {}
for etav in product([P, 0], repeat=ns):
    if ONLY is not None and etav != ONLY: continue
    eta = {nu + 1: etav[nu] for nu in range(ns)}
    poly, V, x, G, T = build(w, eta, tight)
    n = value(sorted(poly.items()), b, d)
    p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
    n2 = n * n; n3 = n2 * n
    real = digit_counts(n2, b); vadd(real, digit_counts(n3, b))
    lens = [ndigits(n2, b), ndigits(n3, b)]
    form = [0] * b
    hyp_ok = True
    for j, pj, U in ((2, p2, n2), (3, p3, n3)):
        sites = sorted(pj.items())
        sd = dict(sites)
        for g in merge_close(sites, w):
            assert len(g) == 2 and j == 3
            (e1, a1), (e2, a2) = g
            sd[e1] = a1 + a2 * b ** (e2 - e1); del sd[e2]
        sites = sorted(sd.items())
        cc = Calc(b, d ** j, P, w)
        bad = cc.check(sites)
        if bad: hyp_ok = False; print('   hypotheses violated:', bad[:3])
        else:
            N, L = cc.count(sites)
            assert N == digit_counts(U, b) and L == ndigits(U, b), 'count formula != real digits'
            vadd(form, N)
    out[etav] = (real, lens)
    print('  setting %s: n has %d octal digits, n^3 %d; S1-S4 %s; formula==real: %s  (%.0fs)' % (
        ['sep' if e else 'al' for e in etav], ndigits(n, b), lens[1], hyp_ok, form == real if hyp_ok else 'n/a', time.time() - t0))
if ONLY is not None:
    import json
    json.dump({'eta': list(ONLY), 'types': types, 'real': out[ONLY][0], 'lens': out[ONLY][1]}, open('t5_two_%s.json' % ''.join(str(e // 49) for e in ONLY), 'w'))
    sys.exit(0)
ref = out[tuple([P] * ns)]
for etav, (real, lens) in out.items():
    pred = list(ref[0])
    for nu in range(ns):
        if etav[nu] == 0: vadd(pred, dvec(b, types[nu]))
    print('  %s: lengths equal %s; N - N(all separated) = %s ; predicted sum of d_c = %s ; MATCH=%s' % (
        ['sep' if e else 'al' for e in etav], lens == ref[1], [real[i] - ref[0][i] for i in range(b)],
        [pred[i] - ref[0][i] for i in range(b)], real == pred))
