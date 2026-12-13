"""Theorem P, the finite part: every prime m in [m_lo, m_hi), every digit x with x^3 = tau (mod m), 1 <= |tau| <= 12,
x not in {1, m-1}: exhibit a square-cube collision inside an end of length E0 = ceil(m/10) at both ends
(so J(x) < m/10 and K(x) < m/10).  The probe is lib7.probe_fast (= lib5.sieve_low / sieve_high); a digit the probe
cannot decide gets the exact J / K of lib5 and a 'U' line.

Usage: python3 -I gap.py m_lo m_hi outfile [budget_seconds]
Resumes after the last 'B' line.  Output lines:
  B m_first m_last nprimes ndigits maxsteps nundecided     (all primes m_first..m_last done; m_first = previous m_last + 1 or m_lo)
  U m x J|K end E0                                          (probe undecided; exact end)
"""
import sys, os, time
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib7 import primes_in, CubeRoots, probe_fast, J_exact, K_exact

m_lo, m_hi, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
budget = float(sys.argv[4]) if len(sys.argv) > 4 else 270.0
TAUS = [t for t in range(-12, 13) if t != 0]
BLOCK = 20000                      # block of integers per 'B' line
start = m_lo
if os.path.exists(out):
    with open(out) as fh:
        for line in fh:
            if line.startswith('B '):
                start = max(start, int(line.split()[2]) + 1)
t0 = time.time()
with open(out, 'a') as fh:
    lo = start
    while lo < m_hi and time.time() - t0 < budget:
        hi = min(m_hi, lo + BLOCK)
        npr = nd = mx = nu_ = 0
        lines = []
        for m in primes_in(lo, hi):
            b = m + 1; E0 = -(-m // 10)
            cr = CubeRoots(m)
            npr += 1
            for tau in TAUS:
                for x in cr.roots(tau):
                    if x == 1 or x == m - 1:
                        continue
                    l, h, st = probe_fast(b, x, E0)
                    nd += 1
                    if st > mx:
                        mx = st
                    if l:
                        nu_ += 1
                        lines.append('U %d %d J %d %d\n' % (m, x, J_exact(b, x, E0 + 1), E0))
                    if h:
                        nu_ += 1
                        lines.append('U %d %d K %d %d\n' % (m, x, K_exact(b, x, E0 + 1), E0))
        lines.append('B %d %d %d %d %d %d\n' % (lo, hi - 1, npr, nd, mx, nu_))
        fh.write(''.join(lines)); fh.flush()
        lo = hi
print('stopped before', lo, 'elapsed', round(time.time() - t0, 1))
