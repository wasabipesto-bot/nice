# §3 list: recompute the (q,|t|) pairs left by inequality (5), from the text's statement of (5) and admissibility.
import math
from math import gcd
m0 = 9 * 2 ** 58
C = {1: 1.0, 3: 0.578, 9: 1 / 3}
def f(z):
    z = abs(z)
    return (2 - z + math.sin(math.pi * z) / math.pi) / 4 if z <= 2 else 0.0
def v2(n):
    n = abs(n); c = 0
    while n % 2 == 0: n //= 2; c += 1
    return c
def admissible(d, q, t):
    if gcd(q, t) != gcd(q, m0): return False
    if v2(t) != v2(q): return False
    if d == 9 and t % 3: return False
    if d in (1, 8) and q % 3 and t % 3 == 0: return False
    if q % 4 == 2: return False
    if d == 8 and q % 2 == 1: return False
    return True
def rhs(d, q, t):
    K = 9 if d == 9 else 9 * d
    s = 0.0; terms = []
    for j in range(1, 2 * K):
        e = gcd(j, K // d); r = (K // d) // e; N = j // e
        if N % q: continue
        w = min(1.0, 2 * f(j / K) + 2 / m0) * C[r] * min(1.0, (7.18 * q * r / (N * abs(t))) ** 2)
        s += w; terms.append((j, r, N, round(w, 4)))
    return s, terms
out = {}
for d in (1, 8, 9):
    lst = []; close = []
    for q in range(1, 144):
        for t in range(1, 701):
            if not admissible(d, q, t): continue
            s, _ = rhs(d, q, t)
            if s >= 0.44: lst.append((q, t))
            if abs(s - 0.44) < 0.01: close.append((q, t, round(s, 5)))
    out[d] = lst
    print(f"d={d}: {len(lst)} pairs; max q {max(q for q,t in lst)}, max t {max(t for q,t in lst)}")
    print("   ", lst)
    print("    within .01 of .44:", close)
# rational cubes among |t|/(rho0 q)
def is_cube_ratio(n, dn):
    g = gcd(n, dn); n //= g; dn //= g
    cr = lambda v: round(v ** (1 / 3)) ** 3 == v or (round(v ** (1/3)) + 1) ** 3 == v or (round(v ** (1/3)) - 1) ** 3 == v
    return cr(n) and cr(dn)
rho0 = {1: 1, 8: 1, 9: 3}
for d in (1, 8, 9):
    print(d, "rational cubes |t|/(rho0 q):", [(q, t) for q, t in out[d] if is_cube_ratio(t, rho0[d] * q)])
