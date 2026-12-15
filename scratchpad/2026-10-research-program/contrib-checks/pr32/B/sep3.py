# Referee B: §3 separation lemma on real digits: 7 not | x, q in {2,4}, q x^3 = tau (mod m), tau odd |tau| <= 63,
# gcd(q, zeta) = 1: centred residue of r*s mod P has |nu| >= 46 for 1 <= |r| <= 8 (s = x^2 mod m).
import sys
from math import gcd
P = int(sys.argv[1]); m = 7*P
targ = {}
for q in (2, 4):
    for tau in range(-63, 64, 2):
        targ.setdefault(tau*pow(q, -1, P) % P, []).append((q, tau))
n = 0; worst = P
for xp in range(1, P):
    c = xp*xp*xp % P
    if c not in targ: continue
    for q, tau in targ[c]:
        for r7 in range(1, 7):
            if (q*r7**3 - tau) % 7: continue
            x = (xp + P*((r7 - xp)*pow(P, -1, 7) % 7)) % m
            zeta = (q*x**3 - tau)//m
            if gcd(q, zeta) != 1: continue
            n += 1; s = x*x % m
            for r in range(1, 9):
                v = r*s % P; worst = min(worst, v, P - v)
print(f"P={P}: {n} digits; min |nu| = {worst} (claim >= 46)")
