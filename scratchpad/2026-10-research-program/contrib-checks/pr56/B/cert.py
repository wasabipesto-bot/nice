"""Referee B, PR 56: own candidate generation from (3)/(6) and own certificates (a repeated label inside each
window), checked by direct modular exponentiation from the definitions.
usage: cert.py i [sample|all] [seed]
Labels (all from the definitions, b = m+1):
  cube  D(k)  = floor(b * (x^3 b^k mod m^3) / m^3): high digit j = k+1 after the point (k >= 0), low digit j = -k-1.
  square high digit p after the point: floor(b * (x^2 b^(p-1) mod m^2) / m^2)
  square low digit j >= 1 of x^2/m^2: floor(b * ((m^2 - x^2) b^-(j+1) mod m^2) / m^2), valid when the low digit 0 of
  -(m^2-x^2)/m^2 is < b-1 (no carry from the +1), checked.
Windows: low end J < E iff a repeat among square low digits 0..E-1 and cube low digits 0..E-1 (k in [-E,-1]);
high end K < E iff a repeat among square digits z2+1..E-3 and cube digits z3+1..E-4 (k in [z3, E-5]).
"""
import sys, random
from math import gcd


def v2(n):
    n = abs(n); c = 0
    while n % 2 == 0:
        n //= 2; c += 1
    return c


def cuberoot2(a, k):
    """odd y mod 2^k with y^3 = a mod 2^k (a odd), bit-by-bit Hensel lifting"""
    y = 1
    for j in range(1, k):
        if (y ** 3 - a) % (1 << (j + 1)):
            y += 1 << j
    assert (y ** 3 - a) % (1 << k) == 0
    return y


