# Referee A, PR 172: the gcd and denominator identities at many prime factors, and (6) on direct floors.
import random, sys
from math import gcd
from fractions import Fraction as Fr
from collections import defaultdict
random.seed(1726)
bad = defaultdict(int); cnt = defaultdict(int)
def lcm(a, b): return a // gcd(a, b) * b
for b in (210, 211, 2310, 30030, 510510, 6, 12, 36, 72):
    for s in (1, 2, 3):
        B = b ** s; bB = b * B
        divs = [d for d in range(1, 2000) if B % d == 0] + [B // 7 if B % 7 == 0 else 1, B // 2 if B % 2 == 0 else 1]
        for it in range(300):
            step = random.choice(divs) * random.choice([1, 1, 3, 9, 5])
            y0 = random.randrange(0, B)
            Y = sorted(set([y0] + [y0 + step * random.randrange(1, max(2, (B - y0) // max(step, 1))) for _ in range(random.randint(1, 4))]))
            Y = [y for y in Y if y < B]
            if len(Y) < 2: continue
            G = bB
            for y in Y: G = gcd(G, 3 * (y - Y[0]))
            q = bB // G; M = G // gcd(G, 3)
            cnt["sets"] += 1
            if not (1 <= M < B and G <= 3 * M and all((y - Y[0]) % M == 0 for y in Y)): bad["M"] += 1
            # q | Delta  <=>  bB | 3 Delta (y-y0) for all y
            for _ in range(5):
                Dl = random.choice([random.randrange(1, 10 ** 6), q * random.randrange(1, 50), q // max(1, random.choice([1, 2, 3, 5, 7])) * random.randrange(1, 9)])
                lhs = all((3 * Dl * (y - Y[0])) % bB == 0 for y in Y)
                if lhs != (Dl % q == 0): bad["q|Delta equivalence"] += 1
                cnt["Delta"] += 1
                # U <= bB/M
                U = Fr(3 * Dl * M, bB).denominator
                if U * M > bB: bad["U<=bB/M"] += 1
            # pair quantities of section 2
            y, y2 = random.sample(Y, 2) if len(Y) >= 2 else (0, 1)
            y, y2 = min(y, y2), max(y, y2)
            fr = Fr(3 * (y2 - y), bB); A, Q = fr.numerator, fr.denominator
            if q % Q: bad["Q|q"] += 1
            D = Fr(A * (y + y2), B).denominator
            T = lcm(Fr(y, B).denominator, Fr(y2, B).denominator)
            if B % D or B % T or (6 * Q * A * D) % T: bad["T|6QAD, D|B, T|B"] += 1
            if A * b > 3 * Q: bad["Ab<=3Q"] += 1
            cnt["pairs"] += 1
print("identity counts", dict(cnt), "failures", dict(bad))
sys.stdout.flush()

# (6) on direct floors: every triple of a common-window set X (pairs of columns as Y with y0 = min)
def Dl3(a, c): return a * c * (a + c) // gcd(a, c)
tot = 0; fails = 0
for b, s in [(6, 2), (10, 2), (12, 2), (30, 1), (2, 6), (3, 4), (5, 2), (7, 2)]:
    B = b ** s; den = b * B * B
    rows = {x: [((x * B + y) ** 3 // den) % B for y in range(B)] for x in range(B, b * B)}
    for y in range(B):
        for y2 in range(y + 1, B):
            grp = defaultdict(list)
            for x, r in rows.items():
                grp[(r[y], r[y2])].append(x)
            for X in grp.values():
                if len(X) < 3: continue
                for i in range(len(X) - 2):
                    for j in (i + 1,):
                        for k in range(j + 1, min(len(X), j + 6)):
                            a, c = X[j] - X[i], X[k] - X[j]
                            g = gcd(a, c); P = (a + c) // g
                            v = (3 * Dl3(a, c) * (y2 - y)) % (b * B)
                            # || 3 Delta (y2-y)/(bB) || < 2P/B  <=>  min(v, bB-v) * B < 2P * bB
                            tot += 1
                            if not (min(v, b * B - v) * B < 2 * P * b * B): fails += 1
print("(6) direct-floor triples", tot, "fails", fails)
