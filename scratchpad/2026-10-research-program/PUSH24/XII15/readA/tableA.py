# Reading A: independent recomputation of the table of Proposition 6 from raw numbers (not from Lemma U's formulas).
# For each class (h, a, Z, eps, N mod h^3) build a real base m = h*N, x = Z + a*N, and for each residue k0 mod w
# compute exactly: the lift t+ = {F(k) - eps x^2/m}, j'+ = floor(...), z' = {z + eps s/m}, and the address offsets
# om1 = (R j'+ /m - z') mod 1, om2 = (R (j'+ + 1)/m - z') mod 1. Then the best measure of the three situations.
# Also: Lemma U(5)-type invariance checked by recomputing om1, om2, t+ at k0 + w*lam and at a second base of the class.
import sys
from fractions import Fraction as Fr
from math import gcd

I1 = Fr(1, 10)

def seg_meas(lo, hi, om):
    """measure of {z in [lo,hi) : (z+om) mod 1 in [0, 1/10]}; lo,hi,om floats in [0,1]."""
    tot = 0.0
    # (z+om) mod 1 in [0,0.1]  <=> z in [-om, 0.1-om] + Z
    for sh in (-1, 0, 1, 2):
        a = -om + sh; b = 0.1 - om + sh
        lo2 = max(lo, a); hi2 = min(hi, b)
        if hi2 > lo2: tot += hi2 - lo2
    return tot

def quantities(m, x, eps, k):
    b = m + 1
    X = x ** 3
    s = x * x % m
    R = pow(s, -1, m)
    m2, m3 = m * m, m ** 3
    C = k * (k - 1) // 2
    Num = X * C * m2 + X * k * m + X  # m^2 F(k)
    Vn = Num - eps * x * x * m       # m^2 (F - eps x^2/m)
    jp = Vn // m2
    rem = Vn - jp * m2               # t+ = rem/m^2
    zn = Num % m3                    # z = zn/m^3
    zpn = (zn + eps * s * m2) % m3   # z' = zpn/m^3
    A1 = (R * jp) % m
    A2 = (R * (jp + 1)) % m
    zp = zpn / m3
    om1 = (A1 / m - zp) % 1.0
    om2 = (A2 / m - zp) % 1.0
    tp = rem / m2
    return tp, om1, om2, zp

def best(m, x, eps, h):
    w = 2 * h * h
    ks = range(2, w + 2) if eps == 1 else range(-w, 0)
    bestv, bk, bsit = -1, None, None
    for k in ks:
        tp, om1, om2, _ = quantities(m, x, eps, k)
        if tp < 1e-6 or tp > 1 - 1e-6:  # psi = 0: lift t0 = sigma, tiny
            om = om1 if tp < 0.5 else om2
            # arc I1 - om cut at 0: largest piece
            a = (-om) % 1.0
            piece = min(0.1, 1 - a) if a > 0.9 else 0.1
            v = max(piece, 0.1 - piece)
            sit = 'z'
            if v > bestv: bestv, bk, bsit = v, k, sit
            continue
        va = seg_meas(0.0, 1 - tp, om1)
        vb = seg_meas(1 - tp, 1.0, om2)
        if va > bestv: bestv, bk, bsit = va, k, 'a'
        if vb > bestv: bestv, bk, bsit = vb, k, 'b'
    return bestv, bk, bsit

def main():
    part = sys.argv[1]
    hs = [int(v) for v in sys.argv[2].split(',')]
    nclass = 0; worst = 1.0; cnt = {'a': 0, 'b': 0, 'z': 0}; inv_bad = 0; worstcls = None
    for h in hs:
        w = 2 * h * h
        for a in range(1, h):
            for Z in (1, -1):
                for n in range(h ** 3):
                    if gcd((Z + a * n) % h, h) != 1: continue
                    for eps in (1, -1):
                        nclass += 1
                        K = 10 ** 12 // h ** 4 + 7
                        N = n + h ** 3 * K
                        if N == 0: continue
                        m = h * N; x = Z + a * N
                        assert gcd(x, m) == 1
                        v, k, sit = best(m, x, eps, h)
                        cnt[sit] += 1
                        if v < worst: worst, worstcls = v, (h, a, Z, eps, n, k, sit)
                        if part == 'inv' or nclass % 50 == 0:
                            # invariance: same residue at k + eps*w*lam and at a second base of the class
                            q0 = quantities(m, x, eps, k)
                            q1 = quantities(m, x, eps, k + eps * w * 37)
                            N2 = n + h ** 3 * (K * 3 + 11); m2_ = h * N2; x2 = Z + a * N2
                            q2 = quantities(m2_, x2, eps, k)
                            for qq in (q1, q2):
                                for i in range(3):
                                    dlt = abs(qq[i] - q0[i]); dlt = min(dlt, 1 - dlt)
                                    if dlt > 1e-6: inv_bad += 1
    print("classes", nclass, "worst best-measure", worst, "at", worstcls, "situations", cnt, "invariance failures", inv_bad)

main()
