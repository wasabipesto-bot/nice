#!/usr/bin/env python3
"""Summarise scan outputs: per modulus the largest injective run seen, W = ceil(m/12), margin, failures."""
import re, sys
rows = {}
tot = dict(tasks=0, fails=0, valbad=0, starts=0)
pat = re.compile(r"(\S+) m=(\d+) x=(\d+) Q=(\d) T=(\d+) e=(-?1) (.*)")
for fn in sys.argv[1:]:
    for line in open(fn):
        mm = pat.match(line)
        if not mm: continue
        tag, m, x, Q, T, e, rest = mm.groups(); m = int(m)
        W = (m + 11) // 12
        mr = int(re.search(r"maxrun=(\d+)", rest).group(1))
        fails = int(re.search(r"fails=(\d+)", rest).group(1))
        a = int(re.search(r" at a=(-?\d+)", rest).group(1))
        if "valbad" in rest:
            tot['tasks'] += 1
            tot['valbad'] += int(re.search(r"valbad=(\d+)", rest).group(1))
            h = int(re.search(r"central\[-(\d+),", rest).group(1)); tot['starts'] += 2 * h + 1
        else:
            nb = int(re.search(r"random (\d+) blocks of (\d+)", rest).group(1)); sz = int(re.search(r"blocks of (\d+)", rest).group(1))
            tot['starts'] += nb * sz
        tot['fails'] += fails
        r = rows.setdefault((tag, m), dict(maxrun=0, x=None, cls=None, a=None, fails=0, n=0))
        r['n'] += 1; r['fails'] += fails
        if mr > r['maxrun']:
            r.update(maxrun=mr, x=int(x), cls=(int(Q), int(T), int(e)), a=a)
print(f"tasks {tot['tasks']}  window starts examined {tot['starts']:.4g}  collision-free windows {tot['fails']}  stream/direct mismatches {tot['valbad']}")
print(f"{'tag':28s} {'m':>11s} {'W=ceil(m/12)':>12s} {'maxrun':>10s} {'margin':>10s} {'run/W':>7s} {'run/m':>8s}  class  at a")
out = []
for (tag, m), r in rows.items():
    W = (m + 11) // 12
    out.append((r['maxrun'] / W, tag, m, W, r))
for q, tag, m, W, r in sorted(out, reverse=True):
    print(f"{tag:28s} {m:11d} {W:12d} {r['maxrun']:10d} {W - r['maxrun']:10d} {q:7.4f} {r['maxrun']/m:8.5f}  {r['cls']} x={r['x']} a={r['a']}")
