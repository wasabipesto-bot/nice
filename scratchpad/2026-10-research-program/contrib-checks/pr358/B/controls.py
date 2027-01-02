"""Referee B, PR 358: rounding (Inward), endpoint loss (`ends`), telescoping (`telescope`) on both bands.
Exact rationals for every rounding decision; heights at 60 significant digits (Decimal), error < 1e-50."""
import sys
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
from math import floor, ceil
getcontext().prec = 60
TWO3 = D(2) / D(3)

# bands in the x/b coordinate: (q, u, v, u^q, v^q), q as Fraction
BANDS = [(Fr(3, 2), Fr(1, 4), Fr(4, 9), Fr(1, 8), Fr(8, 27)),
         (Fr(2, 3), Fr(8, 27), Fr(199, 200) ** 3, Fr(4, 9), Fr(199, 200) ** 2)]

def dec(f): return D(f.numerator) / D(f.denominator)

def height(q, b, x):  # b*(x/b)^q, x, b Fractions, x >= 0
    t = dec(Fr(x) / b)
    if q == Fr(3, 2): return dec(b) * t * t.sqrt()
    return dec(b) * (t ** TWO3)

def slope(q, t):  # q * t^(q-1), t = x/b
    t = dec(t)
    if q == Fr(3, 2): return D(3) / 2 * t.sqrt()
    return TWO3 / (t ** (D(1) / 3))

def weight(q, u, v, uq, vq): return Fr(2, 5) * (v - u) + Fr(19, 50) * (vq - uq)

def inward(b, u, v):
    A = ceil(b * u); B = floor(b * v); n = max(B - A, 0)  # natural subtraction as in Lean
    ok = (b * u <= A) and (A + n <= b * v) and (A < b * u + 1) and (b * v < A + n + 1) and n >= 0
    return A, n, ok

def main():
    # 1. the check.py controls: b in 20..1000, 8e6, 216e6, (700*1e32)^2
    K = 10000; b0 = (700 * K ** 8) ** 2
    bs = list(range(20, 1001)) + [8000000, 216000000, b0]
    spans = exact = outward = 0
    for b in bs:
        for q, u, v, uq, vq in BANDS:
            A, n, ok = inward(Fr(b), u, v)
            assert ok and A >= Fr(b, 8) and A + n <= b
            spans += 1
            exact += int(A == b * u and A + n == b * v)
            outward += int(floor(b * u) < b * u or ceil(b * v) > b * v)
    print(f"control 1: {spans} inward spans, {exact} integral at both ends, {outward} where outward rounding leaves the band")
    # 2. Inward for real (rational) b, 20 <= b <= 2000 in steps of 1/7, and the ties bu or bv integral
    bad = 0; cnt = 0; ties = 0
    for num in range(140, 14001):
        b = Fr(num, 7)
        for q, u, v, uq, vq in BANDS:
            A, n, ok = inward(b, u, v); cnt += 1
            bad += int(not ok)
            ties += int(A == b * u) + int(A + n == b * v)
    print(f"control 2: Inward on {cnt} rational (b, band) pairs, failures {bad}, endpoint ties met {ties}")
    # 3. `ends`: loss = b*w - (2/5 n + 19/50 (G(A+n)-G(A))) <= 2 ; find the maximum
    worst = [D(-1), D(-1)]; where = [None, None]; neg = 0
    for b in list(range(20, 20001)) + [Fr(n, 7) for n in range(140, 7001)]:
        b = Fr(b)
        for j, (q, u, v, uq, vq) in enumerate(BANDS):
            A, n, ok = inward(b, u, v)
            core = D(2) / 5 * n + D(19) / 50 * (height(q, b, A + n) - height(q, b, A))
            loss = dec(b * weight(q, u, v, uq, vq)) - core
            if loss < 0: neg += 1
            if loss > worst[j]: worst[j], where[j] = loss, b
    for j in range(2):
        print(f"control 3 band {j+1}: largest endpoint loss {worst[j]:.12f} at b = {where[j]} (claim: <= 2)")
    print(f"control 3: negative losses (gain) cases {neg}")
    # 4. telescope: G(A+n) - G(A) - sum slopes((A+i)/b), i < n ; Lean: <= 16 ; own derivation: <= 1/4 (q=3/2), <= 0 (q=2/3)
    for b in [20, 99, 108, 127, 256, 504, 1000, 3001, 10000, 12345, 30000]:
        b = Fr(b); row = []
        for q, u, v, uq, vq in BANDS:
            A, n, ok = inward(b, u, v)
            s = sum(slope(q, Fr(A + i) / b) for i in range(n))
            row.append(height(q, b, A + n) - height(q, b, A) - s)
        print(f"control 4 b={b}: excess band1 {row[0]:+.9f}  band2 {row[1]:+.9f}")
    # 5. the 18 float checks of check.py, redone at 60 digits: largest weighted endpoint loss
    worst = D(0)
    for b in (20, 99, 108, 127, 256, 504, 1000, 3001, 10000):
        for q, u, v, uq, vq in BANDS:
            A, n, ok = inward(Fr(b), u, v)
            core = D(2) / 5 * n + D(19) / 50 * (height(q, Fr(b), A + n) - height(q, Fr(b), A))
            worst = max(worst, dec(b * weight(q, u, v, uq, vq)) - core)
    print(f"control 5: 18 checks, largest loss {worst:.6f} (notes: 1.120427)")

if __name__ == "__main__":
    main()
