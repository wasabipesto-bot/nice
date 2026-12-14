# F6A: the parameters of the block-reset root exactly as the Lean definitions of BLUEPRINT-F6A.md state them
# (file F6A/Defs.lean of the scratch package). Exact integer arithmetic only.  Written 2026-12-14.
#
# Every function mirrors one Lean `def` (same name where Python allows it).  Natural subtraction is
# truncated (`nsub`), natural division is floor division, `Int.emod` is Python's % for a positive modulus.

def nsub(x, y):
    return x - y if x >= y else 0

def choose2(r):
    return r * (r - 1) // 2

def bb(k): return 1 << k
def pp(k): return (1 << k) - 1
def LL(k): return ((1 << k) + 3) // 5
def mu(k): return 5 if k % 2 == 1 else 15
def gam(k): return 9 if k % 2 == 1 else 3
def jj(k): return nsub(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
def mm(k): return mu(k) * 2 ** jj(k)
def FF(k): return nsub(pp(k), gam(k) * 2 ** nsub(k, jj(k))) // 5
def ss(k): return FF(k) // mm(k)
def EE(k): return ss(k) * mm(k)
def VV(k): return FF(k) % mm(k)
def JJ(k): return 1 if (pp(k) + 2 * mm(k)) % 3 == 0 else 2
def DD(k): return nsub(JJ(k) * pp(k), mm(k)) // 3

def v0(k):
    V = VV(k)
    num = nsub(pp(k) + ss(k) + 6 * V + (nsub(6 * V, 36) if 6 <= V else 0), 30)
    w = (num + 11) // 12
    return w + (3 - w % 3) % 3 if k % 2 == 0 else w

def v2(k): return nsub(v0(k), VV(k))
def e0(k): return 12 * v0(k) - pp(k)
def e2(k): return 12 * v2(k) - pp(k)
def e1(k): return 6 * (v0(k) + v2(k)) - pp(k)

def third(p, y):
    """the x in [0, p) with 3x = y (mod p)  (p % 3 == 1), resp. (y mod p)/3 (p % 3 == 0)."""
    r = y % p
    if p % 3 == 0:
        return r // 3
    return (r + ((2 * r) % 3) * p) // 3

def hh(k): return third(pp(k), v0(k))
def zz(k): return third(pp(k), -(v2(k) + mm(k)))
def kap0(k): return (3 * hh(k) - v0(k)) // pp(k)
def kap2(k): return (v2(k) + mm(k) + 3 * zz(k)) // pp(k)
def bet(k): return choose2(mm(k))

def aa(k):
    a0 = (4 * pp(k) + 45) // 90
    return a0 + (kap0(k) - a0) % 3 if k % 2 == 0 else a0

def cc(k):
    c0 = (7 * pp(k) + 45) // 90
    return c0 + (1 - ss(k) - kap2(k) - c0) % 3 if k % 2 == 0 else c0

def TT(k, i):
    p = pp(k)
    if i == 0:
        return third(p, aa(k) - kap0(k) - 3 * hh(k) ** 2)
    if i < ss(k):
        return third(p, -2 - mm(k) * v0(k) - bet(k) - JJ(k) - 6 * hh(k) * DD(k) - 3 * (i - 1) * DD(k) ** 2)
    return third(p, 1 - ss(k) - kap2(k) - mm(k) * v2(k) - bet(k) - cc(k) + 3 * zz(k) ** 2)

def HH(k, i):
    if i == 0: return hh(k)
    if i < ss(k): return DD(k)
    return zz(k)

def tnum(k): return 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)

def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x: lo = mid
        else: hi = mid
    return lo

def cstar(k):
    """Nat.findGreatest (fun c => c ^ 5 <= 2 ^ (k * tnum k)) (2 ^ k)"""
    c = iroot(2 ** (k * tnum(k)), 5)
    assert c <= 2 ** k
    return c

def oo(k): return nsub(LL(k), 3 + EE(k))
def rho1(k): return oo(k) % mm(k)
def rho2(k): return (2 * oo(k)) % mm(k)


class Par:
    """all parameters of one k, computed once (T as a closure with the linear form cached)."""
    def __init__(self, k):
        self.k = k
        self.b = bb(k); self.p = pp(k); self.L = LL(k)
        self.mu = mu(k); self.gam = gam(k); self.j = jj(k); self.m = mm(k)
        self.F = FF(k); self.s = ss(k); self.E = EE(k); self.V = VV(k)
        self.J = JJ(k); self.D = DD(k)
        self.v0 = v0(k); self.v2 = v2(k); self.e0 = e0(k); self.e1 = e1(k); self.e2 = e2(k)
        self.h = hh(k); self.z = zz(k); self.kap0 = kap0(k); self.kap2 = kap2(k); self.bet = bet(k)
        self.a = aa(k); self.c = cc(k)
        self.cstar = cstar(k); self.o = oo(k); self.rho1 = rho1(k); self.rho2 = rho2(k)
        p = self.p
        self.T0 = third(p, self.a - self.kap0 - 3 * self.h ** 2)
        self.Ts = third(p, 1 - self.s - self.kap2 - self.m * self.v2 - self.bet - self.c + 3 * self.z ** 2)
        self._base = -2 - self.m * self.v0 - self.bet - self.J - 6 * self.h * self.D
        self._D2 = self.D ** 2
        # the middle intercept of Lemma 2.2 (an integer; only its class mod p matters)
        self.d = (-self.a - self.c + 2 - 3 * self.s + self.m * self.V + 3 * (self.h + self.z) ** 2
                  + 3 * (self.s - 1) * self.D ** 2)

    def T(self, i):
        if i == 0: return self.T0
        if i < self.s: return third(self.p, self._base - 3 * (i - 1) * self._D2)
        return self.Ts

    def H(self, i):
        if i == 0: return self.h
        if i < self.s: return self.D
        return self.z

    def A(self, i):
        """A_i = [i=0] - [i=s] + p H_i + p^2 T_i  (0 <= i <= s), 0 beyond."""
        if i > self.s: return 0
        return (1 if i == 0 else 0) - (1 if i == self.s else 0) + self.p * self.H(i) + self.p ** 2 * self.T(i)

    def root(self):
        k, p, E, s, m, L = self.k, self.p, self.E, self.s, self.m, self.L
        n = (self.cstar * p * p) << (k * nsub(L, 3))
        n += ((1 << (k * E)) - 1) // p
        for i in range(s + 1):
            n += (self.H(i) + p * self.T(i)) << (k * nsub(E, i * m))
        return n


def digits(x, k):
    """base-2^k digits of x, least significant first (Nat.digits)."""
    if x == 0: return []
    st = format(x, 'b'); st = '0' * ((-len(st)) % k) + st
    Ln = len(st) // k
    return [int(st[(Ln - 1 - i) * k:(Ln - i) * k], 2) for i in range(Ln)]


def dig(k, x, i):
    return (x >> (k * i)) & ((1 << k) - 1)


def admissible(k): return k % 4 != 0
