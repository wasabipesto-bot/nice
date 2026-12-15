# Referee C, XII-10: own collision finder + definitional verification of witnesses.
# Digits are checked from the definitions:
#   high end: digit j after the point of x^k/m^k = floor(b * ((x^k * b^(j-1)) mod m^k) / m^k)
#   low end : digit j of the b-adic -A/D (0 < A < D, gcd(D,b)=1) = floor(b * ((A * b^-(j+1)) mod D) / D)
#             x^2/m^2 = 1 + (-(m^2 - x^2)/m^2); -x^3/m^3 directly.
# Windows ([C12] as restated in PROOF.md §1): low: cube digit index j in [0, E-1], square index p in [2, E-1];
# high: cube digit index j in [3, E-4], square index p in [2, E-3].
import sys, math, random

def E_of(m):
    return -((-177 * m) // 2000)

def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else:
            return False
    return True

# ---------- definitional digits ----------
def d_hi(b, m, xk, k, j):
    D = m ** k
    return (b * ((xk * pow(b, j - 1, D)) % D)) // D

def d_lo_negfrac(b, A, D, j):
    return (b * ((A * pow(b, -(j + 1), D)) % D)) // D

def sq_lo_def(b, m, x, p):
    D = m * m
    A = D - x * x
    # x^2/m^2 = (-A/D) + 1: propagate the carry of the +1 through leading digits equal to b-1
    j = 0
    while j < p and d_lo_negfrac(b, A, D, j) == b - 1:
        j += 1
    dp = d_lo_negfrac(b, A, D, p)
    if j < p: return dp            # carry absorbed below p
    return (dp + 1) % b            # all digits below p were b-1 (then dp + 1 = b gives 0, carry goes on)

def cu_lo_def(b, m, x, j):
    return d_lo_negfrac(b, x ** 3, m ** 3, j)

# ---------- self-test against brute b-adic / long division at small b ----------
def selftest(trials=300, seed=1):
    rnd = random.Random(seed)
    for _ in range(trials):
        b = rnd.randrange(5, 400); m = b - 1
        x = rnd.randrange(1, m)
        J = 25
        mod = b ** (J + 1)
        sq = (x * x * pow(m * m, -1, mod)) % mod
        cu = (-x ** 3 * pow(m ** 3, -1, mod)) % mod
        for j in range(J):
            dsq = (sq // b ** j) % b
            dcu = (cu // b ** j) % b
            assert sq_lo_def(b, m, x, j) == dsq, (b, x, j)
            assert cu_lo_def(b, m, x, j) == dcu, (b, x, j)
        for j in range(1, J):
            assert d_hi(b, m, x * x, 2, j) == (b ** j * x * x // (m * m)) % b
            assert d_hi(b, m, x ** 3, 3, j) == (b ** j * x ** 3 // m ** 3) % b
    return True

# ---------- square position for a value d (derived independently, verified definitionally) ----------
def sq_pos(m, q2, s, d, end, E):
    g = math.gcd(s, m); mg = m // g
    sinv = pow(s // g, -1, mg) if mg > 1 else 0
    out = []
    for N in (d, d - 1):
        if N < 0 or N >= m: continue
        if end == 'lo':
            if N + (1 if N >= s else 0) != d: continue
            rhs = N + q2 + 1
            if rhs % g: continue
            p1 = (rhs // g) * sinv % mg
            p = (p1 - 1) % mg
            while p < 2: p += mg
            if p <= E - 1: out.append(p)
        else:
            if N + (1 if N + s >= m else 0) != d: continue
            rhs = N - q2
            if rhs % g: continue
            j1 = (rhs // g) * sinv % mg
            j = j1 + 1
            while j < 2: j += mg
            if j <= E - 3: out.append(j)
    return out

def verify(b, m, x, end, jc, ps, E):
    if end == 'lo':
        if not (0 <= jc <= E - 1 and 2 <= ps <= E - 1): return False
        return cu_lo_def(b, m, x, jc) == sq_lo_def(b, m, x, ps)
    else:
        if not (3 <= jc <= E - 4 and 2 <= ps <= E - 3): return False
        return d_hi(b, m, x ** 3, 3, jc) == d_hi(b, m, x * x, 2, ps)

def cube_digit(b, m, x, end, jc):
    return cu_lo_def(b, m, x, jc) if end == 'lo' else d_hi(b, m, x ** 3, 3, jc)

def probe_seq(b, m, x, end, E, order, cap):
    q2, s = divmod(x * x, m)
    n = 0
    for jc in order:
        n += 1
        if n > cap: return None, n
        d = cube_digit(b, m, x, end, jc)
        for ps in sq_pos(m, q2, s, d, end, E):
            if verify(b, m, x, end, jc, ps, E):
                return (jc, ps, d), n
    return None, n

def order_plain(end, E):
    return range(0, E) if end == 'lo' else range(3, E - 3)

def order_3x(M, x, q0, t, end, E):
    """cube digit indices of the window, restricted to residue classes of k mod q0 and to the n-ranges where
    eta_k mod 9 is within 1 of the squares' residue (Lemma 1/2 of the proof are used only to ORDER the probes)."""
    m = 9 * M
    xp = x // 3
    c, y = divmod(xp ** 3, 3 * M)
    q2 = (x * x) // m
    rhoS = (-q2 - 1) % 9 if end == 'lo' else q2 % 9
    tg = {(rhoS - 1) % 9, rhoS, (rhoS + 1) % 9}
    if end == 'lo':
        klo, khi = -E, -1
        idx = lambda k: -k - 1
    else:
        klo, khi = 2, E - 5
        idx = lambda k: k + 1
    ivals = []
    for i in range(q0):
        k0 = klo + i
        Ni = (khi - k0) // q0 + 1
        eta0, rho0 = divmod(3 * y * k0 + c, M)
        # e_n = floor((rho0 + 3 t n)/M), constant between breakpoints
        step = 3 * t
        n = 0
        while n < Ni:
            e = (rho0 + step * n) // M
            # last n with the same e
            if step > 0:
                nend = min(Ni - 1, ((e + 1) * M - rho0 - 1) // step)
            else:
                # rho0 + step*n >= e*M  <=>  n <= (rho0 - e*M)/(-step)
                nend = min(Ni - 1, (rho0 - e * M) // (-step))
            if (eta0 + e) % 9 in tg:
                ivals.append((k0, n, nend))
            n = nend + 1
    # round-robin over intervals
    pos = [iv[1] for iv in ivals]
    alive = True
    while alive:
        alive = False
        for a, (k0, n0, n1) in enumerate(ivals):
            if pos[a] <= n1:
                alive = True
                k = k0 + q0 * pos[a]
                pos[a] += 1
                yield idx(k)

def cube_roots_mod_p(a, p):
    a %= p
    if a == 0: return [0]
    if p % 3 == 2:
        return [pow(a, (2 * p - 1) // 3, p)]
    if pow(a, (p - 1) // 3, p) != 1: return []
    # find a non-cube g, then Adleman-Manders-Miller style via brute exponent search on 3-Sylow
    s = p - 1; e = 0
    while s % 3 == 0: s //= 3; e += 1
    g = 2
    while pow(g, (p - 1) // 3, p) == 1: g += 1
    z = pow(g, s, p)           # generator of 3-Sylow (order 3^e)
    # want r with r^3 = a. Write a^s in 3-Sylow
    # candidate r0 = a^((s*k+1)/3) with s*k+1 = 0 mod 3
    k = (-pow(s, -1, 3)) % 3
    r = pow(a, (s * k + 1) // 3, p)
    # r^3 = a * a^(s*k) ; fix the factor a^(s*k) in the 3-Sylow
    err = pow(a, s * k, p)  # element of 3-Sylow
    # find w in 3-Sylow with w^3 = err^-1 by discrete log in group of order 3^e (small e typical)
    order = 3 ** e
    target = pow(err, -1, p)
    # discrete log of target base z (Pohlig-Hellman by digits)
    lg = 0; zinv_pows = None
    gam = pow(z, 3 ** (e - 1), p)
    for i in range(e):
        h = pow(target * pow(pow(z, lg, p), -1, p), 3 ** (e - 1 - i), p)
        dgt = 0
        while pow(gam, dgt, p) != h: dgt += 1
        lg += dgt * 3 ** i
    assert lg % 3 == 0
    w = pow(z, lg // 3, p)
    r = r * w % p
    assert pow(r, 3, p) == a
    om = pow(z, 3 ** (e - 1), p)
    return sorted({r, r * om % p, r * om * om % p})

def digits_c41(M):
    out = []
    inv4 = pow(4, -1, M)
    for t in (1, -1):
        for r in cube_roots_mod_p(t * inv4, M):
            # x' mod 3M: x' = r mod M, x' = t mod 3
            for xp in (r, r + M, r + 2 * M):
                if xp % 3 == t % 3 and xp % M != 0 and 0 < xp < 3 * M:
                    assert (4 * xp ** 3 - t) % (3 * M) == 0
                    out.append((3 * xp, t))
    return out

def main():
    mode = sys.argv[1]
    if mode == 'selftest':
        print('selftest', selftest())
    elif mode == 'bridge':
        lo, hi, stride, cap = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
        nprime = ndig = und = 0; probes = 0; maxpr = 0; kk = 0
        for M in range(lo | 1, hi, 2):
            if not is_prime(M): continue
            kk += 1
            if kk % stride: continue
            nprime += 1
            m = 9 * M; b = m + 1; E = E_of(m)
            for x, t in digits_c41(M):
                ndig += 1
                for end in ('lo', 'hi'):
                    w, n = probe_seq(b, m, x, end, E, order_phase(M, x, 4, t, end, E), cap)
                    probes += n; maxpr = max(maxpr, n)
                    if w is None:
                        und += 1
                        print('UND', M, x, end, flush=True)
        print('bridge', lo, hi, 'stride', stride, 'primes', nprime, 'digits', ndig, 'undecided', und,
              'probes', probes, 'max', maxpr)


def order_phase(M, x, q0, t, end, E):
    """probe order by |centred G(k) mod 9M|, G(k) = 3yk + c - M(rho_S + 1) + sigma* (proof §3), only |G| < 2M."""
    import heapq
    m = 9 * M
    xp = x // 3
    c, y = divmod(xp ** 3, 3 * M)
    q2, s = divmod(x * x, m)
    sp = s // 9
    if end == 'lo':
        rhoS = (-q2 - 1) % 9; sig = sp; klo, khi = -E, -1; idx = lambda k: -k - 1
    else:
        rhoS = q2 % 9; sig = M - sp; klo, khi = 2, E - 5; idx = lambda k: k + 1
    h = []
    for i in range(q0):
        k0 = klo + i
        Ni = (khi - k0) // q0 + 1
        g0 = (3 * y * k0 + c - M * (rhoS + 1) + sig) % m
        if g0 > m // 2: g0 -= m
        st = 3 * t
        # n* minimising |g0 + st n|
        nstar = min(max(round(-g0 / st), 0), Ni - 1)
        for dirn in (1, -1):
            n = nstar if dirn == 1 else nstar - 1
            if 0 <= n < Ni:
                heapq.heappush(h, (abs(g0 + st * n), i, dirn, n, k0, Ni, g0, st))
    while h:
        a, i, dirn, n, k0, Ni, g0, st = heapq.heappop(h)
        if a >= 2 * M: break
        yield idx(k0 + q0 * n)
        n2 = n + dirn
        if 0 <= n2 < Ni:
            heapq.heappush(h, (abs(g0 + st * n2), i, dirn, n2, k0, Ni, g0, st))

if __name__ == '__main__':
    main()
