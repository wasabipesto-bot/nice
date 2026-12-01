#!/usr/bin/env python3
"""Total pairs.c logs of one base (several logs = disjoint n ranges of that base) and re-verify every listed
level-0/1 root with Python integers. Checks: every chunk of each log present exactly once with contiguous ids,
no root listed twice, every listed root is a candidate, pair-balanced, of the stated level; the number of listed
roots per level equals the chunk-line totals; optionally the candidate total equals the exact count (bounds.py).
usage: sumlog.py [--expect-cand N] [--roots OUTFILE] LOG [LOG ...]"""
import sys

args = sys.argv[1:]
expect = None
rootsout = None
while args and args[0].startswith("--"):
    if args[0] == "--expect-cand":
        expect = int(args[1]); args = args[2:]
    elif args[0] == "--roots":
        rootsout = args[1]; args = args[2:]
    else:
        sys.exit(f"unknown option {args[0]}")

base = None
tot = {"cand": 0, "s0": 0, "s1": 0, "pb": 0}
lev = None
roots = {}
nchunk = 0
for path in args:
    chunks, hits = {}, []
    for line in open(path):
        p = line.split()
        if not p:
            continue
        if p[0] == "C":
            b = int(p[1])
            base = b if base is None else base
            assert b == base, "mixed bases"
            cid = int(p[5])
            assert cid not in chunks, f"{path}: chunk {cid} twice"
            chunks[cid] = dict(x.split("=") for x in p[6:])
        elif p[0] == "H":
            hits.append((int(p[2]), int(p[3]), int(p[4])))
    ids = sorted(chunks)
    assert ids == list(range(len(ids))), f"{path}: chunk ids not contiguous"
    nchunk += len(ids)
    for c in chunks.values():
        for k in tot:
            tot[k] += int(c[k])
        lv = list(map(int, c["lev"].split(",")))
        lev = lv if lev is None else [a + b for a, b in zip(lev, lv)]
    seen = set()
    for cid, n, l in hits:
        if cid not in chunks:
            continue                      # an unfinished chunk's roots are not counted (and it is redone)
        if (cid, n, l) in seen:
            continue                      # the same chunk listed again after an interrupted attempt was redone
        seen.add((cid, n, l))
        assert n not in roots, f"root listed twice: {n}"
        roots[n] = l

b = base
h, m = b - 1, b // 2
t = (b * (b - 1) // 2) % h
for n, l in roots.items():
    assert (n + n * n) % h == t, f"{n}: wrong residue class"
    ds = []
    for x in (n, n * n):
        while x:
            x, d = divmod(x, b)
            ds.append(d)
    assert len(ds) == b, f"{n}: {len(ds)} digits"
    cnt = [ds.count(i) for i in range(b)]
    assert all(cnt[2 * i] + cnt[2 * i + 1] == 2 for i in range(m)), f"{n}: not pair-balanced"
    ev = sum(cnt[2 * i] == 2 for i in range(m))
    od = sum(cnt[2 * i + 1] == 2 for i in range(m))
    assert ev == od == l, f"{n}: level {ev}/{od}, listed {l}"
listed = [sum(1 for l in roots.values() if l == j) for j in (0, 1)]
assert listed == lev[:2], f"listed roots per level {listed} != chunk totals {lev[:2]}"
assert sum(lev) == tot["pb"]
print(f"base {b}: {len(args)} log(s), {nchunk} chunks, candidates {tot['cand']:,}"
      + (f" ({'EQUAL to' if tot['cand'] == expect else 'DIFFERENT from'} exact count {expect:,})" if expect is not None else ""))
print(f"  stage 0 pass {tot['s0']:,}  stage 1 pass {tot['s1']:,}  pair-balanced {tot['pb']:,}")
print("  Q_j: " + "  ".join(f"j={j}: {v:,}" for j, v in enumerate(lev) if v or j <= 1))
print(f"  all {len(roots):,} listed level-0/1 roots re-verified with Python integers")
if expect is not None and tot["cand"] != expect:
    sys.exit("CANDIDATE TOTAL MISMATCH")
if rootsout:
    with open(rootsout, "w") as f:
        for n in sorted(roots):
            f.write(f"{n} {roots[n]}\n")
