"""PR 157 referee B.
  python3 -I sample_and_witness.py make passed.txt cov_all2.txt cover_passed.out OUT.txt
      200 random contributed keys (seed 20261221) + controls: 20 hardest contributed keys (most band attempts in the
      re-run of cover.c), 20 keys accepted by PR144-B's cover but not contributed, 20 keys it rejects.
      Lines: "h z A B g tag".
  python3 -I sample_and_witness.py check mycover.out
      Re-verifies every witness line with exact fractions straight from the definition (no scaling).
"""
import sys, random
from fractions import Fraction as Fr

M = 16000000

if sys.argv[1] == "make":
    passed = [tuple(map(int, l.split())) for l in open(sys.argv[2])]
    cov = {tuple(map(int, l.split()[:5])): tuple(map(int, l.split()[5:7])) for l in open(sys.argv[3])}
    att = {tuple(map(int, l.split()[:5])): int(l.split()[7]) for l in open(sys.argv[4])}
    rng = random.Random(20261221)
    ps = set(passed)
    samp = rng.sample(sorted(passed), 200)
    hard = sorted(passed, key=lambda k: -att[k])[:20]
    only = rng.sample(sorted(k for k, v in cov.items() if v == (1, 1) and k not in ps), 20)
    rej = rng.sample(sorted(k for k, v in cov.items() if v != (1, 1)), 20)
    with open(sys.argv[5], "w") as f:
        for tag, L in (("S", samp), ("H", hard), ("O", only), ("R", rej)):
            for k in L:
                f.write("%d %d %d %d %d %s\n" % (k + (tag,)))
    sys.exit()

def frac(x):
    return x - (x.numerator // x.denominator)

def in_half_open(x, a, b):      # x in [a, b) mod 1, 0 < b - a < 1
    return frac(x - a) < b - a

def in_closed(x, a, b):         # x in [a, b] mod 1, 0 <= b - a < 1
    return frac(x - a) <= b - a

nw = bad = 0
for ln in open(sys.argv[2]):
    f = ln.split()
    if f[0] != "W":
        continue
    h, z, A, B, g, d, lo, st, sp, wq, wp, Q = map(int, f[1:])
    T = 128
    D = z * z
    q, p = Fr(wq, Q), Fr(wp, Q)
    safe = []
    for n in range(160):
        an, bn = n * h + st, n * h + sp
        l = Fr(z**3 * an * (an - 1) * lo, 2 * M * T)
        u = Fr(z**3 * bn * (bn + 1) * (lo + 1), 2 * M * T)
        E = 3 * D * bn + 3 * z + D + 1
        F = z**3 * bn + 4 * D + 1
        H = Fr(E + 50, D * M)
        K = Fr(E + F + 2, M)
        ga = -Fr(d * n * B, h) - l / D + H
        gb = -Fr(d * n * B, h) - u / D + Fr(1, 10) - H
        pa = -Fr(d * n * A, h) - u - K
        pb = -Fr(d * n * A, h) - l + K + Fr(g, 2 * h)
        if gb - ga <= 0 or pb - pa >= 1:
            continue
        if in_half_open(q, ga, gb) and not in_closed(p, pa, pb):
            safe.append(n)
    nw += 1
    if safe:
        bad += 1
        print("WITNESS FAILS", ln.strip(), "safe terms", safe[:5])
print("witnesses", nw, "verified uncovered", nw - bad, "failed", bad)
