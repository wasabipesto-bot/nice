# Referee B experiment 1: formulas vs true big-integer digits; hypothesis H vs real injectivity; G vs D.
# usage: test1.py k [all|canon] [phases: alpha,gamma ...]
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rb import *


def digits_pow2(x, k):
    s = bin(x)[2:]
    pad = (-len(s)) % k
    s = '0' * pad + s
    nd = len(s) // k
    return [int(s[len(s) - (i + 1) * k: len(s) - i * k], 2) for i in range(nd)]


def interval_mod(lo, hi, p):
    assert hi - lo + 1 <= p
    q = lo // p; a = lo - q * p; b_ = hi - q * p
    return [(a, b_)] if b_ < p else [(a, p - 1), (0, b_ - p)]


def check_H(P):
    """Own evaluation of H1b, H1c, H2 (PROOF §5) from lifted lane values, by brute force over rows."""
    p, s, m = P['p'], P['s'], P['m']
    res = {}
    for a_ in range(3):
        X = excl(P, True, a_)
        q = 6 if a_ == 1 else 12
        ext = []
        h1b = True
        for rho in range(q):
            rows = [r for r in range(rho, m, q) if r not in X]
            if not rows: continue
            def ell(r):
                t, rr = divmod(r, q)
                C2 = r * (r - 1) // 2
                if a_ == 0: return P['a'] + rr * P['v0'] + t * P['e0'] + C2
                if a_ == 2: return P['c'] + rr * P['v2'] + t * P['e2'] + C2
                return P['d'] + rr * P['w1'] - t * P['e1'] - 2 * C2
            vals = [ell(r) for r in rows]
            # H1a (steps >= s, monotone)
            for u, v in zip(vals, vals[1:]):
                if a_ == 1: assert u - v >= s
                else: assert v - u >= s
            if a_ == 0: lo, hi = min(vals) - 2 * (s - 1), max(vals)
            elif a_ == 2: lo, hi = min(vals), max(vals) + s - 1
            else: lo, hi = min(vals), max(vals) + s - 1
            if a_ == 0 and lo // p != hi // p: h1b = False
            ext.append((lo, hi))
        h1c = all(hi - lo + 1 < p for lo, hi in ext)
        pcs = sorted(x for lo, hi in ext for x in (interval_mod(lo, hi, p) if hi - lo + 1 <= p else [(0, p - 1)]))
        for x, y in zip(pcs, pcs[1:]):
            if x[1] >= y[0]: h1c = False
        res[a_] = (h1b, h1c)
    # H2
    st = (m + 2 * P['J'] * p) // 3
    rng = []
    h2 = True
    for h_ in range(2):
        for l in range(3):
            n_l = -(-(s - l) // 3)
            if n_l <= 0: continue
            if h_ == 0:
                y = (2 * P['h'] + l * st) % p; lo, hi = y, y + n_l * m - 1
            else:
                y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p; y = (y10 - l * st) % p
                lo, hi = y - n_l * m + 1, y
            if hi - lo + 1 >= p: h2 = False; continue
            for pc in interval_mod(lo, hi, p): rng.append((pc[0], pc[1], (h_, l)))
    rng.sort()
    if h2 and rng:
        for x, y in zip(rng, rng[1:] + [(rng[0][0] + p, rng[0][1] + p, rng[0][2])]):
            if x[2] != y[2] and not (x[1] + 1 < y[0]): h2 = False
            if x[2] == y[2] and not (x[1] < y[0]): h2 = False
    res['H2'] = h2
    return res


def run(k, j, alpha, gamma_, big=True):
    t0 = time.time()
    P = params(k, j, alpha, gamma_)
    p, s, m, E, b = P['p'], P['s'], P['m'], P['E'], P['b']
    if big:
        n = build_n(P)
        n2 = n * n; n3 = n2 * n
        d2 = digits_pow2(n2, k); d3 = digits_pow2(n3, k)
        assert len(d2) + len(d3) == b, ("not in I_b", len(d2), len(d3))
        assert len(digits_pow2(n, k)) == P['L']
        D = len(set(d2) | set(d3))
    mism = 0; npos = 0
    allset = set()
    inj = {}
    for a_ in range(3):
        X = excl(P, True, a_)
        Ys = set(); Ds_ = set(); cnt = 0
        for i in range(s):
            t = a_ * s + i
            for r in range(m):
                if r in X: continue
                Y, th = cube_Y_theta(P, a_, i, r)
                dg = Y + (1 if Y >= th else 0)
                y = 3 * E - t * m - 1 - r
                if big and d3[y] != dg: mism += 1
                npos += 1; cnt += 1
                Ys.add(Y); Ds_.add(dg); allset.add(dg)
        thetas = [cube_Y_theta(P, a_, 0, r)[1] for r in range(m) if r not in X]
        Th = max(0, max(thetas) - min(thetas) - 1)
        inj[a_] = (cnt, len(Ys), len(Ds_), Th)
    sqset = set(); nsq = 0
    for h_ in range(2):
        X = excl(P, False, h_)
        for i in range(s):
            t = h_ * s + i
            for r in range(m):
                if r in X: continue
                X1 = sq_X1(P, h_, i, r)
                if h_ == 1 and X1 == 0: continue
                dg = (p if X1 == p - 1 else X1) if h_ == 0 else X1 + 1
                y = 2 * E - t * m - 1 - r
                if big and d2[y] != dg: mism += 1
                npos += 1; nsq += 1
                sqset.add(dg); allset.add(dg)
    G = len(allset)
    H = check_H(P)
    Hall = all(H[a][0] and H[a][1] for a in range(3)) and H['H2']
    injall = all(v[0] == v[1] for v in inj.values())
    l52 = all(v[2] >= v[0] - v[3] for v in inj.values() if v[0] == v[1])
    out = (f"k={k} j={j} m={m} s={s} V={V_(P)} (a,g)=({alpha},{gamma_}) used={npos} mism={mism if big else 'n/a'} "
           f"H={'T' if Hall else 'F'}{H} inj_all={injall} "
           f"thirds(N,|Y|,|digits|,Theta)={[inj[a] for a in range(3)]} L5.2={l52} sq_inj={len(sqset) == nsq} "
           f"G/b={G / b:.5f}" + (f" D/b={D / b:.5f} G<=D={G <= D}" if big else "") + f" [{time.time() - t0:.1f}s]")
    print(out, flush=True)
    return Hall, injall


def V_(P): return P['V']


if __name__ == "__main__":
    k = int(sys.argv[1]); mode = sys.argv[2] if len(sys.argv) > 2 else 'all'
    big = '--nobig' not in sys.argv
    phases = [tuple(map(int, x.split(','))) for x in sys.argv[3:] if ',' in x] or [(16, 28)]
    js = members_j(k) if mode == 'all' else [canon_j(k)]
    print(f"# k={k} members j={members_j(k)} canonical={canon_j(k)}", flush=True)
    for j in js:
        for (al, ga) in phases:
            try:
                run(k, j, al, ga, big)
            except AssertionError as e:
                print(f"k={k} j={j} ({al},{ga}): assertion {e}", flush=True)
