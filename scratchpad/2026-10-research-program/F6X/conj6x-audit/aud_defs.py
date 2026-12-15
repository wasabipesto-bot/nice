# Auditor's own transcription of the Lean definitions of F6A/Defs.lean, F6A/Params.lean (Side, Big, HeadOK)
# and F6X/Defs.lean, re-typed from the Lean source (not from any designer or prover script).
# Lean semantics: ℕ subtraction truncates (tsub), ℕ and ℤ `/` with positive divisor = floor (Int.ediv),
# ℤ `%` = Int.emod (non-negative for positive divisor), `.toNat` = max(0, x).

def tsub(a, b):
    return a - b if a >= b else 0

def toNat(x):
    return x if x > 0 else 0

def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x:
            lo = mid
        else:
            hi = mid
    return lo

class K:
    def __init__(self, k):
        self.k = k
        b = 2 ** k
        self.b = b
        pp = tsub(b, 1); self.pp = pp
        self.LL = (b + 3) // 5
        self.mu = 5 if k % 2 == 1 else 15
        self.gam = 9 if k % 2 == 1 else 3
        self.jj = tsub(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
        self.mm = self.mu * 2 ** self.jj
        mm = self.mm
        self.FF = tsub(pp, self.gam * 2 ** tsub(k, self.jj)) // 5
        self.ss = self.FF // mm if mm else 0
        ss = self.ss
        self.EE = ss * mm
        self.VV = self.FF % mm if mm else self.FF
        VV = self.VV
        self.JJ = 1 if (pp + 2 * mm) % 3 == 0 else 2
        self.DD = tsub(self.JJ * pp, mm) // 3
        extra = tsub(6 * VV, 36) if 6 <= VV else 0
        w = (tsub(pp + ss + 6 * VV + extra, 30) + 11) // 12
        self.v0 = w + (3 - w % 3) % 3 if k % 2 == 0 else w
        v0 = self.v0
        self.v2 = tsub(v0, VV)
        v2 = self.v2
        self.e0 = 12 * v0 - pp
        self.e2 = 12 * v2 - pp
        self.e1 = 6 * (v0 + v2) - pp
        self.hh = self.third(v0)
        self.zz = self.third(-(v2 + mm))
        self.kap0 = (3 * self.hh - v0) // pp
        self.kap2 = (v2 + mm + 3 * self.zz) // pp
        self.bet = mm * (mm - 1) // 2   # Nat.choose mm 2
        a0 = (4 * pp + 45) // 90
        self.aa = a0 + toNat((self.kap0 - a0) % 3) if k % 2 == 0 else a0
        c0 = (7 * pp + 45) // 90
        self.cc = c0 + toNat((1 - ss - self.kap2 - c0) % 3) if k % 2 == 0 else c0
        self.tnum = 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)
        self.cstar = min(iroot(2 ** (k * self.tnum), 5), b)   # Nat.findGreatest over c ≤ 2^k
        self.oo = tsub(tsub(self.LL, 3), self.EE)
        self.rho1 = self.oo % mm
        self.rho2 = (2 * self.oo) % mm
        self.dd = (-self.aa - self.cc + 2 - 3 * ss + mm * VV + 3 * (self.hh + self.zz) ** 2
                   + 3 * (ss - 1) * self.DD ** 2)
        self.st = mm + 2 * self.DD
        self.y10 = 2 * self.zz + tsub(ss, 1) * self.st + tsub(mm, 1)
        self.rowsC = [r for r in range(mm) if r + 12 < mm and (r + self.rho1) % mm + 12 < mm
                      and (r + self.rho2) % mm + 12 < mm]
        self.rowsS = [r for r in range(mm) if r + 8 < mm and (r + self.rho1) % mm + 8 < mm]
        aa, cc = self.aa, self.cc
        # bands
        self.bS1lo = -2 * v2 - 2 * mm
        self.bS1hi = self.EE - 2 * v2
        self.bT1hi = pp - 3 * aa - 3 * cc + VV ** 2 - 6 * ss - 3 - 3 * (v0 + v2)
        self.bS0lo = 2 * v0
        self.bS0hi = 2 * v0 + self.EE + 2 * mm
        self.cutA = self.bS1hi + 1
        self.cutBlo = self.bT2hi(1) + 1
        self.cutBhi = self.bT0lo(2) - 4
        self.Lam = (toNat(self.cutA - self.lowT1(1)) + toNat(self.cutBlo - self.lowT1(0))
                    + toNat(pp - 3 * aa - 3 * cc + VV ** 2 - 6 * ss - 6 - self.cutBhi))

    def third(self, y):
        p = self.pp
        if p % 3 == 0:
            return toNat(y % p) // 3
        return (toNat(y % p) + (2 * toNat(y % p)) % 3 * p) // 3

    def bT0lo(self, rho):
        return 3 * self.aa + 3 * rho * self.v0 - 6 * self.ss
    def bT0hi(self, rho):
        return 3 * self.aa + 3 * rho * self.v0 + (self.mm // 4) * (self.e0 + 6 * self.mm)
    def bT2lo(self, rho):
        return 3 * self.cc + 3 * rho * self.v2
    def bT2hi(self, rho):
        return 3 * self.cc + 3 * rho * self.v2 + 3 * self.ss + (self.mm // 4) * (self.e2 + 6 * self.mm)
    def lowT1(self, rho):
        return (self.pp - 3 * self.aa - 3 * self.cc + self.VV ** 2 - 9 * self.ss - 3
                - 3 * rho * (self.v0 + self.v2) - (self.mm // 2) * (self.e1 + 6 * self.mm))

    # phases
    def PhiT0(self, i, r):
        return (3 * self.aa - 6 * i + (r // 4) * self.e0 + 3 * (r % 4) * self.v0 + 3 * (r * (r - 1) // 2))
    def PhiT2(self, i, r):
        return (3 * self.cc + 3 * i + (r // 4) * self.e2 + 3 * (r % 4) * self.v2 + 3 * (r * (r - 1) // 2))
    def PhiT1(self, i, r):
        return (self.pp - 3 * self.aa - 3 * self.cc + self.VV ** 2 - 9 * self.ss - 3 + 3 * i
                - (r // 2) * self.e1 - 3 * (r % 2) * (self.v0 + self.v2) - 6 * (r * (r - 1) // 2))

    def selT1(self, i, r):
        P = self.PhiT1(i, r)
        if r % 2 == 1:
            return self.cutA <= P
        return self.cutBlo <= P <= self.cutBhi

    # digits
    def cdig(self, y, l):
        p = self.pp
        Y = toNat(y % p)
        return Y + (1 if p ** 3 <= p ** 2 * Y + (p + 1) * l else 0)
    def sdig(self, y, l):
        p = self.pp
        Y = toNat(y % p)
        return Y + (1 if p ** 2 <= p * Y + (p + 1) * l else 0)
    def fT0(self, i, r):
        return self.cdig(self.aa - 2 * i + r * self.v0 + r * (r - 1) // 2, 1 + self.pp * (self.v0 + r))
    def fT1(self, i, r):
        return self.cdig(self.dd + i - r * (self.v0 + self.v2) - 2 * (r * (r - 1) // 2),
                         tsub(self.pp ** 2, 2 + self.pp * (self.v0 + self.v2 + 2 * r)))
    def fT2(self, i, r):
        return self.cdig(self.cc + i + r * self.v2 + r * (r - 1) // 2, 1 + self.pp * (self.v2 + r))
    def fS0(self, i, r):
        return self.sdig(2 * self.hh + i * self.st + r, 1)
    def fS1(self, i, r):
        return self.sdig(self.y10 - i * self.st - r, tsub(self.pp, 1))
    def posC(self, a, i, r):
        return tsub(tsub((3 * self.ss - (a * self.ss + i)) * self.mm, 1), r)
    def posS(self, a, i, r):
        return tsub(tsub((2 * self.ss - (a * self.ss + i)) * self.mm, 1), r)

    # F6X
    def base00(self, r):
        return 3 * self.aa + (r // 4) * self.e0 + 3 * (r * (r - 1) // 2)
    def base23(self, r):
        return 3 * self.cc + (r // 4) * self.e2 + 9 * self.v2 + 3 * (r * (r - 1) // 2)
    def lo00(self, r):
        return toNat((self.base00(r) - self.bS0lo) // 6 + 1)
    def hi00(self, r):
        return min(self.ss, toNat((self.base00(r) - self.bT1hi + 5) // 6))
    def lo23(self, r):
        return toNat((self.bS1hi + self.pp - self.base23(r)) // 3 + 1)
    def hi23(self, r):
        return min(self.ss, toNat((self.lowT1(1) + self.pp - 1 - self.base23(r)) // 3))
    def rows00(self):
        return [r for r in self.rowsC if r % 4 == 0]
    def rows23(self):
        return [r for r in self.rowsC if r % 4 == 3]
    def boundX_parts(self):
        ss = self.ss
        nS = len(self.rowsS)
        n12 = len([r for r in self.rowsC if r % 4 in (1, 2)])
        n1 = len([r for r in self.rowsC if r >= 1])
        old = tsub(ss * (2 * nS + 2 * n12 + n1), 3 * self.Lam)
        t00 = sum(tsub(self.hi00(r), self.lo00(r)) for r in self.rows00())
        t23 = sum(tsub(self.hi23(r), self.lo23(r)) for r in self.rows23())
        return dict(nS=nS, n12=n12, n1=n1, Lam=self.Lam, old=old, t00=t00, t23=t23, boundX=old + t00 + t23)

    # Side, Big, HeadOK, t1
    def side(self):
        k = self.k
        return dict(k12=12 <= k, h4=k % 4 != 0, Fpos=self.gam * 2 ** tsub(k, self.jj) < self.pp,
                    s2=2 <= self.ss, Vv=self.VV <= self.v0, vm=self.v0 + self.v2 + 2 * self.mm <= self.pp,
                    oE=self.EE + 3 <= self.LL, cs=self.cstar + self.ss + 1 <= 2 ** k)
    def big(self):
        pp, mm, ss = self.pp, self.mm, self.ss
        return dict(m4=mm % 4 == 0, e2nn=0 <= self.e2, e0lb=ss <= self.e0 + 30, e1lb=ss <= self.e1 + 30,
                    e2lb=ss <= self.e2 + 66, sz=mm * (self.e0 + 12 * mm) + 24 * ss < pp,
                    szS=self.EE + 3 * mm < pp, c2=self.bT1hi < self.bS0lo, c3=self.bS0hi < self.bT0lo(1),
                    c4=self.bT0hi(1) < self.bT2lo(1), c5=self.cutA <= self.bT1hi,
                    c6=self.cutBlo <= self.cutBhi + 3, c7=self.bT0hi(2) < self.bT2lo(2),
                    c8=self.bT2hi(2) < self.bS1lo + pp, car=self.bT0hi(2) + 3 * self.v0 + 3 * mm + 3 <= pp)
    def head(self):
        k, c, pp = self.k, self.cstar, self.pp
        if k % 4 == 1:
            return dict(h1=2 <= c, h2=(c + 2) ** 3 <= 2 ** k)
        if k % 4 == 3:
            return dict(h1=(c + 2) ** 2 <= 2 ** k, h2=2 ** (7 * k) <= c ** 3 * pp ** 6,
                        h3=(c + 2) ** 3 <= 2 ** (2 * k))
        return dict(h1=2 ** (5 * k) <= c ** 2 * pp ** 4, h2=c + 2 <= 2 ** k, h3=2 ** (7 * k) <= c ** 3 * pp ** 6,
                    h4=(c + 2) ** 3 <= 2 ** (2 * k))

    def HH(self, i):
        return self.hh if i == 0 else (self.DD if i < self.ss else self.zz)
    def TT(self, i):
        pp, mm, ss = self.pp, self.mm, self.ss
        if i == 0:
            return self.third(self.aa - self.kap0 - 3 * self.hh ** 2)
        if i < ss:
            return self.third(-2 - mm * self.v0 - self.bet - self.JJ - 6 * self.hh * self.DD
                              - 3 * (i - 1) * self.DD ** 2)
        return self.third(1 - ss - self.kap2 - mm * self.v2 - self.bet - self.cc + 3 * self.zz ** 2)
    def root(self):
        k, pp, EE, mm = self.k, self.pp, self.EE, self.mm
        n = self.cstar * pp ** 2 * 2 ** (k * tsub(self.LL, 3)) + tsub(2 ** (k * EE), 1) // pp
        for i in range(self.ss + 1):
            n += (self.HH(i) + pp * self.TT(i)) << (k * tsub(EE, i * mm))
        return n
