"""Semi-analytic limiting map for b = 32: interior columns by the column formulas (verified exactly in t5 and
by the engine), boundary taken as the measured difference engine - formula at a calibration m (checked to be
stable across m). Then the affine solve at large m.
Usage: reductionB_columns.py calibrate M1 M2   |   reductionB_columns.py solve m [m ...]"""
import sys, os, math, itertools, time
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
b = 32; p = 31; q = 32; P = 961; TS = 31 * 10 ** 8; K0 = 10 ** 6
r = [109 * ((j * j) % 37) + (j ** 3) % 37 for j in range(32)]
tnum0 = [465000000 + 12000000 * j + 31 * r[j] for j in range(32)]
t0 = [Fr(x, TS) for x in tnum0]
t1, z = t0[0], t0[-1]
Q = Fr(5, b) - Fr(3, p)
Abar = [Q] + [(1 - Q) / (p - 1)] * (p - 1)
As0 = Q / (2 * (1 - t1)); Astar = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
Ap = [(Abar[c] - (1 + t1 - z) * Astar[c]) / (z - t1) for c in range(p)]
w = [(t0[j + 1] - t0[j]) / (z - t1) for j in range(p)]
A = [[Ap[c] + (Fr(1 if c == j else 0) - w[c]) / 10 for c in range(p)] for j in range(p)]
def state_string(v, m):
    lam = [(2 * (p - 1) * v[a] - 1) / (p - 2) for a in range(p)]
    M0 = m // (2 * (p - 1)); raw = [M0 * x for x in lam]; n = [math.floor(x) for x in raw]
    rem = M0 - sum(n)
    for a in sorted(range(p), key=lambda a: (-(raw[a] - n[a]), a))[:rem]: n[a] += 1
    s = []
    for a in range(p):
        Wa = []
        for rr in range(p):
            if rr != a: Wa += [a, rr]
        s += Wa * n[a]
    c = [(16 * x) % p for x in s]; c[-1] = (c[-1] - sum(c)) % p
    return c
def formula(m, i_lo=2, i_hi_off=2):
    """interior columns i_lo..m-1-i_hi_off: returns (N per V as dict digit->(const Fr, coef list over t_0..t_31)), unknown-cube length"""
    states = [state_string(Astar, m)] + [state_string(A[j], m) for j in range(p)] + [state_string(Astar, m)]
    const = [Fr(0)] * b; coef = [[0] * q for _ in range(b)]
    # interval l (state l) runs from t_l to t_{l+1}, with t_(-1)... : l=0: [0, t_0); l in 1..31: [t_{l-1}, t_l); l = 32: [t_31, 1)
    def bounds(l):
        lo = None if l == 0 else l - 1; hi = None if l == 32 else l
        return lo, hi
    def add(dig, w_, lo, hi):
        L = (1 if hi is None else t0[hi]) - (0 if lo is None else t0[lo])
        const[dig] += w_ * L
        if hi is not None: coef[dig][hi] += w_
        if lo is not None: coef[dig][lo] -= w_
    unknown = Fr(0)
    from collections import Counter
    for l in range(33):
        lo, hi = bounds(l)
        sq = Counter((2 * states[l][i]) % p for i in range(i_lo, m - i_hi_off))
        cu = Counter((states[l][i - 1] - states[l][i]) % p for i in range(i_lo, m - i_hi_off))
        for a, cntc in sq.items():
            if a:
                add(a, 2 * cntc, lo, hi)
            else:
                if l == 32:
                    const[p] += 2 * cntc * (2 * t0[0] - t0[31]); coef[p][0] += 4 * cntc; coef[p][31] -= 2 * cntc
                    const[0] += 2 * cntc * (1 - 2 * t0[0]); coef[0][0] -= 4 * cntc
                elif l == 0:
                    add(0, 2 * cntc, lo, hi)
                else:
                    add(p, 2 * cntc, lo, hi)
        for dl, cntc in cu.items():
            for mult in (3, 6, 3):
                an = (mult * dl) % p
                if an == 0:
                    unknown += cntc * ((1 if hi is None else t0[hi]) - (0 if lo is None else t0[lo])); continue
                for dig in range(p + 1):
                    if dig != p - an: add(dig, Fr(cntc, p), lo, hi)
    return const, coef, unknown
