# Referee B, PR 50: recompute the finite test of section 5 from the mathematics (own code).
import math, sys
from math import gcd
m = 4 * 3**29
def f(x):
    x = abs(x)
    return (2 - x + math.sin(math.pi * x) / math.pi) / 4 if x <= 2 else 0.0
def v(p, n):
    k = 0
    while n % p == 0:
        n //= p; k += 1
    return k
c = {1: 1.0, 2: 0.708, 4: 0.5}
def active(q, j):
    r = 4 // gcd(j, 4); pp = j // gcd(j, 4)
    # p'/q + [r>1]/2 integral  <=>  2p' + [r>1] q  divisible by 2q
    return (2 * pp + (q if r > 1 else 0)) % (2 * q) == 0, r
def bound(q, t):
    s = 0.0
    for j in range(1, 216):
        a, r = active(q, j)
        if a:
            s += min(1.0, 2 * f(j / 108) + 2 / m) * c[r] * min(1.0, (7.18 * 4 * q / (j * t)) ** 2)
    return s
pairs = []; closest = 1.0
for q in range(3, 431, 3):
    g3 = 3 ** v(3, q); gm = g3 * 2 ** min(v(2, q), 2)
    for t in range(1, 1201):
        if v(3, t) != v(3, q) or gcd(q, t) != gm:
            continue
        s = bound(q, t)
        closest = min(closest, abs(s - 0.445))
        if s >= 0.445:
            pairs.append((q, t, s))
print("pairs kept", len(pairs), "closest |bound-.445|", closest)
print(pairs)
S = set()
for q, t, s in pairs:
    g = 3 ** v(3, q)
    res = (t // g) * pow(q // g, -1, 6561) % 6561
    S.add(res); S.add((-res) % 6561)
print("residues", len(S))
roots = [A for A in range(2187) if A % 3 and pow(A, 3, 6561) in S]
print("roots", len(roots), roots)
P = [(A, C) for A in roots for C in roots if A % 3 == C % 3 and A % 9 != C % 9]
print("pairs mod3 agree mod9 differ", len(P))
P2 = [(A, C) for A, C in P if ((3 * C - 2 * A) * A * A) % 6561 in S]
print("after X7 test", len(P2))
P3 = [(A, C) for A, C in P2 if ((3 * A - 2 * C) * C * C) % 6561 in S]
print("after X1 test", len(P3))
# compare with Local.lean bit set
src = open(sys.argv[1]).read()
i = src.index("(0x") + 3; jx = src.index(" : ℕ)", i)
bits = int(src[i:jx], 16)
L = {k for k in range(bits.bit_length()) if bits >> k & 1}
print("lean bitset size", len(L), "equal to S:", L == S, "max bit", max(L))
lr = src[src.index("def roots : List ℤ := [") + 23:]
lr = [int(x) for x in lr[:lr.index("]")].split(",")]
rootsall = [A for A in range(2187) if pow(A, 3, 6561) in S]
print("lean roots == my roots (incl. multiples of 3):", lr == rootsall, "== prime-to-3 roots:", lr == roots)
