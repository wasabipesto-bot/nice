# Referee A, PR 50: recompute the finite data of PROOF.md section 5 from the mathematics.
# Inequality (6): .445 <= sum over active j in 1..215 of
#   min(1, 2f(j/108) + 2/m) * c_r * min(1, (7.18*4q/(j|t|))^2),
# r = 4/gcd(j,4), p' = j r / 4 = j/gcd(j,4), active iff p'/q + [r>1]/2 is an integer.
# Pairs: 3 | q <= 430, 1 <= |t| <= 1200, v3(t) = v3(q), gcd(q,t) = gcd(q,m), m = 4*3^29.
import math, sys
from fractions import Fraction as Fr
from math import gcd

m = 4 * 3**29
TH = 0.445
c = {1: 1.0, 2: 0.708, 4: 0.5}

def twof(x):  # 2 f(x), f(x) = (2 - |x| + sin(pi|x|)/pi)/4 on [-2,2]
    x = abs(x)
    if x >= 2: return 0.0
    return (2 - x + math.sin(math.pi * x) / math.pi) / 2

def v3(n):
    k = 0
    while n % 3 == 0: n //= 3; k += 1
    return k

def active(j, q):
    r = 4 // gcd(j, 4); p = j * r // 4
    val = Fr(p, q) + (Fr(1, 2) if r > 1 else 0)
    return val.denominator == 1, r

pairs = []
closest = (1.0, None)
for q in range(3, 431, 3):
    act = []
    for j in range(1, 216):
        a, r = active(j, q)
        if a:
            act.append((j, r, min(1.0, twof(j / 108) + 2 / m)))
    for t in range(1, 1201):
        rhs = sum(w * c[r] * min(1.0, (7.18 * 4 * q / (j * t)) ** 2) for (j, r, w) in act)
        if abs(rhs - TH) < closest[0]: closest = (abs(rhs - TH), (q, t, rhs))
        if rhs < TH:
            break  # monotone decreasing in t
        if v3(t) != v3(q): continue
        if gcd(q, t) != gcd(q, m): continue
        pairs.append((q, t, rhs))

print("pairs", len(pairs))
for p in pairs: print("  q=%d |t|=%d rhs=%.6f" % p)
print("closest to threshold over all scanned (q,t):", closest)
S = set()
for q, t, _ in pairs:
    g = 3 ** v3(q)
    inv = pow(q // g, -1, 6561)
    for s in (1, -1):
        S.add((s * (t // g) * inv) % 6561)
print("S size", len(S))
roots = [A for A in range(2187) if pow(A, 3, 6561) in S]
print("roots", len(roots), roots)
P = [(A, C) for A in roots for C in roots if A % 3 == C % 3 and A % 9 != C % 9]
print("pairs agree mod 3, differ mod 9:", len(P))
P2 = [(A, C) for A, C in P if ((3 * C - 2 * A) * A * A) % 6561 in S]
print("after (3C-2A)A^2:", len(P2), P2)
P3 = [(A, C) for A, C in P2 if ((3 * A - 2 * C) * C * C) % 6561 in S]
print("after (3A-2C)C^2:", len(P3))
# Also: how many roots are odd and prime to 3 (the proof's A is)?
print("roots odd&prime to 3 mod 2187 representatives:", [A for A in roots if A % 3 != 0])
# Lean bit set
src = open(sys.argv[1]).read()
i = src.index("(0x") + 3
j = src.index(" :", i)
N = int(src[i:j], 16)
bits = {k for k in range(N.bit_length()) if (N >> k) & 1}
print("Lean bits", len(bits), "equal to S:", bits == S, "max bit", max(bits))
import re
lr = eval(re.search(r"def roots : List ℤ := (\[[^\]]*\])", src).group(1))
print("Lean roots equal:", lr == roots)
open(sys.argv[2], "w").write("\n".join(map(str, sorted(S))) + "\n")
