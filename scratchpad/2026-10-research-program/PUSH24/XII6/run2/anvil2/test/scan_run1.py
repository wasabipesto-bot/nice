#!/usr/bin/env python3
"""Scan the first run's results once (test only): bases, E..J lines, duplicate E..J lines, values J > L - 1,
E..K lines at b % 5 == 0, nice, bad; and the read rate (for the time compare12.py will take).
    python3 -I scan_run1.py RUN1DIR"""
import sys, os, gzip, time
d = sys.argv[1]; t0 = time.time()
nb = ej = dup = cap = ek0 = nice = bad = 0; dups = []
for line in open(os.path.join(d, 'blocks.txt')):
    i = int(line.split()[0])
    seen = set()
    for l in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rb').read().decode('ascii').split('\n'):
        p = l.split()
        if not p: continue
        if p[0] == 'E':
            b = int(p[1])
            if p[3] == 'J':
                ej += 1; key = (b, p[2], p[4])
                if key in seen:
                    dup += 1
                    if len(dups) < 20: dups.append(l)
                seen.add(key)
                if int(p[4]) > (b + 3) // 5 - 1: cap += 1
            elif b % 5 == 0: ek0 += 1
        elif p[0] == 'S':
            nb += 1
            if ' nice=0 ' not in l: nice += 1
            if ' bad=0 ' not in l: bad += 1
print('bases %d; E..J lines %d; duplicate E..J lines %d; E..J values above L - 1: %d; E..K lines at b%%5==0: %d; '
      'S lines with nice != 0: %d; with bad != 0: %d; %.0f s' % (nb, ej, dup, cap, ek0, nice, bad, time.time() - t0))
for x in dups: print('  duplicate: ' + x)
