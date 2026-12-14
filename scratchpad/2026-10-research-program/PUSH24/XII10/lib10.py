#!/usr/bin/env python3
"""XII-10 library.  Standard library only.  Uses lib9.py (an unchanged copy of PUSH24/XII9/lib9.py).

Part A (3 | x): the cube and square digits of an end modulo 9 and modulo M (PROOF section 2), matched
rectangles (section 3), the weighted count of Lemma R and its main term (section 4).
Part B (3 !| x): Hann weights, the bounds of Lemma V (section 6), the weighted certificate (section 7).
Part C: exact probes with big integers (collision exhibited inside the window of an end)."""
import sys, os, math
from math import gcd, pi, sin, cos, sqrt, floor, ceil
from fractions import Fraction
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib9 as L9

ALPHA_NUM, ALPHA_DEN = 177, 2000

def Eend(m):
    return -((-ALPHA_NUM * m) // ALPHA_DEN)

def cres(a, n):
    a %= n
    return a - n if 2 * a > n else a

# ------------------------------------------------------------------------------------------------ exact digits
def cube_digit(b, x, k):
    """D(k) = floor(b {F(k)/m}), any integer k ([N])."""
    m = b - 1; X = x ** 3
    num = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % (m ** 3)
    return b * num // m ** 3

def sq_low(b, x, p):
    """digit p >= 2 of the b-adic x^2/m^2 ([X5.1](a))."""
    m = b - 1; q2, s = divmod(x * x, m)
    N = ((p + 1) * s - q2 - 1) % m
    return N + (1 if N >= s else 0)

def sq_high(b, x, j):
    """digit j >= 1 after the point of (x/m)^2 ([X5.1](b))."""
    m = b - 1; q2, s = divmod(x * x, m)
    N = (q2 + (j - 1) * s) % m
    return N + (1 if N + s >= m else 0)

# ------------------------------------------------------------------------------------------------ part A
class Dig9:
    """A digit x = 3x' of the base b = 9M + 1, with the quantities of PROOF section 2."""
    def __init__(self, M, x):
        assert x % 3 == 0 and 0 < x < 9 * M and x % M
        self.M = M; self.m = 9 * M; self.b = 9 * M + 1; self.x = x
        self.xp = xp = x // 3
        self.c, self.y = divmod(xp ** 3, 3 * M)
        self.q2, self.sp = divmod(xp * xp, M)
        self.E = Eend(self.m)
        self.inv_sp = pow(self.sp, -1, M)

    def cls(self, q0):
        """(a, t) with q0 y = 3M a + t, t the centred residue; None if gcd(a, q0) != 1."""
        t = cres(q0 * self.y, 3 * self.M)
        a = (q0 * self.y - t) // (3 * self.M)
        return (a, t) if gcd(a, q0) == 1 else None

    # ---- cube digit by the form of Lemma 1
    def eta_rho(self, k):
        return divmod(3 * self.y * k + self.c, self.M)

    def cube_form(self, k):
        """(z_k, cbar_k, Lambda_k, D) with D = 9 z + cbar + gamma, gamma decided by Lemma 1 (exact rule)."""
        M = self.M; y = self.y; c = self.c
        eta, rho = divmod(3 * y * k + c, M)
        z = (3 * y * (k * (k - 1) // 2) + c * k + eta // 9) % M
        cb = eta % 9
        lam = M - rho
        if z >= lam: gam = 1
        elif z <= lam - 2: gam = 0
        else:
            # z = lam - 1: gamma = 1 iff (cbar + 3y/M + omega)/9 >= 1, omega = rho/M + y/(3M^2)
            gam = 1 if Fraction(cb) + Fraction(3 * y, M) + Fraction(rho, M) + Fraction(y, 3 * M * M) >= 9 else 0
        return z, cb, lam, 9 * z + cb + gam

    # ---- square digits
    def sq_params(self, end):
        """(rho_S, sigma*, u0, first, last): u at position p is (u0 + p*s') mod M, y_p = 9u + rho_S + [u >= sigma*],
        positions first..last are in the window of the end of length E."""
        M = self.M
        if end == 'low':
            rhoS = (-self.q2 - 1) % 9; kap = (-self.q2 - 1) // 9
            return rhoS, self.sp, (kap + self.sp) % M, 2, self.E - 1
        rhoS = self.q2 % 9
        return rhoS, M - self.sp, (self.q2 // 9 - self.sp) % M, 2, self.E - 3

    def sq_form(self, end, p):
        rhoS, sig, u0, _, _ = self.sq_params(end)
        u = (u0 + p * self.sp) % self.M
        return u, 9 * u + rhoS + (1 if u >= sig else 0)

    def cube_range(self, end):
        return (-self.E, -1) if end == 'low' else (2, self.E - 5)

    # ---- phases
    def dnum(self, end, k):
        """M * Delta(k) reduced modulo 9M to (-4.5M, 4.5M]:  Delta(k) = (3yk + c)/M - (rho_S + 1 - sigma*/M) mod 9."""
        rhoS, sig, _, _, _ = self.sq_params(end)
        return cres(3 * self.y * k + self.c - (rhoS + 1) * self.M + sig, 9 * self.M)


def best_window(A, B):
    """sup of (beta - alpha)(1 - W), W = max(beta,0) - min(alpha,0), over A <= alpha <= beta <= B inside (-1,1).
    Returns (value, alpha, beta)."""
    lo = max(A, -1.0); hi = min(B, 1.0)
    if hi <= lo: return 0.0, 0.0, 0.0
    if lo <= 0 <= hi:
        if hi - lo >= 0.5:
            al = min(max(-0.25, lo), hi - 0.5)
            if al > 0: al = 0.0
            if al + 0.5 < 0: al = -0.5
            return 0.25, al, al + 0.5
        return (hi - lo) * (1 - (hi - lo)), lo, hi
    if lo > 0:
        be = min(hi, (1 + lo) / 2)
        return (be - lo) * (1 - be), lo, be
    al = max(lo, (hi - 1) / 2)
    return (hi - al) * (1 + al), al, hi


class Rect:
    """A matched rectangle (PROOF section 3): positions k = kb + q0*n (|n - n0| < T1), arc of z of half-width T3
    around z0 (mod M), shift delta (u = z - delta), square window (p0, T2), polynomial Q with constant fl."""
    pass


def rectangle(dg, q0, end, rule='max', ell=None, T1cap=None, T3cap=None):
    """Choose a matched rectangle for the digit dg (class q0), end 'low'/'high'.
    rule 'max': the residue class and window maximising (Delta_b - Delta_a)(1 - W) (SKETCH, KT-A);
    rule 'unif': a window of Delta-length ell placed as in the proof of Lemma 4 (PROOF section 3).
    Returns a Rect or None."""
    M = dg.M
    cl = dg.cls(q0)
    if cl is None: return None
    a, t = cl
    klo, khi = dg.cube_range(end)
    rhoS, sig, u0, pfirst, plast = dg.sq_params(end)
    best = None
    for r0 in range(q0):
        kf = klo + ((r0 - klo) % q0)
        N = (khi - kf) // q0 + 1
        if N < 2: continue
        d0 = dg.dnum(end, kf)                       # M*Delta at n = 0, in (-4.5M, 4.5M]
        for jj in (-1, 0, 1):                       # lifts: d(n) = d0 - 9M jj + 3 t n
            dA = d0 - 9 * M * jj; dB = dA + 3 * t * (N - 1)
            lo, hi = min(dA, dB), max(dA, dB)
            if hi <= -M or lo >= M: continue
            lo1 = max(lo / M, -1.0); hi1 = min(hi / M, 1.0)
            if rule == 'max':
                val, al, be = best_window(lo1, hi1)
            else:
                if hi1 - lo1 < ell: continue
                if lo1 <= 0 <= hi1:
                    al = min(max(-ell / 2, lo1), hi1 - ell); be = al + ell
                elif lo1 > 0: al = lo1; be = lo1 + ell
                else: be = hi1; al = hi1 - ell
                W = max(be, 0) - min(al, 0)
                val = (be - al) * (1 - W)
            if val <= 0: continue
            if best is None or val > best[0]:
                best = (val, al, be, r0, kf, N, dA)
    if best is None: return None
    val, al, be, r0, kf, N, dA = best
    return _build_rect(dg, q0, end, a, t, kf, N, dA, al, be, val, T1cap, T3cap)


def _build_rect(dg, q0, end, a, t, kf, N, dA, al, be, val, T1cap=None, T3cap=None):
    """The rectangle of the residue class kf + q0 n (0 <= n < N), lift dA (M*Delta at n = 0), Delta-window [al, be]:
    the n with al M <= dA + 3 t n <= be M (the middle 2 T1 - 1 of them), the arc of Lemma 3, the square window."""
    M = dg.M
    rhoS, sig, u0, pfirst, plast = dg.sq_params(end)
    lo_i = math.ceil(al * M); hi_i = math.floor(be * M)
    # n with lo_i <= dA + 3 t n <= hi_i, 0 <= n < N  (ceil/floor by integer division)
    if t > 0:
        n1 = -((dA - lo_i) // (3 * t)); n2 = (hi_i - dA) // (3 * t)
    else:
        tt = -t                                      # d decreases with n
        n1 = -((hi_i - dA) // (3 * tt)); n2 = (dA - lo_i) // (3 * tt)
    n1 = max(n1, 0); n2 = min(n2, N - 1)
    while n1 <= n2 and not (lo_i <= dA + 3 * t * n1 <= hi_i): n1 += 1
    while n2 >= n1 and not (lo_i <= dA + 3 * t * n2 <= hi_i): n2 -= 1
    cnt = n2 - n1 + 1
    if cnt < 1: return None
    T1 = (cnt + 1) // 2
    R = Rect(); R.q0 = q0; R.end = end; R.t = t; R.a = a; R.val = val; R.al = al; R.be = be; R.cnt = cnt
    if T1cap is not None:
        if T1 < T1cap: return None
        n1 += T1 - T1cap; T1 = T1cap                 # the middle of the window
    R.T1 = T1; R.n0 = n1 + T1 - 1; R.kb = kf; R.N = N
    nA, nB = R.n0 - T1 + 1, R.n0 + T1 - 1
    dmin = min(dA + 3 * t * nA, dA + 3 * t * nB); dmax = max(dA + 3 * t * nA, dA + 3 * t * nB)
    R.dmin, R.dmax = dmin, dmax
    dm = min(dmin, 0); dp = max(dmax, 0)
    length = M - (dp - dm) - 7
    if length < 1: return None
    T3 = (length + 1) // 2
    R.arclen = length
    if T3cap is not None:
        if T3 < T3cap: return None
        T3 = T3cap
    R.T3 = T3
    R.z0 = (sig - dm + 4 + T3 - 1) % M
    # base point and delta
    k0 = kf + q0 * R.n0
    eta0, rho0 = divmod(3 * dg.y * k0 + dg.c, M)
    R.c0 = eta0 % 9; R.rho0 = rho0; R.fl = eta0 // 9 - a * R.n0
    dcen = dA + 3 * t * R.n0
    num = dcen - (M * (R.c0 - rhoS - 1) + rho0 + sig)
    assert num % (9 * M) == 0
    R.delta = num // (9 * M)
    assert R.delta in (-1, 0, 1)
    R.pfirst, R.plast = pfirst, plast
    R.T2 = (plast - pfirst + 2) // 2
    R.p0 = pfirst + R.T2 - 1
    return R


def proof_sizes(q0, t, M, ell):
    """(T1, T3, ell1) of Lemma 4 for the Delta-length ell."""
    at = abs(t)
    ell1 = ell - 1.5 * at / M
    T1 = (int(math.floor(ell1 * M / (3 * at))) + 1) // 2
    T3 = int(math.floor((ell * M - 6) / 2))
    return T1, T3, ell1


def proof_rectangle(dg, q0, end, ell):
    """The rectangle constructed in the proof of Lemma 4 (same cases, same placement), with exactly the sizes
    T1, T3 of the lemma and T2 = floor((E - 3)/2).  Returns (Rect, case) or (None, reason)."""
    M = dg.M
    cl = dg.cls(q0)
    if cl is None: return None, 'no class'
    a, t = cl; at = abs(t)
    klo, khi = dg.cube_range(end)
    N0 = (khi - klo + 1) // q0
    T1, T3, ell1 = proof_sizes(q0, t, M, ell)
    D0 = 3.0 * at * (N0 - 1) / M
    trav = []
    for i in range(q0):
        kf = klo + i
        d0 = dg.dnum(end, kf)
        for Lf in (-1, 0, 1):
            dA = d0 - 9 * M * Lf
            dB = dA + 3 * t * (N0 - 1)
            trav.append((min(dA, dB) / M, max(dA, dB) / M, kf, dA))
    case = None; pick = None
    for lo, hi, kf, dA in trav:
        if lo <= 0 <= hi:
            al = max(lo, -ell); be = al + ell
            case = 1; pick = (kf, dA, al, be); break
    if pick is None:
        pos = [(lo, kf, dA) for lo, hi, kf, dA in trav if lo > 0]
        neg = [(-hi, kf, dA) for lo, hi, kf, dA in trav if hi < 0]
        a1 = min(pos) if pos else None; a2 = min(neg) if neg else None
        if a1 is not None and (a2 is None or a1[0] <= a2[0]):
            case = 2; pick = (a1[1], a1[2], a1[0], a1[0] + ell1)
        else:
            case = 3; pick = (a2[1], a2[2], -a2[0] - ell1, -a2[0])
    kf, dA, al, be = pick
    W = max(be, 0) - min(al, 0)
    R = _build_rect(dg, q0, end, a, t, kf, N0, dA, al, be, (be - al) * (1 - W), T1cap=T1, T3cap=T3)
    if R is None: return None, 'sizes not reached (case %d, W = %.6f)' % (case, W)
    R.T2 = (dg.E - 3) // 2
    R.p0 = R.pfirst + R.T2 - 1
    R.W = W
    return R, case


def Qpoly(dg, R, n):
    """Q(n) mod M: the polynomial of Lemma 2 for the rectangle R (constant fl fixed at the centre)."""
    k = R.kb + R.q0 * n
    return (3 * dg.y * (k * (k - 1) // 2) + dg.c * k + R.a * n + R.fl) % dg.M


def predicted_digit(dg, R, n, z):
    """The digit that Lemma 2/3 assign to the cube position k = kb + q0 n when Q(n) = z, for (n, z) in the
    rectangle and z not in {0, M-1}:  9 (z - delta) + rho_S + [z - delta >= sigma*]."""
    rhoS, sig, _, _, _ = dg.sq_params(R.end)
    u = z - R.delta
    return 9 * u + rhoS + (1 if u >= sig else 0)


def lemmaR_count(dg, R, verify=True):
    """The weighted count C of Lemma R on the rectangle and the solutions.  With verify: for every solution
    (n, p) with z not in {0, M-1} the real digits (big integers, definitions) are compared.
    Returns (C, nsol, bad, nfalse, first) : bad = solutions that are not real collisions, nfalse = solutions with
    z in {0, M-1}, first = (k, p) of one real collision or None."""
    M = dg.M; inv = dg.inv_sp; b = dg.b; x = dg.x
    rhoS, sig, u0, pfirst, plast = dg.sq_params(R.end)
    total = 0; nsol = 0; bad = 0; nfalse = 0; first = None
    lo = R.p0 - R.T2 + 1; hi = R.p0 + R.T2 - 1
    for n in range(R.n0 - R.T1 + 1, R.n0 + R.T1):
        z = Qpoly(dg, R, n)
        dz = (z - R.z0) % M
        if dz > M // 2: dz -= M
        if abs(dz) >= R.T3: continue
        p = (z - R.delta - u0) * inv % M
        if p < lo: p += M * ((lo - p + M - 1) // M)
        if p > hi: continue
        total += (R.T1 - abs(n - R.n0)) * (R.T3 - abs(dz)) * (R.T2 - abs(p - R.p0)); nsol += 1
        if z in (0, M - 1):
            nfalse += 1; continue
        if verify:
            k = R.kb + R.q0 * n
            dcube = cube_digit(b, x, k)
            dsq = sq_low(b, x, p) if R.end == 'low' else sq_high(b, x, p)
            if dcube != dsq or dcube != predicted_digit(dg, R, n, z): bad += 1
            elif first is None: first = (k, p)
    return total, nsol, bad, nfalse, first


def S2_exact(dg, R):
    """sum_p w2(p) w3(u_p + delta), by running over the arc."""
    M = dg.M; inv = dg.inv_sp
    rhoS, sig, u0, pfirst, plast = dg.sq_params(R.end)
    tot = 0
    lo = R.p0 - R.T2 + 1; hi = R.p0 + R.T2 - 1
    p = (R.z0 - (R.T3 - 1) - R.delta - u0) * inv % M
    for i in range(-(R.T3 - 1), R.T3):
        q = p
        if q < lo: q += M * ((lo - q + M - 1) // M)
        if q <= hi:
            tot += (R.T3 - abs(i)) * (R.T2 - abs(q - R.p0))
        p += inv
        if p >= M: p -= M
    return tot


def matched_ok(dg, R, samples=0, rng=None):
    """The matched condition of Lemma 3 at the corners, the centre and `samples` random points of the rectangle
    (z = Q(n) is not required here: for every z of the arc, z not in {0, M-1}, the digit that position k would
    have if Q(n) = z is  9 z + c0 + e_n + gamma  and must equal predicted_digit)."""
    M = dg.M
    pts = []
    for n in (R.n0 - R.T1 + 1, R.n0 + R.T1 - 1, R.n0):
        for i in (-(R.T3 - 1), R.T3 - 1, 0):
            pts.append((n, (R.z0 + i) % M))
    for _ in range(samples):
        pts.append((rng.randrange(R.n0 - R.T1 + 1, R.n0 + R.T1), (R.z0 + rng.randrange(-(R.T3 - 1), R.T3)) % M))
    y = dg.y
    for n, z in pts:
        if z in (0, M - 1): continue
        e, rho = divmod(R.rho0 + 3 * R.t * (n - R.n0), M)
        iota = 9 * z + R.c0 + e
        if not (0 <= iota < 9 * M): return False
        # exact carry: omega + (iota + omega)/m >= 1, omega = rho/M + y/(3M^2)
        om = Fraction(rho, M) + Fraction(y, 3 * M * M)
        gam = 1 if om + (iota + om) / (9 * M) >= 1 else 0
        if iota + gam != predicted_digit(dg, R, n, z): return False
    return True


def nu_profile(M, sp, R):
    """|nu_M(r)| = |centred residue of r s' mod M| for r = 1..R."""
    return [abs(cres(r * sp, M)) for r in range(1, R + 1)]


def fejer_c(T, r, M):
    """|w^(r)|/T^2 for a triangle of half-width T on Z/M: (sin(pi r T/M)/(T sin(pi r/M)))^2."""
    x = r % M
    if x == 0: return 1.0
    return (sin(pi * r * T / M) / (T * sin(pi * r / M))) ** 2


def epsS_bound(M, T2, T3, prof, Rcut):
    """Upper bound of 1 - S2/(T2^2 T3^2/M) (Lemma 6):  prof[r-1] <= |nu_M(r)| for 1 <= r <= Rcut < M/2.
       sum_{1<=|r|<=Rcut} Fej(T3, r) min(1, 1/(T2 sin(pi nu_r/M))^2)  +  (M - T2)/(T2 T3^2 sin^2(pi (Rcut+1)/M))."""
    tot = 0.0
    for r in range(1, Rcut + 1):
        nu = prof[r - 1]
        f = min(1.0, (1.0 / (T2 * sin(pi * nu / M))) ** 2) if nu > 0 else 1.0
        tot += 2 * fejer_c(T3, r, M) * f
    tail = (M - T2) / (T2 * T3 * T3 * sin(pi * (Rcut + 1) / M) ** 2)
    return tot + tail


def geomA(q0, t, M0):
    """Uniform constants of Lemma 4 for the class (q0; t) and every prime M >= M0:
    ell (Delta-length of the window), and lower bounds T1 >= c1 M - 1, T3 = floor((ell M - 6)/2), T2 >= c2 M - 2."""
    at = abs(t)
    ALPHA9 = 9 * ALPHA_NUM / ALPHA_DEN                 # 0.7965
    ginf = (9 - 3 * at * ALPHA9) / q0
    epsg = 3 * at * (6 + 2 * q0) / (q0 * M0)
    ell = (1 - (ginf + epsg) / 2) / 2
    Dlow = 3 * at * ALPHA9 / q0 - epsg
    ok = (0 < ell <= 0.5) and (ell <= Dlow) and (ginf + epsg > 0)
    return ell, ok


def thrA_holds(q0, t, M0, Rcut, N, prof_exc=None, verbose=False):
    """Does the inequality of Theorem A hold for every prime M >= M0, for digits of (q0; t) whose profile is
    |nu_M(r)| >= N (1 <= r <= Rcut)  (prof_exc: a function r -> lower bound replacing N, for exceptional digits)?
    Returns (holds, margin, epsS, ell)."""
    at = abs(t)
    ell, ok = geomA(q0, t, M0)
    if not ok: return False, 0.0, 9.9, ell
    c2 = 9 * ALPHA_NUM / ALPHA_DEN / 2                  # 0.39825
    # uniform bound of eps_S for M >= M0
    tau3 = ell / 2
    tot = 0.0
    kap = 1.0 / (1 - (pi * (Rcut + 1) / M0) ** 2 / 6) ** 2
    for r in range(1, Rcut + 1):
        u = r * tau3
        s2 = (sin(pi * u) / (pi * u)) ** 2 + pi * r * 4.0 / M0
        fej = min(1.0, s2 * kap)
        nu = N if prof_exc is None else prof_exc(r, M0)
        f = min(1.0, (1.0 / (pi * nu * (c2 - 2.0 / M0) * (1 - (pi * nu / M0) ** 2 / 6))) ** 2) if nu < M0 / 8 else (1.0 / ((c2 - 2.0 / M0) * M0 * sin(pi / 8))) ** 2
        tot += 2 * fej * f
    tail = (1 - c2 + 2.0 / M0) / ((c2 - 2.0 / M0) * (tau3 - 4.0 / M0) ** 2 * pi ** 2 * (Rcut + 1) ** 2) * kap
    epsS = tot + tail
    lhs = (ell / (6 * at) - 1.0 / M0) * (c2 - 2.0 / M0) * (tau3 - 4.0 / M0) * (1 - epsS)
    rhs = (1 + 8 / sqrt(M0)) / sqrt(M0)
    return lhs > rhs, lhs / rhs, epsS, ell


# ------------------------------------------------------------------------------------------------ part B
def hann_h(w):
    """|sinc(w)/(1 - w^2)|: the normalised transform of the Hann window on an interval of length 1 at frequency w."""
    w = abs(w)
    if abs(w - 1) < 1e-9: return 0.5
    if w < 1e-12: return 1.0
    return abs(sin(pi * w) / (pi * w) / (1 - w * w))

def hann2_h(w):
    """normalised transform of the square of the (centred) Hann window (1 + cos 2 pi u)/2 on [-1/2, 1/2]:
    |3/8 s(w) + 1/4 (s(w-1)+s(w+1)) + 1/16 (s(w-2)+s(w+2))|/(3/8) = |sinc(w)| / |(1 - w^2)(1 - w^2/4)|."""
    def s(u):
        return 1.0 if abs(u) < 1e-12 else sin(pi * u) / (pi * u)
    return abs(0.375 * s(w) + 0.25 * (s(w - 1) + s(w + 1)) + 0.0625 * (s(w - 2) + s(w + 2))) / 0.375

def hann_tail(R0, lam=0.5):
    """sum over |r| > R0 of sup_{|j'|<=2} h(lam (r - j')) <= sum 1/(pi lam^3 (|r|-2) ((|r|-2)^2 - 1/lam^2)), for
    lam (R0 - 1) > 1."""
    tot = 0.0
    for r in range(R0 + 1, 200000):
        z = r - 2.0
        tot += 2.0 / (pi * lam ** 3 * z * (z * z - 1 / lam ** 2))
    # remainder beyond 200000 by the integral of 2/(pi lam^3 z^3 (1 - 1e-9))
    tot += 2.0 / (pi * lam ** 3) / (2 * (200000 - 3.0) ** 2) * 1.001
    return tot

def hann2_tail(R0, lam=0.5):
    """sum over |r| > R0 of h2(lam r): |h2(w)| <= 24/(pi 3/8 * ... ) crude: use 1/|w|^3-type bound 3.2/|w|^3 for |w| >= 3."""
    tot = 0.0
    for r in range(R0 + 1, 200000):
        w = lam * r
        tot += 2 * 3.2 / w ** 3
    tot += 2 * 3.2 / lam ** 3 / (2 * (200000 - 1.0) ** 2) * 1.001
    return tot

# ---- exact discrete Hann transforms (PROOF section 6)
def c_hann(zeta, m, ell):
    """|phi~(zeta)|/phi~(0) for the discrete Hann window on ell consecutive integers, frequency zeta/m:
    |sin(pi ell z)| sin^2(pi/ell) |cos(pi z)| / (ell |sin(pi z)| |sin^2(pi z) - sin^2(pi/ell)|),  z = zeta/m."""
    z = zeta / m
    sz = sin(pi * z); sd = sin(pi / ell)
    den = ell * abs(sz) * abs(sz * sz - sd * sd)
    if den < 1e-300 or abs(abs(z) * ell - 1) < 1e-7 or abs(z) < 1e-15:
        if abs(z) < 1e-15: return 1.0
        return 0.5 + 1e-6
    return abs(sin(pi * ell * z)) * sd * sd * abs(cos(pi * z)) / den

def c_hann2(zeta, m, ell):
    """|transform of phi^2 at zeta|/(3 ell/8), by the five geometric sums."""
    import cmath
    z = zeta / m; d = 1.0 / ell
    def K(u):
        s = sin(pi * u)
        if abs(s) < 1e-13: return complex(ell, 0)
        return cmath.exp(1j * pi * (ell - 1) * u) * sin(pi * ell * u) / s
    v = 0.375 * K(z) - 0.25 * (K(z + d) + K(z - d)) + 0.0625 * (K(z + 2 * d) + K(z - 2 * d))
    return abs(v) / (0.375 * ell)

K0 = 1.0 / sin(pi / 9)          # |K_T(z)| <= 1/sin(pi/9) when ||z|| >= 1/9

def lemmaV_err(m, T, ell, jprime, prof, R0, second=False, Rsum=3000):
    """The relative error of Lemma V for one sequence:
        err = [j != 0] K0 c(-j')/T + sum_{1 <= |r| <= R0} c(r - j') min(1, m/(2 T nu_|r|)) + sum_{|r| > R0} c(r - j'),
    c = c_hann (or c_hann2 with second=True, only for j' = 0).  prof[r-1] <= |nu_M(r)|, r = 1..R0.
    The tail is summed exactly up to Rsum and bounded by 10/(Rsum-2)^2 beyond (PROOF Lemma 9)."""
    cf = c_hann2 if second else c_hann
    tot = 0.0
    if jprime != 0: tot += K0 * cf(-jprime, m, ell) / T
    for r in range(1, R0 + 1):
        f = min(1.0, m / (2.0 * T * prof[r - 1])) if prof[r - 1] > 0 else 1.0
        tot += (cf(r - jprime, m, ell) + cf(-r - jprime, m, ell)) * f
    for r in range(R0 + 1, Rsum + 1):
        tot += cf(r - jprime, m, ell) + cf(-r - jprime, m, ell)
    tot += (40.0 if second else 10.0) / (Rsum - 2.0) ** 2
    return tot

def pr9(j):
    g = gcd(j, 9)
    return j // g, 9 // g

def Ftr(t):
    t = abs(t)
    if t >= 2: return 0.0
    return (2 - t + sin(pi * t) / pi) / 4

def DT(T, z):
    z = z - round(z)
    if abs(z) < 1e-15: return 1.0
    return (sin(pi * T * z) / (T * sin(pi * z))) ** 2

def certV(M, q0, tau, profA, profB, R0, detail=False):
    """Left side minus 1/2 ... returns (resonant, nonres, total): the right side of the weighted certificate (W)
    of PROOF section 7 for a digit of the class (q0; tau), 3 !| x, with profiles profA (for the a-sequence) and
    profB (for the b-sequence; the same digit, so normally profA = profB), exact T for this m.
    total < 1/2 excludes an end >= E."""
    m = 9 * M; b = m + 1
    E = Eend(m); T = (E - 5) // 2
    theta = (m + 1) // 2; la = m - theta; lb = theta
    e0a = lemmaV_err(m, T, la, 0.0, profA, R0); e0b = lemmaV_err(m, T, lb, 0.0, profB, R0)
    e2a = lemmaV_err(m, T, la, 0.0, profA, R0, second=True); e2b = lemmaV_err(m, T, lb, 0.0, profB, R0, second=True)
    if e0a >= 1 or e0b >= 1: return (9.9, 9.9, 9.9)
    res = 0.0
    for j in range(1, 18):
        p, r = pr9(j)
        w = 2 * Ftr(j * M / b)
        if j == 9:
            rho = 1.0 / q0 - abs(tau) / (q0 * m)
            res += w * min(1.0, (1.0 / (2 * T * rho)) ** 2)
            continue
        if p % q0 == 0:
            i = p // q0
            u = DT(T, i * abs(tau) / (m * r)) + (r - 1) * r * r / T ** 2
            jp = j * M / b
            Pj = min(1.0, lemmaV_err(m, T, la, jp, profA, R0) / (1 - e0a))
            Qj = min(1.0, lemmaV_err(m, T, lb, jp, profB, R0) / (1 - e0b))
            res += w / sqrt(r) * u * Pj * Qj
        else:
            rho = 1.0 / q0 - p * abs(tau) / (q0 * m)
            u = min(1.0, (r / (2 * T * rho)) ** 2) + (r - 1) * r * r / T ** 2
            res += w / sqrt(r) * u
    norm = b * (m / T) * 1.5 / sqrt(la * lb) * sqrt((1 + e2a) * (1 + e2b)) / ((1 - e0a) * (1 - e0b))
    nonres = sqrt(m) / T * (norm - 0.5) + 3 * pi * pi / (4 * b ** 3)
    return (res, nonres, res + nonres)


class VBound:
    """Lemma V for one base m = 9M: tables of c(r - j') for |r| <= R0 and the tails beyond R0 (exact sums to Rsum,
    then the bound of Lemma 9), for the two Hann windows (a: on [theta, m), b: on [0, theta)), theta = (m+1)/2."""
    def __init__(self, M, R0, Rsum=1500):
        self.M = M; self.m = m = 9 * M; self.b = m + 1; self.R0 = R0
        self.E = Eend(m); self.T = (self.E - 5) // 2
        theta = (m + 1) // 2
        self.ell = {'a': m - theta, 'b': theta}
        self.jp = [j * M / (m + 1) for j in range(18)]
        self.c = {}; self.tail = {}; self.c2 = {}; self.tail2 = {}
        for seq in ('a', 'b'):
            ell = self.ell[seq]
            for j in range(18):
                jp = self.jp[j]
                self.c[seq, j] = [(c_hann(r - jp, m, ell), c_hann(-r - jp, m, ell)) for r in range(0, R0 + 1)]
                t = 0.0
                for r in range(R0 + 1, Rsum + 1):
                    t += c_hann(r - jp, m, ell) + c_hann(-r - jp, m, ell)
                self.tail[seq, j] = t + 10.0 / (Rsum - 2.0) ** 2
            self.c2[seq] = [c_hann2(r, m, ell) for r in range(0, R0 + 1)]
            t = 0.0
            for r in range(R0 + 1, Rsum + 1): t += 2 * c_hann2(r, m, ell)
            self.tail2[seq] = t + 40.0 / (Rsum - 2.0) ** 2

    def err(self, seq, j, prof):
        """relative error of Lemma V: sequence 'a' or 'b', frequency jM (j = 0: the mass Z)."""
        m = self.m; T = self.T
        tot = self.tail[seq, j]
        cs = self.c[seq, j]
        if j: tot += K0 * cs[0][0] / T
        for r in range(1, self.R0 + 1):
            nu = prof[r - 1]
            f = min(1.0, m / (2.0 * T * nu)) if nu > 0 else 1.0
            tot += (cs[r][0] + cs[r][1]) * f
        return tot

    def err2(self, seq, prof):
        m = self.m; T = self.T
        tot = self.tail2[seq]
        for r in range(1, self.R0 + 1):
            nu = prof[r - 1]
            f = min(1.0, m / (2.0 * T * nu)) if nu > 0 else 1.0
            tot += 2 * self.c2[seq][r] * f
        return tot

    def cert(self, q0, tau, prof):
        """(resonant, nonresonant, total, e0a, e0b) of the weighted certificate (W) for a digit of (q0; tau)."""
        m = self.m; b = self.b; T = self.T; M = self.M
        e0a = self.err('a', 0, prof); e0b = self.err('b', 0, prof)
        if e0a >= 1 or e0b >= 1: return (9.9, 9.9, 9.9, e0a, e0b)
        e2a = self.err2('a', prof); e2b = self.err2('b', prof)
        res = 0.0
        for j in range(1, 18):
            p, r = pr9(j)
            w = 2 * Ftr(j * M / b)
            if j == 9:
                rho = 1.0 / q0 - abs(tau) / (q0 * m)
                res += w * min(1.0, (1.0 / (2 * T * rho)) ** 2)
            elif p % q0 == 0:
                i = p // q0
                u = min(1.0, DT(T, i * abs(tau) / (m * r)) + (r - 1) * r * r / T ** 2)
                Pj = min(1.0, self.err('a', j, prof) / (1 - e0a))
                Qj = min(1.0, self.err('b', j, prof) / (1 - e0b))
                res += w / sqrt(r) * u * Pj * Qj
            else:
                rho = 1.0 / q0 - p * abs(tau) / (q0 * m)
                res += w / sqrt(r) * (min(1.0, (r / (2 * T * rho)) ** 2) + (r - 1) * r * r / T ** 2)
        norm = b * (m / T) * 1.5 / sqrt(self.ell['a'] * self.ell['b']) * sqrt((1 + e2a) * (1 + e2b)) / ((1 - e0a) * (1 - e0b))
        nonres = sqrt(m) / T * (norm - 0.5) + 3 * pi * pi / (4 * b ** 3)
        return (res, nonres, res + nonres, e0a, e0b)


# ---- uniform version (every prime M >= M0) of Lemma V and of the weighted certificate: PROOF sections 6, 7
ETA_C = 2e-5          # Lemma 8(b): c(r - j'; m, ell) <= h((r - j/9)/2) + ETA_C for |r| <= 12, m >= 1.6e7 (proved: 1.2e-5)
ALPHA = ALPHA_NUM / ALPHA_DEN

def hann_env_tail(R0, j):
    """Lemma 8(c): for m >= 1.6e7 and R0 >= 6, the sum over R0 < |r| < m/2 of c(r - j') is at most
       sum_{r > R0} [env(r - j/9) + env(r + j/9 - 1e-6)] + 1e-8,   env(u) = 8.005/(pi u (u^2 - 4.000001))."""
    def env(u): return 8.005 / (pi * u * (u * u - 4.000001))
    tot = 0.0
    jp = j / 9.0
    for r in range(R0 + 1, 100001):
        tot += env(r - jp) + env(r + jp - 1e-6)
    # r > 100000: env(u) <= 8.006/(pi u^3), sum <= 2 * 8.006/(2 pi (100000 - 3)^2)
    tot += 8.006 / (pi * (100000 - 3.0) ** 2) + 1e-8
    return tot

def hann2_env_tail(R0):
    """Lemma 8(d): for m >= 1.6e7 and R0 >= 6, the sum over R0 < |r| < m/2 of c2(r) is at most
       2 sum_{r > R0} 128.01/(pi (r - 4.000001)^5) + 1e-8."""
    tot = 0.0
    for r in range(R0 + 1, 100001):
        tot += 2 * 128.01 / (pi * (r - 4.000001) ** 5)
    return tot + 1e-8

_tailcache = {}
def uniV(M0, R0):
    """tables for the uniform bound: cbar[j][r] = (h((r - j/9)/2) + ETA_C, h((-r - j/9)/2) + ETA_C), tails."""
    key = (M0, R0)
    if key in _tailcache: return _tailcache[key]
    cb = {}; tl = {}
    for j in range(18):
        cb[j] = [(hann_h((r - j / 9.0) / 2) + ETA_C, hann_h((-r - j / 9.0) / 2) + ETA_C) for r in range(R0 + 1)]
        tl[j] = hann_env_tail(R0, j)
    c2 = [hann2_h(r / 2.0) + ETA_C for r in range(R0 + 1)]
    t2 = hann2_env_tail(R0)
    _tailcache[key] = (cb, tl, c2, t2)
    return _tailcache[key]

def errU(M0, R0, j, prof):
    """uniform (M >= M0) bound of the relative error of Lemma V at the frequency jM (j = 0: the mass)."""
    cb, tl, c2, t2 = uniV(M0, R0)
    m0 = 9 * M0
    mu0 = 1.0 / (2 * (ALPHA / 2 - 3.0 / m0))            # m/(2T) <= mu0
    t0 = (ALPHA * m0 - 6) / 2
    tot = tl[j]
    if j: tot += K0 * cb[j][0][0] / t0
    for r in range(1, R0 + 1):
        tot += (cb[j][r][0] + cb[j][r][1]) * min(1.0, mu0 / prof[r - 1])
    return tot

def err2U(M0, R0, prof):
    cb, tl, c2, t2 = uniV(M0, R0)
    m0 = 9 * M0
    mu0 = 1.0 / (2 * (ALPHA / 2 - 3.0 / m0))
    tot = t2
    for r in range(1, R0 + 1):
        tot += 2 * c2[r] * min(1.0, mu0 / prof[r - 1])
    return tot

def sincf(u):
    return 1.0 if abs(u) < 1e-12 else sin(pi * u) / (pi * u)

def certU(q0, tau, M0, R0, prof):
    """Uniform bound (every prime M >= M0, every digit of (q0; tau), 3 !| x, with |nu_M(r)| >= prof[r-1], r <= R0)
    of the right side of (W).  Returns (resonant, nonresonant, total, e0, e2)."""
    m0 = 9 * M0; b0 = m0 + 1
    t0 = (ALPHA * m0 - 6) / 2
    e0 = errU(M0, R0, 0, prof); e2 = err2U(M0, R0, prof)
    if e0 >= 1: return (9.9, 9.9, 9.9, e0, e2)
    res = 0.0
    th = ALPHA / 2
    for j in range(1, 18):
        p, r = pr9(j)
        w = L9.wbar(j, b0)
        if j == 9:
            rho = 1.0 / q0 - abs(tau) / (q0 * m0)
            res += w * min(1.0, (1.0 / (2 * t0 * rho)) ** 2)
        elif p % q0 == 0:
            i = p // q0
            u = th * i * abs(tau) / r
            val = sincf(u) ** 2 + pi * i * abs(tau) * 3 / (m0 * r)
            val *= L9.kappa(i * abs(tau) / (m0 * r))
            U = min(1.0, val) + (r - 1) * r * r / t0 ** 2
            PQ = min(1.0, errU(M0, R0, j, prof) / (1 - e0)) ** 2
            res += w / sqrt(r) * U * PQ
        else:
            rho = 1.0 / q0 - p * abs(tau) / (q0 * m0)
            res += w / sqrt(r) * (min(1.0, (r / (2 * t0 * rho)) ** 2) + (r - 1) * r * r / t0 ** 2)
    Xi = (1 + e2) / (1 - e0) ** 2 / sqrt(1 - 1.0 / m0 ** 2)
    nonres = sqrt(m0) / t0 * (3 * b0 * Xi / t0 - 0.5) + 3 * pi * pi / (4 * b0 ** 3)
    return (res, nonres, res + nonres, e0, e2)


# ---- the profile of Theorem B and the classes at M0 = 1,777,778
M_V = 1777778
R0_V = 12
C_V = 800

PROFILE_V = (1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46)

def profile_V(R0=R0_V, C=C_V):
    """The profile of Theorem B: N_r, r = 1..12 (fixed integers).  They were chosen as max(3, ceil(800 sqrt(w_r))),
    w_r = max over j in {0..17}, j = 0 or 9 !| j, of h((r - j/9)/2) + h((-r - j/9)/2) (plus 2e-5)."""
    return list(PROFILE_V)

def classes_V():
    """the even classes of 3 !| x listed by XII-9's Computation T at M0 = 1,777,778: [(q0, |tau|), ...]"""
    thr, t1 = L9.table1(M_V)
    return [(q, t) for q, t, s in t1 if q % 2 == 0]


# ------------------------------------------------------------------------------------------------ Theorem D
# the middle of the word for pairs of digits of K9 = (2; +-1) and C4 = (4; +-1): PROOF section 8
M_D = 4775437
H_D = 486                 # d_j(X7) >= 486 = 27 * 18 for generic pairs

def heights_D():
    """max over the three pairs (q_a, q_c) of  27 * 17^3 * q_a + q_c (17 q_a + 34)^3  (the integers of the
    congruence 27 j^3 q_a t_c = q_c (q_a eta + 2 j t_a)^3 (mod M), 1 <= j <= 17, |eta| <= 17, t = +-1)."""
    return max(27 * 17 ** 3 * qa + qc * (17 * qa + 34) ** 3 for qa, qc in ((4, 4), (4, 2), (2, 4)))

def E_mid(m):
    """E(theta, 9, m) of XII-8 Lemma 5(a) at theta = 4/45 - 3.8/m:  8 sqrt(m/9)(m+1)/((theta m - 4)((m+1)/5 - theta m - 4))."""
    th = 4.0 / 45 - 3.8 / m
    return 8 * sqrt(m / 9.0) * (m + 1) / ((th * m - 4) * ((m + 1) / 5.0 - th * m - 4))

def boundD_generic(M0):
    """uniform bound of Phi (XII-8 Theorem 2) for generic pairs, every M >= M0."""
    m0 = 9 * M0; b0 = m0 + 1
    cG = 9.0 / (4.0 / 45 - 8.8 / m0)
    return (8.5 + 36.0 / b0) * (cG / H_D) ** 2 + E_mid(m0) + 3 * pi * pi / (4 * b0 ** 3), cG

def sup_sinc2(lo, hi, step=1e-5):
    """upper bound of sinc^2 on [lo, hi]: grid of the given step plus the Lipschitz term pi*step/2... (|d sinc^2/du| <= pi)."""
    n = int((hi - lo) / step) + 1
    mx = 0.0
    for i in range(n + 1):
        u = lo + (hi - lo) * i / n
        mx = max(mx, sincf(u) ** 2)
    return mx + pi * (hi - lo) / n

def boundD_family(M0):
    """uniform bound of Phi for the family a + c = m in C4, segment X5 (u >= v) or X3 (u < v), every M >= M0, every
    split with min(u, v) >= 4m/45 - 3.8:  sum over even j = 2i of wbar_j * sup sinc^2 on [0.6666 i, 0.75 i] * kappa,
    plus the odd j, plus E."""
    m0 = 9 * M0; b0 = m0 + 1
    kap = L9.kappa(5 * 8 / (3.0 * M0))
    res = 0.0
    for j in range(1, 18):
        w = L9.wbar(j, b0)
        if j % 2 == 0:
            i = j // 2
            res += w * sup_sinc2(0.6666 * i, 0.75 * i) * kap
        else:
            res += w * 1.01 / (0.39 * M0) ** 2
    return res + E_mid(m0) + 3 * pi * pi / (4 * b0 ** 3), res

def mid_cubes(a, c):
    """(X1, X3, X5, X7) of XII-8 for the word [a]^u [c]^v."""
    return (3 * a * c * c - 2 * c ** 3, c ** 3 - 6 * a * c * c + 3 * a * a * c, a ** 3 + 3 * a * c * c - 6 * a * a * c, 3 * a * a * c - 2 * a ** 3)

def dj(X, m, j):
    """distance from j X to the nearest multiple of 9m."""
    r = (j * X) % (9 * m)
    return min(r, 9 * m - r)

def Phi_mid(M, X, w):
    """Phi of XII-8 Theorem 2 for the segment cube X and the split with min(u, v) = w (exact T1, n2)."""
    m = 9 * M; b = m + 1; Lw = (b + 4) // 5
    W = Lw - w
    T1 = (w - 3) // 2; T2 = (W - 3) // 2; n2 = (T2 + 1) // 2
    d = gcd(X, m)
    res = 0.0
    for j in range(1, 18):
        r = (j * X) % (9 * m)
        res += 2 * Ftr(j * M / b) * DT(T1, r / (9.0 * m))
    return res + sqrt(m / d) / T1 * (b / n2 - 0.5) + 3 * pi * pi / (4 * b ** 3)
