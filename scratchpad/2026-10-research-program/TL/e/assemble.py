# Merge ivory test outputs and M4 runs into witnesses.txt (one line per prime, first witness found) and cost_table.txt.
import math, statistics as st, sys
rows = {}
for f in ["test_small.txt", "test_mid.txt", "runA.txt", "runB.txt"]:
    for line in open(f):
        p = line.split()
        if p and p[0] == "W":
            b = int(p[1])
            if b not in rows or f.startswith("run"): rows[b] = line  # M4 runs (b >= 23) override ivory tests
fails = [l for f in ["runA.txt", "runB.txt"] for l in open(f) if l.split() and l.split()[0] in "FX"]
with open("witnesses.txt", "w") as o:
    for b in sorted(rows): o.write(rows[b])
bs = sorted(rows)
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n**.5) + 1))
allp = [p for p in range(5, bs[-1] + 1) if isprime(p)]
missing = [p for p in allp if p not in rows]
B = max([p for p in allp if all(q in rows for q in allp if q <= p)])
print("witnesses", len(rows), "largest b", bs[-1], "complete up to B =", B, "missing", missing[:20], "F/X lines", len(fails))
run = {}
for f in ["runA.txt", "runB.txt"]:
    for line in open(f):
        p = line.split()
        if p and p[0] == "W": run[int(p[1])] = (float(p[2]), float(p[3]))
with open("cost_table.txt", "w") as o:
    o.write("band(b)  primes  geomean_nodes  max_nodes  max_seconds   (M4 runs, seed 1)\n")
    bands = {}
    for b, v in run.items(): bands.setdefault(b // 50 * 50, []).append(v)
    for k in sorted(bands):
        v = bands[k]
        o.write("%d-%d  %d  %.3g  %.3g  %.1f\n" % (k, k + 49, len(v), math.exp(st.mean(math.log(max(n, 1)) for n, s in v)), max(n for n, s in v), max(s for n, s in v)))
print(open("cost_table.txt").read())
