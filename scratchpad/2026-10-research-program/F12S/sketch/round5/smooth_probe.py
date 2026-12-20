#!/usr/bin/env python3
"""Round 5 probe (run on eventeo): at the smooth moduli m = 2^i 3^j, which class digits with g = 9 does one of the
five general wall lemmas exclude?  Classes as (g; Q; u), u = |tau|/g: (9;1;3) = (9;1;27), (9;1;6) = (9;1;54),
(9;2;3) = (9;2;27), (9;2;6) = (9;2;54).  Uses wall_probe.covered (the literal hypotheses of the Lean lemmas)."""
import sys
sys.path.insert(0, '.')
from wall_probe import covered, divisors

def run(lo, hi, imin, jmin, label, jmax=200):
    print('==', label)
    bad = {}
    n = 0
    for i in range(imin, 200):
        if 2**i * 3**jmin >= hi: break
        for j in range(jmin, jmax):
            m = 2**i * 3**j
            if m >= hi: break
            if m < lo: continue
            if i == 1: continue                      # m = 2 mod 4
            n += 1
            f = {2: i, 3: j - 2}                     # m / 9
            divs = sorted(divisors(f))
            for (Q, u) in ((1, 3), (1, 6), (2, 3), (2, 6)):
                for Aodd in ((True,) if Q % 2 == 0 else (True, False)):
                    c = covered(m, 9, Q, u, Aodd, divs)
                    if not c:
                        bad.setdefault((Q, u, 'Aodd' if Aodd else 'Aeven'), []).append((i, j))
    print('moduli tested:', n)
    for k in sorted(bad):
        v = bad[k]
        byi = {}
        for (i, j) in v: byi.setdefault(i, []).append(j)
        ii = sorted(byi)
        print('  class (9;%d;u=%d) %s: not covered at %d moduli; i from %d to %d (%d values of i): ' % (k[0], k[1], k[2], len(v), ii[0], ii[-1], len(ii)) +
              ', '.join('i=%d: j=%d..%d' % (i, min(js), max(js)) for i, js in sorted(byi.items())[:12]) + (' ...' if len(ii) > 12 else ''))
    if not bad: print('  every class covered at every modulus')

run(10**16, 10**60, 3, 3, 'm = 2^i 3^j, i >= 3, j >= 3, 10^16 <= m < 10^60 (the range of c12_45, cut at 10^60)')
run(9*2**58, 9*2**200, 58, 2, 'm = 9 * 2^i, 58 <= i < 200 (the range of c12_39, cut): j = 2 only', jmax=3)
run(16*10**6, 10**16, 3, 3, 'm = 2^i 3^j, i >= 3, j >= 3, 16,000,000 < m < 10^16 (the range of c12_46)')
