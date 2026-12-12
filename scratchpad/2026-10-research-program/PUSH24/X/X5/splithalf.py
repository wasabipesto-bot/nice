"""Order the units by one seed's estimate of odds per work and evaluate on the other seed (unbiased gain).
usage: splithalf.py a.json b.json   (index 3 = composition-corrected odds, 2 = count-only)"""
import sys, json

A = json.load(open(sys.argv[1]))["units"]
B = json.load(open(sys.argv[2]))["units"]
for idx, name in ((2, "unif"), (3, "comp")):
    order = sorted(range(len(A)), key=lambda i: -(A[i][idx] / A[i][1] if A[i][1] else 0))
    W = sum(x[1] for x in B)
    E = sum(x[idx] for x in B)
    out = []
    for frac in (0.1, 0.3, 0.5):
        cw, ce = 0, 0.0
        for i in order:
            x = B[i]
            if cw + x[1] > frac * W:
                ce += (frac * W - cw) / x[1] * x[idx]
                break
            cw += x[1]
            ce += x[idx]
        out.append(ce / E)
    print(f"[{name}] ordered by {sys.argv[1].split('/')[-1]}, evaluated on {sys.argv[2].split('/')[-1]}: "
          f"share in best 10/30/50 % of work {out[0]:.3f} {out[1]:.3f} {out[2]:.3f} "
          f"(gain x{out[0]/0.1:.3f} x{out[1]/0.3:.3f} x{out[2]/0.5:.3f})")
# coarse profile (20 bins) of seed B, composition-corrected
n = len(B)
W = sum(x[1] for x in B)
E = sum(x[3] for x in B)
mu = E / W
prof = []
for d in range(20):
    sl = B[d * n // 20:(d + 1) * n // 20]
    w = sum(x[1] for x in sl)
    e = sum(x[3] for x in sl)
    prof.append(f"{e / w / mu:.2f}" if w else "-")
print("profile (20 bins along the range, odds/work relative):", " ".join(prof))
