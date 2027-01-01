# Referee B, pull request 338: exact min over all alphabets of 7s digits of #good at chosen xi, for b <= 30.
import sys, subprocess
from fractions import Fraction as F
sys.path.insert(0, '.')
from lower import points, verify
cases = [(20, 1), (20, 2), (30, 1), (30, 2)]
xis = [F(k, 16) for k in range(16)] + [F(1, 7), F(5, 7), F(999, 1000)]
for b, p in cases:
    s = b // 10; res = []
    for xi in xis:
        N, pts = points(b, p, xi)
        masks = [sum(1 << d for d in w) for (_, w) in pts if len(set(w)) == 2*s]
        inp = f'{b} {3*s} {len(masks)}\n' + '\n'.join(map(str, masks)) + '\n'
        out = subprocess.run(['./exhaust'], input=inp, capture_output=True, text=True, timeout=600).stdout.split()
        mn = int(out[1]); U = list(map(int, out[5:]))
        if len(pts) <= 5000: assert verify(b, p, xi, U) == mn
        res.append((str(xi), len(pts), len(masks), mn))
    print(f'b={b} p={p}: (xi, points, distinct-digit points, exact min #good over all Z with 7s digits):', res, flush=True)
