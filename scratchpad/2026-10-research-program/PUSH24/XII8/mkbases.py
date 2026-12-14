#!/usr/bin/env python3
"""XII-8: lists of bases b = G*M + 1 (M prime) for the exact bridge runs.
python3 -I mkbases.py G mlo mhi nparts prefix     writes prefix.<i>.txt with one base per line, G*M in [mlo, mhi)."""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib8 import isprime
G, mlo, mhi, nparts, pre = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
bases = [G * M + 1 for M in range(-(-mlo // G), -(-mhi // G)) if isprime(M)]
fs = [open('%s.%d.txt' % (pre, i), 'w') for i in range(nparts)]
for i, b in enumerate(bases): fs[i % nparts].write('%d\n' % b)
for f in fs: f.close()
print('G=%d bases with m = G*M in [%d, %d): %d (of which b = 1 mod 5: %d)' % (G, mlo, mhi, len(bases), sum(1 for b in bases if b % 5 == 1)))
