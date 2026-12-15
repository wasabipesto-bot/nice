"""Referee A, PR 56: all digits of base 9*2^i + 1 at small i (outside the claim): which digits have an end of
length >= E = ceil(.0888 m), by direct long division / b-adic division (no formula from the proof), and are they
in the necessary list (own generator check56.gen)?   usage: python3 small_brute.py i"""
import sys
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd

def gen(i):
    """direct test of every x against the list conditions (as brute_list.c)."""
    m = 9 << i
    N1 = {j // gcd(j, 9) for j in range(1, 18)}
    N2 = {j // gcd(j, 9) for j in range(1, 144)}
    def c(v):
        v %= m
        return min(v, m - v)
    out = set()
    for x in range(1, m):
        if x % 2 and x % 3:
            ok = any(c(N * x**3) <= 178 for N in N1)
        elif x % 4 == 2 and x % 3:
            ok = any(c(N * (x // 2)**3) <= 178 for N in N2)
        elif x % 2 and x % 3 == 0:
            Z = 3 * (x // 3)**3
            ok = any(c(N * Z) <= 49 for N in range(1, 18)) or (i <= 26 and c(2 * Z) < 1261000)
        else:
            ok = False
        if ok:
            out.add(x)
    return out

def leading_zeros(num, den, b):
    z = 0
    r = num
    while True:
        r *= b
        dgt, r = divmod(r, den)
        if dgt:
            return z
        z += 1

def high_long(x, m, E):
    b = m + 1
    z2 = leading_zeros(x * x, m * m, b)
    z3 = leading_zeros(x ** 3, m ** 3, b)
    seen = set()
    r2, r3 = x * x, x ** 3
    sq, cu = [], []
    for j in range(1, E - 2):
        r2 *= b; d2, r2 = divmod(r2, m * m); sq.append(d2)
        r3 *= b; d3, r3 = divmod(r3, m ** 3); cu.append(d3)
    vals = sq[z2:E - 3] + cu[z3:E - 4]   # squares z2+1..E-3, cubes z3+1..E-4 (1-based)
    return len(set(vals)) == len(vals)

def low_long(x, m, E):
    b = m + 1
    A, Q = x * x, m * m
    B, Q3 = -x ** 3, m ** 3
    iq, iq3 = pow(Q, -1, b), pow(Q3, -1, b)
    seen = set()
    for j in range(E):
        dg = A * iq % b; A = (A - dg * Q) // b
        dc = B * iq3 % b; B = (B - dc * Q3) // b
        for v in (dg, dc):
            if v in seen:
                return False
            seen.add(v)
    return True

i = int(sys.argv[1])
m = 9 << i
E = -(-888 * m // 10000)
L = gen(i)
longs = []
for x in range(0, m + 1):
    h = x != 0 and high_long(x, m, E)
    l = low_long(x, m, E)
    if h or l:
        longs.append((x, 'H' if h else '', 'L' if l else '', x in L))
print(f"i={i} m={m} E={E} list size={len(L)}; digits with an end >= E: {len(longs)}; "
      f"not in list: {[t for t in longs if not t[3]]}")
print("long-end digits (x, high, low, in list):", longs[:60])
