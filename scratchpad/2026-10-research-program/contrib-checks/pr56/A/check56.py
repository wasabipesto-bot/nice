"""Referee A, PR 56: own generation of the necessary list (sections 2-3 of PROOF.md) by 2-adic bit lifting + CRT,
and own disposal of every listed digit except m-3 by an exact certificate for each end.

usage: python3 check56.py selftest
       python3 check56.py gen i [listfile]          (writes the sorted list)
       python3 check56.py dispose i [listfile]      (generates, disposes of every digit, prints counts)
Labels are computed from the definitions:
  high cube   digit j >= 1 of (x/m)^3  at k = j-1:  floor(b * (X * b^k mod m^3) / m^3)
  low cube    digit j >= 0 of b-adic -X/m^3 at k = -j-1: same formula with b^k = modular inverse power
  high square digit p >= 1 of (x/m)^2:  floor(b * (x^2 b^(p-1) mod m^2) / m^2)
  low square  digit p >= 2 of b-adic x^2/m^2 = digit p of -(m^2-x^2)/m^2: floor(b * ((m^2-x^2) b^(-p-1) mod m^2)/m^2)
(the formulas are tested against long division / b-adic division in `selftest`).
Windows for length E: high: squares p in [2, E-3], cubes k in [2, E-5]; low: squares p in [2, E-3] (subset of
0..E-1), cubes k in [-E, -1]."""
import sys
from math import gcd

def centred(v, m):
    v %= m
    return v - m if v > m // 2 else v

def odd_cube_root_mod_2pow(a, e):
    """unique odd y mod 2^e with y^3 = a (a odd), by bit lifting (cubing permutes odd residues mod 2^k)."""
    if e <= 0:
        return 0
    y = 1
    for k in range(2, e + 1):
        mod = 1 << k
        if (y * y * y - a) % mod:
            y += 1 << (k - 1)
        assert (y * y * y - a) % mod == 0
    return y % (1 << e)

