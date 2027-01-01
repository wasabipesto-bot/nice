"""Turn 1 test of the advisor's necessary digit statement (3): for odd c mod 2^h, s = h - 3,
cost(c) = sum_{i<s} min(1, C(b-1)||c b^i / 2^h||), C = 2*pi*e.  (CS) implies min_c cost(c) > floor(rho b) - 3 at h = G+1.
We compute min_c cost(c) exhaustively (exact rationals for ||.||) and also the count of 'free' positions
(C(b-1)||x_i|| < 1), to see whether the minimum grows linearly in h at small b.  Standard library, one thread."""
import math, sys
C = 2*math.pi*math.e
b = int(sys.argv[1]); hmax = int(sys.argv[2])
for h in range(6, hmax + 1):
    Q = 1 << h; s = h - 3
    best = None
    for c in range(1, Q, 2):
        cost = 0.0; free = 0
        for i in range(s):
            r = (c * pow(b, i, Q)) % Q
            d = min(r, Q - r) / Q
            t = C*(b-1)*d
            if t < 1: free += 1
            cost += min(1.0, t)
        if best is None or cost < best[0]:
            best = (cost, c, free)
    print("b %d h %2d s %2d min cost %.3f (c=%d, free=%d) cost/s %.3f" % (b, h, s, best[0], best[1], best[2], best[0]/s))
