"""Shared routines for XII-7 (standard library only; exact integers except the Fourier quantities).

Digit definitions are those of DAN12/C12 as implemented in PUSH24/XII5/lib5.py (imported, not copied).
New here: the constants of Theorem P, cube roots modulo a prime, and a fast version of lib5's probe
(same logic as lib5.sieve_low / sieve_high for gcd(x^2, m) = 1, with the cube phase updated incrementally).
"""
import os, sys
from math import sqrt, pi, sin, cos, gcd

sys.dont_write_bytecode = True      # importing lib5 must not write a __pycache__ into PUSH24/XII5
# appended, not inserted: PUSH24/XII5 contains a script named enum.py, which must never shadow the standard library's
sys.path.append(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'XII5'))
from lib5 import (J_exact, K_exact, sieve_low, sieve_high, cube_phase_num, low_square, high_square,
                  Fhat, f_minorant, high_digits)

SQ2 = sqrt(2.0)

# ---------------------------------------------------------------- constants of Theorem P (alpha = 1/10 by default)

def tlow(m, alpha=0.1):
    return (alpha * m - 6) / 2


def kappa(m, alpha=0.1, T=None):
    """Lower bound for |U_1||V_1| in (P1): [1 - (sqrt(m)/T)(4b/T - 1) - 3 pi^2/(2 b^3)] / (1 + 2/b), T = t(m) by default."""
    b = m + 1
    if T is None:
        T = tlow(m, alpha)
    return (1 - (sqrt(m) / T) * (4 * b / T - 1) - 3 * pi * pi / (2 * b ** 3)) / (1 + 2 / b)


def nu(Lam, b):
    """Upper bound for |V_1| when ||s/m|| and ||2s/m|| are both >= Lam/T (Lemma H with the bound on delta_h)."""
    return (SQ2 / 2 + (1 + SQ2 / 4) / (2 * Lam) + pi * (2 + SQ2) / b) ** 2


def DT(T, z):
    """Fejer kernel D_T(z) = (sin(pi T z) / (T sin(pi z)))^2 for real T > 0 (D_T(0) = 1)."""
    sz = sin(pi * z)
    if abs(sz) < 1e-300:
        return 1.0
    v = sin(pi * T * z) / (T * sz)
    return v * v


def Lam_max(m, alpha=0.1, taumax=7, hmax=2):
    """Largest Lambda with (Lambda m/t)^3 + hmax^3 taumax^2 < m (so that sigma^3 = h^3 tau^2 holds in Z)."""
    t = tlow(m, alpha)
    return ((m - hmax ** 3 * taumax ** 2) ** (1.0 / 3)) * t / m


def P_ok(m, alpha=0.1):
    """The three conditions of Theorem P at m (float arithmetic; a margin of 1e-9 is required)."""
    b = m + 1; t = tlow(m, alpha)
    if t <= 1:
        return False
    k = kappa(m, alpha)
    if k <= 0.25 + 1e-9:
        return False
    if DT(t, 8.0 / m) >= k - 1e-9:        # excludes |tau| >= 8
        return False
    Lam = Lam_max(m, alpha) * (1 - 1e-9)
    return nu(Lam, b) < k - 1e-9


def B_P(alpha=0.1):
    lo, hi = 10 ** 6, 10 ** 10
    assert not P_ok(lo, alpha) and P_ok(hi, alpha)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if P_ok(mid, alpha):
            hi = mid
        else:
            lo = mid
    return hi


def tau_max(m, alpha=0.1):
    """Largest |tau| compatible with D_T(tau/m) >= kappa(m) for some T >= t (needs kappa > 1/4): the classification
    that (P1) alone gives for prime m."""
    t = tlow(m, alpha); k = kappa(m, alpha)
    if k <= 0.25:
        return None
    tau = 0
    while (tau + 1) * t / m < 1 and DT(t, (tau + 1.0) / m) >= k:
        tau += 1
    return tau


# ---------------------------------------------------------------- primes, cube roots

