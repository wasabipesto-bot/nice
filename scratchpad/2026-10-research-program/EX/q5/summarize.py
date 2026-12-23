# Q5: build the table and apply the pre-set rule (DECISION-RULE.md) to the CELL lines of main*.out.
# usage: python3 summarize.py main*.out
import sys, re, collections
cells = collections.defaultdict(dict)
for fn in sys.argv[1:]:
    for line in open(fn):
        if not line.startswith("CELL"): continue
        d = dict(kv.split("=") for kv in line.split()[1:])
        key = (int(d["b"]), int(d["k"]), d["restr"])
        cells[key][d["mode"]] = float(d["max"]); cells[key]["M0"] = float(d["M0"])
rows = []
print("| b | |S| | restr | optimum Q | model b^(-|S|/2) | C1 iid | C2 perm | E = Q/max(M0,C1,C2) | informative |")
print("|---|---|---|---|---|---|---|---|---|")
for key in sorted(cells):
    c = cells[key]
    if not all(m in c for m in "rup"): continue
    F = max(c["M0"], c["u"], c["p"]); E = c["r"] / F; inf = c["M0"] >= max(c["u"], c["p"]) / 2
    c["E"] = E; c["inf"] = inf
    print("| %d | %d | %s | %.3e | %.3e | %.3e | %.3e | %.2f | %s |" % (key[0], key[1], key[2], c["r"], c["M0"], c["u"], c["p"], E, "yes" if inf else "no"))
# R1
verd = []
for r in "ace":
    Es = [cells.get((29, k, r), {}).get("E") for k in (1, 2, 3, 4)]
    if None not in Es:
        ok = Es[3] > 1.25 and all(Es[i + 1] >= 1.10 * Es[i] for i in range(3))
        print("R1 restr=%s E(|S|=1..4) = %s -> %s" % (r, " ".join("%.2f" % e for e in Es), "HOLDS" if ok else "no"))
        if ok: verd.append("R1 " + r)
# R2
for k in (1, 2, 3, 4):
    for r in "ace":
        bs = sorted(b for (b, kk, rr) in cells if kk == k and rr == r and "E" in cells[(b, kk, rr)])
        if len(bs) < 3: continue
        Es = [cells[(b, k, r)]["E"] for b in bs]
        ok = Es[-1] > 1.25 and all(Es[i + 1] >= 1.10 * Es[i] for i in range(len(Es) - 1))
        print("R2 |S|=%d restr=%s bases %s E = %s -> %s" % (k, r, bs, " ".join("%.2f" % e for e in Es), "HOLDS" if ok else "no"))
        if ok: verd.append("R2 %d %s" % (k, r))
for key in sorted(cells):
    c = cells[key]
    if "E" in c and c["E"] > 1.5: print("FLAG E>1.5", key, "%.2f" % c["E"])
    if "p" in c and c["p"] > 1.5 * max(c["M0"], c.get("u", 0)): print("FLAG C2 marginal", key, "%.3e vs %.3e" % (c["p"], max(c["M0"], c.get("u", 0))))
print("VERDICT:", "resonance " + ", ".join(verd) if verd else "no resonance at the level measured")
# Supplement (not part of the rule): runs started from f = 1 (res=0), per configuration: real vs C2 (same S, c; the
# f = 1 starting value is identical for real and C2 because C2 only permutes the rows of the S columns).
runs = collections.defaultdict(dict)
for fn in sys.argv[1:]:
    for line in open(fn):
        if not line.startswith("RUN"): continue
        d = dict(kv.split("=", 1) for kv in line.split()[1:])
        if d["res"] != "0": continue
        runs[(int(d["b"]), int(d["k"]), d["restr"], int(d["cfg"]))][d["mode"]] = (float(d["value"]), d["S"], d["c"])
print("\nf=1 starts: max over cfg of (real - C2) and of real/C2, per cell")
agg = collections.defaultdict(list)
for key, v in runs.items():
    if "r" in v and "p" in v: agg[key[:3]].append((v["r"][0] - v["p"][0], v["r"][0] / v["p"][0], key[3], v["r"][1], v["r"][2], v["r"][0], v["p"][0]))
for key in sorted(agg):
    best = max(agg[key], key=lambda t: t[1])
    print("b=%d k=%d restr=%s  max ratio real/C2 = %.4f (cfg %d S=%s c=%s real %.4e C2 %.4e); max diff %.2e" % (key + (best[1], best[2], best[3], best[4], best[5], best[6], max(t[0] for t in agg[key]))))
