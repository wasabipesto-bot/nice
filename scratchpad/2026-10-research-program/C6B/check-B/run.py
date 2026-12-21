# Checker B: exact D(n), exterior count, family arcs/intersections, bounds. Usage:
#   python run.py k j ell0 aNum cNum [den]   phases a = floor(aNum*p/den), c = floor(cNum*p/den), den default 180
#   j = 0 -> canonical j
import sys, json, time, gc, resource
import numpy as np
import gmpy2
from gmpy2 import mpz
from fractions import Fraction as Fr
from member import params, build_n, digits, digits_from_bytes, canonical_j

k = int(sys.argv[1]); j = int(sys.argv[2]); ell0 = int(sys.argv[3])
an, cn = int(sys.argv[4]), int(sys.argv[5]); den = int(sys.argv[6]) if len(sys.argv) > 6 else 180
b = 1 << k; p = b - 1
cj = canonical_j(k)
if j == 0:
    assert len(cj) == 1, cj
    j = cj[0]
a = an * p // den; c = cn * p // den
P = params(k, j, ell0, a, c)
m, s, E, V, L, o = P['m'], P['s'], P['E'], P['V'], P['L'], P['o']
R = dict(k=k, j=j, canonical=(j in cj), ell0=ell0, a=f"{an}/{den}", c=f"{cn}/{den}", m=m, s=s, E=E, V=V, L=L, o=o)
t0 = time.time()
n = build_n(P)
if k <= 21:  # naive cross-check of the byte-placement build
    T = [P['T0']] + [(ell0 - m * P['v0'] - P['beta'] - P['J'] - 6 * P['h'] * P['Ds'] - 3 * (i - 1) * P['Ds'] ** 2) * P['inv3'] % p for i in range(1, s)] + [P['Ts']]
    H = [P['h']] + [P['Ds']] * (s - 1) + [P['z']]
    nn = mpz(P['cst']) * p * p * mpz(b) ** (L - 3) + (mpz(b) ** E - 1) // p + sum((H[i] + p * T[i]) * mpz(b) ** (E - i * m) for i in range(s + 1))
    R['naive_build_equal'] = bool(nn == n)
