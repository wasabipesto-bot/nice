"""Referee A, PR 58 (row m = 3*2^i): own necessary list (sections 3-4 of PROOF.md, derived independently) and own
certificates for both ends of every listed digit.

usage: python3 check58.py selftest
       python3 check58.py run i0 i1          (every exponent i0..i1 inclusive; one line per exponent)
Labels from the definitions (tested in selftest against long division / b-adic division):
  high cube   digit j>=1 of (x/m)^3 at k=j-1 : floor(b*(X*b^k mod m^3)/m^3)
  low cube    b-adic digit j>=0 of -X/m^3 at k=-j-1 : same formula (b^k a modular inverse power)
  high square digit p>=1 of (x/m)^2 : floor(b*(x^2 b^(p-1) mod m^2)/m^2)
  low square  b-adic digit p>=2 of x^2/m^2 : floor(b*((m^2-x^2) b^(-p-1) mod m^2)/m^2)
Windows at threshold E: squares p in [2,E-3]; cubes k in [2,E-5] (high) or [-E,-1] (low).
A certificate is two equal labels at distinct places of the windows, recomputed exactly."""
import sys
from math import gcd


def ceil_frac(num, den):
    return -(-num // den)


def odd_root(a, e):
    """unique odd y mod 2^e with y^3 = a (a odd), by bit lifting."""
    y = 1
    for k in range(2, e + 1):
        if (y ** 3 - a) % (1 << k):
            y += 1 << (k - 1)
    return y % (1 << e) if e > 0 else 0


def solve(i, h, c, t, out):
    """all x = h*y, 0 < x < m, y odd (3 !| y when h in (1,2)) with c*y^3 = t (mod m)."""
    m = 3 << i
    f = c & -c
    if t % f or (t // f) % 2 == 0:
        return
    e = i - (f.bit_length() - 1)
    a = (t // f) * pow(c // f, -1, 1 << e) % (1 << e)
    r = odd_root(a, e)
    M2 = 1 << i
    for jj in range(f):
        y2 = r + jj * (1 << e)                    # y mod 2^i
        for z in range(3):                        # y mod 3
            if (c * z ** 3 - t) % 3:
                continue
            if h != 3 and z == 0:
                continue
            y = y2 + M2 * ((z - y2) * pow(M2, -1, 3) % 3)   # y mod m (CRT)
            for lift in (y, ):                    # y < m; need h*y < m
                if 0 < h * lift < m:
                    assert lift % 2 == 1 and (c * lift ** 3 - t) % m == 0
                    out.add(h * lift)
            # h*y < m with y mod m determined: y in [0, m/h); since y is given mod m only one representative < m.


def gen(i):
    m = 3 << i
    rows = {}
    out = set()
    N1 = sorted({j // gcd(j, 3) for j in range(1, 6)})        # d=1: K=3, K/d=3
    N8 = sorted({j // gcd(j, 3) for j in range(1, 48)})       # d=8: K=24, K/d=3
    N3 = list(range(1, 6))                                     # d=3: K/d=1
    s1, s8, s3, s6 = set(), set(), set(), set()
    for N in N1:
        for t in range(-83, 84):
            solve(i, 1, N, t, s1)
    for N in N8:
        for t in range(-83, 84):
            solve(i, 2, N, t, s8)
    for N in N3:
        for t in range(-31, 32):
            solve(i, 3, 9 * N, t, s3)
    if i <= 24:
        for t in range(-443999, 444000):
            if t % 4 == 2 and t % 3 == 0:
                solve(i, 3, 18, t, s6)
    out = s1 | s8 | s3 | s6
    return out, (len(s1), len(s8), len(s3), len(s6 - s3))


class Digit:
    def __init__(self, m, x):
        self.m, self.b, self.x = m, m + 1, x
        self.X = x ** 3
        self.m2, self.m3 = m * m, m ** 3
        self.B, self.s = divmod(x * x, m)
        self.g = gcd(self.s, m)

    def cube(self, k):
        return self.b * (self.X * pow(self.b, k, self.m3) % self.m3) // self.m3

    def square(self, p, side):
        if side == 1:
            return self.b * (self.x * self.x * pow(self.b, p - 1, self.m2) % self.m2) // self.m2
        return self.b * ((self.m2 - self.x * self.x) * pow(self.b, -p - 1, self.m2) % self.m2) // self.m2

    def square_pos(self, D, side, lo, hi):
        """positions p in [lo,hi] whose N_p (section 1 formula) is D or D-1; only proposals."""
        m, s, B, g = self.m, self.s, self.B, self.g
        n = m // g
        res = []
        for N in (D, D - 1):
            if not 0 <= N < m:
                continue
            # high: N = B + (p-1)s ; low: N = (p+1)s - B - 1   (mod m)
            rhs = (N - B) % m if side == 1 else (N + B + 1) % m
            if rhs % g:
                continue
            u = (rhs // g) * pow(s // g, -1, n) % n if n > 1 else 0
            p = u + 1 if side == 1 else u - 1
            p %= n
            while p < lo:
                p += n
            if p <= hi:
                res.append(p)
        return res

    def certify(self, side, E, extra=0):
        sq_lo, sq_hi = 2, E - 3
        ck_lo, ck_hi = (2, E - 5) if side == 1 else (-E, -1)
        span = ck_hi - ck_lo
        first = range(2, 402) if side == 1 else range(-1, -401, -1)
        spread = (ck_lo + (j * 104729 * span) // (4001 + extra) % (span + 1) for j in range(1, 4001 + extra))
        for ks in (first, spread):
            for k in ks:
                D = self.cube(k)
                for p in self.square_pos(D, side, sq_lo, sq_hi):
                    if self.square(p, side) == D:
                        return ('sq', k, p)
        # cube-cube pairs u, u+w: F(u+w)-F(u) = X w sigma/2 + X w/m, sigma = 2u+w-1
        m, X = self.m, self.X
        cands = []
        for w in range(1, 3000):
            c = X * w % m
            c = c - m if c > m // 2 else c
            cands.append((abs(c), w))
        cands.sort()
        for cabs, w in cands[:400]:
            fl = (X * w - (X * w % m)) // m  # floor(Xw/m)
            c = X * w % m
            if c > m // 2:
                fl += 1  # use centred remainder: Xw/m = fl + (c-m)/m
            # want X w sigma/2 + fl = 0 (mod m)
            target = (-fl) % m
            if w % 2 == 0:
                coef = (X * (w // 2)) % m      # sigma odd
                sols = lin(coef, target, m)
                if sols is None:
                    continue
                s0, st = sols
                cand = (s0, st)
                need_odd = True
            else:
                coef = X * w % m               # sigma = 2 tau
                sols = lin(coef, target, m)
                if sols is None:
                    continue
                cand = (2 * sols[0], 2 * sols[1])
                need_odd = False
            s0, st = cand
            smin, smax = 2 * ck_lo + w - 1, 2 * (ck_hi - w) + w - 1
            sig = s0 + ((smin - s0 + st - 1) // st) * st if st else s0
            tries = 0
            while sig <= smax and tries < 60:
                if (sig - w + 1) % 2 == 0:
                    u = (sig - w + 1) // 2
                    if ck_lo <= u and u + w <= ck_hi and self.cube(u) == self.cube(u + w):
                        return ('cc', u, u + w)
                    tries += 1
                sig += st
                if st == 0:
                    break
        return None


def lin(c, a, m):
    g = gcd(c, m)
    if a % g:
        return None
    n = m // g
    return ((a // g) * pow(c // g, -1, n) % n if n > 1 else 0, n)


def check_cert(dg, side, cert, E):
    """independent recheck: windows and equality, labels by the binomial formula (no pow)."""
    m, b, X, x = dg.m, dg.b, dg.X, dg.x
    m2, m3 = m * m, m ** 3

    def cube(k):
        return b * (X * (1 + k * m + (k * (k - 1) // 2) * m2) % m3) // m3

    def square(p):
        lam = side
        return b * (lam * x * x * (1 + (lam * p - 1) * m) % m2) // m2

    def inwin(k):
        return 2 <= k <= E - 5 if side == 1 else -E <= k <= -1
    if cert[0] == 'sq':
        _, k, p = cert
        return inwin(k) and 2 <= p <= E - 3 and cube(k) == square(p)
    _, u, v = cert
    return u != v and inwin(u) and inwin(v) and cube(u) == cube(v)


def run(i):
    m = 3 << i
    E = ceil_frac(84 * m, 1000)
    E2 = ceil_frac(116 * m, 1000)
    L, rowcounts = gen(i)
    L = sorted(L)
    stats = {'sq': 0, 'cc': 0}
    retained = {1: [], -1: []}
    uncert = []
    ccdig = []
    for x in L:
        dg = Digit(m, x)
        for side in (1, -1):
            c = dg.certify(side, E)
            if c is not None:
                assert check_cert(dg, side, c, E)
                stats[c[0]] += 1
                if c[0] == 'cc':
                    ccdig.append((x, side))
                continue
            retained[side].append(x)
            c = dg.certify(side, E2, extra=20000)
            if c is not None:
                assert check_cert(dg, side, c, E2)
                stats[c[0]] += 1
            else:
                uncert.append((x, side))
    hi, lo = set(retained[1]), set(retained[-1])
    unequal = [(a, c) for a in hi for c in lo if a != c]
    print(f"i={i} listed={len(L)} rows(d1,d8,d3,(6)-only)={rowcounts} E={E} E'={E2} sq={stats['sq']} cc={stats['cc']} "
          f"retained_high={sorted(hi)} retained_low={sorted(lo)} unequal_pairs={len(unequal)} "
          f"uncertified_at_E'={uncert} cc_ends={ccdig if len(ccdig) < 12 else len(ccdig)} "
          f"hash={sum(x * 2654435761 for x in L) % 2**64}", flush=True)


def selftest():
    bad = 0
    tested = 0
    for i in (3, 4, 5, 6):
        m = 3 << i
        b = m + 1
        for x in range(1, m):
            d = Digit(m, x)
            r2, r3 = x * x, x ** 3
            for j in range(1, 25):
                r2 *= b; dig2, r2 = divmod(r2, m * m)
                r3 *= b; dig3, r3 = divmod(r3, m ** 3)
                tested += 2
                if dig2 != d.square(j, 1) or dig3 != d.cube(j - 1):
                    bad += 1
                # section 1 high formula y_p = N_p + [N_p >= m-s]
                if j >= 2:
                    N = (d.B + (j - 1) * d.s) % m
                    if dig2 != N + (N >= m - d.s):
                        bad += 1
            A, Q = x * x, m * m
            B_, Q3 = -x ** 3, m ** 3
            for j in range(0, 25):
                dg = A * pow(Q, -1, b) % b
                A = (A - dg * Q) // b
                dc = B_ * pow(Q3, -1, b) % b
                B_ = (B_ - dc * Q3) // b
                tested += 2
                if j >= 2 and dg != d.square(j, -1):
                    bad += 1
                if j >= 2:
                    N = ((j + 1) * d.s - d.B - 1) % m
                    if dg != N + (N >= d.s):
                        bad += 1
                if dc != d.cube(-j - 1):
                    bad += 1
                # binomial form used by check_cert
                k = -j - 1
                if dc != b * (d.X * (1 + k * m + (k * (k - 1) // 2) * m * m) % m ** 3) // m ** 3:
                    bad += 1
    print("selftest labels tested", tested, "mismatches", bad)


if __name__ == '__main__':
    if sys.argv[1] == 'selftest':
        selftest()
    else:
        for i in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
            run(i)
