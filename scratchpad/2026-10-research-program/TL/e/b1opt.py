# Numerical exploration of the explicit threshold (not part of the proof):
# eps_d = e^{2d} [ (1-th)^{-m} b^{-m/2} + sqrt(29) th^{-r} (1-th)^{-2m} b^{-s/2} ],  d = r + m,  r >= 4m + 12 s.
# Find the smallest ln b with sum_{d>=17} min_{m,s,th} eps_d <= 1/2.
import math, sys

def best_log_eps(d, Lb):
    best = 1e18
    for m in range(1, d // 5 + 1):
        s = (d - 5 * m) // 12
        if s < 1: break
        r = d - m
        # choose th minimizing; scan
        for th in [1 - 10 ** (-x / 20) for x in range(2, 80)]:
            t1 = 2 * d - m * math.log(1 - th) - m * Lb / 2
            t2 = 2 * d + 0.5 * math.log(29) - r * math.log(th) - 2 * m * math.log(1 - th) - s * Lb / 2
            v = max(t1, t2) + math.log(2)
            if v < best: best = v
    return best

def total(Lb, D):
    tot = 0.0; worst = None
    for d in range(17, D):
        le = best_log_eps(d, Lb)
        tot += math.exp(min(le, 50))
    return tot

for Lb in [float(x) for x in sys.argv[1:]]:
    print(Lb, total(Lb, 400), [round(best_log_eps(d, Lb), 2) for d in (17, 50, 100, 200, 399)])
