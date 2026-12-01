#!/usr/bin/env python3
"""C8.1: the base-30 level counts against the predictions frozen before the count (pred_v1/v2/v3_b30.txt)."""
import re
from math import sqrt
obs = [866, 50820, 512228, 1626807, 1897900, 823089, 118028, 3797]
m = 15
def read(path, key):
    out = {}
    for line in open(path):
        mm = re.match(r"\s+j=(\d+) .*?%s=([0-9.]+)" % key, line)
        if mm: out[int(mm.group(1))] = float(mm.group(2))
    return [out[j] for j in sorted(out)]
here = __file__.rsplit('/', 1)[0]
fair = read(here + "/pred_v1_b30.txt", "fair")
v = {"fair labels": fair, "v1 (1 leading digit)": read(here + "/pred_v1_b30.txt", "edge"),
     "v2 (2)": read(here + "/pred_v2_b30.txt", "edge2"), "v3 (3, primary)": read(here + "/pred_v3_b30.txt", "edge2")}
print("level | counted | " + " | ".join(v))
for j, o in enumerate(obs):
    print(f"{j} | {o:,} | " + " | ".join(f"{p[j]:,.1f} ({o/p[j]:.4f}, z={(o-p[j])/sqrt(p[j]):+.2f})" for p in v.values()))
T = sum(obs)
print(f"total | {T:,} | " + " | ".join(f"{sum(p):,.0f} ({T/sum(p):.4f}, z={(T-sum(p))/sqrt(sum(p)):+.2f})" for p in v.values()))
R = m * (m - 1) * obs[0] / (4 * obs[1]); s = R * sqrt(1 / obs[0] + 1 / obs[1])
print(f"R(30) = {R:.4f}, sigma = {s:.4f}; against 1: {(R-1)/s:+.2f} sigma; against the edge model's 0.9604: {(R-0.9604)/s:+.2f} sigma (pre-set band 0.892-1.028)")
print("step ratios Q_(j-1)/Q_j: counted, fair R_j, counted/fair, v3 model/fair")
p3 = v["v3 (3, primary)"]
for j in range(1, len(obs)):
    Rj = 4 * j * j / ((m - 2 * j + 1) * (m - 2 * j + 2))
    c = obs[j - 1] / obs[j]; sj = sqrt(1 / obs[j - 1] + 1 / obs[j])
    print(f"  j={j}: {c:.5f}  {Rj:.5f}  {c/Rj:.4f} (+-{c/Rj*sj:.4f})  {p3[j-1]/p3[j]/Rj:.4f}")
