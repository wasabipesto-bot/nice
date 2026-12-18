"""Referee A, PR 82 (row m = 7*2^i): own necessary list (PROOF.md sections 1-3, re-derived) and own certificates for
both ends of every listed digit.  Written for this check (structure of the label code as in our pr58/A/check58.py).

usage: python3 check82.py selftest                (label formulas vs long division / b-adic division, small m)
       python3 check82.py gentest i               (generator vs brute force over every x < m at exponent i)
       python3 check82.py run i0 i1               (every exponent i0..i1: list, certify both ends at E, else at L')
       python3 check82.py one i x side bound      (one end, larger search budget)
Labels (definitions; tested in selftest):
  high cube   digit j>=1 of (x/m)^3 at k=j-1 : floor(b*(X*b^k mod m^3)/m^3)
  low cube    b-adic digit j>=0 of -X/m^3 at k=-j-1 : same formula (b^k a modular inverse power)
  high square digit p>=1 of (x/m)^2 : floor(b*(x^2 b^(p-1) mod m^2)/m^2)
  low square  b-adic digit p>=2 of x^2/m^2 : floor(b*((m^2-x^2) b^(-p-1) mod m^2)/m^2)
Windows at bound l: squares p in [2,l-3]; cubes k in [2,l-5] (high) or [-l,-1] (low)."""
import sys
from math import gcd

