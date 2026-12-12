"""Lemma Q on chosen M = s^2 k (s prime 13..61): longest window of distinct cube digits D(k), k in [-2M, 2M], vs 4M/s,
every family digit with t = +-1. From the definitions (D(k) = floor(b {b^k x^3/m^3}))."""
import sys, os, math, time, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import family, max_distinct_window
t0 = time.time(); n = bad = 0; worst = 0
for s in (13, 17, 19, 23, 29, 31, 37, 43, 53, 61):
    for k in range(1, 400):
        M = s * s * k
        if M < 400 or M > 60000: continue
        if random.Random(M).random() > 0.25: continue
        b = 4 * M + 1; m = b - 1; m3 = m ** 3
        for (x, r, t, p) in family(b):
            if abs(t) != 1: continue
            X = x ** 3; cur = pow(b, -2 * M, m3) * X % m3; seq = []
            for _ in range(4 * M + 1):
                nb = cur * b; seq.append(nb // m3); cur = nb % m3
            w = max_distinct_window(seq); n += 1
            worst = max(worst, w / (4 * M / s))
            if not w < 4 * M / s: bad += 1; print("Q-FAIL", s, M, x, w)
print("Lemma Q targeted: %d digit tests, %d failures, max window/(4M/s) = %.3f, %.1fs" % (n, bad, worst, time.time() - t0))
