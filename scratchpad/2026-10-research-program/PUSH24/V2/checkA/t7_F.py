# Experiment 7: Lemma 7.2 (7.1), Lemma 7.3 (||F - F_id||_1 bounded independently of m), Lemma 7.5 (location of t*)
# with the proof's own design (Definitions 5.1, 5.2, strings of Lemma 4.1, coefficients of Definition 4.2).
# usage: t7_F.py b M0 [seed for lifts; 0 = no lifts]
import sys, time, random
sys.path.insert(0, '.')
from formal import *
from design import marginals, offsets
from math import gcd
t0c = time.time()
b = int(sys.argv[1]); M0 = int(sys.argv[2]); seed = int(sys.argv[3]) if len(sys.argv) > 3 else 0
r = marginals(b, full=True)
p = b - 1; q = p + 1; d = base_consts(b)[1]
m = 2 * (p - 1) * M0
thr = Fr(1, 2 * (p - 1))
assert all(x >= thr for x in r['Astar']) and all(x >= thr for l in range(1, p + 1) for x in r['A'][l]), 'IC fails'
marg = [r['Astar']] + [r['A'][l] for l in range(1, p + 1)] + [r['Astar']]
strings = [strings_41(p, M0, marg[l]) for l in range(q + 1)]
# Lemma 4.1 (i),(ii)
for l in range(q + 1):
    s = strings[l]
    assert all(abs(s.count(a) - m * marg[l][a]) < p - 2 for a in range(p))
    diffs = [(s[i - 1] - s[i]) % p for i in range(1, m)]
    assert diffs.count(0) <= p - 1
    dev = sum(abs(diffs.count(c) - 2 * M0) for c in range(1, p))
    assert dev <= 1 + 2 * (p - 1)
if seed:
    random.seed(seed); lifts = [random.randrange(4 * p) for _ in range(m)]
else:
    lifts = [0] * m
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
Hc = (0 - sum(C[i] + sum(Dm[i][1:]) for i in range(m))) % p
F = Formal(b, m, q, C, Dm, Hc)
print('b=%d p=%d m=%d: n0 %d terms, n0^2 %d, n0^3 %d  (%.0fs)' % (b, p, m, len(F.n0), len(F.n02), len(F.n03), time.time() - t0c), flush=True)
t0 = r['t0']
den = 1
for x in t0[1:]: den = den * x.denominator // gcd(den, x.denominator)
tau = [0] + [int(x * den) for x in t0[1:]]
alpha, beta, info = F.slopes(tau, den)
print('  macro sites with clusters: square %d, cube %d  (%.0fs)' % (info[2][0], info[3][0], time.time() - t0c), flush=True)
assert sum(alpha) == 5 * (m + 1) and all(sum(beta[j]) == 0 for j in range(1, q + 1)), 'coordinate sums'
def Fmap(t): return [alpha[c] + sum(t[j] * beta[j][c] for j in range(1, q + 1)) for c in range(b)]
# ideal map
u = r['u']
def S(t):
    t1 = t[1]; tq = t[q]
    out = [(1 - t1) * r['Astar'][0]]
    for c in range(1, p):
        out.append((1 + t1 - tq) * r['Astar'][c] + sum((t[l + 1] - t[l]) * r['A'][l][c] for l in range(1, p + 1)))
    out.append(sum((t[l + 1] - t[l]) * r['A'][l][0] for l in range(1, p + 1)) + (2 * t1 - tq) * r['Astar'][0])
    return out
def Fid(t):
    s = S(t); return [m * (2 * s[c] + 3 * u[c]) for c in range(b)]
F0 = Fmap(t0); Fi0 = Fid(t0)
assert all(x == Fr(5 * m, b) for x in Fi0)
G0 = [F0[c] - Fi0[c] for c in range(b)]
nG0 = sum(abs(x) for x in G0)
# gamma_j = beta_j - d F_id / d t_j
gam = [None]
for j in range(1, q + 1):
    t = list(t0); t[j] += 1
    f1 = Fid(t)
    gam.append([beta[j][c] - (f1[c] - Fi0[c]) for c in range(b)])
sg = sum(sum(abs(x) for x in gam[j]) for j in range(1, q + 1))
rho = r['rho']
supG = nG0 + rho * sg
print('  ||F(t0)-F_id(t0)||_1 = %.3f ; sum_j ||gamma_j||_1 = %.1f ; sup over the box K_rho <= %.3f ; Lemma 7.3 bound 3p^2 = %d (before simplification 2p^2+5p+25 = %d) ; total mass 5(m+1) = %d' % (
    float(nG0), float(sg), float(supG), 3 * p * p, 2 * p * p + 5 * p + 25, 5 * (m + 1)), flush=True)
# solve Pi F(t0 + (tau',0)) = 5(m+1)/b : B tau' = Pi(5(m+1)/b - F(t0))
n_ = p
A = [[beta[j][c] for j in range(1, p + 1)] + [Fr(5 * (m + 1), b) - F0[c]] for c in range(p)]
sing = False
for col in range(n_):
    piv = next((rw for rw in range(col, n_) if A[rw][col] != 0), None)
    if piv is None: sing = True; break
    A[col], A[piv] = A[piv], A[col]
    pv = A[col][col]
    A[col] = [x / pv for x in A[col]]
    for rw in range(n_):
        if rw != col and A[rw][col] != 0:
            f = A[rw][col]
            A[rw] = [x - f * y for x, y in zip(A[rw], A[col])]
if sing:
    print('  B singular at this m')
else:
    tp = [A[rw][n_] for rw in range(n_)]
    tstar = list(t0)
    for j in range(1, p + 1): tstar[j] = t0[j] + tp[j - 1]
    Fs = Fmap(tstar)
    assert all(x == Fr(5 * (m + 1), b) for x in Fs), 'last coordinate'
    mx = max(abs(x) for x in tp)
    iota = (1 + 3 / r['Astar'][0]) / r['eps']
    print('  t*: |t*-t0|_inf = %.3e ; m*|t*-t0|_inf = %.2f ; proof bound (valid for m >= 24 iota p^2/rho) iota*(5+3p^2) = %.3e ; rho = %.3e ; needed m >= %.3e' % (
        float(mx), float(m * mx), float(iota * (5 + 3 * p * p)), float(rho), float(24 * iota * p * p / rho)))
print('  %.0fs' % (time.time() - t0c))