N1 = sorted({j // gcd(j, 7) for j in range(1, 14)})      # d = 1, K0 = 7
N8 = sorted({j // gcd(j, 7) for j in range(1, 112)})     # d = 8, K0 = 56
N7 = list(range(1, 14))                                  # d = 7, K0 = 7, r = 1
NO2 = False                                              # gentest only: test the i >= 24 rule set at small i


def ceil_frac(num, den):
    return -(-num // den)


def odd_root(a, e):
    """unique odd y mod 2^e with y^3 = a (a odd), by bit lifting."""
    if e <= 1:
        return 1 % (1 << e) if e == 1 else 0
    y = 1
    for k in range(2, e + 1):
        if (y ** 3 - a) % (1 << k):
            y += 1 << (k - 1)
    return y % (1 << e)


def solve(i, h, c, t, out):
    """all x = h*y with y odd, 0 < x < m, 7 !| y if h in (1, 2), and c*y^3 = t (mod m), m = 7*2^i."""
    m = 7 << i
    f = c & -c
    if t % f or (t // f) % 2 == 0:
        return
    e = i - (f.bit_length() - 1)
    Q = 1 << e
    a = (t // f) * pow(c // f, -1, Q) % Q if Q > 1 else 0
    r = odd_root(a, e) if Q > 1 else 1
    for z in range(7):
        if (c * z ** 3 - t) % 7:
            continue
        if h != 7 and z == 0:
            continue
        y0 = r + Q * ((z - r) * pow(Q, -1, 7) % 7)        # y mod 7Q
        step = 7 * Q
        y = y0
        while h * y < m:
            if y > 0 and y % 2 == 1:
                assert (c * y ** 3 - t) % m == 0
                out.add(h * y)
            y += step


def gen(i):
    s1, s8, s7, s2 = set(), set(), set(), set()
    for N in N1:
        for t in range(-164, 165):
            solve(i, 1, N, t, s1)
    for N in N8:
        for t in range(-164, 165):
            solve(i, 2, N, t, s8)
    for N in N7:
        for t in range(-46, 47):
            solve(i, 7, 49 * N, t, s7)
    if i <= 23 and not NO2:
        for t in range(-1086499, 1086500):
            if t % 14 == 0:
                solve(i, 7, 98, t, s2)
    return s1 | s8 | s7 | s2, (len(s1), len(s8), len(s7), len(s2 - s7))


def brute_list(i):
    """every x < m tested directly against the list rules (no congruence solving)."""
    m = 7 << i
    out = set()
    for x in range(1, m):
        if x % 2 == 1 and x % 7:
            Z, Ns, B = x ** 3 % m, N1, 164
        elif x % 4 == 2 and (x // 2) % 7:
            Z, Ns, B = (x // 2) ** 3 % m, N8, 164
        elif x % 14 == 7:
            Z, Ns, B = 49 * (x // 7) ** 3 % m, N7, 46
        else:
            continue
        hit = False
        for N in Ns:
            r = N * Z % m
            if r <= B or m - r <= B:
                hit = True
                break
        if not hit and i <= 23 and not NO2 and x % 14 == 7:
            r = 2 * Z % m
            if r < 1086500 or m - r < 1086500:
                hit = True
        if hit:
            out.add(x)
    return out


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
        """positions p in [lo,hi] whose N_p (XII5 Lemma 1) is D or D-1; proposals only."""
        m, s, B, g = self.m, self.s, self.B, self.g
        n = m // g
        res = []
        for N in (D, D - 1):
            if not 0 <= N < m:
                continue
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

    def certify(self, side, l, nfirst=400, nspread=4000, nw=3000, nwtry=400):
        sq_lo, sq_hi = 2, l - 3
        ck_lo, ck_hi = (2, l - 5) if side == 1 else (-l, -1)
        span = ck_hi - ck_lo
        first = range(2, 2 + nfirst) if side == 1 else range(-1, -1 - nfirst, -1)
        spread = (ck_lo + (j * 104729 * span) // (nspread + 1) % (span + 1) for j in range(1, nspread + 1))
        for ks in (first, spread):
            for k in ks:
                D = self.cube(k)
                for p in self.square_pos(D, side, sq_lo, sq_hi):
                    if self.square(p, side) == D:
                        return ('sq', k, p)
        m, X = self.m, self.X
        cands = []
        for w in range(1, nw):
            c = X * w % m
            c = c - m if c > m // 2 else c
            cands.append((abs(c), w))
        cands.sort()
        for cabs, w in cands[:nwtry]:
            fl = (X * w) // m
            if X * w % m > m // 2:
                fl += 1
            target = (-fl) % m
            if w % 2 == 0:
                sols = lin(X * (w // 2) % m, target, m)
                if sols is None:
                    continue
                s0, st = sols
            else:
                sols = lin(X * w % m, target, m)
                if sols is None:
                    continue
                s0, st = 2 * sols[0], 2 * sols[1]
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


def check_cert(dg, side, cert, l):
    """independent recheck: windows and equality, labels by the binomial formula (no pow)."""
    m, b, X, x = dg.m, dg.b, dg.X, dg.x
    m2, m3 = m * m, m ** 3

    def cube(k):
        return b * (X * (1 + k * m + (k * (k - 1) // 2) * m2) % m3) // m3

    def square(p):
        return b * (side * x * x * (1 + (side * p - 1) * m) % m2) // m2

    def inwin(k):
        return 2 <= k <= l - 5 if side == 1 else -l <= k <= -1
    if cert[0] == 'sq':
        _, k, p = cert
        return inwin(k) and 2 <= p <= l - 3 and cube(k) == square(p)
    _, u, v = cert
    return u != v and inwin(u) and inwin(v) and cube(u) == cube(v)


def run(i):
    m = 7 << i
    E = ceil_frac(9 * m, 100)
    E2 = ceil_frac(92 * m, 1000)
    L, rowcounts = gen(i)
    L = sorted(L)
    stats = {'sq': 0, 'cc': 0}
    needL2, uncert, ccdig = [], [], []
    bymax = 0
    for x in L:
        dg = Digit(m, x)
        for side in (1, -1):
            c = dg.certify(side, E)
            if c is None:
                c = dg.certify(side, E, nfirst=2000, nspread=30000, nw=30000, nwtry=3000)
            if c is not None:
                assert check_cert(dg, side, c, E)
                stats[c[0]] += 1
                if c[0] == 'cc':
                    ccdig.append((x, side))
                continue
            c = dg.certify(side, E2, nfirst=2000, nspread=30000, nw=30000, nwtry=3000)
            if c is not None:
                assert check_cert(dg, side, c, E2)
                stats[c[0]] += 1
                needL2.append((x, side, c))
            else:
                uncert.append((x, side))
    print(f"i={i} listed={len(L)} rows(d1,d8,d7,(2)-only)={rowcounts} E={E} L'={E2} sq={stats['sq']} cc={stats['cc']} "
          f"needL'={needL2} uncertified_at_L'={uncert} cc_ends={len(ccdig)} "
          f"g4cc={sum(1 for x, s in ccdig if x % 4 == 2)} g7cc={sum(1 for x, s in ccdig if x % 14 == 7)} "
          f"hash={sum(x * 2654435761 for x in L) % 2**64}", flush=True)


def selftest():
    bad = tested = 0
    for i in (2, 3, 4, 5):
        m = 7 << i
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
                k = -j - 1
                if dc != b * (d.X * (1 + k * m + (k * (k - 1) // 2) * m * m) % m ** 3) // m ** 3:
                    bad += 1
                if j >= 2 and dg != b * (-x * x * (1 + (-j - 1) * m) % (m * m)) // (m * m):
                    bad += 1
    print("selftest labels tested", tested, "mismatches", bad, flush=True)


if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'selftest':
        selftest()
    elif cmd == 'gentest':
        i = int(sys.argv[2])
        NO2 = len(sys.argv) > 3
        a = gen(i)[0]
        bset = brute_list(i)
        print(f"gentest i={i}: generator {len(a)} brute {len(bset)} equal {a == bset}", flush=True)
    elif cmd == 'one':
        i, x, side, bound = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
        m = 7 << i
        l = ceil_frac(9 * m, 100) if bound == 'E' else ceil_frac(92 * m, 1000)
        dg = Digit(m, x)
        c = dg.certify(side, l, nfirst=20000, nspread=300000, nw=200000, nwtry=20000)
        print(f"one i={i} x={x} side={side} bound={bound} l={l}: {c} recheck {c is not None and check_cert(dg, side, c, l)}",
              flush=True)
    else:
        for i in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
            run(i)
