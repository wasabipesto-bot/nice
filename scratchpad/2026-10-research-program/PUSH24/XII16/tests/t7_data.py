#!/usr/bin/env python3
"""XII-16 test T7: the table of Theorem L / L+ against the exact long ends of the data (XII15/exp2 records).
The theorem starts at 2*10^17 (L0 at 1.02*10^10); the data stop at 1.6*10^7, so this is a test of the STATEMENT far
below its range, not of the proof: for every record with an end >= ceil(m/10) whose class is one of the 15, is
(class, m) in the table?  Reported: the records outside the table, with the largest m among them.
usage: t7_data.py FILE [FILE ...]"""
import sys, json, gzip
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import factor, is_prime

C15 = {(2, 1, 8), (2, 4, 4), (3, 1, 9), (4, 1, 8), (4, 1, 16), (4, 2, 16), (5, 1, 25), (6, 1, 36), (7, 1, 49),
       (8, 1, 64), (9, 1, 27), (9, 1, 54), (9, 2, 27), (9, 2, 54), (9, 3, 27)}


def val(fd):
    n = 1
    for p, k in fd.items():
        n *= p ** k
    return n


def table_allows(cls, m):
    fac = factor(m)
    e, f = fac.get(2, 0), fac.get(3, 0)

    def is_GP(G):
        return m % G == 0 and is_prime(m // G) and m // G > 10
    m6 = val({p: k for p, k in fac.items() if p > 3})
    modd = val({p: k for p, k in fac.items() if p > 2})
    W = val({p: k for p, k in fac.items() if p != 3})
    if cls == (2, 1, 8): return is_GP(2)
    if cls == (2, 4, 4): return is_GP(2) or is_GP(6) or is_GP(10)
    if cls == (3, 1, 9): return is_GP(3) or is_GP(6) or (e >= 2 and m == 3 * 2 ** e)
    if cls == (4, 1, 8): return is_GP(4) or is_GP(8) or (e >= 4 and m == 2 ** e)
    if cls == (4, 1, 16): return is_GP(4)
    if cls == (4, 2, 16): return is_GP(4) or is_GP(8) or (e >= 4 and modd <= 21510)
    if cls == (5, 1, 25): return is_GP(5) or is_GP(10) or (e >= 2 and m == 5 * 2 ** e)
    if cls == (6, 1, 36): return False
    if cls == (7, 1, 49): return e >= 2 and m == 7 * 2 ** e
    if cls == (8, 1, 64): return False
    if cls in ((9, 1, 27), (9, 3, 27)): return m == 9 * 2 ** e or (f >= 3 and W < 2689)
    if cls == (9, 1, 54):
        if e == 0: return f >= 3 and W <= 15973
        return W < 10561 if e >= 2 else m6 <= 15973
    if cls == (9, 2, 27): return is_GP(9) or (m6 <= 16046 and not (e == 0 and f == 2))
    if cls == (9, 2, 54):
        if is_GP(9): return True
        if e == 0: return f >= 3 and W <= 31886
        return W < 10561 if e >= 2 else m6 <= 31886


tot = inside = 0
out = []
other = 0
seen = set()
for path in sys.argv[1:]:
    op = gzip.open if path.endswith('.gz') else open
    with op(path, 'rt') as fh:
        for ln in fh:
            r = json.loads(ln)
            m, x = r['m'], r['x']
            for side in ('J', 'K'):
                e = r.get(side)
                if e is None or e < -(-m // 10) or (m, x, side) in seen:
                    continue
                seen.add((m, x, side))
                cls = tuple(r['cls'])
                if cls not in C15:
                    other += 1
                    continue
                tot += 1
                if table_allows(cls, m):
                    inside += 1
                else:
                    out.append((m, x, side, e, cls, sorted(factor(m).items())))
out.sort()
print("long ends (>= ceil(m/10)) of digits in one of the 15 classes:", tot, " in the table:", inside,
      " outside:", len(out), " (long ends of digits outside the 15 classes: %d)" % other)
if out:
    print("largest m outside the table:", out[-1])
    print("all records outside the table with m >= 3000:")
    for o in out:
        if o[0] >= 3000:
            print("  ", o)
    print("number outside with m < 3000:", sum(1 for o in out if o[0] < 3000))
