# fam.py: Part 2 numerics for C6B (lemmas 7 and 8). For one three-lane member (q = 3, j0 = 1, gamma = 6):
#   - every family's digit set at used positions, from Part 1's Lemma 5 (independent code; cross-checked against
#     br.cube_digit / br.square_digit at sampled positions, and the totals G, G_ext against the step-1 / RESULT numbers);
#   - Lemma 7's claimed arcs (units U, modulo nu = p/3) tested on every digit residue; measured arcs;
#   - family sizes, pairwise intersections (whole families and exterior parts);
#   - the A1 and A2 lower bounds of Lemma 8 evaluated at this member, against the formula counts.
# Usage: fam.py TAG k j ell0 an ad cn cd      (phases a = floor(an p/ad), c = floor(cn p/cd), as br.py)
import sys, os, json, time
from fractions import Fraction as Fr
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import br

TAG = sys.argv[1]
k, j, ell0, an, ad, cn, cd = map(int, sys.argv[2:9])
P = br.setup(k, j, gam=6, q=3, j0=1, ell0=ell0, t=0, a_frac=(an, ad), c_frac=(cn, cd))
b, p, L, E, s, m, V = P['b'], P['p'], P['L'], P['E'], P['s'], P['m'], P['V']
e0, e2, v0, v2, v1c = P['e0'], P['e2'], P['v0'], P['v2'], P['v1c']
lam = P['lam']; a, c, d = P['a'], P['c'], P['d']
o = P['o']; w1 = p - v0 - v2
U = Fr(p, 180); nu = Fr(p, 3)
t0 = time.time()
out = dict(tag=TAG, params=br.describe(P))

# ---- Lemma 7 arcs (exact rationals; per period, modulo nu) ---------------------------------------------------------
def C2(x): return Fr(x * (x - 1), 2)
lp = lambda x: max(0, x); ln = lambda x: max(0, -x)
kap0 = (m - 1) * (V + Fr(2, 3)) - Fr(V, 3) + C2(m - 1)
kap2 = (m - 1) * (Fr(m, 2) - Fr(1, 3)) - Fr(V, 3)
kap1 = (m - 1) * (V + Fr(4, 3)) - Fr(2 * V, 3) + (m - 1) * (m - 2)
dt = Fr(V * V, 3) - 2 * s - 1 - a - c                       # d~ (real lift of d modulo nu)
bm = Fr(b, m)
ARC = {
    'S1': (20 * U - Fr(2 * s, 9) - Fr(2 * m, 3), 32 * U - Fr(2 * s, 9) - 2 * bm),
    'S0': (40 * U + Fr(2 * s, 9), 52 * U + Fr(2 * s, 9) + m - 2 * bm + Fr(1, 9)),
    'T0': (a - ln(lam[0]) * (s - 1), a + 12 * U - 2 * bm - Fr(s, 3) + kap0 + lp(lam[0]) * (s - 1) + 1),
    'T2': (c - ln(lam[2]) * (s - 1), c + 12 * U - 2 * bm - Fr(s, 3) + kap2 + lp(lam[2]) * (s - 1) + 1),
    'T1': (dt - 24 * U + 4 * bm + Fr(2 * s, 3) - kap1 - ln(lam[1]) * (s - 1), dt + lp(lam[1]) * (s - 1) + 1),
}
# A2's intervals J1, J2 for the middle third (lane coordinates, modulo nu)
J1 = (32 * U + 4 * bm + 2, 40 * U + Fr(2 * s, 9) - 2)
J2 = (52 * U + Fr(2 * s, 9) + m + 1, 56 * U - Fr(10 * s, 3) - 2 * m - 4)

def inarc(res, arc):
    """res: int64 array of residues mod p. True where res lies in arc + nu Z (tested as 3 res - 3 lo mod p <= 3 (hi - lo))."""
    lo3 = 3 * arc[0]; L3 = int(np.floor(float(lo3)))       # 3*lo real; compare with exact integer floor/ceil margins
    hi3 = 3 * arc[1]
    # 3*res - 3*lo in [0, 3(hi-lo)] modulo p; use integers: x = (3 res - L3) mod p must satisfy lo3 - L3 <= x <= hi3 - L3
    x = np.mod(3 * res - L3, p)
    return (x >= float(lo3 - L3) - 1e-9) & (x <= float(hi3 - L3) + 1e-9)

