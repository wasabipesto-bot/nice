"""Referee A, PR 348: power_scale at its smallest admissible size, on a SAMPLE of parents (not a test of the sum).
D = 32, h = 1, b = B = 32^5, A = B/8, n = B - A. For a parent j the phase of digit r is
phi_j(r) = h m ((b(A+j)+r)/m)^q, m = bB; with x0 = (A+j)/B (a dyadic rational, exact in a double)
phi_j(r) = const + c1 r + c2 r^2 + c3 r^3 + R, c_k = h binom(q,k) x0^(q-k) m^(1-k), |R| < 3e-14 for r < b.
The constant does not change any |interval sum|. Terms by the recurrence z <- z u, u <- u v (v = e(2 c2)),
restarted from cos/sin of the exact cubic every 2^16 digits (drift inside a chunk below 1e-6 in phase).
M_j = max over prefixes |S_c|; then M_j <= P_j <= 2 M_j. Masks: full (w = 1) and adv0 (w_r = e(-phi_0(r)),
one fixed mask, the conjugate of parent 0: P_0 = b exactly)."""
import sys
from math import cos, sin, pi, floor

D = 32
b = B = D**5
A = B // 8
n = B - A
m = b * B
CH = 1 << 16


def coeffs(q, j, h=1.0):
    x0 = (A + j) / B
    c1 = h * q * x0 ** (q - 1)
    c2 = h * q * (q - 1) / 2 * x0 ** (q - 2) / m
    c3 = h * q * (q - 1) * (q - 2) / 6 * x0 ** (q - 3) / m**2
    return c1, c2, c3


def e(t):
    t -= floor(t)
    return complex(cos(2 * pi * t), sin(2 * pi * t))


def run(q, j, mask):
    c1, c2, c3 = coeffs(q, j)
    if mask == "adv0":
        d1, d2, d3 = coeffs(q, 0)
        c1, c2, c3 = c1 - d1, c2 - d2, c3 - d3

    def ph(r):
        return ((c3 * r + c2) * r + c1) * r
    S = 0j
    M2 = 0.0
    v = e(2 * c2)
    for r0 in range(0, b, CH):
        z = e(ph(r0))
        u = e(ph(r0 + 1) - ph(r0))
        for _ in range(min(CH, b - r0)):
            S += z
            a2 = S.real * S.real + S.imag * S.imag
            if a2 > M2:
                M2 = a2
            z *= u
            u *= v
    return M2 ** 0.5, abs(S)


if __name__ == "__main__":
    q = {"3/2": 1.5, "2/3": 2 / 3}[sys.argv[1]]
    for mask in ("adv0", "full"):
        for j in (0, 1, 3, 10, 1000, n - 1):
            M, tot = run(q, j, mask)
            print(f"q={sys.argv[1]} mask={mask} j={j}: M_j={M:.1f} (M/b={M/b:.3e}), |S_b|={tot:.1f}, "
                  f"so {M:.1f} <= P_j <= {2*M:.1f}", flush=True)
    print(f"bound: 64 B b^2 / D^2 = b^3/16 = {b**3/16:.3e}; the sum over all n = {n} parents would need an "
          f"average P_j^2 above {64*B*b*b/D**2/n:.3e} (P_j above {(64*B*b*b/D**2/n)**0.5:.3e}) to fail")
