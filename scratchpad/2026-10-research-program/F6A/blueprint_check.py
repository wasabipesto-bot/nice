# BLUEPRINT-F6A: every statement of the scratch package tested on exact integers.
# Usage: python3 -I blueprint_check.py SECTIONS [k ...]     SECTIONS a string of letters from ABCDEFGH
#   A  Arith (generic lemmas, random / exhaustive small instances)
#   B  Prefix (abstract random instances of the relation package, and the real members)
#   C  Params (structure facts for every k with Side k; size facts for 36 <= k <= KMAX)
#   D  Inj (abstract injectivity lemmas, random instances, with controls)
#   E  Expand (real digits of n^2, n^3 of the root at small k)          [k list; default 14 15 18 19]
#   F  Length (root in I_b, positions below the lengths)                 [k list]
#   G  Count (families injective, disjoint, cards) at small k with Side and Big; band samples for k >= 36
#   H  Main (the final statement on the small members: G subset of the letters, |G| <= D)
# Each lemma name printed is the name of the Lean statement in F6A/scratch-6a-snapshot/F6A/*.lean.
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from f6a_lib import *

secs = sys.argv[1] if len(sys.argv) > 1 else "ABCD"
klist = [int(x) for x in sys.argv[2:]]
KMAX = 620
rng = random.Random(20261214)
t00 = time.time()
FAIL = [0]

def report(name, n, bad, extra=""):
    FAIL[0] += bad
    print(f"[{name}] instances {n}, failures {bad}{(' ; ' + extra) if extra else ''}", flush=True)

# ---------------------------------------------------------------- mirrors of the Lean definitions
def cdig(p, y, l):
    Y = y % p
    return Y + (1 if p ** 3 <= p * p * Y + (p + 1) * l else 0)

def sdig(p, y, l):
    Y = y % p
    return Y + (1 if p * p <= p * Y + (p + 1) * l else 0)

