# Referee B, PR 44: exact single-end tests at P ~ 2e6 for the digit classes §1 (odd digits, cases I and II) and
# §2.1 (even digit 2y with odd multiplier Q: Q y^3 = t mod 8P) claims to exclude at an end of length E = ceil(.5994P).
# For each digit and each end: number of repeated values among square digits (positions 2..E-3) and cube digits
# (window), and square/cube collisions. A digit "survives" an end if all three are 0.
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ends import badic_digits, frac_digits
from realbase import cube_roots_mod_P, isprime

def end_test(x, P, E):
    b = 8 * P + 1; m = 8 * P
    res = {}
    lo2 = badic_digits(x * x, m * m, b, E, False)
    lo3 = badic_digits(x ** 3, m ** 3, b, E, True)
    sq = lo2[2:E - 2]; cb = lo3[0:E]
    s1, s2 = set(sq), set(cb)
    res['low'] = (len(sq) - len(s1), len(cb) - len(s2), len(s1 & s2))
    del lo2, lo3
    t2 = [0] + frac_digits(x * x, m * m, b, E); t3 = [0] + frac_digits(x ** 3, m ** 3, b, E)
    sq = t2[3:E - 2]; cb = t3[3:E - 4]   # depth >= 3 avoids leading zeros (z2, z3 <= 2)
    s1, s2 = set(sq), set(cb)
    res['top'] = (len(sq) - len(s1), len(cb) - len(s2), len(s1 & s2))
    return res

def solve_cubic(q, t, mod8P, P):
    """all x in (0, mod8P) with q x^3 = t (mod 8P)."""
    out = []
    tq = t * pow(q, -1, P) % P
    for r in cube_roots_mod_P(tq, P):
        for k in range(8):
            x = r + k * P
            if 0 < x < mod8P and (q * x ** 3 - t) % mod8P == 0: out.append(x)
    return out

def main(P):
    assert isprime(P)
    m = 8 * P; E = -(-5994 * P // 10000)
    print('P', P, 'P mod 3', P % 3, 'E', E, flush=True)
    worst = 0
    # §1 case II: x odd, x^3 = tau mod 8P, tau odd, 3 <= |tau| <= 15 (tau = +-1 gives x = 1, m-1 for which E8 4.3 is cited)
    jobs = []
    for tau in (3, -3, 5, -5, 7, -7, 9, -9, 15, -15):
        for x in solve_cubic(1, tau, m, P):
            if x % 2: jobs.append(('odd II tau=%d' % tau, x))
    # §1 case I: q x^3 = 4P*A + tau with q, A odd: take q = 1, 3, A = 1 class: q x^3 = 4P + tau mod 8P
    for q in (1, 3, 5):
        for tau in (1, -1, 3, -3):
            if q % 3 == 0 and tau % 3 == 0: continue
            for x in solve_cubic(q, 4 * P + tau, m, P):
                if x % 2: jobs.append(('odd I q=%d tau=%d' % (q, tau), x))
    # §2.1: even digit 2y, Q odd, Q y^3 = t mod 8P (t odd, gcd(Q,t)=1), |t| <= 17
    for Q in (1, 3, 5, 7, 9):
        for t in (1, -1, 3, -3, 5, -5, 17, -17):
            if t % Q == 0 and Q > 1: continue
            from math import gcd
            if gcd(Q, t) != 1: continue
            for y in solve_cubic(Q, t, m, P):
                if 0 < y < 4 * P: jobs.append(('even Q=%d t=%d' % (Q, t), 2 * y))
    # keep at most 2 digits per label
    seen = {}; sel = []
    for lab, x in jobs:
        if seen.get(lab, 0) < 2 and x not in (1, m - 1):
            seen[lab] = seen.get(lab, 0) + 1; sel.append((lab, x))
    print('digits tested', len(sel), flush=True)
    surv = []
    for lab, x in sel:
        r = end_test(x, P, E)
        print(lab, x, 'low(sqrep,cbrep,coll)=', r['low'], 'top=', r['top'], flush=True)
        for e in ('low', 'top'):
            if sum(r[e]) == 0: surv.append((lab, x, e))
    print('ends with no repeat and no collision:', surv, flush=True)

if __name__ == '__main__':
    t0 = time.time()
    for P in map(int, sys.argv[1:]): main(P)
    print('elapsed', round(time.time() - t0, 1))
