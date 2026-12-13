#!/usr/bin/env python3
"""Merge and verify bridge.c run outputs.   python3 -I merge_check.py LO HI file [file ...]

Checks: every file ends with 'DONE lo hi'; every base b in [LO, HI) with b % 5 != 1 has exactly one S line;
each S line's checksum equals the FNV-1a-64 of that base's E/P/W lines plus its summary record (recomputed here);
counts in S agree with the lines; no SELFCHECK-FAIL, no bad=1.  Prints totals and every NICE word.
Exit status 0 iff everything verifies."""
import sys, re
lo, hi = int(sys.argv[1]), int(sys.argv[2])
def fnv(h, s):
    for ch in s.encode():
        h ^= ch; h = (h * 1099511628211) & 0xFFFFFFFFFFFFFFFF
    return h
ok = True; seen = {}; per = {}; nice = []; totals = dict(bases=0, pairs=0, cong=0, pass2=0)
for fn in sys.argv[3:]:
    lines = open(fn).read().split('\n')
    if lines and lines[-1] == '': lines.pop()
    if not lines or not lines[-1].startswith('DONE '):
        print('NOT DONE', fn); ok = False
    for ln in lines:
        t = ln.split()
        if not t: continue
        if t[0] in ('E', 'P', 'W'):
            per.setdefault(int(t[1]), []).append(ln)
            if t[0] == 'W' and t[-1] == 'NICE': nice.append(ln)
            if t[0] == 'W' and t[-1] == 'SELFCHECK-FAIL': print('SELFCHECK-FAIL', ln); ok = False
        elif t[0] == 'S':
            b = int(t[1]); kv = dict(x.split('=') for x in t[2:])
            if b in seen: print('DUPLICATE', b); ok = False
            seen[b] = kv
            body = per.pop(b, [])
            h = 1469598103934665603
            for x in body: h = fnv(h, x + '\n')
            npairs = sum(1 for x in body if x[0] == 'P'); ncong = sum(1 for x in body if x[0] == 'W')
            nn = sum(1 for x in body if x[0] == 'W' and x.endswith('NICE'))
            h = fnv(h, '%d %d %s %d %d %s\n' % (b, npairs, kv['words'], ncong, nn, kv['bad']))
            if '%016x' % h != kv['chk'] or int(kv['pairs']) != npairs or int(kv['cong']) != ncong or kv['bad'] != '0':
                print('CHECK FAIL', b); ok = False
            totals['bases'] += 1; totals['pairs'] += npairs; totals['cong'] += ncong
            totals['pass2'] += kv['cut2'] != '0,0'
if per: print('lines without S', sorted(per)[:10]); ok = False
missing = [b for b in range(lo, hi) if b % 5 != 1 and b not in seen]
extra = [b for b in seen if not lo <= b < hi]
if missing: print('MISSING', len(missing), missing[:10]); ok = False
if extra: print('OUT OF RANGE', len(extra)); ok = False
print('bases %(bases)d, pass-2 bases %(pass2)d, end-passing pairs %(pairs)d, words through the congruence %(cong)d' % totals)
print('NICE words:', len(nice)); [print(' ', x) for x in nice]
print('VERIFIED' if ok else 'FAILED')
sys.exit(0 if ok else 1)
