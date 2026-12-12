"""Count M in script-E (PROOF.md section 5) in [25000, X]: how thin is the exceptional set."""
import sys, math, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from xlib import factor
X = int(sys.argv[1]); n = n2p = 0
for M in range(25000, X + 1):
    e = 0; Q = M
    while Q % 2 == 0: Q //= 2; e += 1
    if e % 2 == 0: continue
    f = factor(Q); rt = math.sqrt(M) / 8
    if all(s > rt and k == 1 for s, k in f.items()) and any(s % 3 == 1 for s in f) and (e == 1 or 2 ** e > rt):
        n += 1; n2p += (e == 1 and len(f) == 1)
print("M in [25000, %d]: %d in script-E (fraction %.4f of all M), of which M = 2P: %d" % (X, n, n / (X - 24999), n2p))
