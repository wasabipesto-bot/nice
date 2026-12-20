#!/usr/bin/env python3
"""Make ref2/wbases.txt: first-run bases with a word through the congruence, for the calibration (packaging only).
    python3 -I make_wbases.py test/logs/scan_w.log > ref2/wbases.txt
Order (the calibration takes the first NW lines): the 4 largest bases with b % 5 == 0, then 60 bases evenly spaced
over all 6,265 such bases (sorted), in van der Corput order so that any prefix is spread over the range.  Header
lines give, per group (b % 5 == 0, other), the number of such bases and the sum of their weights w(b)."""
import sys
bases = []
for l in open(sys.argv[1]):
    p = l.split()
    if len(p) == 2 and p[0].isdigit():
        bases.append(int(p[0]))
bases.sort()
w = lambda b: 2 * b if b % 5 == 0 else b
top = sorted([b for b in bases if b % 5 == 0])[-4:][::-1]
rest = [b for b in bases if b not in top]
spread = [rest[(2 * i + 1) * len(rest) // 120] for i in range(60)]
def vdc(i, n=64):
    r, k, x = 0, 1, i
    while (1 << k) <= n: k += 1
    for _ in range(k - 1):
        r = (r << 1) | (x & 1); x >>= 1
    return r
order = sorted(range(60), key=lambda i: (vdc(i), i))
print('# first-run bases with a word through the digit-sum congruence (6,265 in all); calib2.sh times the first NW')
for g, sel in (('0', [b for b in bases if b % 5 == 0]), ('other', [b for b in bases if b % 5 != 0])):
    print('# group %s count %d weight %d' % (g, len(sel), sum(w(b) for b in sel)))
for b in top + [spread[i] for i in order]:
    print(b)
