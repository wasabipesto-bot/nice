#!/usr/bin/env python3
"""Draw a seeded random sample of the published runs' chunks (read from their logs' C lines
only) and write segment files (n0 count step) plus the published per-chunk numbers.
Run from the program root:  python3 -I REVERIFY/c89/sample.py"""
import glob
import random

OUT = "REVERIFY/c89/"
SEED = 20261215
PLAN = [  # name, base, log glob, sample size, fields to keep
    ("c8b30", 30, "DAN12/C8/runs/m4/b30_p*.log", 30, ("pb", "lev")),
    ("cu27", 27, "CUBE/runs/b27.log", 15, ("exact", "rep0", "repmax", "repother")),
    ("cu28", 28, "CUBE/runs/b28.log", 50, ("exact", "rep0", "repmax", "repother")),
    ("cu30", 30, "CUBE/runs/m4/b30_p*.log", 25, ("exact", "rep0", "repmax", "repother")),
]


def chunks(pattern):
    seen = {}
    for fn in sorted(glob.glob(pattern)):
        for line in open(fn):
            if not line.startswith("C "):
                continue
            kv = dict(p.split("=", 1) for p in line.split() if "=" in p)
            n0, cand = int(kv["n0"]), int(kv["cand"])
            if n0 in seen and seen[n0] != kv:
                raise SystemExit(f"conflicting duplicate chunk {n0} in {fn}")
            seen[n0] = kv
    return seen


rng = random.Random(SEED)
for name, b, pat, k, fields in PLAN:
    ch = chunks(pat)
    keys = sorted(ch)
    pick = sorted(rng.sample(keys, k))
    with open(OUT + f"seg_{name}.txt", "w") as f, open(OUT + f"pub_{name}.txt", "w") as g:
        for n0 in pick:
            kv = ch[n0]
            f.write(f"{n0} {kv['cand']} {b - 1}\n")
            g.write(f"{n0} {kv['cand']} " + " ".join(f"{x}={kv[x]}" for x in fields) + "\n")
    print(name, "chunks in logs:", len(keys), "sampled:", k,
          "sampled candidates:", sum(int(ch[n]["cand"]) for n in pick))
