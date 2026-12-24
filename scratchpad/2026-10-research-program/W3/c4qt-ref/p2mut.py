# Corollary P'' with a working mutation test (my own program).  The membership n in A_b is the same on both
# sides and almost always false, so compare only the digit part of JoinPasses:
#   F(x, y)  = forced list without repeat and no forced digit in the TRUE window of (x, y);
#   F'(x, y) = the same with the window replaced by win(y) = window(0, y)  (Theorem P's right-hand side).
# Claim (P'', and its stronger form): F = F' on every pair with (C), and on every pair with (W).
# Mutation: on pairs without (W) the two must differ somewhere.  Exhaustive at every b in [7, Bmax].
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from part2 import forced, window, params   # noqa: E402  (part2.main runs only when executed as a script)

def F(b, x, y, w):
    f = forced(b, x, y)
    return len(f) == len(set(f)) and not (set(f) & set(w))

Bmax = int(sys.argv[1])
cnt = {'C': [0, 0], 'W': [0, 0], 'notW': [0, 0]}
first = None
for b in range(7, Bmax + 1):
    L, s, e = params(b); U, B = b ** (s + e), b ** s
    for x in range(U // b, U):
        for y in range(B):
            w = window(b, x, y); w0 = window(b, 0, y)
            C = ((x * B + y) ** 3 - y ** 3) % b ** (L + s) == 0
            k = 'C' if C else ('W' if w == w0 else 'notW')
            cnt[k][0] += 1
            if F(b, x, y, w) != F(b, x, y, w0):
                cnt[k][1] += 1
                if k == 'notW' and first is None:
                    first = (b, x, y)
print("P'' digit part, every pair at b in [7,%d]: (C) pairs %d mismatches %d; (W) not (C) %d mismatches %d; without (W) %d mismatches %d (mutation, must be > 0), first %s"
      % (Bmax, cnt['C'][0], cnt['C'][1], cnt['W'][0], cnt['W'][1], cnt['notW'][0], cnt['notW'][1], first))
