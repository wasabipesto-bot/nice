# Corollary P' thresholds: least m with LB(m) > 1/(t^2 sin^2(pi/(2t))), t = (alpha m - 6)/2.
import math
from fractions import Fraction as Fr

def ok(alpha, m):
    b = m + 1
    t = (alpha * m - 6) / 2
    rho = math.sqrt(m) / t
    M = 2 * b / t - 0.5
    eps = 8 / b ** 3
    num = 0.5 - eps - rho * M
    if num <= 0:
        return False, None, None
    lb = 2 * num / (1 + 2 / b) + rho
    rhs = 1 / (t * t * math.sin(math.pi / (2 * t)) ** 2)
    return lb > rhs, lb, rhs

for alpha in (3 / 40, 1 / 10, 1 / 8):
    lo, hi = 10 ** 5, 10 ** 10
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if ok(alpha, mid)[0]:
            hi = mid
        else:
            lo = mid
    # monotonic check on a grid
    bad = [k for k in range(hi, 50 * hi, max(1, hi // 997)) if not ok(alpha, k)[0]]
    t = (alpha * hi - 6) / 2
    print(f"alpha={alpha:.4f} threshold m={hi} (prev ok={ok(alpha,hi-1)[0]}) lb,rhs={ok(alpha,hi)[1:]} "
          f"bad_grid={bad[:3]} m/(alpha m - 6)={hi/(alpha*hi-6):.4f}")
