"""Exhaustive enumeration: every digit x (1..m) of every base b in [b_lo, b_hi] with J(x) >= E0 or K(x) >= E0,
E0 = ceil(3m/40).  The probe sieve (lib5.sieve_low/high) only discards digits on an exhibited collision inside the
window, so it never loses a digit; survivors get the exact J/K (lib5.J_exact/K_exact).

Usage: python3 -I enum.py b_lo b_hi outfile [budget_seconds]
Resumes after the last 'B <b>' line in outfile.  Output lines:
  E b x J|K end        (a digit with end >= E0, exact end)
  B b nsurv_low nsurv_high   (base b finished; number of sieve survivors)
"""
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib5 import sieve_low, sieve_high, J_exact, K_exact

b_lo, b_hi, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
budget = float(sys.argv[4]) if len(sys.argv) > 4 else 270.0
start = b_lo
if os.path.exists(out):
    with open(out) as fh:
        for line in fh:
            if line.startswith('B '):
                start = max(start, int(line.split()[1]) + 1)
t0 = time.time()
with open(out, 'a') as fh:
    b = start
    while b <= b_hi and time.time() - t0 < budget:
        m = b - 1; L = -(-b // 5); E0 = -(-3 * m // 40)
        lines = []; nl = nh = 0
        for x in range(1, b):
            if sieve_low(b, x, E0):
                nl += 1
                J = J_exact(b, x, L)
                if J >= E0:
                    lines.append('E %d %d J %d\n' % (b, x, J))
            if sieve_high(b, x, E0):
                nh += 1
                K = K_exact(b, x, L)
                if K >= E0:
                    lines.append('E %d %d K %d\n' % (b, x, K))
        lines.append('B %d %d %d\n' % (b, nl, nh))
        fh.write(''.join(lines)); fh.flush()
        b += 1
print('stopped at', b - 1, 'elapsed', round(time.time() - t0, 1))