class K(Par):
    """Par plus the objects of Defs.lean that the digit formulas and the count use."""
    def __init__(self, k):
        super().__init__(k)
        m = self.m
        self.st = m + 2 * self.D
        self.y10 = nsub(2 * self.z + nsub(self.s, 1) * self.st + m, 1)
        self._rC = self._rS = None
    @property
    def rowsC(self):
        m = self.m
        if self._rC is None:
            self._rC = [r for r in range(m) if r + 12 < m and (r + self.rho1) % m + 12 < m and (r + self.rho2) % m + 12 < m]
        return self._rC
    @property
    def rowsS(self):
        m = self.m
        if self._rS is None:
            self._rS = [r for r in range(m) if r + 8 < m and (r + self.rho1) % m + 8 < m]
        return self._rS
    @property
    def B(self): return 1 << (self.k * self.m)
    # digit formulas
    def yT0(self, i, r): return self.a - 2 * i + r * self.v0 + choose2(r)
    def lT0(self, r): return 1 + self.p * (self.v0 + r)
    def yT1(self, i, r): return self.d + i - r * (self.v0 + self.v2) - 2 * choose2(r)
    def lT1(self, r): return nsub(nsub(self.p ** 2, 2), self.p * (self.v0 + self.v2 + 2 * r))
    def yT2(self, i, r): return self.c + i + r * self.v2 + choose2(r)
    def lT2(self, r): return 1 + self.p * (self.v2 + r)
    def yS0(self, i, r): return 2 * self.h + i * self.st + r
    def yS1(self, i, r): return self.y10 - i * self.st - r
    def fS0(self, x): return sdig(self.p, self.yS0(*x), 1)
    def fS1(self, x): return sdig(self.p, self.yS1(*x), self.p - 1)
    def fT0(self, x): return cdig(self.p, self.yT0(*x), self.lT0(x[1]))
    def fT1(self, x): return cdig(self.p, self.yT1(*x), self.lT1(x[1]))
    def fT2(self, x): return cdig(self.p, self.yT2(*x), self.lT2(x[1]))
    def posC(self, a, i, r): return nsub(nsub(nsub(3 * self.s, a * self.s + i) * self.m, 1), r)
    def posS(self, a, i, r): return nsub(nsub(nsub(2 * self.s, a * self.s + i) * self.m, 1), r)
    # phases
    def PhiT0(self, i, r): return 3 * self.a - 6 * i + (r // 4) * self.e0 + 3 * (r % 4) * self.v0 + 3 * choose2(r)
    def PhiT2(self, i, r): return 3 * self.c + 3 * i + (r // 4) * self.e2 + 3 * (r % 4) * self.v2 + 3 * choose2(r)
    def PhiT1(self, i, r):
        return (self.p - 3 * self.a - 3 * self.c + self.V ** 2 - 9 * self.s - 3 + 3 * i - (r // 2) * self.e1
                - 3 * (r % 2) * (self.v0 + self.v2) - 6 * choose2(r))
    def PhiS0(self, i, r): return 2 * self.v0 + i * self.m + 3 * r
    def PhiS1(self, i, r): return self.E - 2 * self.v2 - i * self.m - 3 - 3 * r
    # bands
    def bS1lo(self): return -2 * self.v2 - 2 * self.m
    def bS1hi(self): return self.E - 2 * self.v2
    def bT1hi(self): return self.p - 3 * self.a - 3 * self.c + self.V ** 2 - 6 * self.s - 3 - 3 * (self.v0 + self.v2)
    def bS0lo(self): return 2 * self.v0
    def bS0hi(self): return 2 * self.v0 + self.E + 2 * self.m
    def bT0lo(self, q): return 3 * self.a + 3 * q * self.v0 - 6 * self.s
    def bT0hi(self, q): return 3 * self.a + 3 * q * self.v0 + (self.m // 4) * (self.e0 + 6 * self.m)
    def bT2lo(self, q): return 3 * self.c + 3 * q * self.v2
    def bT2hi(self, q): return 3 * self.c + 3 * q * self.v2 + 3 * self.s + (self.m // 4) * (self.e2 + 6 * self.m)
    def cutA(self): return self.bS1hi() + 1
    def cutBlo(self): return self.bT2hi(1) + 1
    def cutBhi(self): return self.bT0lo(2) - 4
    def selT1(self, x):
        i, r = x
        if r % 2 == 1: return self.cutA() <= self.PhiT1(i, r)
        return self.cutBlo() <= self.PhiT1(i, r) <= self.cutBhi()
    def lowT1(self, q):
        return (self.p - 3 * self.a - 3 * self.c + self.V ** 2 - 9 * self.s - 3 - 3 * q * (self.v0 + self.v2)
                - (self.m // 2) * (self.e1 + 6 * self.m))
    def highT1(self): return self.p - 3 * self.a - 3 * self.c + self.V ** 2 - 6 * self.s - 6
    def Lam(self):
        tn = lambda x: max(x, 0)
        return tn(self.cutA() - self.lowT1(1)) + tn(self.cutBlo() - self.lowT1(0)) + tn(self.highT1() - self.cutBhi())
    # hypothesis bundles
    def Side(self):
        k = self.k
        return (12 <= k and k % 4 != 0 and self.gam * 2 ** nsub(k, self.j) < self.p and 2 <= self.s
                and self.V <= self.v0 and self.v0 + self.v2 + 2 * self.m <= self.p and self.E + 3 <= self.L
                and self.cstar + self.s + 1 <= 2 ** k)
    def Big(self):
        m, s, p = self.m, self.s, self.p
        return (m % 4 == 0 and 0 <= self.e2 and s <= self.e0 + 30 and s <= self.e1 + 30 and s <= self.e2 + 66
                and m * (self.e0 + 12 * m) + 24 * s < p and self.E + 3 * m < p
                and self.bT1hi() < self.bS0lo() and self.bS0hi() < self.bT0lo(1) and self.bT0hi(1) < self.bT2lo(1)
                and self.cutA() <= self.bT1hi() and self.cutBlo() <= self.cutBhi() + 3
                and self.bT0hi(2) < self.bT2lo(2) and self.bT2hi(2) < self.bS1lo() + p
                and self.bT0hi(2) + 3 * self.v0 + 3 * m + 3 <= p)
    def HeadOK(self):
        k, c, p = self.k, self.cstar, self.p
        if k % 4 == 1: return 2 <= c and (c + 2) ** 3 <= 2 ** k
        if k % 4 == 3: return (c + 2) ** 2 <= 2 ** k and 2 ** (7 * k) <= c ** 3 * p ** 6 and (c + 2) ** 3 <= 2 ** (2 * k)
        return 2 ** (5 * k) <= c ** 2 * p ** 4 and c + 2 <= 2 ** k and 2 ** (7 * k) <= c ** 3 * p ** 6 and (c + 2) ** 3 <= 2 ** (2 * k)
    def band_order(self):
        seq = [self.bS1lo(), self.bS1hi(), self.cutA(), self.bT1hi(), self.bS0lo(), self.bS0hi(), self.bT0lo(1),
               self.bT0hi(1), self.bT2lo(1), self.bT2hi(1), self.cutBlo(), self.cutBhi() + 3, self.bT0lo(2),
               self.bT0hi(2), self.bT2lo(2), self.bT2hi(2), self.bS1lo() + self.p]
        return all((seq[i] <= seq[i + 1]) if i % 2 == 0 else (seq[i] < seq[i + 1]) for i in range(16))
    def IS(self): return [(i, r) for i in range(self.s) for r in self.rowsS]
    def IT02(self): return [(i, r) for i in range(self.s) for r in self.rowsC if r % 4 in (1, 2)]
    def IT1all(self): return [(i, r) for i in range(self.s) for r in self.rowsC if r >= 1]
    def IT1(self): return [x for x in self.IT1all() if self.selT1(x)]

def polymul(f, g):
    out = [0] * (len(f) + len(g) - 1)
    for i, x in enumerate(f):
        if x:
            for j, y in enumerate(g):
                out[i + j] += x * y
    return out

def kronpow(A, e, M):
    """coefficients of A(X)^e mod M for nonnegative A (Kronecker substitution)."""
    n = len(A)
    sh = e * max(max(A).bit_length(), 1) + e * n.bit_length() + 8
    X = 0
    for i, ci in enumerate(A):
        X += ci << (sh * i)
    Y = X ** e
    mask = (1 << sh) - 1
    return [((Y >> (sh * i)) & mask) % M for i in range(e * (n - 1) + 1)]

def pre(f, B, t):
    return sum((f[nu] if nu < len(f) else 0) * B ** (t - nu) for nu in range(t + 1))

# ================================================================= A
if 'A' in secs:
    # dig_of_approx
    n = bad = 0
    for _ in range(40000):
        b = rng.randint(2, 30); Q = rng.randint(1, 400); i = rng.randint(0, 5); Z = rng.randint(0, 5000)
        N = (Z * b ** (i + 1) + rng.randint(-b ** i + 1, b ** i - 1)) // Q + rng.randint(-1, 1)
        if N < 0 or (b * Z) % Q == 0: continue
        if not (Q * N < Z * b ** (i + 1) + b ** i and Z * b ** (i + 1) < Q * N + b ** i): continue
        n += 1; bad += ((N // b ** i) % b != b * (Z % Q) // Q)
    report("dig_of_approx", n, bad)
    n = bad = 0
    for m in range(0, 40):
        for k in range(0, 40):
            n += 2
            bad += ((m + 1) ** k - (1 + k * m)) % max(m * m, 1) != 0 if m else 0
            bad += ((m + 1) ** k - (1 + k * m + choose2(k) * m * m)) % max(m ** 3, 1) != 0 if m else 0
    report("pow_b_mod_sq, pow_b_mod_cube", n, bad)
    # cube_floor, sq_floor: exhaustive for small p
    n = bad = 0
    for p in range(2, 9):
        for x in range(p ** 3):
            for l in range(p * p):
                if (x - l) % (p * p) != 0: continue
                y0 = (x - l) // (p * p)
                for y in (y0, y0 + p, y0 - 3 * p):
                    n += 1; bad += ((p + 1) * x // p ** 3 != cdig(p, y, l))
    report("cube_floor", n, bad)
    n = bad = 0
    for p in range(2, 40):
        for x in range(p * p):
            for l in range(p):
                if (x - l) % p != 0: continue
                y0 = (x - l) // p
                for y in (y0, y0 + p, y0 - 2 * p):
                    n += 1; bad += ((p + 1) * x // (p * p) != sdig(p, y, l))
    report("sq_floor", n, bad)
    # control: cube_floor without l < p^2
    n = bad = 0
    for p in range(2, 7):
        for x in range(p ** 3):
            for l in range(p * p, 2 * p * p):
                for y in range(p):
                    if (x - l - p * p * y) % p ** 3 == 0:
                        n += 1; bad += ((p + 1) * x // p ** 3 != cdig(p, y, l))
    print(f"   control cube_floor with p^2 <= l < 2p^2 (hypothesis hl dropped): {bad} of {n} fail")
    # cdig_inj, sdig_inj, cdig_near, cdig_nocarry, cdig_lt, cdig_phase, sdig_phase, sdig_top
    n = [0] * 8; bad = [0] * 8
    for p in range(1, 13):
        for l in range(0, p * p + 3):
            vals = [cdig(p, y, l) for y in range(p)]
            n[0] += 1; bad[0] += (len(set(vals)) != p)                       # cdig_inj: injective in y mod p
            for y in range(-p, 2 * p):
                Y = y % p
                n[3] += 1
                if p * p * Y + (p + 1) * l < p ** 3: bad[3] += (cdig(p, y, l) != Y)      # cdig_nocarry
                n[4] += 1; bad[4] += (cdig(p, y, l) > p)                                 # cdig_lt
                c = cdig(p, y, l) - Y
                n[5] += 1; bad[5] += not (0 <= c <= 1 and (3 * cdig(p, y, l) - 3 * y - 3 * c) % p == 0)   # cdig_phase
        for l in range(0, p + 3):
            vals = [sdig(p, y, l) for y in range(p)]
            n[1] += 1; bad[1] += (len(set(vals)) != p)                       # sdig_inj
            for y in range(-p, 2 * p):
                c = sdig(p, y, l) - y % p
                n[6] += 1; bad[6] += not (0 <= c <= 1 and (3 * sdig(p, y, l) - 3 * y - 3 * c) % p == 0)   # sdig_phase
        if p >= 2:
            for y in range(-p, 2 * p):
                n[7] += 1; bad[7] += (sdig(p, y, p - 1) != (0 if y % p == 0 else y % p + 1))    # sdig_top
    for p in range(1, 8):
        for l in range(0, p * p + 2):
            for l2 in range(0, p * p + 2):
                for y in range(p):
                    for y2 in range(p):
                        if cdig(p, y, l) == cdig(p, y2, l2):
                            n[2] += 1
                            ok = (y == y2) or (y == y2 + 1 and cdig(p, y, l) == y) or (y2 == y + 1 and cdig(p, y2, l2) == y2)
                            bad[2] += (not ok)
    for nm, a_, b_ in zip(["cdig_inj", "sdig_inj", "cdig_near", "cdig_nocarry", "cdig_lt", "cdig_phase", "sdig_phase", "sdig_top"], n, bad):
        report(nm, a_, b_)
    # phase_sep
    n = bad = 0
    for p in range(1, 30):
        for d in range(0, p + 1):
            for d2 in range(0, p + 1):
                for _ in range(6):
                    Phi = 3 * d + p * rng.randint(-3, 3); Phi2 = 3 * d2 + p * rng.randint(-3, 3)
                    if Phi < Phi2 < Phi + p:
                        n += 1; bad += (d == d2)
    report("phase_sep", n, bad)
    # card_phase_le
    n = bad = 0; worst = 0
    for _ in range(3000):
        p = rng.randint(1, 40); N = rng.randint(1, p)
        ys = rng.sample(range(p), N)
        y = [v + p * rng.randint(-2, 2) for v in ys]                # injective mod p
        Phi = [3 * v + p * rng.randint(-2, 2) for v in y]
        u = rng.randint(-3 * p, 3 * p); L = rng.randint(0, 2 * p)
        cnt = sum(1 for f in Phi if u <= f < u + L)
        n += 1; bad += (cnt > 3 * L)
        if L: worst = max(worst, cnt / L)
    for p in (3, 6, 9, 12, 30):              # the bound 3 L is attained when 3 | p
        y = [1, 1 + p // 3, 1 + 2 * p // 3]; Phi = [3, 3, 3]
        assert len(set(v % p for v in y)) == 3 and all((3 * a_ - f) % p == 0 for a_, f in zip(y, Phi))
        cnt = sum(1 for f in Phi if 3 <= f < 4); n += 1; bad += (cnt > 3); worst = max(worst, cnt / 1)
    report("card_phase_le", n, bad, f"largest count/L met {worst:.2f} (bound 3, attained when 3 | p)")
    # split_sum
    n = bad = 0
    for _ in range(4000):
        b = rng.randint(2, 6); nn = rng.randint(0, 8); Y = rng.randint(0, 12); w = rng.randint(0, 4)
        c = [rng.randint(0, 50) for _ in range(nn)]
        pi = []
        for _ in range(nn):
            if rng.random() < 0.5 or Y - w - 1 < 0: pi.append(Y + rng.randint(0, 6))
            else: pi.append(rng.randint(0, Y - w - 1))
        tot = sum(c[v] * b ** pi[v] for v in range(nn))
        hi = sum(c[v] * b ** (pi[v] - Y) for v in range(nn) if Y <= pi[v])
        R = tot - b ** Y * hi
        n += 1; bad += not (R >= 0 and R * b ** (w + 1) <= b ** Y * sum(c))
    report("split_sum", n, bad)
    # window
    n = bad = 0
    for m in range(1, 14):
        for r in range(0, m):
            for w in range(0, m):
                for pi0 in range(0, 3 * m):
                    if (r + pi0) % m + w >= m: continue
                    for M in range(1, 5):
                        if r > M * m: continue
                        for j in range(0, 6):
                            Y = M * m - r; pos = pi0 + j * m
                            n += 1; bad += not (Y <= pos or pos + w < Y)
    report("window", n, bad)

# ================================================================= B
def abstract_rel_instance():
    """random integers satisfying the relation package Rel (not derived from any k)."""
    from math import gcd
    while True:
        p = rng.randint(4, 60); s = rng.randint(2, 6); J = rng.choice([1, 2])
        three = rng.random() < 0.4
        if three: p = 3 * rng.randint(2, 20)
        D = rng.randint(-p, p); m = J * p - 3 * D
        if m < 1 or m > 200: continue
        h = rng.randint(-p, p); kap0 = rng.randint(-1, 2); v0 = 3 * h - kap0 * p
        Vs = [V for V in range(p) if (m * V + D * (2 * V - s * m) + 3) % p == 0]
        if not Vs: continue
        if three:
            Vs = [V for V in Vs if V % 3 == 0]
            if not Vs: continue
        V = rng.choice(Vs) + p * rng.randint(-1, 1)
        v2 = v0 - V
        ks = [q for q in range(-4, 8) if (q * p - v2 - m) % 3 == 0]
        if not ks: continue
        kap2 = rng.choice(ks); z = (kap2 * p - v2 - m) // 3
        a = rng.randint(-p, 2 * p); c = rng.randint(-p, 2 * p); beta = rng.randint(-p, 2 * p)
        if three:        # make the three numerators divisible by 3, as for even k
            a += (kap0 - a) % 3
            beta += (-2 - m * v0 - J - beta) % 3
            c += (1 - s - kap2 - m * v2 - beta - c) % 3
        rhs0 = a - kap0 - 3 * h * h
        rhss = 1 - s - kap2 - m * v2 - beta - c + 3 * z * z
        rhsi = lambda i: -2 - m * v0 - beta - J - 6 * h * D - 3 * (i - 1) * D * D
        def solve(rhs):
            sol = [t for t in range(p) if (3 * t - rhs) % p == 0]
            return (rng.choice(sol) + p * rng.randint(-1, 1)) if sol else None
        T = [solve(rhs0)] + [solve(rhsi(i)) for i in range(1, s)] + [solve(rhss)]
        if any(t is None for t in T): continue
        B = 1 + m * p + beta * p * p + p ** 3 * rng.randint(-2, 2)
        return dict(p=p, m=m, s=s, h=h, z=z, D=D, J=J, kap0=kap0, kap2=kap2, v0=v0, v2=v2, a=a, c=c, beta=beta, T=T, B=B)

def check_prefix(I, n, bad, names):
    p, m, s, h, z, D = I['p'], I['m'], I['s'], I['h'], I['z'], I['D']
    T = I['T']; B = I['B']; v0, v2, a, c = I['v0'], I['v2'], I['a'], I['c']
    Hc = lambda i: h if i == 0 else (D if i < s else (z if i == s else 0))
    Ac = lambda i: (1 if i == 0 else 0) - (1 if i == s else 0) + p * Hc(i) + p * p * (T[i] if i <= s else 0)
    Hpoly = [Hc(i) for i in range(s + 1)]
    Hhat = [Hc(i) + p * T[i] for i in range(s + 1)]
    A = [Ac(i) for i in range(s + 1)]
    if I.get('big'):
        M3 = p ** 3
        A3 = kronpow(A, 3, M3); A2 = kronpow(A, 2, p * p); H2 = kronpow(Hpoly, 2, p ** 4)
    else:
        A2 = polymul(A, A); A3 = polymul(A2, A); H2 = polymul(Hpoly, Hpoly)
    co = lambda f, nu: f[nu] if 0 <= nu < len(f) else 0
    def H2f(nu):
        if nu == 0: return h * h
        if nu < s: return 2 * h * D + (nu - 1) * D * D
        if nu == s: return 2 * h * z + (s - 1) * D * D
        if nu < 2 * s: return 2 * z * D + (2 * s - 1 - nu) * D * D
        if nu == 2 * s: return z * z
        return 0
    for nu in range(3 * s + 3):
        n[0] += 1; bad[0] += (co(H2, nu) != H2f(nu))                                           # coeff_H2
        pred = ((1 if nu == 0 else 0) - (3 if nu == s else 0) + (3 if nu == 2 * s else 0) - (1 if nu == 3 * s else 0)
                + 3 * p * (co(Hhat, nu) - 2 * (co(Hhat, nu - s) if s <= nu else 0) + (co(Hhat, nu - 2 * s) if 2 * s <= nu else 0))
                + 3 * p * p * (co(H2, nu) - (co(H2, nu - s) if s <= nu else 0)))
        n[1] += 1; bad[1] += ((co(A3, nu) - pred) % p ** 3 != 0)                               # coeff_A3
        pred = ((1 if nu == 0 else 0) - (2 if nu == s else 0) + (1 if nu == 2 * s else 0)
                + 2 * p * (co(Hpoly, nu) - (co(Hpoly, nu - s) if s <= nu else 0)))
        n[2] += 1; bad[2] += ((co(A2, nu) - pred) % (p * p) != 0)                              # coeff_A2
    d = -a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ** 2 + 3 * (s - 1) * D * D
    M3 = p ** 3; w = 0
    for t in range(3 * s):
        w = (w * B + co(A3, t)) % M3
        a_, i = divmod(t, s)
        if a_ == 0: pred = 1 + p * v0 + p * p * (a - 2 * i)
        elif a_ == 1: pred = -2 - p * (v0 + v2) + p * p * (d + 1 + i)
        else: pred = 1 + p * v2 + p * p * (c + i)
        n[3 + a_] += 1; bad[3 + a_] += ((w - pred) % M3 != 0)                                  # cube_prefix0/1/2
    M2 = p * p; w = 0
    for t in range(2 * s):
        w = (w * B + co(A2, t)) % M2
        a_, i = divmod(t, s)
        pred = 1 + p * (2 * h + i * (m + 2 * D)) if a_ == 0 else -1 + p * (2 * z + (s - 1) * (m + 2 * D) + m - i * (m + 2 * D))
        n[6] += 1; bad[6] += ((w - pred) % M2 != 0)                                            # sq_prefix
    n[7] += 1; bad[7] += ((3 * d - (-3 * a - 3 * c + (v0 - v2) ** 2 - 9 * s - 3)) % p != 0)       # three_d

if 'B' in secs:
    names = ["coeff_H2", "coeff_A3", "coeff_A2", "cube_prefix0", "cube_prefix1", "cube_prefix2", "sq_prefix", "three_d"]
    n = [0] * 8; bad = [0] * 8; p3 = 0
    for _ in range(600):
        I = abstract_rel_instance(); p3 += (I['p'] % 3 == 0)
        check_prefix(I, n, bad, names)
    print(f"   abstract instances of Rel: 600 random (p in [4, 60], {p3} with 3 | p, s in [2, 6]; T, h, z, D of either sign)")
    for nm, a_, b_ in zip(names, n, bad): report(nm + " (abstract)", a_, b_)
    # control: drop the relation Gm (replace V by V + 1)
    cb = 0; cn = 0
    for _ in range(200):
        I = abstract_rel_instance(); I['v2'] -= 1
        ks = [q for q in range(-6, 10) if (q * I['p'] - I['v2'] - I['m']) % 3 == 0]
        if not ks: continue
        I['kap2'] = ks[0]; I['z'] = (I['kap2'] * I['p'] - I['v2'] - I['m']) // 3
        p = I['p']; s = I['s']
        rhss = 1 - s - I['kap2'] - I['m'] * I['v2'] - I['beta'] - I['c'] + 3 * I['z'] ** 2
        sol = [t for t in range(p) if (3 * t - rhss) % p == 0]
        if not sol: continue
        I['T'][s] = sol[0]
        nn = [0] * 8; bb_ = [0] * 8
        check_prefix(I, nn, bb_, names); cn += 1; cb += (bb_[4] + bb_[5] > 0)
    print(f"   control: relation Gm violated (V shifted by 1, the rest of Rel kept): cube_prefix1/2 fail in {cb} of {cn} instances")
    # rev_mul, pre_zero, pre_succ, coeff_polyOf, natDegree_polyOf
    n_ = bad_ = 0
    for _ in range(2000):
        N = rng.randint(0, 5); M = rng.randint(0, 5); B = rng.randint(-4, 6)
        f = [rng.randint(-5, 5) for _ in range(rng.randint(1, N + 1))]
        g = [rng.randint(-5, 5) for _ in range(rng.randint(1, M + 1))]
        fg = polymul(f, g)
        co = lambda q, nu: q[nu] if nu < len(q) else 0
        lhs = sum(co(fg, nu) * B ** (N + M - nu) for nu in range(N + M + 1))
        rhs = sum(co(f, nu) * B ** (N - nu) for nu in range(N + 1)) * sum(co(g, nu) * B ** (M - nu) for nu in range(M + 1))
        n_ += 1; bad_ += (lhs != rhs)
        t = rng.randint(0, 6)
        n_ += 1; bad_ += (pre(f, B, t + 1) != B * pre(f, B, t) + co(f, t + 1)) + (pre(f, B, 0) != co(f, 0))
    report("rev_mul, pre_zero, pre_succ", n_, bad_)
    # the real members
    ks = klist or [14, 15, 18, 19, 22]
    n = [0] * 8; bad = [0] * 8
    for k in ks:
        P = K(k)
        if not P.Side(): print("   Side false at", k); continue
        I = dict(p=P.p, m=P.m, s=P.s, h=P.h, z=P.z, D=P.D, J=P.J, kap0=P.kap0, kap2=P.kap2, v0=P.v0, v2=P.v2, a=P.a,
                 c=P.c, beta=P.bet, T=[P.T(i) for i in range(P.s + 1)], B=P.B, big=True)
        check_prefix(I, n, bad, names)
    for nm, a_, b_ in zip(names, n, bad): report(nm + f" (members k = {ks})", a_, b_)

# ================================================================= C
if 'C' in secs:
    sideks = []; n = [0] * 9; bad = [0] * 9
    names = ["pp_succ", "F_eq", "m_dvd", "J_st", "e_facts", "a_bounds", "coef_range", "rel_of_side", "dd_facts"]
    for k in range(1, 421):
        P = K(k)
        if not P.Side(): continue
        sideks.append(k)
        p, m, s, V, E = P.p, P.m, P.s, P.V, P.E
        n[0] += 1; bad[0] += (p + 1 != 2 ** k)
        n[1] += 1; bad[1] += not (5 * (E + V) <= p and m * (p - 5 * (E + V)) == 45 * 2 ** k and V < m)
        n[2] += 1; bad[2] += not (m % 4 == 0 and 40 <= m)
        n[3] += 1; bad[3] += not (P.J in (1, 2) and 3 * P.D + m == P.J * p and 3 * P.st == m + 2 * P.J * p)
        n[4] += 1; bad[4] += not (P.e0 % 2 == 1 and P.e2 == P.e0 - 12 * V and P.e1 == P.e0 - 6 * V
                                  and s + 6 * V - 30 <= P.e0 and s + 12 * V - 66 <= P.e0 and P.e0 <= s + 12 * V + 5)
        n[5] += 1; bad[5] += not (16 * p <= 360 * P.a + 180 and 360 * P.a <= 16 * p + 900
                                  and 28 * p <= 360 * P.c + 180 and 360 * P.c <= 28 * p + 900)
        samp = [0, 1, 2, s // 2, s - 1, s, s + 1] + [rng.randrange(s + 1) for _ in range(20)]
        n[6] += 1; bad[6] += not (P.h < p and 1 <= P.z < p and P.D < p and all(TT(k, i) < p for i in samp[:7]) and all(P.T(i) < p for i in samp))
        # Rel
        h, z, D = P.h, P.z, P.D
        ok = (3 * h == P.v0 + P.kap0 * p and 3 * z == P.kap2 * p - P.v2 - m and 3 * D == P.J * p - m
              and (3 * P.T(0) - (P.a - P.kap0 - 3 * h * h)) % p == 0
              and (3 * P.T(s) - (1 - s - P.kap2 - m * P.v2 - P.bet - P.c + 3 * z * z)) % p == 0
              and all((3 * P.T(i) - (-2 - m * P.v0 - P.bet - P.J - 6 * h * D - 3 * (i - 1) * D * D)) % p == 0
                      for i in samp if 0 < i < s)
              and (m * (P.v0 - P.v2) + D * (2 * (P.v0 - P.v2) - s * m) + 3) % p == 0
              and (pow(2, k * m, p ** 3) - (1 + m * p + P.bet * p * p)) % p ** 3 == 0)
        n[7] += 1; bad[7] += (not ok)
        dform = -P.a - P.c + 2 - 3 * s + m * (P.v0 - P.v2) + 3 * (h + z) ** 2 + 3 * (s - 1) * D * D
        n[8] += 1; bad[8] += not (P.d == dform and (3 * P.d - (-3 * P.a - 3 * P.c + V * V - 9 * s - 3)) % p == 0)
    print(f"   Side k holds for {len(sideks)} values of k in [1, 420]: {sideks[:14]} ... ; "
          f"admissible k >= 12 without Side: {[k for k in range(12, 421) if k % 4 and k not in sideks]}")
    for nm, a_, b_ in zip(names, n, bad): report(nm + " (every k <= 420 with Side)", a_, b_)
    # pp_mod, third_spec
    n_ = bad_ = 0
    for k in range(1, 300):
        p = pp(k)
        n_ += 1; bad_ += not (p % 3 == (0 if k % 2 == 0 else 1) and p % 2 == 1 and (k % 4 == 0 or p % 5 != 0))
    report("pp_mod", n_, bad_)
    n_ = bad_ = ctl = 0
    for p in range(1, 80):
        if p % 3 == 2: continue
        for y in range(-2 * p, 2 * p + 1):
            if p % 3 == 0 and (y % p) % 3 != 0:
                ctl += ((3 * third(p, y) - y) % p == 0)
                continue
            n_ += 1; bad_ += not ((3 * third(p, y) - y) % p == 0 and third(p, y) < p)
    report("third_spec", n_, bad_, f"control (3 | p, residue not divisible by 3): the congruence holds in {ctl} cases (it cannot)")
    # mirror test: TT (Lean def) = Par.T
    n_ = bad_ = 0
    for k in (14, 15, 18, 19, 22, 23, 26, 27):
        P = K(k)
        for i in list(range(0, min(P.s + 1, 40))) + [P.s - 1, P.s]:
            n_ += 1; bad_ += (TT(k, i) != P.T(i)) + (HH(k, i) != P.H(i))
    report("mirror TT, HH", n_, bad_)
    # size facts, 36 <= k <= KMAX
    names = ["side_of_ge", "m_class", "big_of_ge", "head_of_ge", "Lam_le", "final_ineq"]
    n = [0] * 6; bad = [0] * 6; minmargin = None; minfin = None; smallBig = []; smallHead = []; smallFin = []
    for k in range(12, KMAX + 1):
        if k % 4 == 0: continue
        P = K(k); m, s, p = P.m, P.s, P.p
        fin = 3 * 2 ** k + 12 * P.Lam() + 564 * s <= 16 * (s * m)
        if k < 36:
            if P.Side() and P.Big(): smallBig.append(k)
            if P.Side() and P.HeadOK(): smallHead.append(k)
            if P.Side() and P.Big() and fin: smallFin.append(k)
            continue
        n[0] += 1; bad[0] += (not P.Side())
        n[1] += 1; bad[1] += not ((m ** 3 <= 16 * 2 ** k and 15360 <= m) or (m ** 3 <= 8 * 2 ** k and 10240 <= m))
        n[2] += 1; bad[2] += (not P.Big())
        n[3] += 1; bad[3] += (not P.HeadOK())
        n[4] += 1; bad[4] += not (2 * P.Lam() <= 25 * m * m + 44 * s + 16 * m + 140)
        n[5] += 1; bad[5] += (not fin)
        marg = (16 * s * m - 564 * s - 12 * P.Lam() - 3 * 2 ** k) / 2 ** k / 4
        if minfin is None or marg < minfin[0]: minfin = (marg, k)
        gaps = [P.bS0lo() - P.bT1hi(), P.bT0lo(1) - P.bS0hi(), P.bT2lo(1) - P.bT0hi(1), P.bT2lo(2) - P.bT0hi(2),
                P.bT1hi() - P.cutA(), P.cutBhi() + 3 - P.cutBlo(),
                P.bS1lo() + p - P.bT2hi(2), p - (P.bT0hi(2) + 3 * P.v0 + 3 * m + 3)]
        g = min(gaps) / p
        if minmargin is None or g < minmargin[0]: minmargin = (g, k)
    for nm, a_, b_ in zip(names, n, bad): report(nm + f" (admissible 36 <= k <= {KMAX})", a_, b_)
    n_ = bad_ = 0
    for k in range(12, KMAX + 1):
        P = K(k)
        if P.Side() and P.Big():
            n_ += 1; bad_ += (not P.band_order())
    report(f"band_order (every k <= {KMAX} with Side and Big)", n_, bad_)
    print(f"   smallest margin of final_ineq: (proved count - 3b/4)/b = {minfin[0]:.5f} at k = {minfin[1]}; "
          f"smallest band gap / p = {minmargin[0]:.5f} at k = {minmargin[1]}")
    print(f"   below 36: Side and Big hold at k = {smallBig}; Side and HeadOK at k = {smallHead}; "
          f"Side, Big and the final inequality at k = {smallFin}")
    # the proved count per k (table)
    row = []
    for k in list(range(33, 49)) + [61, 62, 63, 100]:
        if k % 4 == 0: continue
        P = K(k)
        row.append(f"{k}:{(4 * P.s * P.m - 141 * P.s - 3 * P.Lam()) / 2 ** k:.5f}")
    print("   proved count / b (s(4m - 141) - 3 Lam):", " ".join(row))

# ================================================================= D
if 'D' in secs:
    def brute_res(vals, p):
        """vals: dict index -> integer; returns True iff the residues mod p are distinct."""
        seen = {}
        for idx, v in vals.items():
            r = v % p
            if r in seen: return False
            seen[r] = idx
        return True
    # inj_T0
    n = bad = ctrl = cn = 0
    for _ in range(700):
        m = rng.randint(1, 64); s = rng.randint(1, 120)
        e0 = max(0, s - 30) + rng.choice([0, 0, 1, 2, 5, 40]); e0 += (e0 % 2 == 0)
        lo = m * (e0 + 12 * m) + 24 * s
        v0 = (lo + e0) // 12 + 1 + rng.randint(0, 3); p = 12 * v0 - e0
        if not (lo < p): continue
        a = rng.randint(-p, p)
        vals = {(i, r): a - 2 * i + r * v0 + choose2(r) for i in range(s) for r in range(m)}
        n += 1; bad += (not brute_res(vals, p))
        # control: e0 even
        e0c = e0 + 1; v0c = v0 + 1; pc = 12 * v0c - e0c
        if m * (e0c + 12 * m) + 24 * s < pc and m > 12:
            cn += 1; ctrl += (not brute_res({(i, r): a - 2 * i + r * v0c + choose2(r) for i in range(s) for r in range(m)}, pc))
    report("inj_T0", n, bad, f"control with e0 even: {ctrl} of {cn} instances not injective")
    # inj_T2, inj_T1 (digits, arbitrary l), inj_T1y
    def brute_dig(vals):
        seen = set()
        for v in vals:
            if v in seen: return False
            seen.add(v)
        return True
    n = bad = ctrl = cn = 0
    for _ in range(700):
        m = rng.randint(2, 50); s = rng.randint(1, 120)
        e2 = max(0, s - 66) + rng.choice([0, 0, 1, 2, 7, 60])
        lo = m * (e2 + 12 * m) + 12 * s + 12
        v2 = (lo + e2) // 12 + 1 + rng.randint(0, 3); p = 12 * v2 - e2
        if not lo < p: continue
        c = rng.randint(-p, p)
        mode = rng.randint(0, 2)
        ls = [rng.randint(0, p * p + p) for _ in range(m)] if mode == 0 else ([1 + p * (v2 % p + r) for r in range(m)] if mode == 1 else [rng.choice([0, p * p - p, p * p]) for _ in range(m)])
        vals = [cdig(p, c + i + r * v2 + choose2(r), ls[r]) for i in range(s) for r in range(1, m)]
        n += 1; bad += (not brute_dig(vals))
        if e2 == s - 66 and m > 12:
            cn += 1
            ctrl += (not brute_dig([cdig(p, c + i + r * v2 + choose2(r), ls[r]) for i in range(s) for r in range(0, m)]))
    report("inj_T2", n, bad, f"control with row 0 allowed and e2 = s - 66: {ctrl} of {cn} instances not injective")
    n = bad = n2 = bad2 = ctrl = cn = 0
    for _ in range(700):
        m = rng.randint(2, 40); s = rng.randint(1, 120)
        e1 = max(0, s - 30) + rng.choice([0, 0, 1, 2, 7, 60])
        lo = m * (e1 + 12 * m) + 6 * s + 6
        w = (lo + e1) // 6 + 1 + rng.randint(0, 5); p = 6 * w - e1
        if not lo < p: continue
        d = rng.randint(-p, p)
        ls = [rng.randint(0, p * p + p) for _ in range(m)]
        ys = {(i, r): d + i - r * w - 2 * choose2(r) for i in range(s) for r in range(1, m)}
        n += 1; bad += (not brute_dig([cdig(p, y, ls[x[1]]) for x, y in ys.items()]))
        n2 += 1; bad2 += (not brute_res(ys, p))
        if s >= 31 and m > 7:
            # control: e1 = s - 31 (hypothesis hlb violated by one), rows >= 1
            e1c = s - 31; wc = (m * (e1c + 12 * m) + 6 * s + 6 + e1c) // 6 + 1; pc = 6 * wc - e1c
            ysc = {(i, r): d + i - r * wc - 2 * choose2(r) for i in range(s) for r in range(1, m)}
            cn += 1; ctrl += (not brute_res(ysc, pc))
    report("inj_T1", n, bad)
    report("inj_T1y", n2, bad2, f"control with e1 = s - 31: {ctrl} of {cn} instances not injective (the bound is not sharp on rows >= 1)")
    # inj_S0, inj_S1
    n = bad = ctrl = cn = 0
    for _ in range(1500):
        J = rng.choice([1, 2]); m = rng.randint(1, 40); s = rng.randint(1, 40)
        p = s * m + 3 * m + 1 + rng.randint(0, 30)
        if (m + 2 * J * p) % 3 != 0: continue
        st_ = (m + 2 * J * p) // 3; y0 = rng.randint(-p, p)
        n += 2
        bad += (not brute_res({(i, r): y0 + i * st_ + r for i in range(s) for r in range(m)}, p))
        bad += (not brute_res({(i, r): y0 - i * st_ - r for i in range(s) for r in range(m)}, p))
        # control: p too small (p = s m + m)
        pc = s * m + m - 1 - rng.randint(0, 3)
        if pc >= 1 and (m + 2 * J * pc) % 3 == 0 and s >= 4:
            stc = (m + 2 * J * pc) // 3
            cn += 1; ctrl += (not brute_res({(i, r): y0 + i * stc + r for i in range(s) for r in range(m)}, pc))
    report("inj_S0, inj_S1", n, bad, f"control with p < s m: {ctrl} of {cn} instances not injective")

# ================================================================= E, F, G, H on real members
def members(default):
    out = []
    for k in (klist or default):
        P = K(k)
        if not P.Side():
            print(f"   k = {k}: Side false, skipped"); continue
        out.append(P)
    return out

if 'E' in secs:
    for P in members([14, 15, 18, 19]):
        k, p, m, s, b = P.k, P.p, P.m, P.s, P.b
        t0 = time.time()
        n = P.root(); n2 = n * n; n3 = n2 * n
        # AN_cast, p_root, GG_pow
        AN = [nsub((1 if i == 0 else 0) + p * P.H(i) + p * p * P.T(i), 1 if i == s else 0) for i in range(s + 1)]
        okAN = all(AN[i] == P.A(i) and AN[i] < p ** 3 for i in range(s + 1))
        GG = sum(AN[i] << (k * ((s - i) * m)) for i in range(s + 1))
        okroot = (p * n == P.cstar * p ** 3 * 2 ** (k * nsub(P.L, 3)) + GG)
        okGG = True
        for e in (2, 3):
            ce = kronpow(AN, e, 1 << 4000) if s < 4000 else None
            if ce is not None:
                okGG &= (GG ** e == sum(ce[nu] << (k * m * (e * s - nu)) for nu in range(e * s + 1)))
                okGG &= all(x >= 0 for x in ce) and sum(ce) <= ((s + 1) * p ** 3) ** e
        report(f"AN_cast, p_root, GG_pow (k = {k})", 3, (not okAN) + (not okroot) + (not okGG))
        # prefixes mod p^3, p^2 of the true A
        M3 = p ** 3; M2 = p * p
        c3 = kronpow(AN, 3, M3); c2 = kronpow(AN, 2, M2)
        W3 = []; w = 0
        for t in range(3 * s):
            w = (w * P.B + c3[t]) % M3; W3.append(w)
        W2 = []; w = 0
        for t in range(2 * s):
            w = (w * P.B + c2[t]) % M2; W2.append(w)
        report(f"pre_unit (k = {k})", 5 * s, sum(1 for w_ in W3 if w_ % p == 0) + sum(1 for w_ in W2 if w_ % p == 0))
        pn = p * n; pn3 = pn ** 3; pn2 = pn * pn
        # cube_split / cube_raw / dig_T*: sample of (t, r) for the split (expensive), all used positions for the digits
        nb = bad_split = 0
        samp = [(t, r) for t in sorted(set([0, 1, s - 1, s, s + 1, 2 * s - 1, 2 * s, 3 * s - 1] + [rng.randrange(3 * s) for _ in range(12)]))
                for r in ([P.rowsC[0], P.rowsC[-1]] + rng.sample(P.rowsC, min(3, len(P.rowsC))))]
        for t, r in samp:
            Yp = nsub(nsub(3 * s, t) * m, r)
            Z, R = divmod(pn3, 1 << (k * Yp))
            nb += 1; bad_split += not (R * 2 ** k < 2 ** (k * Yp) and (Z - pow(2, k * r, M3) * W3[t]) % M3 == 0)
        samp = [(t, r) for t in sorted(set([0, 1, s - 1, s, s + 1, 2 * s - 1] + [rng.randrange(2 * s) for _ in range(12)]))
                for r in ([P.rowsS[0], P.rowsS[-1]] + rng.sample(P.rowsS, min(3, len(P.rowsS))))]
        for t, r in samp:
            Yp = nsub(nsub(2 * s, t) * m, r)
            Z, R = divmod(pn2, 1 << (k * Yp))
            nb += 1; bad_split += not (R * 2 ** k < 2 ** (k * Yp) and (Z - pow(2, k * r, M2) * W2[t]) % M2 == 0)
        report(f"cube_split, sq_split (k = {k}, sampled positions)", nb, bad_split)
        d2 = digits(n2, k); d3 = digits(n3, k)
        nr = br = 0; nd = [0] * 5; bd = [0] * 5
        b2r = [pow(2, k * r, M3) for r in range(m)]
        for t in range(3 * s):
            a_, i = divmod(t, s)
            for r in P.rowsC:
                pos = nsub(nsub(nsub(3 * s, t) * m, 1), r)
                x = (b2r[r] * W3[t]) % M3
                nr += 1; br += (d3[pos] != 2 ** k * x // M3)                       # cube_raw
                f = (P.fT0, P.fT1, P.fT2)[a_]((i, r))
                nd[a_] += 1; bd[a_] += (d3[P.posC(a_, i, r)] != f) + (pos != P.posC(a_, i, r))
        for t in range(2 * s):
            a_, i = divmod(t, s)
            for r in P.rowsS:
                pos = nsub(nsub(nsub(2 * s, t) * m, 1), r)
                x = (b2r[r] * W2[t]) % M2
                nr += 1; br += (d2[pos] != 2 ** k * x // M2)                       # sq_raw
                f = (P.fS0, P.fS1)[a_]((i, r))
                nd[3 + a_] += 1; bd[3 + a_] += (d2[P.posS(a_, i, r)] != f)
        report(f"cube_raw, sq_raw (k = {k}, every used position)", nr, br)
        for nm, a_, b_ in zip(["dig_T0", "dig_T1", "dig_T2", "dig_S0", "dig_S1"], nd, bd):
            report(f"{nm} (k = {k}, every used position)", a_, b_)
        # control: the positions excluded by the window rule (rows with r + 12 >= m only)
        cb = cn = 0
        for i in range(s):
            for r in range(max(m - 12, 0), m):
                cn += 1; cb += (d3[P.posC(0, i, r)] != P.fT0((i, r)))
        print(f"   control (k = {k}): rows m - 12 <= r < m of third 0 (excluded by rowsC): formula fails at {cb} of {cn}; "
              f"time {time.time() - t0:.0f} s", flush=True)

if 'F' in secs:
    for P in members([14, 15, 18, 19]):
        k, p, m, s = P.k, P.p, P.m, P.s
        n = P.root()
        base = 2 ** (k * nsub(P.L, 3))
        ok1 = P.cstar * p * p * base <= n < (P.cstar + 2) * p * p * base
        l2 = len(digits(n * n, k)); l3 = len(digits(n ** 3, k))
        head = P.HeadOK()
        exp2 = 2 * P.L if k % 4 == 2 else 2 * P.L - 1
        exp3 = 3 * P.L - 2 if k % 4 == 1 else 3 * P.L - 1
        ok2 = (l2 == exp2 and l3 == exp3) if head else True
        ok3 = (l2 + l3 == 2 ** k) if head else True
        okI = (n < (2 ** k) ** ((2 ** k - 2) // 5 + 1)) and (l2 + l3 == 2 ** k)
        okpos = all(P.posC(a_, i, r) < l3 for a_ in range(3) for i in (0, s - 1) for r in (0, m - 1)) and \
            all(P.posS(a_, i, r) < l2 for a_ in range(2) for i in (0, s - 1) for r in (0, m - 1))
        report(f"root_bounds, root_lens, root_len, mem_I, pos_lt (k = {k}; HeadOK {head})", 5,
               (not ok1) + (not ok2) + (not ok3) + (not (okI or not head)) + (not (okpos or not head)))
    # (len_eq and mem_I are copied, proved statements of LEAN610/conj6/Conj6/Bridge.lean)
    print("   len_eq, mem_I: proved in LEAN610/conj6 (copied statements), not re-tested")

if 'G' in secs:
    for P in members([18, 19]):
        k, p, m, s = P.k, P.p, P.m, P.s
        if not P.Big():
            print(f"   k = {k}: Big false, skipped"); continue
        t0 = time.time()
        IS, IT02, IT1all, IT1 = P.IS(), P.IT02(), P.IT1all(), P.IT1()
        fam = [("S0", IS, P.fS0), ("S1", IS, P.fS1), ("T0", IT02, P.fT0), ("T1", IT1all, P.fT1), ("T2", IT02, P.fT2)]
        imgs = {}
        for nm, I, f in fam:
            vals = [f(x) for x in I]
            imgs[nm] = set(vals)
            report(f"injOn_{nm} (k = {k})", len(I), len(vals) - len(set(vals)))
        # phases and bands
        def inb(lo, hi, Phi): return lo <= Phi <= hi
        nb = [0] * 5; bb_ = [0] * 5
        for x in IS:
            f = P.fS0(x); ok = any((3 * f - Phi) % p == 0 and inb(P.bS0lo(), P.bS0hi(), Phi) for Phi in (P.PhiS0(*x), P.PhiS0(*x) + 3))
            nb[0] += 1; bb_[0] += (not ok)
            f = P.fS1(x); ok = any((3 * f - Phi) % p == 0 and inb(P.bS1lo(), P.bS1hi(), Phi) for Phi in (P.PhiS1(*x), P.PhiS1(*x) + 3))
            nb[1] += 1; bb_[1] += (not ok)
        for x in IT02:
            f = P.fT0(x); Phi = P.PhiT0(*x)
            ok = f == P.yT0(*x) % p and (3 * f - Phi) % p == 0 and (inb(P.bT0lo(1), P.bT0hi(1), Phi) or inb(P.bT0lo(2), P.bT0hi(2), Phi))
            nb[2] += 1; bb_[2] += (not ok)
            f = P.fT2(x)
            ok = any((3 * f - Phi) % p == 0 and (inb(P.bT2lo(1), P.bT2hi(1), Phi) or inb(P.bT2lo(2), P.bT2hi(2), Phi)) for Phi in (P.PhiT2(*x), P.PhiT2(*x) + 3))
            nb[3] += 1; bb_[3] += (not ok)
        for x in IT1:
            f = P.fT1(x)
            ok = any((3 * f - Phi) % p == 0 and (inb(P.cutA(), P.bT1hi(), Phi) or inb(P.cutBlo(), P.cutBhi() + 3, Phi)) for Phi in (P.PhiT1(*x), P.PhiT1(*x) + 3))
            nb[4] += 1; bb_[4] += (not ok)
        for nm, a_, b_ in zip(["ph_S0", "ph_S1", "ph_T0", "ph_T2", "ph_T1"], nb, bb_): report(f"{nm} (k = {k})", a_, b_)
        n_ = bad_ = 0
        for x in IT1all:
            Phi = P.PhiT1(*x)
            ok = (3 * P.yT1(*x) - Phi) % p == 0 and P.lowT1(x[1] % 2) <= Phi and (x[1] % 2 == 1 or Phi <= P.highT1())
            n_ += 1; bad_ += (not ok)
        report(f"phT1_pre (k = {k})", n_, bad_)
        G = imgs["S0"] | imgs["S1"] | imgs["T0"] | set(P.fT1(x) for x in IT1) | imgs["T2"]
        report(f"Gset_card (k = {k})", 1, int(len(G) != 2 * len(IS) + 2 * len(IT02) + len(IT1)),
               f"|Gset| = {len(G)} = {len(G) / 2 ** k:.5f} b; |IS| {len(IS)}, |IT02| {len(IT02)}, |IT1all| {len(IT1all)}, |IT1| {len(IT1)}, Lam {P.Lam()}")
        report(f"card_IT1 (k = {k})", 1, int(not (len(IT1all) <= len(IT1) + 3 * P.Lam())))
        r4 = [r for r in P.rowsC if r % 4 in (1, 2)]; r1 = [r for r in P.rowsC if r >= 1]
        report(f"card_rows (k = {k})", 1, int(not (m <= len(P.rowsS) + 16 and m <= 2 * len(r4) + 72 and m <= len(r1) + 37)))
        print(f"   time {time.time() - t0:.0f} s", flush=True)
    # card_rows for every k with Side, k <= 200, and the band claims at extreme and random (i, r) for 36 <= k <= 120
    n_ = bad_ = 0
    for k in range(12, 48):
        P = K(k)
        if not P.Side(): continue
        m = P.m
        r4 = [r for r in P.rowsC if r % 4 in (1, 2)]; r1 = [r for r in P.rowsC if r >= 1]
        n_ += 1; bad_ += not (m <= len(P.rowsS) + 16 and m <= 2 * len(r4) + 72 and m <= len(r1) + 37)
    report("card_rows (every k <= 47 with Side)", n_, bad_)
    n_ = bad_ = 0
    for k in range(36, 121):
        if k % 4 == 0: continue
        P = K(k); p, m, s = P.p, P.m, P.s
        iset = [0, 1, s // 2, s - 2, s - 1] + [rng.randrange(s) for _ in range(40)]
        okC = lambda r: r + 12 < m and (r + P.rho1) % m + 12 < m and (r + P.rho2) % m + 12 < m
        okS = lambda r: r + 8 < m and (r + P.rho1) % m + 8 < m
        cand = list(range(0, 60)) + list(range(m - 60, m)) + [rng.randrange(m) for _ in range(120)]
        rC = [r for r in cand if okC(r)]
        rS = [r for r in cand if okS(r)][:60]
        for i in iset:
            for r in rS:
                x = (i, r)
                f = P.fS0(x); ok = any((3 * f - Phi) % p == 0 and P.bS0lo() <= Phi <= P.bS0hi() for Phi in (P.PhiS0(*x), P.PhiS0(*x) + 3))
                f = P.fS1(x); ok &= any((3 * f - Phi) % p == 0 and P.bS1lo() <= Phi <= P.bS1hi() for Phi in (P.PhiS1(*x), P.PhiS1(*x) + 3))
                n_ += 1; bad_ += (not ok)
            for r in rC:
                x = (i, r); ok = True
                if r % 4 in (1, 2):
                    f = P.fT0(x); Phi = P.PhiT0(*x)
                    ok &= f == P.yT0(*x) % p and (3 * f - Phi) % p == 0 and (P.bT0lo(r % 4) <= Phi <= P.bT0hi(r % 4))
                    f = P.fT2(x)
                    ok &= any((3 * f - Phi) % p == 0 and (P.bT2lo(r % 4) <= Phi <= P.bT2hi(r % 4)) for Phi in (P.PhiT2(*x), P.PhiT2(*x) + 3))
                if r >= 1:
                    Phi = P.PhiT1(*x)
                    ok &= (3 * P.yT1(*x) - Phi) % p == 0 and P.lowT1(r % 2) <= Phi and (r % 2 == 1 or Phi <= P.highT1())
                    if P.selT1(x):
                        f = P.fT1(x)
                        ok &= any((3 * f - Ph) % p == 0 and ((P.cutA() <= Ph <= P.bT1hi()) or (P.cutBlo() <= Ph <= P.cutBhi() + 3)) for Ph in (Phi, Phi + 3))
                n_ += 1; bad_ += (not ok)
    report("ph_S0, ph_S1, ph_T0, ph_T2, ph_T1, phT1_pre (36 <= k <= 120, extreme and random (i, r))", n_, bad_)

if 'H' in secs:
    for P in members([18, 19]):
        k, p = P.k, P.p
        n = P.root()
        letters = set(digits(n * n, k)) | set(digits(n ** 3, k))
        G = set(P.fS0(x) for x in P.IS()) | set(P.fS1(x) for x in P.IS()) | set(P.fT0(x) for x in P.IT02()) \
            | set(P.fT1(x) for x in P.IT1()) | set(P.fT2(x) for x in P.IT02())
        report(f"Gset_sub (k = {k})", 1, int(not G <= letters),
               f"|Gset| = {len(G)}, distinctLetters = {len(letters)} = {len(letters) / 2 ** k:.5f} b, HeadOK {P.HeadOK()}, Big {P.Big()}")

print(f"sections {secs} done in {time.time() - t00:.0f} s; total failures {FAIL[0]}")
