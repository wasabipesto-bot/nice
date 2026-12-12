"""C5: large bases (b = 216 = b0) at the proof's m, integer-scaled; Lemma 7.5's own perturbation argument
but with the MEASURED slope defect (known part exact + rigorous bound for the unknown part) instead of 2c2/rho.
  B = 2mJ + Pi*gamma';  ||E|| <= iota * sum_j ||gamma_j||_1 / (2m);  |t*-t0| <= iota*||r||_1 / (2m(1-||E||)).
usage: c5_big.py b"""
import sys, time
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cc import *
from c2_scale import fmt
from math import lcm

b = int(sys.argv[1])
T0 = time.time()
D = design(b)
p, q, P, rho, iota, t0, ups = D['p'], D['q'], D['P'], D['rho'], D['iota'], D['t0'], D['ups']
d = D['d']
prime = all(p % k for k in range(2, int(p ** 0.5) + 1))
eta = rho / (24 * b * iota)
nG = comb(q + 3, 3)
m1 = 24 * iota * p * p / rho
m2 = 3 * b * nG / eta ** 2 + 1
mneed = max(m1, m2)
M0 = -(-mneed.numerator // (mneed.denominator * 2 * (p - 1)))
m = 2 * (p - 1) * M0
use_eta = eta  # section 9 takes eta = rho/(24 b iota) for every p
print('b=%d p=%d (%s) IC=%s rho=%s iota=%s eta=%s  m=%s  [%.1fs]' % (b, p, 'prime' if prime else 'composite', D['IC'],
      fmt(rho), fmt(iota), fmt(eta), fmt(Fr(m)), time.time() - T0))

# omega as integer vectors with a common denominator
om = {}
for kp in (1, 2):
    for dl in range(1, p):
        om[(kp, dl)] = omega(b, kp, dl)
Dn = 1
for v in om.values():
    for x in v:
        Dn = lcm(Dn, x.denominator)
omI = {k: [int(x * Dn) for x in v] for k, v in om.items()}
print('  omega common denominator %d [%.1fs]' % (Dn, time.time() - T0))

# known part slopes (integers scaled by Dn) and constant; sl[j][c]
sl = [[0] * b for _ in range(q + 2)]  # index j = 1..q ; j = q+1 means the constant (t_{q+1} = 1)
cst_extra = [0] * b


def add_state(l, vec, k):
    # (t_{l+1} - t_l) * vec * k
    row = sl[l + 1]
    for c, x in enumerate(vec):
        if x:
            row[c] += k * x
    if l >= 1:
        row = sl[l]
        for c, x in enumerate(vec):
            if x:
                row[c] -= k * x


zc = []
worst41 = Fr(0)
for l in range(q + 1):
    n = string_counts(p, M0, D['marg'][l])
    st = string_stats(p, n, M0)
    worst41 = max(worst41, max(abs(st['cnt'][a] - m * D['marg'][l][a]) for a in range(p)))
    for band in (0, 1):
        cnt = st['cnt'][:]
        cnt[st['a0']] -= 1
        cnt[st['a1']] -= 1
        if band == 1:
            cnt[st['alast']] -= 1
        for a in range(p):
            k = cnt[a]
            if not k:
                continue
            if a != 0:
                cc = a
            elif l == 0:
                cc = 0
            elif l < q:
                cc = p
            else:
                sl[1][p] += 2 * k * Dn
                sl[q][p] -= k * Dn
                sl[q + 1][0] += k * Dn
                sl[1][0] -= 2 * k * Dn
                continue
            vec = [0] * b
            vec[cc] = Dn
            add_state(l, vec, k)
    dif = dict(st['diff'])
    for x in st['d12']:
        dif[x] -= 1
    zc.append(dif.get(0, 0))
    for kp in (1, 2, 1):
        vec = [0] * b
        for x, k in dif.items():
            if x == 0 or k == 0:
                continue
            w = omI[(kp, (ups * x) % p)]
            for c in range(b):
                vec[c] += k * w[c]
        add_state(l, vec, 1)
print('  known part built; Lemma 4.1 (i) max error %s (< p-2 = %d) [%.1fs]' % (fmt(worst41), p - 2, time.time() - T0))

# formal gaps, integer scaled positions
den = 1
for j in range(1, q + 1):
    den = lcm(den, t0[j].denominator)
TI = [None] + [int(t0[j] * den) for j in range(1, q + 1)]
sites = []
for r in range(0, 4):
    for S in combinations_with_replacement(range(1, q + 1), r):
        sites.append((sum(TI[j] for j in S), S))
sites.sort()
assert all(sites[i][0] < sites[i + 1][0] for i in range(len(sites) - 1)) and sites[-1][0] < den
Lall = [0] * (q + 1)
Lam_small = {}  # states 0..q-1: single gap each
for i, (v, S) in enumerate(sites):
    nS = sites[i + 1][1] if i + 1 < len(sites) else ()
    slp = {}
    for j in nS:
        slp[j] = slp.get(j, 0) + 1
    for j in S:
        slp[j] = slp.get(j, 0) - 1
    for j, k in slp.items():
        Lall[j] += abs(k)
del sites
print('  %d formal sites sorted; max_j Lambda_j = %d [%.1fs]' % (nG, max(Lall[1:]), time.time() - T0))
# per-state Lambda for states 0..q-1 is |e_{l+1} - e_l| (one gap), state q: bounded by Lall
tt_ext = [Fr(0)] + t0[1:] + [Fr(1)]
st_len = [tt_ext[l + 1] - tt_ext[l] for l in range(q + 1)]
M_col = 19 + 3 * sum(zc[l] * st_len[l] for l in range(q + 1))
M_dev = 3 * b * use_eta * m


def Lam_state(l, j):
    if l < q:
        return int(j == l + 1) + int(j == l)
    return Lall[j]


S = [None] + [19 * Lall[j] + 3 * sum(zc[l] * Lam_state(l, j) for l in range(q + 1) if zc[l]) + 3 * b * use_eta * m * Lall[j]
              for j in range(1, q + 1)]

# F_K(t0), F_id(t0), gamma
FK0 = [Fr(sl[q + 1][c], Dn) + sum(Fr(sl[j][c], Dn) * t0[j] for j in range(1, q + 1)) for c in range(b)]
Fi0 = Fid(D, m, t0)
GK = [x - y for x, y in zip(FK0, Fi0)]
nGK = sum(abs(x) for x in GK)
S0 = S_of_t(D, t0)
gam = []
for j in range(1, q + 1):
    e = t0[:]
    e[j] += 1
    S1 = S_of_t(D, e)
    g = sum(abs(Fr(sl[j][c], Dn) - 2 * m * (S1[c] - S0[c])) for c in range(b))
    gam.append(g)
print('  ||F(t0)-F_id(t0)||_1: known part %s, unknown mass %s + %s ; Lemma 7.3 bound 2p^2+5p+25 (+3b eta m) = %d (+%s)'
      % (fmt(nGK), fmt(M_col), fmt(M_dev), 2 * p * p + 5 * p + 25, fmt(3 * b * use_eta * m)))
print('  max_j ||gamma_j||_1: known %s, + unknown <= %s ; proof bound 2c2/rho = %s'
      % (fmt(max(gam)), fmt(max(S[1:])), fmt(2 * (3 * p * p + 3 * b * use_eta * m) / rho)))
sumg = sum(gam[j - 1] + S[j] for j in range(1, p + 1))
E = iota * sumg / (2 * m)
r1 = 5 + nGK + M_col + M_dev
tau = iota * r1 / (2 * m * (1 - E))
print('  ||E|| <= %s (proof: <= 1/4) ; |t* - t0|_inf <= %s = %s rho (proof: < rho/2; uses iota, not the exact J^-1)'
      % (fmt(E), fmt(tau), fmt(tau / rho)))
print('  [%.1fs]' % (time.time() - T0))
