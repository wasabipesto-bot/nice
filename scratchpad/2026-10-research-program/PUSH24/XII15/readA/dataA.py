from math import gcd
from collections import Counter
S15 = {(2,1,8),(2,4,4),(3,1,9),(4,1,8),(4,1,16),(4,2,16),(5,1,25),(6,1,36),(7,1,49),(8,1,64),(9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)}
cls = Counter(); unit = []; noS = []; outside = []; maxfrac = 0
for line in open('../../XII11/data/elines_1001_1e6.txt'):
    _, b, x, e, ln = line.split(); b = int(b); x = int(x); ln = int(ln); m = b - 1
    g = gcd(x*x, m); X = x**3
    if ln < -(-m // 10): continue
    if g == 1: unit.append((m, x, e, ln)); continue
    found = []
    for Q in range(1, 5):
        t = Q * X % (g*m)
        for tau in (t, t - g*m):
            A = (Q*X - tau) // (g*m)
            if tau != 0 and gcd(Q, A) == 1 and 2*Q + abs(tau)/g <= 10: found.append((g, Q, abs(tau)))
    if not found: noS.append((m, x, e, ln, g)); continue
    c = min(found, key=lambda c: (c[1], c[2]))
    ins = [c for c in found if c in S15]
    if ins: cls[ins[0]] += 1
    else: outside.append((m, x, e, ln, found))
print("unit digits with long end:", len(unit), unit[:5])
print("no (S) relation:", len(noS), noS[:5])
print("(S) but no class of S+:", len(outside), outside[:6])
print("classes:", sorted(cls.items()))