def csets():
    C1 = sorted({j // gcd(j, 9) for j in range(1, 18)})
    C8 = sorted({j // gcd(j, 9) for j in range(1, 144)})
    C9 = [3 * j for j in range(1, 18)]
    return C1, C8, C9


def solve(i, h, c, T, out):
    m = 9 << i
    for t in range(-T, T + 1):
        if t == 0 or v2(t) != v2(c):
            continue
        v = v2(c); k = i - v
        a = ((t >> v) * pow(c >> v, -1, 1 << k)) % (1 << k)
        r = cuberoot2(a, k) if k >= 1 else 1
        n = 0
        while True:
            y = r + n * (1 << k)
            n += 1
            if h * y >= m:
                break
            if y <= 0 or y % 2 == 0:
                continue
            if h != 3 and y % 3 == 0:
                continue
            if (c * y ** 3 - t) % m:
                continue
            out.add(h * y)


def gen(i):
    C1, C8, C9 = csets()
    out = set()
    for c in C1:
        solve(i, 1, c, 178, out)
    for c in C8:
        solve(i, 2, c, 178, out)
    for c in C9:
        solve(i, 3, c, 49, out)
    if i <= 26:
        solve(i, 3, 6, 1260999, out)
    return out


class Digit:
    def __init__(self, i, x):
        self.m = m = 9 << i
        self.b = m + 1
        self.E = (111 * m + 1249) // 1250
        self.x = x
        self.m2, self.m3 = m * m, m ** 3
        self.X = x ** 3
        self.binv3 = pow(self.b, -1, self.m3)
        b = self.b
        self.z2 = 0 if b * x * x // self.m2 else (1 if b * b * x * x // self.m2 else 2)
        self.z3 = 0
        while (b ** (self.z3 + 1) * self.X) // self.m3 == 0:
            self.z3 += 1
        R = self.m2 - x * x
        self.R = R
        d0 = self.b * ((R * pow(self.b, -1, self.m2)) % self.m2) // self.m2
        assert d0 < self.b - 1  # no carry into low square digits j >= 1

    def cube(self, k):
        e = pow(self.b, k, self.m3) if k >= 0 else pow(self.binv3, -k, self.m3)
        return self.b * ((self.X * e) % self.m3) // self.m3

    def sq_high(self, p):
        return self.b * ((self.x * self.x * pow(self.b, p - 1, self.m2)) % self.m2) // self.m2

    def sq_low(self, j):
        return self.b * ((self.R * pow(self.b, -(j + 1), self.m2)) % self.m2) // self.m2

    # proposals (affine square digits, derived in CHECK-B); every hit is re-verified by the direct labels above
    def sq_positions(self, V, side):
        m, x = self.m, self.x
        B, s = divmod(x * x, m)
        g = gcd(s, m)
        mg = m // g
        res = []
        for N in (V, V - 1):
            if side > 0:  # high p: N_p = B + (p-1)s mod m
                rhs = (N - B) % m
            else:  # low j: N_j = (j+1)s - B - 1 mod m
                rhs = (N + B + 1) % m
            if rhs % g:
                continue
            w = (rhs // g) * pow(s // g, -1, mg) % mg
            if side > 0:
                p = w + 1
                while p < max(2, self.z2 + 1):
                    p += mg
                if p <= self.E - 3:
                    res.append(p)
            else:
                j = (w - 1) % mg
                while j < 1:
                    j += mg
                if j <= self.E - 1:
                    res.append(j)
        return res

    def witness_sq(self, side, kmax=400):
        E = self.E
        if side > 0:
            ks = list(range(max(2, self.z3), min(E - 5, max(2, self.z3) + kmax) + 1))
        else:
            ks = list(range(-1, -min(E, kmax) - 1, -1))
        lo_, hi_ = (max(2, self.z3), E - 5) if side > 0 else (-E, -1)
        ks = ks + [lo_ + (hi_ - lo_) * n // 3001 for n in range(1, 3001)]
        for k in ks:
            V = self.cube(k)
            for p in self.sq_positions(V, side):
                sv = self.sq_high(p) if side > 0 else self.sq_low(p)
                if sv == V:
                    return ('cs', k, p)
        return None

    def witness_cc(self, side, emax=150, rho=150):
        """cube-cube pairs u < v near reflection: X e (u+v-1)/2 = small mod m"""
        m, X, E = self.m, self.X, self.E
        lo, hi = (max(2, self.z3), E - 5) if side > 0 else (-E, -1)
        for e in range(1, emax + 1):
            G = gcd(X * e, 2 * m)
            M2 = 2 * m // G
            for r in range(-rho, rho + 1):
                if (2 * r) % G:
                    continue
                S0 = ((2 * r) // G) * pow((X * e) // G, -1, M2) % M2
                # S = u + v - 1 = 2u + e - 1; u in [lo, hi - e]
                Smin, Smax = 2 * lo + e - 1, 2 * (hi - e) + e - 1
                n0 = -((S0 - Smin) // M2)
                cnt = 0
                S = S0 + n0 * M2
                while S <= Smax and cnt < 12:
                    if (S + 1 - e) % 2 == 0:
                        u = (S + 1 - e) // 2
                        v = u + e
                        if lo <= u and v <= hi and self.cube(u) == self.cube(v):
                            return ('cc', u, v)
                    S += M2
                    cnt += 1
        return None


def certify(i, x):
    d = Digit(i, x)
    ws = []
    for side in (1, -1):
        w = d.witness_sq(side) or d.witness_cc(side)
        ws.append(w)
    return ws


if __name__ == '__main__':
    i = int(sys.argv[1])
    mode = sys.argv[2] if len(sys.argv) > 2 else 'sample'
    m = 9 << i
    cands = gen(i)
    print('i', i, 'candidates', len(cands), 'contains m-3', (m - 3) in cands, flush=True)
    xs = sorted(cands - {m - 3})
    special = [x for x in (m // 3 - 2, m // 3 + 2, 2 * m // 3 - 2, 2 * m // 3 + 2, m - 2) if x in cands]
    if mode == 'sample':
        random.seed(int(sys.argv[3]) if len(sys.argv) > 3 else i)
        xs = sorted(set(random.sample(xs, min(len(xs), int(sys.argv[4]) if len(sys.argv) > 4 else 300))) | set(special))
    elif mode == 'count':
        sys.exit(0)
    fails = 0; ncc = 0
    for x in xs:
        ws = certify(i, x)
        for w in ws:
            if w is None:
                fails += 1
            elif w[0] == 'cc':
                ncc += 1
        if None in ws or x in special:
            print('x', x, ws, flush=True)
    print('i', i, 'tested', len(xs), 'ends without witness', fails, 'cube-cube witnesses', ncc, 'special in list', special)
