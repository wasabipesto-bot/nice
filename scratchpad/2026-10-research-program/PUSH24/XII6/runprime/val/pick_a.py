#!/usr/bin/env python3
"""Pick the 12 validation bases (a): b = m + 1, m prime, 10^5 < m < 10^6, from the finished run's S lines.
Twelve spread evenly over the range (first prime m at or above 100,001 + k*75,000). (No prime-m base below 10^6
has an E, P or W line in the finished run: 68,906 bases, S lines only; so there is nothing else to pick for.) Writes val/a_bases.txt and val/a_ref.txt (the run's
E/P/W/S lines of those bases, in file order)."""
import sys, glob
def isprime(n):
    if n < 2: return False
    d = 2
    while d * d <= n:
        if n % d == 0: return False
        d += 1
    return True
S = {}
for fn in sorted(glob.glob(sys.argv[1] + '/b_*.out')):
    for ln in open(fn):
        if ln.startswith('S '):
            t = ln.split(); b = int(t[1])
            if isprime(b - 1) if b % 2 == 0 else False: S[b] = dict(x.split('=') for x in t[2:])
spread = []
for k in range(12):
    m = 100001 + k * 75000
    while not isprime(m): m += 1
    spread.append(m + 1)
inter = sorted(b for b, kv in S.items() if kv['pairs'] != '0' or kv['cut2'] != '0,0')
bases = sorted(set(spread))
assert len(bases) == 12 and all(b in S for b in bases)
open('val/a_bases.txt', 'w').write(''.join('%d\n' % b for b in bases))
want = set(bases); out = []
for fn in sorted(glob.glob(sys.argv[1] + '/b_*.out')):
    for ln in open(fn):
        t = ln.split()
        if t and t[0] in 'EPWS' and int(t[1]) in want: out.append(ln)
open('val/a_ref.txt', 'w').write(''.join(out))
print(len(inter), 'prime-m bases with pairs or pass 2;', 'bases', bases)
for b in bases: print(b, S[b]['pairs'], S[b]['cut2'], S[b]['cong'])
