# Referee B, PR 38: test the square-digit labels of PROOF.md section 2 against exact digits.
# low end: 4c+rho = s - B2 - 1, sigma = s/4; high end: 4c+rho = B2 - s, sigma = N - s/4;
# label y_p = 4 u_p + rho + [u_p >= sigma], u_p = [c + p s']_N, s' = y^2, x = 2y.
import sys
sys.path.insert(0, sys.argv[1])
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


def main():
    Ps = [int(a) for a in sys.argv[2:]]
    for P in Ps:
        m = 8 * P; b = m + 1
        for x, tau in class24_digits(P):
            for xx in (x,):
                lo = low_digits(xx * xx, m * m, b)
                lod = [next(lo) for _ in range(3000)]
                hi = high_digits(xx * xx, m * m, b)
                hid = [next(hi) for _ in range(3000)]  # index i -> digit i+1 after point
                labL = labels(xx, P, "low", 3000)
                labH = labels(xx, P, "high", 3000)
                # find shift: label p vs digit index
                for nm, dig, lab in (("low(j=0-based)", lod, labL), ("high(i=1-based)", [None] + hid, labH)):
                    res = []
                    for sh in range(-3, 4):
                        bad = [p for p in range(2, 2900) if 0 <= p + sh < len(dig) and dig[p + sh] != lab[p]]
                        res.append((sh, len(bad), bad[:3]))
                    print(P, xx, tau, nm, [(sh, nb) for sh, nb, _ in res],
                          [(sh, bd) for sh, nb, bd in res if 0 < nb < 50], flush=True)


main()
