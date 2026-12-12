#!/usr/bin/env python3
"""Kolmogorov distance of the (b, b) occupancy model to the normal law, b up to 10^4.
Exact law by the ball-by-ball recursion in double precision, truncated to a window of +-16 sd
(mass outside < 1e-40).  Compared with: (i) the model-only bound the text's method gives,
0.66/(pi sigma) + 2*3.048/sigma (Lemma 5 + Esseen at Omega = sigma/2); (ii) Corollary A's
180 (ln b)^(2/3) b^(-1/6) (which only claims b >= 2^100); (iii) Englund-type C/sigma: report dist*sigma."""
import math

def Phi(x):
    return 0.5 * math.erfc(-x / math.sqrt(2))

def law(b):
    # occupied count after t balls; window [lo, lo+len)
    lo = 1
    p = [1.0]  # after 1 ball: O = 1
    for t in range(1, b):
        mean = b * (1 - (1 - 1 / b) ** (t + 1))
        sd = math.sqrt(max(1e-9, b * (b - 1) * (1 - 2 / b) ** (t + 1) + b * (1 - 1 / b) ** (t + 1)
                           - b * b * (1 - 1 / b) ** (2 * (t + 1))))
        n = len(p)
        q = [0.0] * (n + 1)
        for i in range(n):
            m = lo + i
            v = p[i]
            q[i] += v * m / b
            q[i + 1] += v * (b - m) / b
        # trim
        newlo = lo
        a, z = 0, len(q)
        wlo = mean - 16 * sd - 2
        whi = mean + 16 * sd + 2
        while a < z - 1 and newlo + a < wlo:
            a += 1
        while z - 1 > a and newlo + z - 1 > whi:
            z -= 1
        p = q[a:z]
        lo = newlo + a
    return lo, p

for b in [60, 120, 200, 500, 1000, 2000, 5000, 10000]:
    lo, p = law(b)
    tot = sum(p)
    x = (1 - 1 / b) ** b
    y = (1 - 2 / b) ** b
    mu = b * (1 - x)
    s2 = b * (b - 1) * y + b * x - b * b * x * x
    s = math.sqrt(s2)
    F = 0.0
    dist = 0.0
    for i, v in enumerate(p):
        m = lo + i
        z = (m - mu) / s
        dist = max(dist, abs(F - Phi(z)))
        F += v
        dist = max(dist, abs(F - Phi(z)))
    # D = O in the model; statement in terms of N is the mirror image, same distance
    textbound = 0.66 / (math.pi * s) + 2 * 3.048 / s
    cor = 180 * math.log(b) ** (2 / 3) * b ** (-1 / 6)
    print(f"b={b:6d} mass={tot:.12f} sigma={s:.4f} Kolmogorov={dist:.5f} dist*sigma={dist*s:.4f} "
          f"half-max-atom*sigma={max(p)/2*s:.4f} method-bound(6.3/sigma)={textbound:.4f} CorA-expr={cor:.3f}",
          flush=True)
