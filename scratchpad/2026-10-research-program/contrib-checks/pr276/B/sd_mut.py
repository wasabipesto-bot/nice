#!/usr/bin/env python3
# Referee B, pull request 276: lemma-level mutants and a corrected direction-change mutant.
# Reuses the arithmetic header of sd_check.py (same folder; same error statement: |S| error < 1e-66).
import sys, random
src = open(sys.argv[1] if len(sys.argv) > 1 else "sd_check.py").read()
sys.argv = sys.argv[:1]
exec(src[:src.index("out = []")])
random.seed(2761)
print("## M5b: gaps of size mu that change direction: d = -mu/2, +mu/2, -mu/2, ... (V = mu)")
for delta in (Fr(1, 2), Fr(1, 4), Fr(1, 10)):
    mu = delta * delta
    for n in (20, 50, 100, 300):
        d = [(-mu / 2) if j % 2 == 0 else (mu / 2) for j in range(n - 1)]
        f = [Fr(0)]
        for x in d: f.append(f[-1] + x)
        z = absval(wsum(f)); b = dec(1 + (mu + 2) * 4 / delta)
        print("delta", delta, "n", n, "|S| =", str(z)[:10], "bound =", str(b)[:8], "FAILS" if z > b else "holds")
print("## L1: floors <= V + 1 (mutant of `floors`): largest #floors - (V + 1)")
worst = None
for trial in range(4000):
    m = random.randint(1, 40)
    d0 = Fr(random.randint(-300, 300), random.randint(1, 20))
    d = [d0]
    for j in range(m - 1):
        d.append(d[-1] + Fr(random.randint(1, 30), random.randint(1, 30)))
    V = max(d) - min(d)
    nf = len({floor_fr(x) for x in d})
    ex = nf - (V + 1)
    if worst is None or ex > worst[0]: worst = (ex, [str(x) for x in d[:4]], str(V))
print("max #floors - (V+1) =", worst[0], "example start", worst[1], "V =", worst[2],
      "(mutant FAILS)" if worst[0] > 0 else "(mutant holds)")
print("simplest: d = (9/10, 11/10): V = 1/5, floors 2 > V + 1 = 6/5")
print("## L2: last term not charged: |S - sum over fibres| for n >= 1 equals |e(f_(n-1))| = 1")
f = [Fr(0), Fr(1, 3), Fr(1, 2)]
S = wsum(f); T = wsum(f[:-1]); print("example f = (0, 1/3, 1/2):", str(absval((S[0] - T[0], S[1] - T[1])))[:8])
print("## L3: one fibre against 3/delta (mutant of `band`): largest |fibre sum|*delta on near-integer runs")
best = None
for delta in (Fr(1, 2), Fr(1, 3), Fr(1, 4), Fr(1, 5), Fr(1, 7), Fr(1, 10), Fr(1, 16)):
    mu = delta * delta
    # a fibre a = 0: increments from 0 up to just below 1, gap exactly mu, all three pieces full;
    # try several starting offsets inside [0, mu)
    for off in range(8):
        x = mu * Fr(off, 8); d = []
        while x < 1 and len(d) < NMAX - 1:
            d.append(x); x += mu
        f = [Fr(0)]
        for y in d: f.append(f[-1] + y)
        z = absval(wsum(f[:-1]))
        r = z * dec(delta)
        if best is None or r > best[0]: best = (r, delta, off)
    # a fibre entered from below only: increments a+1-delta .. a+1 (approach to an integer), and the lower piece
    for off in range(8):
        x = 1 - delta + mu * Fr(off, 8); d = []
        while x < 1:
            d.append(x); x += mu
        f = [Fr(0)]
        for y in d: f.append(f[-1] + y)
        z = absval(wsum(f[:-1])); r = z * dec(delta)
        if r > best[0]: best = (r, delta, "upper piece", off)
print("max |fibre|*delta =", str(best[0])[:8], "at", best[1:], "(3/delta mutant needs > 3)")
