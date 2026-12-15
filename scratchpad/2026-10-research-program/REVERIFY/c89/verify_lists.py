#!/usr/bin/env python3
"""Re-verify the published root/hit lists with this directory's ref.py definitions.
  verify_lists.py roots B FILE    lines "n level" (conj 8 level-0/1 roots)
  verify_lists.py hits  B FILE    lines "n code"  (conj 9: 0 hit, 1 repeats 0, 2 repeats b-1)
Prints counts per level/code, duplicates, and every failure."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ref import digits, ln, level_of, classes8, classes9, ranges8, cube_range

kind, b, fn = sys.argv[1], int(sys.argv[2]), sys.argv[3]
rows = [tuple(int(x) for x in l.split()) for l in open(fn) if l.strip()]
ns = [r[0] for r in rows]
dups = len(ns) - len(set(ns))
bad = 0
tally = {}
if kind == "roots":
    (k, lo, hi), = ranges8(b)
    cls = set(classes8(b))
    for n, lv in rows:
        n2 = n * n
        ok = lo <= n <= hi and ln(b, n) + ln(b, n2) == b and n % (b - 1) in cls
        pb, ev, od = level_of(b, digits(b, n) + digits(b, n2))
        ok = ok and pb and ev == od == lv
        tally[lv] = tally.get(lv, 0) + 1
        if not ok:
            bad += 1
            print("FAIL", n, lv, pb, ev, od)
else:
    lo, hi = cube_range(b)
    cls = set(classes9(b))
    for n, code in rows:
        d = digits(b, n ** 3)
        ok = lo <= n <= hi and len(d) == b and n % (b - 1) in cls
        s = set(d)
        if code == 0:
            ok = ok and len(s) == b
        else:
            rep = 0 if code == 1 else b - 1
            ok = ok and len(s) == b - 1 and d.count(rep) == 2 and (b - 1 - rep) not in s
        tally[code] = tally.get(code, 0) + 1
        if not ok:
            bad += 1
            print("FAIL", n, code)
print(f"{kind} b={b} file={fn.split('/')[-1]} rows={len(rows)} distinct={len(set(ns))} dups={dups} "
      f"tally={sorted(tally.items())} failures={bad}")
