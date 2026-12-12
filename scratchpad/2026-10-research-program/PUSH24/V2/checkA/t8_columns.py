# Experiment 8: the column formulas (i), (ii) of PROOF §7 checked EXACTLY, column by column, against the limiting map
# computed from the formal polynomial n_0 (full design: q = b offsets at the nominal point t0, strings of Lemma 4.1).
# usage: t8_columns.py b M0 [liftseed]
import sys, time, random
sys.path.insert(0, '.')
from formal import *
from design import marginals
from math import gcd
tc = time.time()
b = int(sys.argv[1]); M0 = int(sys.argv[2]); seed = int(sys.argv[3]) if len(sys.argv) > 3 and sys.argv[3].isdigit() else 0
r = marginals(b, full=True)
p = b - 1; q = p + 1; p_, d, ups = base_consts(b)
m = 2 * (p - 1) * M0
marg = [r['Astar']] + [r['A'][l] for l in range(1, p + 1)] + [r['Astar']]
if 'uniform' in sys.argv:
    random.seed(1234)
    def rv():
        w_ = [Fr(random.randint(10, 30)) for _ in range(p)]; sw = sum(w_)
        v = [x / sw for x in w_]
        return v if all(x >= Fr(1, 2 * (p - 1)) for x in v) else [Fr(1, p)] * p
    marg = [rv() for _ in range(q + 1)]
strings = [strings_41(p, M0, marg[l]) for l in range(q + 1)]
if seed:
    random.seed(seed); lifts = [random.randrange(4 * p) for _ in range(m)]
else: lifts = [0] * m
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
Hc = (0 - sum(C[i] + sum(Dm[i][1:]) for i in range(m))) % p
F = Formal(b, m, q, C, Dm, Hc)
t0 = r['t0']
den = 1
for x in t0[1:]: den = den * x.denominator // gcd(den, x.denominator)
tau = [0] + [int(x * den) for x in t0[1:]]
K = F.K; M = (m + 1) * K
isprime = all(p % s for s in range(2, p))
def per_column(j):
    pj = F.n02 if j == 2 else F.n03
    lower = [F.n0] if j == 2 else [F.n02, F.n0]
    D = d ** j; P = mult_order(b, D); calc = Calc(b, D, P, P)
    sgn = {}
    for k, c in pj.items(): sgn[k] = 1 if c > 0 else -1
    for s, low in enumerate(lower, start=1):
        for k, c in low.items(): sgn[k + s * M] = 1 if c > 0 else -1
    sgn[j * M] = 1
    def pos(key):
        a, code = divmod(key, K); x = a * den; jj = 1
        while code:
            code, rr = divmod(code, 4)
            if rr: x += rr * tau[jj]
            jj += 1
        return x
    keys = sorted(sgn, key=pos); poss = [pos(k) for k in keys]
    acc = 0; Phi = [0] * len(keys)
    for idx in range(len(keys) - 1, -1, -1):
        Phi[idx] = acc % D; acc += pj.get(keys[idx], 0)
    ncol = j * (m + 1)
    Gam = [[0] * b for _ in range(ncol)]           # numerators over den*P
    # also record, per column, the list of (start, end, Phi, sign) pieces
    for idx in range(len(keys) - 1):
        pv = calc.pi(Phi[idx], sgn[keys[idx]])
        lo, hi = poss[idx], poss[idx + 1]
        a = lo // den
        while lo < hi:
            end = min(hi, (a + 1) * den)
            ln = end - lo
            row = Gam[a]
            for c in range(b): row[c] += ln * pv[c]
            lo = end; a += 1
    return Gam, P, calc
t = t0
seg = [t[1]] + [t[l + 1] - t[l] for l in range(1, q)] + [1 - t[q]]      # lengths of the state intervals l = 0..q
# ---- square, claim (i)
Gam, P, calc = per_column(2)
nb = 0
for beta in (0, 1):
    for i in range(2, m if beta == 0 else m - 1):
        a = beta * m + i
        pred = [Fr(0)] * b
        for l in range(q + 1):
            res = strings[l][i]
            if res != 0: pred[res] += seg[l]
            elif l == 0: pred[0] += seg[l]
            elif l <= q - 1: pred[p] += seg[l]
            else:
                pred[p] += 2 * t[1] - t[q]; pred[0] += 1 - 2 * t[1]
        got = [Fr(x, den * P) for x in Gam[a]]
        assert got == pred, ('claim (i) fails in square column', a)
        nb += 1
print('b=%d m=%d: claim (i) exact in all %d bulk square columns  (%.0fs)' % (b, m, nb, time.time() - tc), flush=True)
# non-bulk square columns: is the rule violated there? (information only)
viol = []
for a in range(2 * m + 2):
    beta, i = divmod(a, m) if a < 2 * m else (2, a - 2 * m)
    if beta <= 1 and ((beta == 0 and 2 <= i <= m - 1) or (beta == 1 and 2 <= i <= m - 2)): continue
    viol.append(a)
print('   boundary square columns:', viol, '(count %d)' % len(viol))
if 'nocube' in sys.argv: sys.exit(0)
# ---- cube, claim (ii)
Gam, P, calc = per_column(3)
kp = {0: 1, 1: 2, 2: 1}
def omega(kk, delta):
    g = gcd(3 * kk, d * d // p)
    Kc = [xi for xi in range(d * d) if (xi - 3 * kk * delta) % (g * p) == 0]
    v = [Fr(0)] * b
    for xi in Kc: v[(b * xi) // (d * d)] += Fr(1, len(Kc))
    return v
omc = {}
nb = 0; nzero = 0; maxdev = Fr(0); sumdev = Fr(0); agg = {}
for beta in (0, 1, 2):
    kk = kp[beta]; agg[beta] = [Fr(0)] * b
    for i in range(3, m):
        a = beta * m + i
        pred = [Fr(0)] * b; zmass = Fr(0)
        for l in range(q + 1):
            delta = (ups * (strings[l][i - 1] - strings[l][i])) % p
            if delta == 0: zmass += seg[l]; continue
            if (kk, delta) not in omc: omc[(kk, delta)] = omega(kk, delta)
            om = omc[(kk, delta)]
            for c in range(b): pred[c] += seg[l] * om[c]
        got = [Fr(x, den * P) for x in Gam[a]]
        diff = [got[c] - pred[c] for c in range(b)]
        if isprime:
            assert all(x >= 0 for x in diff) and sum(diff) == zmass, ('claim (ii) fails in cube column', a)
        else:
            dv = sum(abs(x) for x in diff)
            sumdev += dv; maxdev = max(maxdev, dv)
            agg[beta] = [agg[beta][c] + diff[c] for c in range(b)]
        if zmass: nzero += 1
        nb += 1
if isprime:
    print('   claim (ii) exact (orbit identity, p prime) in all %d bulk cube columns; %d of them contain a state with p | delta  (%.0fs)' % (nb, nzero, time.time() - tc))
else:
    print('   composite p, lifts %s: aggregate ||sum_i (Gamma_i - pred_i)||_1 per band = %s (this includes the <= p-1 columns per state with p | delta)' % ('random' if seed else 'none', [round(float(sum(abs(x) for x in agg[bb])), 3) for bb in (0, 1, 2)]))
    print('   composite p: sum over %d bulk cube columns of ||Gamma - sum_l seg_l omega(delta_l)||_1 = %.3f (max %.3f); %d columns with a state p | delta  (%.0fs)' % (nb, float(sumdev), float(maxdev), nzero, time.time() - tc))
