#!/usr/bin/env python3
"""First run: the words through the digit-sum congruence (W lines), by b % 5, with their bases (test only).
    python3 -I scan_w.py RUN1DIR > OUT"""
import sys, os, gzip, collections
d = sys.argv[1]
cnt = collections.Counter(); bases = collections.Counter(); sumL2 = collections.Counter(); per_base = collections.Counter()
for line in open(os.path.join(d, 'blocks.txt')):
    i = int(line.split()[0])
    for l in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rb').read().decode('ascii').split('\n'):
        if l.startswith('W '):
            b = int(l.split()[1]); L = (b + 3) // 5
            cnt[b % 5] += 1; per_base[b] += 1; sumL2[b % 5] += L * L
for b in per_base: bases[b % 5] += 1
for r in sorted(cnt):
    print('b%%5=%d: W lines %d at %d bases; sum of L^2 %.4e' % (r, cnt[r], bases[r], sumL2[r]))
print('total W lines %d at %d bases' % (sum(cnt.values()), len(per_base)))
print('bases (b count):')
for b in sorted(per_base): print(b, per_base[b])
