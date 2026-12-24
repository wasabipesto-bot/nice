"""Mean |D(x)| over all live prefixes (D(x) without repeat), for comparison with the extremal rectangles."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, forced
for b in map(int, sys.argv[1:]):
    L = root_len(b); s = L // 2; e = L - 2 * s; U = b ** (s + e)
    tot = n = 0
    hist = {}
    for x in range(U // b, U):
        D = forced(b, x, 0)[2 * s:]
        if len(set(D)) == len(D):
            n += 1; tot += len(D); hist[len(D)] = hist.get(len(D), 0) + 1
    print(f"b={b} 2s={2 * s} live prefixes {n}, mean |D(x)| = {tot / n:.2f}, histogram {dict(sorted(hist.items()))}")