mode = sys.argv[1]
if mode == 'calibrate':
    from reductionB_engine import limiting_map
    import importlib
    for m in map(int, sys.argv[2:]):
        # rebuild the construction exactly as reductionB_b32.py does
        states = [state_string(Astar, m)] + [state_string(A[j], m) for j in range(p)] + [state_string(Astar, m)]
        dd = [[0] * (q + 1) for _ in range(m)]
        for j in range(1, q + 1):
            acc = 0
            for i in range(m):
                acc += states[j][i] - states[j - 1][i]; dd[i][j] = acc % p
        Dm = [[-p * K0 + dd[i][j + 1] for j in range(q)] for i in range(m)]
        Cm = [p * K0 + (states[0][i] - (sum(dd[i - 1][1:]) if i >= 1 else 0)) % p for i in range(m)]
        Hc = (-(sum(Cm) + sum(map(sum, Dm)))) % p
        eng = limiting_map(b, p, m, Cm, Dm, Hc, P, tnum0, TS, log=lambda s: None)
        N = [eng[2]['N'][c] + eng[3]['N'][c] for c in range(b)]
        J = [[eng[2]['J'][c][j] + eng[3]['J'][c][j] for j in range(q)] for c in range(b)]
        const, coef, unk = formula(m)
        bN = [N[c] - const[c] for c in range(b)]
        bJ = [[J[c][j] - coef[c][j] for j in range(q)] for c in range(b)]
        print(f"m={m}: boundary N (engine - interior formula), per V: {[round(float(x), 4) for x in bN]}")
        print(f"   boundary J nonzero entries: {sum(1 for row in bJ for x in row if x)}; max |bJ| {max(abs(x) for row in bJ for x in row)}; interior unknown cube length {float(unk):.4f}")
        with open(f"reductionB_boundary_m{m}.txt", "w") as f:
            f.write(repr(([str(x) for x in bN], [[str(x) for x in row] for row in bJ])))
else:
    calib = int(os.environ.get("CALIB", "1920"))
    bN, bJ = eval(open(f"reductionB_boundary_m{calib}.txt").read())
    bN = [Fr(x) for x in bN]; bJ = [[Fr(x) for x in row] for row in bJ]
    forms = [c for k in (1, 2, 3) for c in itertools.combinations_with_replacement(range(q), k)]
    for m in map(int, sys.argv[2:]):
        ts = time.time()
        const, coef, unk = formula(m)
        N = [const[c] + bN[c] for c in range(b)]
        J = [[coef[c][j] + bJ[c][j] for j in range(q)] for c in range(b)]
        target = Fr(5 * (m + 1), b)
        n_u = q - 1
        rows = [[J[c][j] for j in range(n_u)] + [target - N[c]] for c in range(b - 1)]
        rank = 0; piv = []
        for col in range(n_u):
            pr = next((r_ for r_ in range(rank, len(rows)) if rows[r_][col] != 0), None)
            if pr is None: continue
            rows[rank], rows[pr] = rows[pr], rows[rank]
            pv = rows[rank][col]; rows[rank] = [x / pv for x in rows[rank]]
            for r_ in range(len(rows)):
                if r_ != rank and rows[r_][col] != 0:
                    f = rows[r_][col]; rows[r_] = [x - f * y for x, y in zip(rows[r_], rows[rank])]
            piv.append(col); rank += 1
        res = max(abs(N[c] - target) for c in range(b))
        out = f"m={m}: rank {rank}/{n_u}; max|N - target| = {float(res):.4g} V (target {float(target):.1f}); unknown cube length {float(unk):.3g} V"
        if rank == n_u:
            dt = [Fr(0)] * n_u
            for k, col in enumerate(piv): dt[col] = rows[k][n_u]
            sol = [t0[j] + dt[j] for j in range(n_u)] + [t0[-1]]
            mx = max(abs(x) for x in dt)
            glob = all(sol[j] < sol[j + 1] for j in range(q - 1)) and sol[-1] < 2 * sol[0] and 3 * sol[-1] < 1 and sol[0] > 0
            same = sorted(range(len(forms)), key=lambda i: sum(sol[j] for j in forms[i])) == sorted(range(len(forms)), key=lambda i: sum(t0[j] for j in forms[i]))
            minsp = min(sol[j + 1] - sol[j] for j in range(q - 1))
            out += f"; max|dt| = {float(mx):.3g}; global constraints {glob}; min spacing {float(minsp):.4g}; same chamber as t0: {same}"
        print(out + f" ({time.time() - ts:.0f} s)", flush=True)
