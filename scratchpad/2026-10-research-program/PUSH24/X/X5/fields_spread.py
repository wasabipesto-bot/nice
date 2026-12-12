"""Split-half analysis of exp3 output: real spread across production fields = covariance of two independent seeds.
usage: fields_spread.py s1.txt s2.txt"""
import sys, math


def load(p):
    d = {}
    for line in open(p):
        if line.startswith("#"):
            continue
        t, pd, q = line.split()
        d[int(t)] = (float(pd), float(q))
    return d


A, B = load(sys.argv[1]), load(sys.argv[2])
ts = sorted(set(A) & set(B))
for j, name in ((1, "odds per work Q(t)"), (0, "P(bottom distinct | t)")):
    a = [A[t][j] for t in ts]
    bb = [B[t][j] for t in ts]
    ma, mb = sum(a) / len(a), sum(bb) / len(bb)
    ra = [x / ma for x in a]
    rb = [x / mb for x in bb]
    va = sum((x - 1) ** 2 for x in ra) / (len(ra) - 1)
    vb = sum((x - 1) ** 2 for x in rb) / (len(rb) - 1)
    cov = sum((x - 1) * (y - 1) for x, y in zip(ra, rb)) / (len(ra) - 1)
    corr = cov / math.sqrt(va * vb)
    real = math.sqrt(max(cov, 0.0))
    print(f"{name}: CV seed1 {math.sqrt(va):.4f}, seed2 {math.sqrt(vb):.4f}; split-half corr {corr:+.3f}; "
          f"real CV (sqrt cov) {real:.4f}")
    print("   special fields (t, seed1, seed2 relative):",
          " ".join(f"{t}:{A[t][j]/ma:.3f}/{B[t][j]/mb:.3f}" for t in ts[:0]) or "",
          " ".join(f"{t}:{a[i]/ma:.3f}/{bb[i]/mb:.3f}" for i, t in enumerate(ts) if t in (0, 1, 32, 33, 32 * (1 + 64 + 4096), 32 * (1 + 65 + 65 * 65), 262143, 274624)))
