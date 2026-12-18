"""Referee B, PR 62: reference digits from the definitions, by big-integer arithmetic only.

low  side: digits 0..v-1 (from the bottom) of n^2 and n^3, n = x*R_v, R_v = (b^v-1)/m  (these are the
           b-adic digits of x^2/m^2 and -x^3/m^3; [C12] / XII2 sec 0)
high side: digits 1..v after the point of (x/m)^2 and (x/m)^3, by long division.
Usage: python3 refdigits.py m x v   -> prints 4 lines: lowsq, lowcu, highsq, highcu
"""
import sys

def low(m, x, v):
    b = m + 1
    n = x * (b**v - 1) // m
    out = []
    for e in (2, 3):
        N = n**e % b**v
        ds = []
        for _ in range(v):
            ds.append(N % b); N //= b
        out.append(ds)
    return out

def high(m, x, v):
    b = m + 1
    out = []
    for e in (2, 3):
        num, den = x**e, m**e
        ds = []
        r = num % den  # x < m so num < den
        for _ in range(v):
            r *= b
            ds.append(r // den); r %= den
        out.append(ds)
    return out

if __name__ == '__main__':
    m, x, v = map(int, sys.argv[1:4])
    a, c = low(m, x, v)
    h2, h3 = high(m, x, v)
    for row in (a, c, h2, h3):
        print(' '.join(map(str, row)))
