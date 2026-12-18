"""Referee A, PR 90: brute-force test of (10): for Z, unit R mod Z, h0 = gcd(Z,1+R), r = Z/h0, a translate t and the
row 1<=|i|<=64: some b0 has G_i = gcd(Z, i+(i+t)R) dividing |t| gcd(r, i-b0) for every i in the row; also the stronger
G_i | s*gcd(r, i-b0), s = gcd(h0, t)."""
import random
from math import gcd
random.seed(90)
rows = fails = strong_fail = nontriv = 0
for trial in range(3000):
    Z = random.choice([random.randint(2, 4000), 2 ** random.randint(1, 11) * 3 ** random.randint(0, 5),
                       random.choice([720, 840, 2520, 3600, 4096, 3888, 1728])])
    while True:
        R = random.randrange(1, Z) if Z > 1 else 0
        if gcd(R, Z) == 1:
            break
    if random.random() < 0.3:       # force a large h0: R = -1 + h*k
        h = random.choice([d for d in range(1, Z + 1) if Z % d == 0])
        for k in range(1, 200):
            if gcd(h * k - 1, Z) == 1:
                R = (h * k - 1) % Z
                break
    h0 = gcd(Z, 1 + R)
    r = Z // h0
    for t in random.sample(range(1, 129), 6):
        rows += 1
        s = gcd(h0, t)
        row = [i for i in range(-64, 65) if i != 0 and i + t != 0 and abs(i + t) <= 64]
        G = {i: gcd(Z, i + (i + t) * R) for i in row}
        ok = any(all((t * gcd(r, i - b)) % G[i] == 0 for i in row) for b in range(r))
        oks = any(all((s * gcd(r, i - b)) % G[i] == 0 for i in row) for b in range(r))
        if gcd(r, (h0 // s) * ((1 + R) // h0)) > 1:
            nontriv += 1
        fails += not ok
        strong_fail += not oks
print(f"rows {rows}, failures of (10) {fails}, failures of the stronger form {strong_fail}, rows where C is not a unit mod r {nontriv}")
