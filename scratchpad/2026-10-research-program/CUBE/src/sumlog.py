#!/usr/bin/env python3
"""Sum a pcube log: every chunk once, totals, hits by kind, and whether the run is complete."""
import sys, re
for path in sys.argv[1:]:
    chunks, hits = {}, {}
    for line in open(path):
        p = line.split()
        if not p:
            continue
        if p[0] == "C":
            cid = int(p[5])
            chunks[cid] = {k: int(v) for k, v in (x.split("=") for x in p[6:] if "=" in x and not x.startswith(("hist", "csum")))}
        elif p[0] == "H":
            hits.setdefault(int(p[2]), []).append((int(p[3]), int(p[4])))
    tot = {}
    for c in chunks.values():
        for k, v in c.items():
            if k not in ("cls", "n0"):
                tot[k] = tot.get(k, 0) + v
    kinds = {}
    for cid, hs in hits.items():
        if cid in chunks:
            for n, k in hs:
                kinds[k] = kinds.get(k, 0) + 1
    ids = sorted(chunks)
    complete = ids == list(range(len(ids)))
    print(path, "chunks", len(ids), "contiguous" if complete else "GAPS", tot, "hits by kind", dict(sorted(kinds.items())))
