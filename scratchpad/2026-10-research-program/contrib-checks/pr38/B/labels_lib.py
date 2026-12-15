# Referee B, PR 38: test the square-digit labels of PROOF.md section 2 against exact digits.
# low end: 4c+rho = s - B2 - 1, sigma = s/4; high end: 4c+rho = B2 - s, sigma = N - s/4;
# label y_p = 4 u_p + rho + [u_p >= sigma], u_p = [c + p s']_N, s' = y^2, x = 2y.
import sys
sys.path.insert(0, sys.argv[1]) if len(sys.argv) > 1 else None
from ends24 import low_digits, high_digits, class24_digits, next_primes


def labels(x, P, end, pmax):
    m = 8 * P; N = 2 * P
    y = x // 2
    s = (x * x) % m; B2 = (x * x) // m; sp = y * y
    if end == "low":
        v = s - B2 - 1; sigma = s // 4
    else:
        v = B2 - s; sigma = N - s // 4
    c, rho = divmod(v, 4)
    out = {}
    for p in range(0, pmax):
        u = (c + p * sp) % N
        out[p] = 4 * u + rho + (1 if u >= sigma else 0)
    return out


