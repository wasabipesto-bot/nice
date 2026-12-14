"""Self-test of ends.c on small primes (run from the directory holding XII7/ and XII5/ copies):
for every prime 1,000 < m < 3,000 and every digit 2 <= x <= m - 2 with x^3 = tau, 1 <= |tau| <= 12:
(a) wherever lib7.probe_fast exhibits a collision, ends.c finds one too (and vice versa);
(b) the low-end and high-end digit sequences of ends.c agree with lib5's own definitions, checked by the closed forms
    of verify_ext.py on every reported pair.
Usage: python3 -I selftest.py ENDS_BINARY WORKDIR"""
import sys, os, subprocess
sys.dont_write_bytecode = True
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here)
import verify_ext as V
sys.path.append(os.path.join(sys.argv[2], 'XII7'))
from lib7 import probe_fast

cases = []
for m in range(1001, 3000):
    if not V.sieve(m)[m]:
        continue
    for t in V.TAUS:
        for x in V.cube_roots(m, t):
            if x not in (1, m - 1):
                cases.append((m, x))
inp = ''.join('%d %d\n' % c for c in cases)
out = subprocess.run([sys.argv[1]], input=inp, capture_output=True, text=True, check=True).stdout.split('\n')
E = [tuple(map(int, l.split())) for l in out if l.strip()]
assert len(E) == len(cases)
mism = 0; nolow = nohigh = 0
for (m, x, E0, z2, z3, lc, ls, ld, hc, hs, hd) in E:
    low_und, high_und, _ = probe_fast(m + 1, x, E0)
    if (lc >= 0) == low_und or (hc >= 0) == high_und:
        mism += 1; print('MISMATCH', m, x, lc, hc, low_und, high_und)
    nolow += lc < 0; nohigh += hc < 0
with open(os.path.join(sys.argv[2], 'self_s.txt'), 'w') as fh:
    fh.write(''.join('%d %d\n' % e[:2] for e in E if e[5] >= 0 and e[8] >= 0))
with open(os.path.join(sys.argv[2], 'self_e.txt'), 'w') as fh:
    fh.write(''.join(' '.join(map(str, e)) + '\n' for e in E if e[5] >= 0 and e[8] >= 0))
print('selftest: %d digits, probe/ends mismatches %d, no low collision %d, no high collision %d'
      % (len(E), mism, nolow, nohigh))
bad = V.pairs(os.path.join(sys.argv[2], 'self_s.txt'), os.path.join(sys.argv[2], 'self_e.txt'))
sys.exit(1 if mism or bad else 0)
