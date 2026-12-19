#!/usr/bin/env python3
"""Compare ra2 P lines with the recorded S lines of range A.
usage: compare.py LO HI merged.t1all.out.gz merged.t3s2.out.gz full.*.out
Only bases with LO <= M < HI are compared (both sides restricted)."""
import sys, gzip, re

lo, hi = int(sys.argv[1]), int(sys.argv[2])
def rec(fn):
    d = {}
    for l in gzip.open(fn, 'rt'):
        if not l.startswith('S '): continue
        f = l.split(); b = int(f[1]); M = (b - 1) // 3
        if not lo <= M < hi: continue
        kv = dict(x.split('=') for x in f[2:])
        assert b not in d
        d[b] = (int(kv['C']), int(kv['n']), kv['chk'], int(kv['und']))
    return d
t1, t3 = rec(sys.argv[3]), rec(sys.argv[4])
mine = {}; und = 0; ulines = 0; dup = 0; ends = []
for fn in sys.argv[5:]:
    for l in open(fn):
        if l.startswith('U '): ulines += 1; continue
        if l.startswith('END'): ends.append(l.strip()); continue
        if not l.startswith('P '): continue
        f = l.split(); M = int(f[1])
        if not lo <= M < hi: continue
        b = int(f[2]); assert b == 3 * M + 1 and b not in mine
        mine[b] = (int(f[3]), int(f[4]), f[5], int(f[6]), f[7], int(f[8]) + int(f[9]))
        und += int(f[8]) + int(f[9]); dup += int(f[11])
diff = 0
for b in sorted(set(t1) | set(mine)):
    if b not in t1 or b not in mine: diff += 1; print('BASE only in', 'mine' if b in mine else 'record', b); continue
    E, n1, c1, n3, c3, u = mine[b]; C, n, chk, ru = t1[b]
    if (E, n1, c1) != (C, n, chk) or ru: diff += 1; print('T1 DIFF', b, mine[b], t1[b])
    M = (b - 1) // 3
    if M < 7875024:
        if b not in t3: diff += 1; print('T3 missing in record', b); continue
        C3, n3r, chk3, ru3 = t3[b]
        if (E, n3, c3) != (C3, n3r, chk3) or ru3: diff += 1; print('T3 DIFF', b, mine[b], t3[b])
    elif n3 != 0: diff += 1; print('T3 digits above 7875024?', b)
for b in t3:
    if b not in mine: diff += 1; print('T3 base only in record', b)
print(f'range [{lo}, {hi}): primes mine {len(mine)} record t1 {len(t1)} record t3 {len(t3)}')
print(f'digits mine t1 {sum(v[1] for v in mine.values())} record t1 {sum(v[1] for v in t1.values())}; '
      f'mine t3 {sum(v[3] for v in mine.values())} record t3 {sum(v[1] for v in t3.values())}')
print(f'undecided digit-ends mine {und} (U lines {ulines}); record t1 {sum(v[3] for v in t1.values())} t3 {sum(v[3] for v in t3.values())}')
print(f'duplicate digits across classes (mine) {dup}; per-base differences {diff}')
for e in ends: print(e)
