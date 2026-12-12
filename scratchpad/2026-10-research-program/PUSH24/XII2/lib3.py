"""XII-2 round 3 library: general-tau walls, G3 family, G3 wall table.  Std lib only."""
import math
from fractions import Fraction as Fr
from xlib import factor

def g3fam(b):
    """[(x, t, Pp)] : 3 || m, M = m/3, x = 3r, 0 < r < M, 3r^3 = t (mod M); x^3 = P m + 9t, P = 3 Pp."""
    m = b - 1
    if m % 3 or m % 9 == 0: return []
    M = m // 3; out = []
    for r in range(1, M):
        y = 3 * pow(r, 3, M) % M
        for t in (1, -1):
            if y == t % M:
                x = 3 * r; P = (x ** 3 - 9 * t) // m; assert P % 3 == 0
                out.append((x, t, P // 3))
    return out

def tau_P(b, x):
    m = b - 1; y = pow(x, 3, m); tau = y if y <= m // 2 else y - m
    return tau, (x ** 3 - tau) // m

def cube_digit(b, x, k):
    m = b - 1; X = x ** 3; m3 = m ** 3
    num = X * (k * (k - 1) // 2) * m * m + X * k * m + X
    return b * (num % m3) // m3

def psi(b, x, k):
    """{b F(k)/m} exactly."""
    m = b - 1; X = x ** 3; m3 = m ** 3
    num = X * (k * (k - 1) // 2) * m * m + X * k * m + X
    return Fr(b * num % m3, m3)

def psi_formula(m, tau, P, k):
    v = Fr(tau * (k + 1) * k // 2 + P * (k + 1), m) + Fr(P + tau * (k + 1), m * m) + Fr(tau, m ** 3)
    return v - math.floor(v)

def lam(tau, e, m): return Fr(abs(tau) * e * (m + 1), m * m)

def g3_walls(M, t, Pp, d):
    """G3 wall class for odd d | M' (d = 1 allowed): returns (S0, sigma, s, e0 function of S) or None."""
    f = 0; Mp = M
    while Mp % 2 == 0: Mp //= 2; f += 1
    if Mp % d: return None
    if f == 0:
        H = M // d
        S0 = (1 - 2 * Pp * pow(3 * t, -1, H)) % H if H > 1 else 0
        return (S0, H, 4 * d, lambda S: d if S % 2 else 2 * d)
    Hq = Mp // d
    S0 = (1 - 2 * Pp * pow(3 * t, -1, Hq)) % Hq if Hq > 1 else 0
    if S0 % 2: S0 += Hq          # even member mod 2 Hq
    return (S0, 2 * Hq, 2 ** (f + 2) * d, lambda S: 2 ** (f + 1) * d)

def run_bound_wall(M, t, Pp, d):
    """Lemma W3 bound on a cube-distinct run from the d-walls (None if the step condition fails):
    sigma/2 + e0max + s', s' = s*ceil(16/s), valid iff 3 s'^2 <= 4M/3 (i.e. 3 s'^2 <= 4m/|tau|)."""
    w = g3_walls(M, t, Pp, d)
    if w is None: return None
    S0, sig, s, e0f = w
    sp = s * (-(-16 // s))
    if 9 * sp * sp > 4 * M: return None
    e0max = max(e0f(0), e0f(1))
    return Fr(sig, 2) + e0max + sp

def t3_ok(D, M):
    """Lemma T3's sufficient condition for D || M (D odd prime, 3 not | M): runs < 0.29 M."""
    if M % D or (M // D) % D == 0: return False
    H = M // D; m = 3 * M
    w = Fr(9 * 2 * D * (m + 1), m * m)
    if 4 * w >= 1: return False
    Il = -(-29 * M // 100)
    N = (Il - 1 - 2 * D) // H
    n = (N - 1) // 2
    return n >= 1 and Fr(n * n, D) >= 2 * w

def e3_closed(M):
    """True iff M (3 not | M) is outside script-E3 (Theorem M3 closes it); returns the reason."""
    L = Fr(3 * M + 1, 5)
    f = 0; Mp = M
    while Mp % 2 == 0: Mp //= 2; f += 1
    fac = factor(Mp)
    # (a)/(b) walls: the bound depends only on sigma, s, e0 (not on t, Pp)
    for d in [1] + sorted(fac):
        if d == 1 and f < 2: continue
        s = 2 ** (f + 2) * d; sp = s * (-(-16 // s))
        if 9 * sp * sp > 4 * M: continue
        sig = M // d if f == 0 else 2 * (Mp // d)
        e0max = 2 * d if f == 0 else 2 ** (f + 1) * d
        R = Fr(sig, 2) + e0max + sp
        if 2 * R + 6 < L: return 'walls d=%d' % d
    for D in sorted(fac):
        if t3_ok(D, M) and Fr(2 * 29 * M, 100) + 6 < L: return 'T3 D=%d' % D
    for D, k in fac.items():
        if k >= 2 and D >= 37 and 2 * (Fr(8 * M, D) + 1) + 6 < L: return 'Q3 D=%d' % D
    return None
