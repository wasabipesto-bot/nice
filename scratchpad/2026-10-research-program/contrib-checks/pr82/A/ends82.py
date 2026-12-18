"""Referee A, PR 82: every digit of base 7*2^i + 1 at small i, ends by long division / b-adic division only (no
formula from the proof), against the bar E = ceil(.09 m); is every digit reaching the bar on the necessary list?
low end: least l with a repeat among the b-adic digits 0..l-1 of x^2/m^2 and -x^3/m^3 -> J(x) = l - 1 (capped).
high end (window form used by the proof): squares p in [2,l-3], cubes k=j-1 in [2,l-5]; least l with a repeat.
usage: python3 ends82.py i0 i1"""
import sys
sys.path.insert(0, '.')
import check82
from check82 import gen, ceil_frac


def low_len(m, x, limit):
    b = m + 1
    A, Q = x * x, m * m
    Bc, Q3 = -x ** 3, m ** 3
    iq, iq3 = pow(Q, -1, b), pow(Q3, -1, b)
    seen = bytearray(b + 1)
    for j in range(limit):
        dg = A * iq % b; A = (A - dg * Q) // b
        dc = Bc * iq3 % b; Bc = (Bc - dc * Q3) // b
        for v in (dg, dc):
            if seen[v]:
                return j
            seen[v] = 1
    return limit


def high_len(m, x, limit):
    b = m + 1
    r2, r3 = x * x, x ** 3
    M2, M3 = m * m, m ** 3
    seen = bytearray(b + 1)
    # at window bound l the labels present are squares j=2..l-3 and cubes digit j=3..l-4; increase l by one
    sq = {}
    cu = {}
    for j in range(1, limit + 1):
        r2 *= b; d2, r2 = divmod(r2, M2)
        r3 *= b; d3, r3 = divmod(r3, M3)
        sq[j] = d2; cu[j] = d3
    for l in range(7, limit):
        new = []
        if l - 3 >= 2:
            new.append(sq[l - 3])
        if l - 4 >= 3:
            new.append(cu[l - 4])
        for v in new:
            if seen[v]:
                return l - 1
            seen[v] = 1
    return limit


for i in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
    m = 7 << i
    E = ceil_frac(9 * m, 100)
    lst = gen(i)[0]
    check82.NO2 = True
    lst24 = gen(i)[0]
    check82.NO2 = False
    miss24 = []
    long_, missing = [], []
    for x in range(1, m):
        lo = low_len(m, x, E + 1)
        hi = high_len(m, x, E + 2)
        if lo >= E or hi >= E:
            long_.append((x, lo >= E, hi >= E))
            if x not in lst:
                missing.append(x)
            if x not in lst24:
                miss24.append(x)
    print(f"i={i} m={m} E={E} digits with an end >= E (x, low, high): {long_} ; not on the list: {missing}; not on the list without rule (2): {miss24}", flush=True)