def measured(res, arc):
    """least and largest position of the residues relative to arc start, in units U, modulo nu."""
    L3 = int(np.floor(float(3 * arc[0])))
    x = np.mod(3 * res - L3, p)
    return float((L3 + int(x.min())) / Fr(3) / U), float((L3 + int(x.max())) / Fr(3) / U)

# ---- digit sets ----------------------------------------------------------------------------------------------------
BIT = dict(T0i=1, T0e=2, T1i=4, T1e=8, T2=16, S0=32, S1=64, T1J=128)
code = np.zeros(p + 1, dtype=np.uint8)
viol = {f: 0 for f in ARC}; meas = {}
usedcnt = {}
rng = np.random.default_rng(1)
samples_ok = 0
ii = np.arange(s, dtype=np.int64)
def thr(a_, r):
    if a_ == 0: return p - v0 - r
    if a_ == 2: return p - v2 - r
    return p - 1 - v1c + 2 * r
J1count = 0; posJ = 0
mm = {}
for a_ in range(3):
    X = br.excluded_rows(P, 3, a_, br.W3)
    w0 = (a, d, c)[a_]; la = lam[a_]
    name = 'T%d' % a_
    lo_hi = None; nused = 0
    for r in range(m):
        if r in X: continue
        phi = (r * v0 + r * (r - 1) // 2) if a_ == 0 else (r * v2 + r * (r - 1) // 2) if a_ == 2 else (r * w1 - r * (r - 1))
        x = (w0 + phi) % p
        Y = np.mod(x + la * ii, p)
        dig = Y + (Y >= thr(a_, r))
        res = np.mod(dig, p)
        ok = inarc(res, ARC[name]); viol[name] += int((~ok).sum())
        mn, mx = measured(res, ARC[name])
        lo_hi = (mn, mx) if lo_hi is None else (min(lo_hi[0], mn), max(lo_hi[1], mx))
        ypos = 3 * E - (a_ * s + ii) * m - 1 - r
        ext = (ypos < L) | (ypos >= 2 * L)
        if a_ == 2:
            code[dig] |= BIT['T2']
        else:
            bi, be = (BIT['T0i'], BIT['T0e']) if a_ == 0 else (BIT['T1i'], BIT['T1e'])
            code[dig[ext]] |= be; code[dig[~ext]] |= bi
        if a_ == 1 and ell0 == 1:
            inJ = inarc(Y, J1) | inarc(Y, J2)
            code[dig[inJ]] |= BIT['T1J']; posJ += int(inJ.sum())
        nused += s
        if rng.random() < 0.01:   # sampled cross-check against br.cube_digit
            for i in rng.integers(0, s, 3):
                assert int(dig[i]) == br.cube_digit(P, a_, int(i), r)
            samples_ok += 3
    usedcnt[name] = nused; meas[name] = lo_hi
for h_ in range(2):
    X = br.excluded_rows(P, 2, h_, br.W2)
    u, y0, step = br.sq_consts(P, h_)
    name = 'S%d' % h_
    yy = np.mod(y0 + ii * step, p)
    lo_hi = None; nused = 0
    for r in range(m):
        if r in X: continue
        if h_ == 0:
            Xv = np.mod(yy + r, p); dig = Xv + (Xv == p - 1)
        else:
            Xv = np.mod(yy - r, p); keep = Xv != 0; dig = Xv[keep] + 1
        res = np.mod(dig, p)
        ok = inarc(res, ARC[name]); viol[name] += int((~ok).sum())
        mn, mx = measured(res, ARC[name])
        lo_hi = (mn, mx) if lo_hi is None else (min(lo_hi[0], mn), max(lo_hi[1], mx))
        code[dig] |= BIT[name]; nused += len(dig)
        if rng.random() < 0.01:
            i = int(rng.integers(0, s))
            if h_ == 0 or int(np.mod(yy[i] - r, p)) != 0:
                assert (int(dig[i]) if h_ == 0 else int(np.mod(yy[i] - r, p)) + 1) == br.square_digit(P, h_, i, r)
                samples_ok += 1
    usedcnt[name] = nused; meas[name] = lo_hi
out['seconds_sets'] = round(time.time() - t0, 1)
out['samples_checked_vs_br'] = samples_ok
out['used'] = usedcnt
out['arc_violations'] = viol
out['claimed_arcs_U'] = {f: (float(ARC[f][0] / U), float(ARC[f][1] / U)) for f in ARC}
out['measured_arcs_U_rel'] = meas   # positions relative to floor(3 lo)/3, in U; compare with claimed
out['J1_U'] = (float(J1[0] / U), float(J1[1] / U)); out['J2_U'] = (float(J2[0] / U), float(J2[1] / U))
# ---- counts --------------------------------------------------------------------------------------------------------
fam = dict(T0=BIT['T0i'] | BIT['T0e'], T0e=BIT['T0e'], T1=BIT['T1i'] | BIT['T1e'], T1e=BIT['T1e'], T2=BIT['T2'],
           S0=BIT['S0'], S1=BIT['S1'])
CH = 1 << 26
def count(pred):
    tot = 0
    for lo in range(0, p + 1, CH):
        cc = code[lo:lo + CH]; tot += int(pred(cc).sum())
    return tot
sizes = {f: count(lambda cc, B=B: (cc & B) != 0) for f, B in fam.items()}
out['family_sizes'] = sizes
pairs = {}
names = ['T0', 'T1', 'T2', 'S0', 'S1']
for x in range(5):
    for y in range(x + 1, 5):
        A_, B_ = fam[names[x]], fam[names[y]]
        pairs[names[x] + '&' + names[y]] = count(lambda cc, A_=A_, B_=B_: ((cc & A_) != 0) & ((cc & B_) != 0))
for nm in ['T2', 'S0', 'S1']:
    A_, B_ = fam['T0e'], fam[nm]
    pairs['T0e&' + nm] = count(lambda cc, A_=A_, B_=B_: ((cc & A_) != 0) & ((cc & B_) != 0))
out['pair_intersections'] = pairs
ALL = 127; EXT = BIT['T0e'] | BIT['T1e'] | BIT['T2'] | BIT['S0'] | BIT['S1']
FOUR = BIT['T0i'] | BIT['T0e'] | BIT['T2'] | BIT['S0'] | BIT['S1']
FOURX = BIT['T0e'] | BIT['T2'] | BIT['S0'] | BIT['S1']
out['G'] = count(lambda cc: (cc & ALL) != 0)
out['G_ext'] = count(lambda cc: (cc & EXT) != 0)
out['four_union'] = count(lambda cc: (cc & FOUR) != 0)
out['four_ext_union'] = count(lambda cc: (cc & FOURX) != 0)
out['T1_new'] = count(lambda cc: ((cc & fam['T1']) != 0) & ((cc & FOUR) == 0))
if ell0 == 1:
    out['T1J_positions'] = posJ
    out['T1J_digits'] = count(lambda cc: (cc & BIT['T1J']) != 0)
    out['T1J_meeting_four'] = count(lambda cc: ((cc & BIT['T1J']) != 0) & ((cc & FOUR) != 0))
# ---- Lemma 8 bounds at this member ---------------------------------------------------------------------------------
tau = Fr(30 * b, m * p) + Fr(5 * m, p)
# A1 (exterior), valid when the window conditions W1-W3 hold
W1 = a - ln(lam[0]) * (s - 1) > ARC['S0'][1] + 0      # S0 end < T0 start (both mod nu, same period)
W2 = ARC['T0'][1] < c
W3 = ARC['T2'][1] < ARC['S1'][0] + nu
out['A1_window_exact'] = dict(W1=W1, W2=W2, W3=W3)
A1 = 4 * E - 54 * s - 2 * o - 3 * m - 3
out['A1_bound_4E_form'] = int(A1)
out['A1_bound_b_form'] = float(Fr(4 * b, 5) - 36 * bm - 54 * s - 9 * m + 6)
# A2 pieces
N4 = 4 * E - 54 * s - 2 * m + 3
ov = 3 * (max(0, ARC['T0'][1] - c + 1) + max(0, ARC['T2'][1] - (ARC['S1'][0] + nu) + 1)) + 2
Nstar = 18 * U - 44 * s - 6 * bm - Fr(9, 4) * m * m / (1 - tau) - Fr(9, 2) * m - Fr(3, 2)
A2 = N4 - ov + Nstar - 2 * m + 3
out['A2_pieces'] = dict(N4_lower=int(N4), overlap_upper=float(ov), Nstar_lower=float(Nstar))
out['A2_bound'] = float(A2)
out['A2_bound_b_form'] = float(Fr(9 * b, 10) - 30 * bm - Fr(326, 3) * s - (6 + Fr(9, 4) / (1 - tau)) * m * m - Fr(29, 2) * m + Fr(13, 5))
out['b'] = b; out['U'] = float(U)
out['seconds'] = round(time.time() - t0, 1)
with open('fam_%s.json' % TAG, 'w') as fh: json.dump(out, fh, indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
