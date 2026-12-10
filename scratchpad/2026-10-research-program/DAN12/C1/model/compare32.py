#!/usr/bin/env python3
"""C1: the base-32 level counts (runs/sum_b32.txt, from sumlog.py) against the predictions frozen before the count
(pred_v1/v2/v3_b32.txt), the last step (level 1 -> 0) pooled with base 30, and R(32) against Dan's band.
usage: compare32.py SUMFILE      (written 2026-12-10, before any base-32 count existed)
Verdict rule (SKETCH.md, rule 3), on the pooled level-0 hits H = H30 + H32 against the model E = E30 + E32 (v3):
  ratio = H/E, sigma = 1/sqrt(H);  deficit if ratio <= 1 - 3 sigma;  no deficit at the level measured if
  |ratio - 1| <= 2 sigma;  otherwise undecided (interval reported)."""
import re
import sys
from math import sqrt

here = __file__.rsplit('/', 1)[0] if '/' in __file__ else '.'
m = 16
# base 30 (C8, counted 2026-12-01) and its frozen v3 prediction (C8/model/pred_v3_b30.txt)
obs30 = [866, 50820, 512228, 1626807, 1897900, 823089, 118028, 3797]
E30 = {"v1": 931.10, "v2": 931.38, "v3": 926.86}


def read(path, key):
    out = {}
    for line in open(path):
        mm = re.match(r"\s+j=(\d+) .*?%s=([0-9.]+)" % key, line)
        if mm:
            out[int(mm.group(1))] = float(mm.group(2))
    return [out[j] for j in sorted(out)]


txt = open(sys.argv[1]).read()
line = [l for l in txt.splitlines() if l.strip().startswith("Q_j:")][0]
obs = {int(a): int(b.replace(",", "")) for a, b in re.findall(r"j=(\d+): ([0-9,]+)", line)}
obs = [obs.get(j, 0) for j in range(max(obs) + 1)]
fair = read(here + "/pred_v1_b32.txt", "fair")
v = {"fair labels": fair, "v1 (1 leading digit)": read(here + "/pred_v1_b32.txt", "edge"),
     "v2 (2)": read(here + "/pred_v2_b32.txt", "edge2"), "v3 (3, primary)": read(here + "/pred_v3_b32.txt", "edge2")}
print("base 32: level | counted | " + " | ".join(v))
for j in range(max(len(obs), len(fair))):
    o = obs[j] if j < len(obs) else 0
    cells = []
    for p in v.values():
        e = p[j] if j < len(p) else 0.0
        cells.append(f"{e:,.1f} ({o / e:.4f}, z={(o - e) / sqrt(e):+.2f})" if e > 0 else f"{e:,.1f}")
    print(f"{j} | {o:,} | " + " | ".join(cells))
T = sum(obs)
print(f"total | {T:,} | " + " | ".join(f"{sum(p):,.0f} ({T / sum(p):.4f}, z={(T - sum(p)) / sqrt(sum(p)):+.2f})" for p in v.values()))

print()
print("R(32) = m(m-1) Q0 / (4 Q1), m = 16")
R = m * (m - 1) * obs[0] / (4 * obs[1]); s = R * sqrt(1 / obs[0] + 1 / obs[1])
p3 = v["v3 (3, primary)"]
Rm = m * (m - 1) * p3[0] / (4 * p3[1])
print(f"  R = {R:.4f} +- {s:.4f} (1 sigma); edge model v3: {Rm:.4f}; against the model {(R - Rm) / s:+.2f} sigma; against 1: {(R - 1) / s:+.2f} sigma")
print(f"  Dan's band [1/2, 2]: {'INSIDE' if 0.5 <= R <= 2 else 'OUTSIDE'}; his quarter: R = {R:.4f} is "
      f"{'at least' if R >= 0.25 else 'BELOW'} 0.25 (Q0 >= Q1/(m(m-1)) means R >= 1/4 in these units)")

print()
print("step ratios Q_(j-1)/Q_j: counted, fair R_j, counted/fair, v3 model/fair")
for j in range(1, len(obs)):
    if obs[j] == 0 or obs[j - 1] == 0:
        continue
    Rj = 4 * j * j / ((m - 2 * j + 1) * (m - 2 * j + 2))
    c = obs[j - 1] / obs[j]; sj = sqrt(1 / obs[j - 1] + 1 / obs[j])
    print(f"  j={j}: {c:.5f}  {Rj:.5f}  {c / Rj:.4f} (+-{c / Rj * sj:.4f})  {p3[j - 1] / p3[j] / Rj:.4f}")

print()
print("last step (level 0 hits against the model), base 32 alone and pooled with base 30")
for name, key in (("v3 (primary)", "v3"), ("v2", "v2"), ("v1", "v1")):
    p = {"v3": p3, "v2": v["v2 (2)"], "v1": v["v1 (1 leading digit)"]}[key]
    for label, H, E in (("b32", obs[0], p[0]), ("b30", obs30[0], E30[key]), ("pooled", obs[0] + obs30[0], p[0] + E30[key])):
        r = H / E; sg = 1 / sqrt(H)
        print(f"  {name} {label}: H = {H}, E = {E:.2f}, H/E = {r:.4f}, sigma = {sg:.4f}, interval [{r - 2 * sg:.4f}, {r + 2 * sg:.4f}] (2 sigma)")
    r = (obs[0] + obs30[0]) / (p[0] + E30[key]); sg = 1 / sqrt(obs[0] + obs30[0])
    if key == "v3":
        if r <= 1 - 3 * sg:
            verdict = "DEFICIT (pooled ratio <= 1 - 3 sigma)"
        elif abs(r - 1) <= 2 * sg:
            verdict = "NO DEFICIT AT THE LEVEL MEASURED (within 2 sigma of 1)"
        else:
            verdict = f"UNDECIDED, interval [{r - 2 * sg:.4f}, {r + 2 * sg:.4f}]"
        print(f"  VERDICT (v3, pooled): {verdict}")