ln = (n.bit_length() + k - 1) // k
n2 = n * n
if k >= 29:   # chunked cube to cap GMP scratch memory
    w = ((n.bit_length() // 16) // 64 + 1) * 64
    acc = gmpy2.xmpz(0)
    pos = 0
    while pos < n.bit_length():
        part = gmpy2.f_mod_2exp(n >> pos, w) if True else None
        if part:
            acc += (n2 * part) << pos
        del part; gc.collect()
        pos += w
    n3 = mpz(acc); del acc
else:
    n3 = n2 * n
del n
l2 = (n2.bit_length() + k - 1) // k; l3 = (n3.bit_length() + k - 1) // k
R.update(len_n=ln, len_n2=l2, len_n3=l3, sum_lengths=l2 + l3, in_I_b=(l2 + l3 == b))
raw = n2.to_bytes((n2.bit_length() + 7) // 8 + 8, 'little'); del n2; gc.collect()
d2 = digits_from_bytes(raw, k, l2); del raw; gc.collect()
raw = n3.to_bytes((n3.bit_length() + 7) // 8 + 8, 'little'); del n3; gc.collect()
d3 = digits_from_bytes(raw, k, l3); del raw; gc.collect()
R['t_build'] = round(time.time() - t0, 1)

# exact D and exterior
allm = np.zeros(b, dtype=np.uint8)
allm[d2] |= 3
allm[d3[:L]] |= 3
allm[d3[2 * L:]] |= 3
allm[d3[L:2 * L]] |= 1
R['D'] = int(np.count_nonzero(allm & 1)); R['ext'] = int(np.count_nonzero(allm & 2))
R['D_over_b'] = R['D'] / b; R['ext_over_b'] = R['ext'] / b
R['ext_positions'] = b - L
del allm; gc.collect()

# bounds (exact rationals)
Bm = Fr(b, m); U = Fr(p, 180)
tau = (30 * Bm + 5 * m) / p
bA2 = Fr(9, 10) * b - 30 * Bm - Fr(326, 3) * s - (6 + Fr(9, 4) / (1 - tau)) * m * m - Fr(29, 2) * m + Fr(26, 10)
bA1 = 4 * E - 54 * s - 2 * o - 3 * m - 3
bA1b = Fr(4, 5) * b - 36 * Bm - 54 * s - 9 * m + 6
b23 = b ** (2 / 3)
R.update(boundA2=float(bA2), boundA2_frac=float(bA2) / b, boundA2_b23=0.9 * b - 311 * b23,
         boundA1=bA1, boundA1_frac=bA1 / b, boundA1_bform=float(bA1b), boundA1_b23=0.8 * b - 281 * b23,
         loss_D_over_b23=(0.9 * b - R['D']) / b23, loss_ext_over_b23=(0.8 * b - R['ext']) / b23)

# families
lam = P['lam']; lm = lambda x: max(0, -x); lp = lambda x: max(0, x)
C2 = lambda r: r * (r - 1) // 2
K0 = (m - 1) * (V + Fr(2, 3)) - Fr(V, 3) + C2(m - 1)
K2 = (m - 1) * (Fr(m, 2) - Fr(1, 3)) - Fr(V, 3)
K1 = (m - 1) * (V + Fr(4, 3)) - Fr(2 * V, 3) + (m - 1) * (m - 2)
dt = Fr(V * V, 3) - 2 * s - 1 - a - c
arcs = {
    'S1': (20 * U - Fr(2 * s, 9) - Fr(2 * m, 3), 32 * U - Fr(2 * s, 9) - 2 * Bm),
    'S0': (40 * U + Fr(2 * s, 9), 52 * U + Fr(2 * s, 9) + m - 2 * Bm + Fr(1, 9)),
    'T0': (a - lm(lam[0]) * (s - 1), a + 12 * U - 2 * Bm - Fr(s, 3) + K0 + lp(lam[0]) * (s - 1) + 1),
    'T2': (c - lm(lam[2]) * (s - 1), c + 12 * U - 2 * Bm - Fr(s, 3) + K2 + lp(lam[2]) * (s - 1) + 1),
    'T1': (dt - 24 * U + 4 * Bm + Fr(2 * s, 3) - K1 - lm(lam[1]) * (s - 1), dt + lp(lam[1]) * (s - 1) + 1),
}
J1 = (32 * U + 4 * Bm + 2, 40 * U + Fr(2 * s, 9) - 2 + 1)
J2 = (52 * U + Fr(2 * s, 9) + m + 1, 56 * U - Fr(10 * s, 3) - 2 * m - 4 + 1)
SC = 1620; NU = SC * p // 3
def sc(x):
    y = x * SC; assert y.denominator == 1; return int(y.numerator)

rho = o % m; rho2 = (2 * o) % m
X2 = set(range(m - 9, m)); X1 = X2 | {(m - 1 - rho - dd) % m for dd in range(9)}
X0 = X1 | {(m - 1 - rho2 - dd) % m for dd in range(9)}
Y1 = set(range(m - 6, m)); Y0 = Y1 | {(m - 1 - rho - dd) % m for dd in range(6)}
st = (m + 2 * P['J'] * p) // 3
y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p

fam = np.zeros(b, dtype=np.uint8)
bits = {'S1': 1, 'S0': 2, 'T0': 4, 'T2': 8, 'T1': 16, 'T1J': 32}
FR = {}
for name in ['S1', 'S0', 'T0', 'T2', 'T1']:
    if name[0] == 'T':
        aa = {'T0': 0, 'T1': 1, 'T2': 2}[name]
        blk = d3[(2 - aa) * E:(3 - aa) * E].reshape(s, m)[::-1, ::-1]   # [i, r]
        excl = {0: X0, 1: X1, 2: X2}[aa]
    else:
        hh = {'S0': 0, 'S1': 1}[name]
        blk = d2[(1 - hh) * E:(2 - hh) * E].reshape(s, m)[::-1, ::-1]
        excl = {0: Y0, 1: Y1}[hh]
    used_r = np.array([r for r in range(m) if r not in excl], dtype=np.int64)
    al, be = arcs[name]; A = sc(al); W = sc(be) - A
    if not (0 <= W < NU):
        W = NU - 1; R.setdefault('arc_too_long', []).append(name)
    tot = 0; inside = 0; copies = [0, 0, 0]; nJ = 0; posJ = 0; rmin = None; rmax = None
    CH = max(1, (1 << 22) // m)
    for i0 in range(0, s, CH):
        sub = blk[i0:i0 + CH][:, used_r].astype(np.int64)
        if name == 'S1':
            ii = np.arange(i0, i0 + sub.shape[0], dtype=np.int64)[:, None]
            X = (y10 - ii * st - used_r[None, :]) % p
            dig = sub[X != 0]
        else:
            dig = sub.ravel()
        x = (dig * SC - A) % (SC * p)
        rel = x % NU
        ins = rel <= W
        tot += dig.size; inside += int(ins.sum())
        if ins.any():
            q1, q2 = int(rel[ins].min()), int(rel[ins].max())
            rmin = q1 if rmin is None else min(rmin, q1); rmax = q2 if rmax is None else max(rmax, q2)
        cp = (x // NU)[ins]
        for q in range(3): copies[q] += int((cp == q).sum())
        fam[dig] |= bits[name]
        if name == 'T1' and ell0 == 1:
            inJ = np.zeros(dig.size, dtype=bool)
            for (u1, u2) in (J1, J2):
                A1_ = sc(u1); W1_ = sc(u2) - A1_
                inJ |= ((dig * SC - A1_) % NU) <= W1_
            posJ += int(inJ.sum())
            fam[dig[inJ]] |= bits['T1J']
    FR[name] = dict(measured_U=[float((A + rmin) / (SC * U)) % 60, float((A + rmin) / (SC * U)) % 60 + float(Fr(rmax - rmin, 1) / (SC * U))], used_positions=tot, inside_arc=inside, frac_inside=inside / tot, copies=copies,
                    arc_U=[float(al / U) % 60, float(be / U) % 60 if float(be / U) % 60 >= float(al / U) % 60 else float(be / U) % 60 + 60])
    if name == 'T1' and ell0 == 1:
        FR['T1J'] = dict(positions=posJ)
R['families'] = FR
cnt = {nm: int(np.count_nonzero(fam & bt)) for nm, bt in bits.items()}
R['family_distinct'] = cnt
inter = {}
names = list(bits)
for x_ in range(len(names)):
    for y_ in range(x_ + 1, len(names)):
        bb = bits[names[x_]] | bits[names[y_]]
        v = int(np.count_nonzero((fam & bb) == bb))
        inter[names[x_] + '&' + names[y_]] = v
R['intersections'] = inter
R['union4'] = int(np.count_nonzero(fam & 15))
if ell0 == 1:
    R['T1J_new'] = int(np.count_nonzero((fam & 47) == 32))
    R['T1star_bound'] = float(Fr(E, 2) - 44 * s - 3 * Bm - Fr(9, 4) * m * m / (1 - tau) - Fr(13, 2) * m + 2)
R['t_total'] = round(time.time() - t0, 1)
R['maxrss_MB'] = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 2 ** 20
print(json.dumps(R, default=str))