def solve_rows(i, h, c, t, out):
    """all x = h*y with 0 < x < m, y odd (and 3 !| y if h in (1,2)), c*y^3 = t (mod m)."""
    m = 9 << i
    f = c & -c
    if t % f or (t // f) % 2 == 0:
        return  # v2(c y^3) = v2(c) exactly (f < 2^i), so v2(t) must equal v2(c)
    e = i - (f.bit_length() - 1)
    a = (t // f) * pow(c // f, -1, 1 << e) % (1 << e)
    r = odd_cube_root_mod_2pow(a, e)
    lifts2 = [r + j * (1 << e) for j in range(f)]
    res9 = [z for z in range(9) if (c * z ** 3 - t) % 9 == 0 and (h == 3 or z % 3)]
    M2 = 1 << i
    inv = pow(M2, -1, 9)
    for y2 in lifts2:
        for z in res9:
            y = y2 + M2 * ((z - y2) * inv % 9)  # y mod m
            assert y % 2 == 1 and (c * y ** 3 - t) % m == 0
            if 0 < h * y < m:
                out.add(h * y)

def gen(i):
    out = set()
    N1 = sorted({j // gcd(j, 9) for j in range(1, 18)})
    N2 = sorted({j // gcd(j, 9) for j in range(1, 144)})
    for N in N1:
        for t in range(-178, 179):
            solve_rows(i, 1, N, t, out)
    for N in N2:
        for t in range(-178, 179):
            solve_rows(i, 2, N, t, out)
    for N in range(1, 18):
        for t in range(-49, 50):
            solve_rows(i, 3, 3 * N, t, out)
    if i <= 26:
        for t in range(-1260999, 1261000):
            if t % 4 == 2:
                solve_rows(i, 3, 6, t, out)
    return out

class Digit:
    def __init__(self, i, x):
        self.m = m = 9 << i
        self.b = m + 1
        self.E = -(-888 * m // 10000)
        self.x = x
        self.X = x ** 3
        self.m2, self.m3 = m * m, m ** 3
        self.s = x * x % m
        self.q2 = x * x // m
        self.g = gcd(self.s, m)

    def cube(self, k):
        return self.b * (self.X * pow(self.b, k, self.m3) % self.m3) // self.m3

    def square(self, p, side):
        if side == 1:
            return self.b * (self.x * self.x * pow(self.b, p - 1, self.m2) % self.m2) // self.m2
        return self.b * ((self.m2 - self.x * self.x) * pow(self.b, -p - 1, self.m2) % self.m2) // self.m2

    def square_pos(self, D, side):
        """the square position p >= 2 with label D (smallest in its class), from XII5 Lemma 1 (only a proposal)."""
        m, s, q2, g = self.m, self.s, self.q2, self.g
        if side == 1:
            l = (D + s) % self.b
            if l == m:
                return None
            rhs = (l - q2) % m
        else:
            l = (D - s - 1) % self.b
            if l == m:
                return None
            rhs = (l + q2 + 1) % m
        if rhs % g:
            return None
        n = m // g
        p = (rhs // g) * pow(s // g, -1, n) % n if n > 1 else 0
        while p < 2:
            p += n
        return p

    def window(self, side):
        return (2, self.E - 5) if side == 1 else (-self.E, -1)

    def certify(self, side):
        lo, hi = self.window(side)
        span = hi - lo
        from itertools import chain
        ks = chain(range(2, 2 + 300) if side == 1 else range(-1, -301, -1),
                   (lo + (j * 7919 * span) // 3001 % (span + 1) for j in range(1, 3001)))
        for k in ks:
            D = self.cube(k)
            p = self.square_pos(D, side)
            if p is not None and 2 <= p <= self.E - 3 and self.square(p, side) == D:
                return ('sq', k, p)
        # cube-cube pairs u < v = u + w with small phase difference
        m, X = self.m, self.X
        ws = sorted((abs(centred(X * w, m)), w) for w in range(1, 2000))
        for dabs, w in ws[:300]:
            d0 = centred(X * w, m)
            if abs(d0) * 3 > m:
                break
            a = ((d0 - X * w) // m) % m  # need A = X w sigma / 2 = a (mod m), sigma = 2u + w - 1
            if w % 2 == 0:
                c, par = (X * w // 2) % m, 1  # sigma odd
                sols = self._lin(c, a, m)
                cand = sols
            else:
                c = X * w % m  # sigma = 2 tau
                sols = self._lin(c, a, m)
                cand = None if sols is None else (2 * sols[0], 2 * sols[1])
            if cand is None:
                continue
            s0, step = cand
            # sigma = 2u + w - 1 with lo <= u and u + w <= hi
            smin, smax = 2 * lo + w - 1, 2 * (hi - w) + w - 1
            if w % 2 == 0 and step % 2 == 0 and s0 % 2 == 0:
                continue
            first = s0 + ((smin - s0 + step - 1) // step) * step
            tries = 0
            sig = first
            while sig <= smax and tries < 40:
                if (sig - w + 1) % 2 == 0:
                    u = (sig - w + 1) // 2
                    if lo <= u and u + w <= hi and self.cube(u) == self.cube(u + w):
                        return ('cc', u, u + w)
                    tries += 1
                sig += step
        return None

    @staticmethod
    def _lin(c, a, m):
        g = gcd(c, m)
        if a % g:
            return None
        n = m // g
        return ((a // g) * pow(c // g, -1, n) % n if n > 1 else 0, n)

def selftest():
    """label formulas against long division (high) and b-adic division (low), several small m, all x."""
    from fractions import Fraction
    bad = 0
    for i in (3, 4, 5):
        m = 9 << i
        b = m + 1
        for x in range(1, m):
            d = Digit(i, x)
            # high: long division of x^2/m^2 and x^3/m^3
            r2, r3 = x * x, x ** 3
            for j in range(1, 30):
                r2 *= b; dig2, r2 = divmod(r2, m * m)
                r3 *= b; dig3, r3 = divmod(r3, m ** 3)
                if dig2 != d.square(j, 1) or dig3 != d.cube(j - 1):
                    bad += 1
            # low: b-adic digits of x^2/m^2 and of -x^3/m^3
            A, Q = x * x, m * m
            B_, Q3 = -x ** 3, m ** 3
            for j in range(0, 30):
                dg = A * pow(Q, -1, b) % b
                A = (A - dg * Q) // b
                dc = B_ * pow(Q3, -1, b) % b
                B_ = (B_ - dc * Q3) // b
                if j >= 2 and dg != d.square(j, -1):
                    bad += 1
                if dc != d.cube(-j - 1):
                    bad += 1
    print("selftest mismatches:", bad)

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'selftest':
        selftest()
        sys.exit()
    i = int(sys.argv[2])
    m = 9 << i
    L = sorted(gen(i))
    print(f"i={i} m={m} listed={len(L)} hash={sum(x * 2654435761 for x in L) % 2**64} m-3 in list: {(m - 3) in L}", flush=True)
    if len(sys.argv) > 3:
        with open(sys.argv[3], 'w') as fh:
            fh.write("\n".join(map(str, L)) + "\n")
    if mode == 'dispose':
        stats = {'sq': 0, 'cc': 0}
        fails = []
        samples = []
        for n, x in enumerate(L):
            if x == m - 3:
                continue
            d = Digit(i, x)
            for side in (1, -1):
                c = d.certify(side)
                if c is None:
                    fails.append((x, side))
                    continue
                stats[c[0]] += 1
                if n % 997 == 0 or c[0] == 'cc' and len(samples) < 60:
                    samples.append((x, side, c))
        print(f"i={i} tested digits={len(L) - 1} ends certified: square-cube {stats['sq']}, cube-cube {stats['cc']}; "
              f"FAILED ends: {len(fails)} {fails[:20]}", flush=True)
        for sm in samples[:80]:
            print("sample", *sm)