def primes_in(lo, hi):
    """Primes p with lo <= p < hi (segmented sieve)."""
    from math import isqrt
    r = isqrt(hi) + 1
    small = bytearray([1]) * (r + 1); small[0:2] = b'\x00\x00'
    for i in range(2, isqrt(r) + 1):
        if small[i]:
            small[i * i::i] = bytearray(len(range(i * i, r + 1, i)))
    seg = bytearray([1]) * (hi - lo)
    for p in range(2, r + 1):
        if small[p]:
            start = max(p * p, ((lo + p - 1) // p) * p)
            if start < hi:
                seg[start - lo::p] = bytearray(len(range(start, hi, p)))
    return [lo + i for i in range(hi - lo) if seg[i] and lo + i >= 2]


def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    p = 3
    while p * p <= n:
        if n % p == 0:
            return False
        p += 2
    return True


class CubeRoots:
    """All cube roots modulo a prime p > 3."""
    def __init__(self, p):
        self.p = p
        if p % 3 == 2:
            self.kind = 2; self.exp = (2 * p - 1) // 3
            return
        self.kind = 1
        e = 0; t = p - 1
        while t % 3 == 0:
            t //= 3; e += 1
        self.e, self.t = e, t
        g = 2
        while pow(g, (p - 1) // 3, p) == 1:
            g += 1
        self.c = pow(g, t, p)                       # generator of the 3-Sylow subgroup (order 3^e)
        self.omega = pow(g, (p - 1) // 3, p)        # primitive cube root of unity
        self.u = pow(3, -1, t) if t > 1 else 0      # 3u = 1 (mod t)
        self.table = None

    def roots(self, a):
        p = self.p; a %= p
        if a == 0:
            return [0]
        if self.kind == 2:
            return [pow(a, self.exp, p)]
        if pow(a, (p - 1) // 3, p) != 1:
            return []
        t = self.t
        if t == 1:
            r = 1; A = a
        else:
            r = pow(a, self.u, p)
            A = pow(a, 3 * self.u - 1, p)           # = r^3 / a, lies in the 3-Sylow subgroup
        if self.table is None:
            tab = {}; v = 1
            for j in range(3 ** self.e):
                tab[v] = j; v = v * self.c % p
            self.table = tab
        j = self.table[A]
        assert j % 3 == 0
        z = pow(self.c, (-(j // 3)) % (3 ** self.e), p)   # z^3 = A^{-1}
        x = r * z % p
        out = sorted({x, x * self.omega % p, x * self.omega * self.omega % p})
        return out


# ---------------------------------------------------------------- fast probe (prime m, 1 <= x < m)

def probe_fast(b, x, E0):
    """(low_undecided, high_undecided, steps): each flag is False iff a square-cube collision inside the window of an end
    of length E0 is exhibited (then J(x) < E0, resp. K(x) < E0).  Same tests as lib5.sieve_low / sieve_high when
    gcd(x^2, m) = 1.  steps = number of cube digits examined (both ends)."""
    m = b - 1; m2 = m * m; m3 = m2 * m
    c2 = x * x; q2, s = divmod(c2, m)
    X = c2 * x
    inv = pow(s, -1, m)
    Xm2 = (X * m2) % m3; Xm = (X * m) % m3
    steps = 0
    # ---- low end: squares at positions 2..E0-1 are (A + l_k) mod b, l_k = (l1 + (k-1)s) mod m ; cube positions 0..E0-1
    A = (s + 1) % b; l1 = (s - q2 - 1) % m; y0 = c2 % b
    low = True
    k = -1
    R = (X * (m2 - m + 1)) % m3                      # cube_phase_num(m, X, -1)
    step = ((k - 1) * Xm2 + Xm) % m3                 # N(k-1) - N(k) = -X((k-1) m^2 + m)
    for j in range(E0):
        steps += 1
        c = (b * R) // m3
        if c == y0:
            low = False; break
        l = (c - A) % b
        if l != m:
            kk = 1 + ((l - l1) * inv) % m
            if 2 <= kk < E0:
                low = False; break
        R = (R - step) % m3
        step = (step - Xm2) % m3
    # ---- high end
    high = True
    if s == 0:
        high = False
    else:
        A = (-s) % b; l1 = (q2 + s) % m
        z2 = 0 if b * c2 >= m2 else 1
        z3 = 0 if b * X >= m3 else (1 if b * b * X >= m3 else 2)
        jlo2, jhi2 = z2 + 1, E0 - 3
        jlo3, jhi3 = z3 + 1, E0 - 4
        k = jlo3 - 1
        R = (X * ((k * (k - 1) // 2) * m2 + k * m + 1)) % m3
        step = (k * Xm2 + Xm) % m3                   # N(k+1) - N(k) = X(k m^2 + m)
        for j in range(jlo3, jhi3 + 1):
            steps += 1
            c = (b * R) // m3
            l = (c - A) % b
            if l != m:
                jj = 1 + ((l - l1) * inv) % m
                if jlo2 <= jj <= jhi2:
                    high = False; break
            R = (R + step) % m3
            step = (step + Xm2) % m3
    return low, high, steps
