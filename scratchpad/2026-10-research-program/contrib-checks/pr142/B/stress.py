"""PR 142 referee B: stress the four-pair lemma (`hit`), which does not use X = x^3:
random m = D*H >= 16e6 (H odd), random X = mA + v coprime to m, v = +-u, u in {1, 8}, both ends.
Counts ends where none of the four pairs has equal labels.  Also runs H below 65 to see where
the mechanism (not the theorem) stops working; there the position and margin conditions are reported,
not assumed."""
import sys, random
from math import gcd

def raw(m, X, k):
    return (m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2)

def lab(m, X, k):
    return (raw(m, X, k) // (2 * m ** 3)) % (m + 1)

random.seed(int(sys.argv[1]))
mlo = int(sys.argv[2]); trials = int(sys.argv[3])
Hlo, Hhi = int(sys.argv[4]), int(sys.argv[5])
res = {}
for H in range(Hlo, Hhi + 1, 2):
    for u in (1, 8):
        nf = ne = 0; posok = True
        for _ in range(trials):
            D = mlo // H + random.randrange(0, 10 ** 6)
            m = D * H
            if u == 8 and m % 2 == 0:
                m += H; D += 1
            v = random.choice((u, -u))
            while True:
                A = random.randrange(0, m * m)
                X = m * A + v
                if gcd(X, m) == 1:
                    break
            W = u * H * H
            J = (m + W) // (2 * W)
            for l in (1, -1):
                k = next(k for k in range(2, H + 2) if (X * (l * (2 * k + 2 * D) - 1) + 2 * A) % H == 0)
                ts = [k + n * H for n in (0, 1, J, J + 1)]
                if not 10 * (ts[-1] + 2 * D + 5) <= m:
                    posok = False
                ne += 1
                if all(lab(m, X, l * t) != lab(m, X, l * (t + 2 * D)) for t in ts):
                    nf += 1
        res[(H, u)] = (ne, nf, posok)
        if nf or H >= 65 and not posok:
            print("H", H, "u", u, "ends", ne, "no-match", nf, "positions ok" if posok else "POSITIONS EXCEED m/10", flush=True)
tot = sum(r[0] for r in res.values()); bad = sum(r[1] for r in res.values())
print("total ends", tot, "with no matching pair", bad)
