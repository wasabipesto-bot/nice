"""R1 (independent re-check of the factorisation rule): every family digit x (xlib.family) in bases lo..hi with 4 | m,
b mod 5 != 1; true J(x) (low end) and K(x) (high end) from xlib (b-adic inverse / rational expansion).  For runs
>= 0.075 m: class of M = m/4 (prime, 2*prime, other), t, parity of p.  Also max run/m by class."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from xlib import J, K_fast, family, factor
from collections import Counter, defaultdict
lo, hi = int(sys.argv[1]), int(sys.argv[2])
long_ = Counter(); best = defaultdict(float); par = Counter(); nd = 0; bad = []
def cls(M):
    f = factor(M)
    if f == {M: 1}: return 'P'
    if M % 2 == 0 and factor(M // 2) == {M // 2: 1} and M // 2 > 2: return '2P'
    if M & (M - 1) == 0: return 'pow2'
    return 'other'
for b in range(lo, hi + 1):
    m = b - 1
    if m % 4 or b % 5 == 1: continue
    M = m // 4; L = -(-b // 5); cM = cls(M)
    for x, t, p in family(b):
        for end, val in (('low', J(b, x, L)), ('high', K_fast(b, x, L))):
            nd += 1; r = val / m
            best[(cM, abs(t))] = max(best[(cM, abs(t))], r)
            if r >= 0.075:
                long_[cM] += 1; par[(M % 4, p % 2)] += 1
                if cM not in ('P', '2P'): bad.append((b, x, end, t, cM, round(r, 4)))
print("range", lo, hi, "ends computed", nd)
print("runs >= 0.075 m by class of M:", dict(long_))
print("(M mod 4, p mod 2) of the long runs:", dict(par))
print("max run/m by (class, |t|):", {k: round(v, 4) for k, v in sorted(best.items())})
print("long runs with M not prime or 2*prime:", bad)
