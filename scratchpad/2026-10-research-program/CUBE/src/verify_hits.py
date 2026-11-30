#!/usr/bin/env python3
"""Re-verify every hit line of pcube logs with Python integers, and total them.
usage: verify_hits.py LOG [LOG ...]   (logs of one base; several logs = disjoint n ranges of that base)
Prints: base, candidates, exact hits, one-repeat near misses by kind; fails loudly on any wrong line."""
import sys
tot = {"cand": 0}
kinds = {0: 0, 1: 0, 2: 0, 3: 0}
seen = set()
base = None
for path in sys.argv[1:]:
    chunks = {}
    hits = []
    for line in open(path):
        p = line.split()
        if not p:
            continue
        if p[0] == "C":
            base = int(p[1]) if base is None else base
            assert int(p[1]) == base, "mixed bases"
            chunks[int(p[5])] = int([x for x in p if x.startswith("cand=")][0][5:])
        elif p[0] == "H":
            hits.append((int(p[2]), int(p[3]), int(p[4])))
    tot["cand"] += sum(chunks.values())
    for cid, n, kind in hits:
        if cid not in chunks:
            continue                       # a chunk that never finished: its hits are not counted
        assert n not in seen, f"hit listed twice: {n}"
        seen.add(n)
        b = base
        assert pow(n, 3, b - 1) == (b * (b - 1) // 2) % (b - 1), f"{n}: wrong residue class"
        ds = []
        x = n ** 3
        while x:
            x, d = divmod(x, b)
            ds.append(d)
        assert len(ds) == b, f"{n}: {len(ds)} digits"
        cnt = [ds.count(i) for i in range(b)]
        if kind == 0:
            assert cnt == [1] * b, f"{n}: not pandigital"
        else:
            assert sorted(cnt) == [0] + [1] * (b - 2) + [2], f"{n}: not a one-repeat near miss"
            r, m = cnt.index(2), cnt.index(0)
            want = {1: (0, b - 1), 2: (b - 1, 0)}.get(kind)
            assert want is None or (r, m) == want, f"{n}: kind {kind} but repeats {r}, misses {m}"
        kinds[kind] += 1
print(f"base {base}: candidates {tot['cand']:,}  exact {kinds[0]:,}  one-repeat {kinds[1] + kinds[2] + kinds[3]:,} "
      f"(repeat 0: {kinds[1]:,}; repeat {base - 1}: {kinds[2]:,}; other: {kinds[3]})  all {len(seen):,} listed numbers verified")
