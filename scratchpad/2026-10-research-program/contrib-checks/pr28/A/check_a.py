# Referee A, PR 28: own exact checks (standard library only). Written from the mathematics, not from check.py.
import sys
from fractions import Fraction
from math import gcd, log, exp, comb

def digits(x, b, n):
    out = []
    for _ in range(n):
        out.append(x % b); x //= b
    return out

def ndig(x, b):
    c = 0
    while x: x //= b; c += 1
    return c

# 1. GREEDY section 1: transition formulas, bijection on line, A=B count, I+ multiplicity <= 72, B_z^+ mean zero
def check_transitions(b, kmax=4, samples=None):
    bad = 0; maxmult = 0
    for k in range(2, kmax + 1):
        # all a < b^k with a = b-1 mod b^2 (cap count)
        lst = [b - 1 + t * b * b for t in range(b ** (k - 2))]
        if samples: lst = lst[:samples]
        for a in lst:
            C2, C3 = a * a // b ** k, a ** 3 // b ** k
            c2, c3 = C2 % b, C3 % b
            I = (3 * c2 + 2 * c3) % b
            pts = set(); Ivals = {}
            fz2 = []
            for d in range(b):
                a2 = a + d * b ** k
                A = (a2 * a2 // b ** k) % b; B = (a2 ** 3 // b ** k) % b
                if A != (c2 - 2 * d) % b or B != (c3 + 3 * d) % b: bad += 1
                if (3 * A + 2 * B) % b != I: bad += 1
                if (A + B - c2 - c3) % b != d: bad += 1
                pts.add((A, B))
                c2p = (a2 * a2 // b ** (k + 1)) % b; c3p = (a2 ** 3 // b ** (k + 1)) % b
                Ip = (3 * c2p + 2 * c3p) % b
                Ivals[Ip] = Ivals.get(Ip, 0) + 1
                # formula c2+ = const + 2d + floor((c2-2d)/b), c3+ = const - 6d + floor((c3+3d)/b)
                fz2.append((c2p - 2 * d - (c2 - 2 * d) // b) % b)
                fz2.append(None)
                fz2[-1] = (c3p + 6 * d - (c3 + 3 * d) // b) % b
            consts2 = set(fz2[0::2]); consts3 = set(fz2[1::2])
            if len(consts2) != 1 or len(consts3) != 1: bad += 1
            if len(pts) != b: bad += 1
            maxmult = max(maxmult, max(Ivals.values()))
            if sum(1 for d in range(b) if (c2 - 2 * d) % b == (c3 + 3 * d) % b) > 5: bad += 1
    return bad, maxmult

# 2. GREEDY (G): exhaustive count vs independent model
def count_prefix(b, s, restrict):
    S = b ** s; cnt = 0
    rng = range(b - 1, S, b * b) if restrict else range(S)
    for a in rng:
        d2 = digits(a * a, b, s); d3 = digits(a ** 3, b, s)
        if len(set(d2 + d3)) == 2 * s: cnt += 1
    return cnt

def model(b, s):
    p = Fraction(1)
    for i in range(2 * s): p *= Fraction(b - i, b)
    return p

# 3. PROOF section 1: length formula, block H, count g
def block_check(b):
    L = (b + 3) // 5; m = L - 1; P = b ** m
    rho = b - 5 * m - 2
    # find H with [HP,(H+1)P) inside I_b: combined length constant on the block
    def comb_len(n): return ndig(n * n, b) + ndig(n ** 3, b)
    Hs = []
    for H in range(1, b):
        lo, hi = H * P, (H + 1) * P - 1
        # length is monotone in n, so endpoints suffice
        if comb_len(lo) == b and comb_len(hi) == b: Hs.append(H)
    return rho, Hs

if __name__ == '__main__':
    print('== transitions (k=2..4) ==')
    for b in [5, 6, 7, 8, 9, 10, 12, 18, 30]:
        km = 4 if b <= 12 else 3
        print(b, check_transitions(b, km, samples=400))
    print('== prefix count vs independent model ==')
    for b, s in [(5, 2), (6, 2), (7, 2), (7, 3), (8, 3), (9, 3), (10, 3), (11, 3), (12, 3), (13, 3), (14, 3), (16, 3), (10, 4), (12, 4), (14, 4), (16, 4)]:
        c = count_prefix(b, s, False); cr = count_prefix(b, s, True)
        mo = model(b, s)
        full = Fraction(c, b ** s) / mo
        res = Fraction(cr, b ** (s - 2)) / mo if s >= 2 else None
        print(b, s, c, cr, 'ratio_full=%.3f ratio_class=%.3f' % (float(full), float(res)))
    print('== block H ==')
    for b in list(range(7, 41)):
        if b % 5 == 1: continue
        print(b, block_check(b))
    print('== constants ==')
    print('theta*', 1 - 0.6 * exp(-0.6), 'c*', 0.4 + 0.6 * log(0.6))
    # J(2/5) = -(3/5)log(3/5) - 2/5
    for j in [2, 4, 6, 8, 10]:
        print('j', j, 1 - 0.6 * sum((-0.6) ** k / __import__('math').factorial(k) for k in range(j + 1)))
