# Referee B: independent lane bound L(k) of PROOF Lemma 5.4 with the hypotheses H (own code, brute force over rows).
# usage: lb.py k0 k1
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rb import *


def pieces(lo, hi, p):
    assert hi - lo + 1 < p
    q = lo // p; a = lo - q * p; b_ = hi - q * p
    return [(a, b_)] if b_ < p else [(a, p - 1), (0, b_ - p)]


def ov(I, J):
    return max(0, min(I[1], J[1]) - max(I[0], J[0]) + 1)


def lane_bound(P):
    p, s, m, b = P['p'], P['s'], P['m'], P['b']
    NC = 0; Theta = 0; cube = []; H = True; why = []
    for a_ in range(3):
        X = excl(P, True, a_); q = 6 if a_ == 1 else 12
        rows_used = [r for r in range(m) if r not in X]
        NC += s * len(rows_used)
        th = [(P['p'] - P['v0'] - r) if a_ == 0 else (P['p'] - P['v2'] - r) if a_ == 2 else (P['p'] - P['v1c'] + 2 * r - 1)
              for r in rows_used]
        Theta += max(0, max(th) - min(th) - 1)
        third_pcs = []
        for rho in range(q):
            rows = [r for r in rows_used if r % q == rho]
            if not rows: continue
            def ell(r):
                t = r // q; C2 = r * (r - 1) // 2
                if a_ == 0: return P['a'] + rho * P['v0'] + t * P['e0'] + C2
                if a_ == 2: return P['c'] + rho * P['v2'] + t * P['e2'] + C2
                return P['d'] + rho * P['w1'] - t * P['e1'] - 2 * C2
            vals = [ell(r) for r in rows]
            # consistency with Lemma 4.1's x_a(r) (mod p)
            r0 = rows[len(rows) // 2]; C2 = r0 * (r0 - 1) // 2
            xa = [(P['a'] + r0 * P['v0'] + C2), (P['d'] + r0 * P['w1'] - 2 * C2), (P['c'] + r0 * P['v2'] + C2)][a_]
            assert (xa - ell(r0)) % p == 0
            steps = [abs(v - u) for u, v in zip(vals, vals[1:])]
            if steps and min(steps) < s: H = False; why.append('H1a')
            if a_ == 0: lo, hi = min(vals) - 2 * (s - 1), max(vals)
            else: lo, hi = min(vals), max(vals) + s - 1
            if a_ == 0 and lo // p != hi // p: H = False; why.append('H1b')
            if hi - lo + 1 >= p: H = False; why.append('H1c-len'); continue
            pc = pieces(lo, hi, p)
            third_pcs += pc
        third_pcs.sort()
        for x, y in zip(third_pcs, third_pcs[1:]):
            if x[1] >= y[0]: H = False; why.append(f'H1c third {a_}')
        cube += [(a_, (x, y + 1)) for x, y in third_pcs]
    # square
    st = (m + 2 * P['J'] * p) // 3
    sq = []; NS = 0; zeros = 0; lanes = []
    for h_ in range(2):
        X = excl(P, False, h_); nu = m - len(X)
        for l in range(3):
            n_l = -(-(s - l) // 3)
            if n_l <= 0: continue
            NS += n_l * nu
            if h_ == 0:
                y = (2 * P['h'] + l * st) % p; lo, hi = y, y + n_l * m - 1
            else:
                y = (2 * P['z'] + (s - 1) * st + m - 1 - l * st) % p; lo, hi = y - n_l * m + 1, y
                # X1 = 0 positions (not used): lifted multiples of p in [lo, hi], at most one
                zeros += (hi // p) - ((lo - 1) // p)
            if hi - lo + 1 >= p: H = False; why.append('H2-len'); continue
            for pc in pieces(lo, hi, p): lanes.append((pc[0], pc[1], (h_, l))); sq.append((pc[0], pc[1] + 1))
    NS -= zeros
    lanes.sort()
    for i in range(len(lanes)):
        x = lanes[i]; y = lanes[(i + 1) % len(lanes)]
        y0 = y[0] + (p if i + 1 == len(lanes) else 0)
        if x[2] != y[2] and not (x[1] + 2 <= y0): H = False; why.append('H2')
    ovsq = sum(ov(I, J) for _, I in cube for J in sq)
    ovcc = sum(ov(cube[i][1], cube[j][1]) for i in range(len(cube)) for j in range(i + 1, len(cube)) if cube[i][0] != cube[j][0])
    L = NS + NC - Theta - ovsq - ovcc
    return L, H, why, dict(NS=NS, NC=NC, Theta=Theta, ovsq=ovsq, ovcc=ovcc)


if __name__ == "__main__":
    for k in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
        if k % 4 == 0: continue
        j = canon_j(k)
        if j is None: print(f"k={k}: no canonical member"); continue
        P = params(k, j)
        L, H, why, d = lane_bound(P)
        b = P['b']
        print(f"k={k} j={j} m={P['m']} s={P['s']} H={H}{sorted(set(why)) if why else ''} L/b={L / b:.6f} 4L>=3b={4 * L >= 3 * b} "
              f"L={L} NS={d['NS']} NC={d['NC']} Theta={d['Theta']} ovsq/b={d['ovsq'] / b:.5f} ovcc/b={d['ovcc'] / b:.5f}", flush=True)
