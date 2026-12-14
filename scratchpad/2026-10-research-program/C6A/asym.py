# Section 7 (k >= 42) checked on actual data: every lane extent (cube lanes with the carry enlargement, square lanes in
# digit space) lies inside its ideal band enlarged by eta* = 3m^2 + 5s + 5m + 7, the ideal configuration has
# square-cube overlap p/6 and no other overlap or near-contact except the 27 listed pairs, and the final
# inequality 45b/m + 342s + 162m^2 + 279m + 438 <= (b - 10)/12 holds (it is proved for k >= 42 in PROOF §7).
import sys, os
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from lanebound import canonical, lanes_cube
from union2 import square_lanes
from union import W2, W3

def circ_dist_inside(lo, hi, ilo, ihi, p):
    """Is the integer interval [lo, hi] (lifted) inside the real arc [ilo, ihi] modulo p (some lift)?"""
    sh = (lo // p) * p
    lo, hi = lo - sh, hi - sh
    for q in range(-2, 3):
        if ilo + q * p <= lo and hi <= ihi + q * p:
            return True
    return False

def ideal_config():
    """Ideal bands in units U = p/180 on [0, 180): list of (kind, lo, hi)."""
    out = []
    for rho in range(12):
        out.append(('t0', 8 + 15 * rho, 11 + 15 * rho))
        out.append(('t2', 14 + 15 * rho, 17 + 15 * rho))
    for rho in range(6):
        out.append(('t1', 2 + 30 * rho, 8 + 30 * rho))
    for kap in range(3):
        out.append(('sq0', 10 + 60 * kap, 22 + 60 * kap))
        out.append(('sq1', 50 + 60 * kap, 62 + 60 * kap))
    return out

def arc_inter(a, b):
    """overlap length of arcs [a0,a1], [b0,b1] on the circle of length 180 (lengths < 90)."""
    best = -10**9
    for q in (-180, 0, 180):
        lo = max(a[0], b[0] + q); hi = min(a[1], b[1] + q)
        best = max(best, hi - lo)
    return best  # negative = gap

def ideal_stats():
    cfg = ideal_config()
    ov = 0; touching = []; mingap = 999
    for i in range(len(cfg)):
        for j in range(i + 1, len(cfg)):
            ki, kj = cfg[i][0], cfg[j][0]
            if ki == kj or (ki.startswith('sq') and kj.startswith('sq')):
                continue
            x = arc_inter(cfg[i][1:], cfg[j][1:])
            if x >= 0:
                touching.append((cfg[i], cfg[j], x))
                if ki.startswith('sq') or kj.startswith('sq'):
                    ov += x
            else:
                mingap = min(mingap, -x)
    # same-third / same-kind gaps
    same_gap = 999
    for i in range(len(cfg)):
        for j in range(i + 1, len(cfg)):
            if cfg[i][0][:2] == cfg[j][0][:2]:
                same_gap = min(same_gap, -arc_inter(cfg[i][1:], cfg[j][1:]))
    return ov, touching, mingap, same_gap

if __name__ == "__main__":
    ov, touching, mingap, same_gap = ideal_stats()
    print(f"ideal: square-cube overlap = {ov} U (p/6 = 30 U); touching/overlapping pairs = {len(touching)}; "
          f"min gap of the other pairs = {mingap} U; min gap within a third / between square lanes = {same_gap} U")
    k0, k1 = int(sys.argv[1]), int(sys.argv[2])
    worst = 0.0
    for k in range(k0, k1 + 1):
        if k % 4 == 0: continue
        P = canonical(k)
        if P is None: continue
        p, s, m, b = P['p'], P['s'], P['m'], P['b']
        eta = 3 * m * m + 5 * s + 5 * m + 7
        U = Fr(p, 180)
        T = lanes_cube(P)
        cfg = ideal_config()
        ok = True; maxdev = 0
        def check(kind, lo, hi):
            global ok
            cands = [c for c in cfg if c[0] == kind]
            for c in cands:
                if circ_dist_inside(lo, hi, c[1] * U - eta, c[2] * U + eta, p):
                    return True
            return False
        for a_, th in enumerate(T):
            for nr, lo, hi in th['lanes']:
                if not check('t%d' % a_, lo, hi + 1): ok = False
        for ln in square_lanes(P):
            h_, Y, n, holes = ln
            if h_ == 0: lo, hi = Y, Y + n * m          # digit space, p-1 -> p enlarged by one
            else: lo, hi = Y - n * m + 2, Y + 1
            if not check('sq%d' % h_, lo, hi): ok = False
        lhs = 45 * b // m + 342 * s + 162 * m * m + 279 * m + 438 + 1
        ineq = 12 * lhs <= b - 10
        print(f"k={k} m={m} s={s}: all lanes inside ideal +- eta*: {ok}; 2 eta* + 2 < U: {2*eta+2 < U}; "
              f"final inequality: {ineq} (lhs/(b/12) = {12*lhs/b:.4f})")
