#!/usr/bin/env python3
"""s5table.py DIR: step 5's table: per run (round, quiet/busy, group) the two timed fields' seconds (13107, 131072; the warm-up 4095
dropped), their mean in fs per admissible n, and the card's median clock and power over busy >= 90 % samples."""
import re, sys, glob, statistics as st, os
d = sys.argv[1]
print("| run | host | group | t 13107 s | t 131072 s | mean fs/adm n | sclk MHz | W | busy>=90 samples | load (start) |")
print("|---|---|---|---|---|---|---|---|---|---|")
agg = {}
for g in ["16", "128", "256"]:
    pass
for r in [1, 2]:
    for h in ["q", "b"]:
        for g in ["16", "128", "256"]:
            n = f"s5_r{r}_{h}_g{g}"; p = os.path.join(d, n + ".log")
            if not os.path.exists(p): continue
            t = open(p).read()
            f = {m[0]: (float(m[1]), float(m[2])) for m in re.findall(r"^FIELD t (\d+) .*?: ([0-9.]+) s = ([0-9.]+) fs", t, re.M)}
            load = re.search(r"load=([0-9.]+)", t)[1]
            rows = [dict(re.findall(r"(\w+)=([0-9.]+)", l)) for l in open(os.path.join(d, n + ".gpu"))]
            hot = [x for x in rows if "busy" in x and float(x["busy"]) >= 90]
            fs = st.mean([f["13107"][1], f["131072"][1]])
            agg.setdefault((h, g), []).append(fs)
            print(f"| {r} | {'quiet' if h == 'q' else '10 busy threads'} | {g} | {f['13107'][0]:.2f} | {f['131072'][0]:.2f} | {fs:.4f} | "
                  f"{st.median(float(x['sclk']) for x in hot):.0f} | {st.median(float(x['pw']) for x in hot):.0f} | {len(hot)} | {load} |")
print()
print("| host | group | mean fs/adm n over both rounds (4 fields) | relative to group 128 |")
print("|---|---|---|---|")
for h in ["q", "b"]:
    base = st.mean(agg[(h, "128")])
    for g in ["16", "128", "256"]:
        m = st.mean(agg[(h, g)]); print(f"| {'quiet' if h == 'q' else '10 busy threads'} | {g} | {m:.4f} | {m / base:.3f} |")
