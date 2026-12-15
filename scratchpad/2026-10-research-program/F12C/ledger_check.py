#!/usr/bin/env python3
"""ledger_check.py: the checks behind BLUEPRINT-F12C.md (standard library only).

Groups (cited in the blueprint as [c X name]):
  A  scale: the dyadic lemma for K = 670000 from 2^24, the numeral facts
  L  the exponent ledger of route A, every row in exact integers (short case, long case, binary sizes)
  F  the Frequency lemma with log-free outputs: per-bin inequalities and the tightening step on exact small data
  B  the parametric binary obstruction: scalar step, smoothing, size identities
  R  routes compared (floating point model, indicative) and the contributor's own ledger (referee C's numbers)
  Y  the uniform l^(101/100) linear lemma on small data (route B only; not used by the design)

Run:  nice -n 19 python3 -I ledger_check.py > ledger_check.out
"""
import sys, math, cmath, random
from fractions import Fraction as Fr
from math import gcd, comb, log10, log2, isqrt, pi

random.seed(20261215)
FAILS = 0
GROUPS = []


def e1(x):
    return cmath.exp(2j * pi * x)


class G:
    def __init__(self, name):
        self.name = name
        self.n = 0
        self.f = 0
        self.notes = []

    def ok(self, cond, msg=""):
        global FAILS
        self.n += 1
        if not cond:
            self.f += 1
            FAILS += 1
            if len(self.notes) < 6:
                self.notes.append("FAIL " + msg)

    def note(self, s):
        self.notes.append(s)

    def done(self):
        GROUPS.append(self)
        print("[%s] %d checks, %d failures" % (self.name, self.n, self.f))
        for s in self.notes:
            print("      " + s)
        sys.stdout.flush()


def sres(M):
    return range(-(M // 2), M - M // 2)


# ---------------------------------------------------------------- A: scale
KCAP = 670000
LMIN = 2 ** 24
EMIN = 5592406

g = G("A dyadic_aux")
g.ok(25 * KCAP < 2 ** 24, "base j = 24")
for j in range(24, 200):
    g.ok((j + 1) * KCAP < 2 ** j, "j=%d" % j)
    # induction step: (j+2)K <= 2(j+1)K and 2*2^j = 2^(j+1)
    g.ok((j + 2) * KCAP <= 2 * (j + 1) * KCAP, "step j=%d" % j)
g.note("(j+1)*670000 < 2^j from j = 24: 25*670000 = %d < 2^24 = %d (largest K for this base: %d)"
       % (25 * KCAP, 2 ** 24, (2 ** 24 - 1) // 25))
g.done()

g = G("A dyadic_pow twin (K = 3, exact)")
# the same argument at small scale: (j+1)*3 < 2^j from j = 4; so x^3 <= 2^(x-1) for x >= 16
for j in range(4, 40):
    g.ok((j + 1) * 3 < 2 ** j)
for x in range(16, 3000):
    j = x.bit_length() - 1
    g.ok(x ** 3 <= (2 ** (j + 1)) ** 3 and (j + 1) * 3 <= x - 1 and x ** 3 <= 2 ** (x - 1), "x=%d" % x)
g.done()

g = G("A numeral")
g.ok(3 * EMIN >= 2 ** 24, "3*5592406 >= 2^24")
g.ok(3 * (EMIN - 1) < 2 ** 24, "5592406 is the least such e")
g.ok(8000000 >= EMIN)
g.ok(8 <= 10)
# fall-back capacity at the target threshold: Lambda >= 24,000,000 gives K = 950,000
g.ok(25 * 950000 <= 24000000 - 1 and 26 * 950000 < 2 ** 25, "capacity 950000 at 3e = 24000000")
g.note("Large b := 2^24 <= LL(b-1) and LL(b-1)^670000 <= b-1 holds from e >= %d (3e >= 2^24 = %d)" % (EMIN, 2 ** 24))
g.note("fall-back at e = 8000000: LL >= 24000000 gives capacity 950000 (25*950000 = 23750000 <= 23999999)")
g.done()


# ---------------------------------------------------------------- L: ledger (exact)
class Mon:
    """c * L^e, c a positive integer"""

    def __init__(self, c, e):
        self.c = c
        self.e = e

    def __mul__(self, o):
        if isinstance(o, int):
            return Mon(self.c * o, self.e)
        return Mon(self.c * o.c, self.e + o.e)

    __rmul__ = __mul__

    def __pow__(self, k):
        return Mon(self.c ** k, self.e * k)

    def le(self, o, L):
        # c1 L^e1 <= c2 L^e2 for every L' >= L, provided e1 <= e2 (monotone in L') and it holds at L
        if self.e > o.e:
            return False
        return self.c <= o.c * L ** (o.e - self.e)

    def val(self, L):
        return self.c * L ** self.e

    def __repr__(self):
        return "%s*L^%d" % (self.c if self.c < 10 ** 12 else "%.3e" % self.c, self.e)


def Lp(e):
    return Mon(1, e)


LSAMPLES = [2 ** 24, 2 ** 24 + 1, 24000000, 2 ** 25, 10 ** 9, 2 ** 40]
MAXEXP = [0]


def le_m(gr, q, name):
    """q <= m is obtained as q <= L^k <= L^670000 <= m; record k"""
    k = q.e
    c = q.c
    # absorb the constant: least t with c <= LMIN^t
    t = 0
    while LMIN ** t < c:
        t += 1
    k += t
    gr.ok(k <= KCAP, "%s: exponent %d" % (name, k))
    MAXEXP[0] = max(MAXEXP[0], k)
    return k


g = G("L short case (w * 16 * L^36 <= m)")
rows = []
for L in LSAMPLES:
    A_s = Mon(7744, 2)                 # 121 * 64 L^2
    g.ok(121 * 64 == 7744)
    A1_s = 48 * Lp(1) * A_s            # 48 L A_s
    K0 = 32 * 121 * A_s ** 3           # bound for q and |tau| from block_relation'
    K_s = 2 * K0                       # relations (q, tau), (q, -2 tau), (q, tau)
    g.ok(K_s.c == 7744 ** 4 and K_s.e == 6, "K_s = 7744^4 L^6")
    G_s = 242
    W_s = 1024 * L ** 2 + 3            # 3 + 64 L^2 (6 + 10*1)
    g.ok(3 + 64 * L ** 2 * (6 + 10 * 1) == W_s)
    Th_s = L ** 36
    g.ok(2 ** 72 * G_s ** 2 * K_s.val(L) * W_s ** 10 <= Th_s, "Theta_s = L^36 at L=%d" % L)
    if L == LSAMPLES[0]:
        rows.append("Theta_s row at L = 2^24: lhs/rhs = %.4f" % (2 ** 72 * G_s ** 2 * K_s.val(L) * W_s ** 10 / Th_s))
    g.ok(2 <= W_s and 1 <= G_s)
    # size of block_relation' : 4 * 121^2 * A1^7 <= m
    k1 = le_m(g, 4 * 121 ** 2 * A1_s ** 7, "short forcing size")
    # binary sizes
    k2 = le_m(g, Mon(2 ** 63 * G_s ** 4, 36 * 9), "short hadd")
    k3 = le_m(g, Mon(4 * 1536 ** 7 * G_s ** 2, 7 + 36 * 7), "short hfine")
    k4 = le_m(g, Mon(592, 36), "short hRc (148*Theta*4)")
    if L == LSAMPLES[0]:
        rows.append("exponents: forcing size %d, hadd %d, hfine %d, hRc %d" % (k1, k2, k3, k4))
# the density inequalities of the short forcing: 10 l >= b, N2 >= l-4, N3 >= l-6  =>  121 N2 N3 >= b^2
for b in [10 ** 4, 10 ** 6, 10 ** 9, 10 ** 30]:
    l = -(-b // 10)
    g.ok(121 * (l - 4) * (l - 6) >= b * b, "density b=%d" % b)
# hRc: (12 w + 148) Theta <= b when w*16*Theta <= m and 592*Theta <= m
for _ in range(2000):
    Th = random.randint(1, 10 ** 6)
    m = random.randint(592 * Th, 10 ** 12)
    w = m // (16 * Th)
    g.ok(2 * (6 * w + 74) * Th <= m + 1, "hRc")
for s in rows:
    g.note(s)
g.done()

g = G("L long case (m < w * 16 * L^36)")
rows = []
for L in LSAMPLES:
    S = Mon(16, 36)
    gsq = 2 * S                                  # gcd(x^2, m) <= 2S   (lg_gcd_num)
    G2 = gsq ** 2                                # gcd(x^3, m) <= (2S)^2
    g.ok(G2.c == 1024 and G2.e == 72)
    A2 = 64 * Lp(2) * 40 * S                     # forcing: N2 >= b/20, N3 >= b/(2S)
    g.ok(A2.c == 40960 and A2.e == 38)
    A1 = 48 * Lp(1) * A2
    Q2raw = 32 * G2 * A2 ** 3
    Q2 = Lp(189)
    g.ok(Q2raw.le(Q2, L), "Q2 <= L^189")
    kE = le_m(g, 4 * G2 ** 2 * A1 ** 7, "long ends forcing size")
    q = Q2 ** 2
    UV = Q2 ** 2
    G3 = 35 * UV ** 3                            # |V^2 (27U - 8V)| <= 35 (L^378)^3
    Q3raw = 32 * G3 * A2 ** 3
    Q3 = Lp(1251)
    g.ok(Q3raw.le(Q3, L), "Q3 <= L^1251")
    kM = le_m(g, 4 * G3 ** 2 * A1 ** 7, "long middle forcing size")
    B = 3 * q * Q3
    C = 3 * q * Q3                               # |qK + 2rV| <= q Q3 + 2 Q3 UV = 3 L^1629
    D = B ** 2 * UV
    Z = 3 * Q3 * B * UV
    ent = [Z * UV, q * C ** 2, B * UV * C, Z * UV]
    Dm = Mon(9, 3636)
    g.ok(D.c == 9 and D.e == 3636, "D")
    for x in ent:
        g.ok(x.le(Dm, L), "entry")
    E = 64 * Dm
    GK = Lp(3637)
    g.ok(E.le(GK, L) and Dm.le(GK, L), "G = K = L^3637")
    W = 3 + 64 * L ** 2 * (6 + 10 * Dm.val(L))
    g.ok(W <= L ** 3639, "W <= L^3639")
    Wm = Lp(3639)
    Th = Lp(47304)
    g.ok((Mon(2 ** 72, 0) * GK ** 2 * GK * Wm ** 10).le(Th, L), "Theta = L^47304")
    kq = le_m(g, G2 * Dm * 2, "end blocks in QS (G2 * D < m)")
    kr = le_m(g, 120 * Th * 1, "long hRc")
    ka = le_m(g, Mon(2 ** 63, 0) * GK ** 4 * Th ** 9, "long hadd")
    kf = le_m(g, Mon(4 * 1536 ** 7, 7) * GK ** 2 * Th ** 7, "long hfine")
    kb = le_m(g, Mon(192, 36), "b >= 192 L^36 (cube end density)")
    if L == LSAMPLES[0]:
        rows.append("heights: Q2 = L^189, q,U,V <= L^378, G3 <= 35 L^1134, Q3 = L^1251, B,C <= 3 L^1629, D <= 9 L^3636")
        rows.append("W <= L^3639, G = K = L^3637, Theta = L^47304")
        rows.append("exponents: ends size %d, middle size %d, hfine %d, **hadd %d**" % (kE, kM, kf, ka))
# density of the long forcing: 20 N2 >= b, N3 + 6 >= w, m < w*S, b >= 12 S  =>  40 S N2 N3 >= b^2
for _ in range(3000):
    S_ = random.randint(1, 10 ** 4)
    b = random.randint(12 * S_ + 13, 10 ** 9)
    m = b - 1
    w = m // S_ + 1
    N2 = -(-b // 20)
    N3 = w - 6
    g.ok(40 * S_ * N2 * N3 >= b * b, "long density")
# lg_gcd_num: w <= N + 4, m < w P, 12 <= w, (N - 2) g <= m  =>  g <= 2P
for _ in range(3000):
    P = random.randint(1, 1000)
    w = random.randint(12, 10 ** 5)
    m = random.randint(1, w * P - 1)
    N = w - 4
    gg = m // (N - 2)
    g.ok(gg <= 2 * P, "lg_gcd_num")
for s in rows:
    g.note(s)
g.note("other sizes: end blocks in QS %d, hRc %d, b >= 192 L^36: %d" % (kq, kr, kb))
g.note("largest exponent of L used anywhere: %d  (capacity %d; ratio %.3f; at e = 8000000 capacity 950000, ratio %.3f)"
       % (MAXEXP[0], KCAP, KCAP / MAXEXP[0], 950000 / MAXEXP[0]))
g.done()


def absorb(q):
    t = 0
    while LMIN ** t < q.c:
        t += 1
    return Lp(q.e + t)


def long_chain(ks):
    """the hadd exponent of the long case when the short-case cut-off is L^ks (rows rounded as in the design)"""
    S = Mon(16, ks)
    G2 = (2 * S) ** 2
    A2 = 64 * Lp(2) * 40 * S
    Q2 = absorb(32 * G2 * A2 ** 3)
    q = Q2 ** 2
    UV = Q2 ** 2
    G3 = 35 * UV ** 3
    Q3 = absorb(32 * G3 * A2 ** 3)
    D = (3 * q * Q3) ** 2 * UV
    GK = absorb(64 * D)
    Wm = absorb(Mon(5761, 2) * Mon(D.c, D.e))      # 3 + 64 L^2 (6 + 10 D) <= 5761 L^2 * D / 9 ... crude: one more power
    Wm = Lp(D.e + 3)
    Th = absorb(Mon(2 ** 72, 0) * GK ** 2 * GK * Wm ** 10)
    return absorb(Mon(2 ** 63, 0) * GK ** 4 * Th ** 9).e, Th.e, D.e


g = G("L sensitivity: the short-case cut-off exponent")
h36 = long_chain(36)
g.ok(h36[0] == 440287 and h36[1] == 47304 and h36[2] == 3636, "reproduces the design: %s" % (h36,))
for ks in [34, 35, 36, 37, 38, 40]:
    hh = long_chain(ks)
    g.note("Theta_s = L^%d: D <= 9 L^%d, Theta = L^%d, hadd L^%d  (%s capacity 670000)"
           % (ks, hh[2], hh[1], hh[0], "within" if hh[0] <= KCAP else "ABOVE"))
g.done()

g = G("L cubic algebra of the long case (exact integers)")
for _ in range(2000):
    m = random.randint(2, 10 ** 6)
    a, c, q, r = [random.randint(-10 ** 6, 10 ** 6) for _ in range(4)]
    U = q * a ** 3 % m
    V = q * c ** 3 % m
    K = r * (3 * a * c * c - 2 * c ** 3) % m
    B = 3 * q * r
    T_ = q * K + 2 * r * V
    D = B * B * V
    Z = 3 * r * B * V
    g.ok((D * a ** 3 - Z * U) % m == 0 and (D * a * a * c - q * T_ * T_) % m == 0
         and (D * a * c * c - B * V * T_) % m == 0 and (D * c ** 3 - Z * V) % m == 0, "allFour")
    X1 = c * c * (3 * a - 2 * c)
    g.ok((V * V * (27 * U - 8 * V)) % gcd(X1, m) == 0, "mixed_gcd")
g.done()

# ---------------------------------------------------------------- B: binary, parametric
g = G("B size identities and the two final inequalities")
for _ in range(4000):
    W = random.randint(2, 10 ** random.randint(1, 12))
    Gg = random.randint(1, 10 ** random.randint(0, 12))
    K = random.randint(1, 10 ** random.randint(0, 12))
    Th = 2 ** 72 * Gg ** 2 * K * W ** 10 + random.randint(0, 10 ** 9)
    Af = 32 * Th
    Ac = 1024 * W
    Rf = 16 * Gg * Af ** 2
    Rc = 16 * Gg * Ac ** 2
    g.ok(Rc == 2 ** 24 * Gg * W ** 2)
    g.ok(4 * (Af * Rf) * Rf ** 3 == 2 ** 63 * Gg ** 4 * Th ** 9, "4 P R^3 = 2^63 G^4 Theta^9")
    g.ok(32 * W <= Th and Ac <= Af)
    # uniqueness of the lift at h0: |p' r - p r'| <= (Ac + Af) Rf Rc < b
    g.ok((Ac + Af) * Rf * Rc <= 2 ** 63 * Gg ** 4 * Th ** 9, "uniqueness")
    # alignment size 160 K G Af^3 < m
    g.ok(160 * K * Gg * Af ** 3 <= 2 ** 63 * Gg ** 4 * Th ** 9, "align size")
    # (i)  (64 W)^2 (1+2W)^2 (W+2)^2 W <= Theta      (2 Bm |p - g| <= 1, Bm = 32 W)
    g.ok(4096 * W ** 2 * (1 + 2 * W) ** 2 * (W + 2) ** 2 * W <= Th, "(i)")
    # (ii) (12 Rc Bm)^2 * 16 K W * (W+2)^2 W < Theta  (12 Rc Bm |e| < 1)
    g.ok((12 * Rc * 32 * W) ** 2 * 16 * K * W * (W + 2) ** 2 * W < Th, "(ii)")
g.done()

g = G("B scalar_obstruction")
for _ in range(20000):
    Rc = 10 ** random.uniform(0, 6)
    Bm = 10 ** random.uniform(0, 6)
    a = cmath.rect(random.uniform(1, 5) / Rc, random.uniform(0, 7))
    p = cmath.rect(random.uniform(1, 5) / Bm, random.uniform(0, 7))
    gg = p - cmath.rect(random.uniform(0, 1) / (2 * Bm), random.uniform(0, 7))
    e = a * gg / 6
    g.ok(12 * Rc * Bm * abs(e) >= 1 - 1e-9, "scalar")
g.done()

g = G("B smoothing and big_mode on small alphabets (floating point)")
mx = [0.0, 0.0, 0.0]
for b in [20, 23, 30, 41, 60]:
    for _ in range(40):
        dens = random.uniform(0.06, 0.94)
        Sf = [d for d in range(b) if random.random() < dens]
        if not (b <= 20 * len(Sf) <= 19 * b):
            continue
        F = {h: sum(e1(h * d / b) for d in Sf) for h in sres(b)}
        a = {h: F[h].conjugate() / b for h in F}
        Wr = sum(abs(a[h]) for h in a)
        W = max(2, math.ceil(Wr))
        h0 = max((h for h in F if h != 0), key=lambda h: abs(F[h]))
        g.ok(b <= 32 * W * abs(F[h0]) + 1e-9, "big_mode")
        mx[2] = max(mx[2], b / (32 * W * abs(F[h0])))
        f = [1.0 if d in set(Sf) else 0.0 for d in range(b)]
        for Th in [4, 8, 40, 200, 5000]:
            S_ = [h for h in F if b <= Th * abs(F[h])]
            P = [sum(a[h] * e1(h * d / b) for h in S_) for d in range(b)]
            g.ok(max(abs(x) for x in P) <= W + 1e-9, "|P| <= W")
            err2 = sum(abs(a[h]) ** 2 for h in F if h not in S_)
            l2 = sum(abs(P[d] - f[d]) ** 2 for d in range(b)) / b
            g.ok(abs(err2 - l2) < 1e-8, "Parseval")
            g.ok(Th * err2 <= W + 1e-9, "Theta * ||P - f||^2 <= W")
            idem = sum(abs(P[d] - P[d] ** 2) ** 2 for d in range(b)) / b
            g.ok(Th * idem <= (W + 2) ** 2 * W + 1e-9, "Theta ||P - P^2||^2 <= (W+2)^2 W")
            mx[0] = max(mx[0], Th * err2 / W)
            mx[1] = max(mx[1], Th * idem / ((W + 2) ** 2 * W))
g.note("largest ratios: ||P-f||^2 %.3f, ||P-P^2||^2 %.4f, big_mode %.3f" % tuple(mx))
g.done()


# ---------------------------------------------------------------- F: frequency lemma, tightening
def qY(m, X, U, al, be, k):
    return X + m * (U - (k + 1) * X) + m * m * (al + be * k + X * comb(k, 2))


def bdig(b, p, Y):
    M = (b - 1) ** p
    return b * (Y % M) // M


g = G("F per-bin inequalities and the tightening step (exact residues, floating sums)")
st = dict(cases=0, dom=0, e0zero=0, mxa=0.0, mxb=0.0, mxc=0.0, mxp=0.0, mxe=0.0, exp=0.0)
EPS = 1e-7
for m in [5, 6, 7, 8, 9, 10, 12]:
    b = m + 1
    M = m ** 3
    for _ in range(45):
        X = random.randint(-3 * m, 3 * m)
        if random.random() < 0.3:
            X = random.choice([d for d in range(1, m + 1) if m % d == 0]) * random.randint(1, 3)
        U, al, be = [random.randint(-50, 50) for _ in range(3)]
        k1 = random.randint(0, 30)
        N = random.randint(max(1, m // 2), m)
        h = random.choice([x for x in sres(b) if x != 0])
        ys = [qY(m, X, U, al, be, k1 + i) for i in range(N)]
        E = sum(e1(h * bdig(b, 3, y) / b) for y in ys)
        cs = {}
        Ss = {}
        tot = 0
        for j in sres(M):
            th = j + h / b
            cj = (1 - e1(-th)) / (1 - e1(-th / M)) / M
            nu = h + j * b
            Sj = sum(e1(((nu * y) % M) / M) for y in ys)
            cs[j] = cj
            Ss[j] = Sj
            tot += cj * Sj
        g.ok(abs(tot - E) < 1e-6, "qsum_expand m=%d" % m)
        st["exp"] = max(st["exp"], abs(tot - E))
        order = sorted(sres(M), key=lambda j: -abs(cs[j] * Ss[j]))
        gX = gcd(X, m)
        for idx, j in enumerate(order[:6] + random.sample(list(sres(M)), 25)):
            nu = h + j * b
            d1 = m // gcd((nu * X) % m, m)
            r = gX * d1
            g.ok((r * nu) % m == 0, "bad_den")
            p = r * nu // m
            g.ok(p != 0, "p != 0")
            # (a) |c_j| * 2|p| m <= r b
            ra = abs(cs[j]) * 2 * abs(p) * m / (r * b)
            g.ok(ra <= 1 + EPS, "(a) m=%d j=%d ratio %.6f" % (m, j, ra))
            st["mxa"] = max(st["mxa"], ra)
            x = (2 * p * X) % m
            e0 = x if 2 * x <= m else x - m
            if e0 != 0:
                rb = abs(Ss[j]) * abs(e0) / (r * m)
                g.ok(rb <= 1 + EPS, "(b) drift ratio %.6f" % rb)
                st["mxb"] = max(st["mxb"], rb)
            # (c) Weyl with the true order d1 (shift bound, H = d1) and bin_weyl with A' = isqrt(d1)
            rc = d1 * abs(Ss[j]) / (math.sqrt(N * m * d1) + d1 * d1)
            g.ok(rc <= 1 + EPS, "(c) weyl ratio %.6f" % rc)
            st["mxc"] = max(st["mxc"], rc)
            Ap = isqrt(d1)
            g.ok(abs(Ss[j]) <= m / Ap + Ap * Ap + EPS, "(c') bin_weyl")
            if idx == 0:
                st["cases"] += 1
                if abs(E) > 1e-9 and abs(E) <= 2 * abs(cs[j]) * abs(Ss[j]) + 1e-12:
                    st["dom"] += 1
                    Aeff = b / abs(E)
                    rp = abs(p) / (Aeff * r)
                    g.ok(rp <= 1 + EPS, "|p| <= A r: ratio %.6f" % rp)
                    st["mxp"] = max(st["mxp"], rp)
                    g.ok(d1 < 16 * Aeff ** 2 + EPS or m < 64 * Aeff ** 3, "d1 < 16 A^2 (or m < 64 A^3)")
                    if e0 != 0:
                        re_ = abs(e0) / (2 * Aeff * r)
                        g.ok(re_ <= 1 + EPS, "|e0| <= 2 A r: ratio %.6f" % re_)
                        st["mxe"] = max(st["mxe"], re_)
                    else:
                        st["e0zero"] += 1
g.note("%d blocks; the largest bin carries at least half of |E| in %d of them (e0 = 0 in %d of these)"
       % (st["cases"], st["dom"], st["e0zero"]))
g.note("largest ratios: (a) coefficient %.4f, (b) drift %.4f, (c) Weyl %.4f, |p|/(A r) %.4f, |e0|/(2 A r) %.4f; expansion error %.1e"
       % (st["mxa"], st["mxb"], st["mxc"], st["mxp"], st["mxe"], st["exp"]))
g.done()

g = G("F algebra of the tightening (exact rationals)")
for _ in range(20000):
    m = random.randint(10, 10 ** 6)
    b = m + 1
    A = random.randint(1, 1000)
    r = random.randint(1, 10 ** 4)
    # (T2): c (2|p| m) <= r b and b <= 2 A c m  =>  |p| <= A r      (c > 0 real)
    c = Fr(random.randint(1, 10 ** 6), 10 ** 6)
    if b <= 2 * A * c * m:
        pmax = (r * b) / (c * 2 * m)          # largest |p| allowed by the first inequality
        g.ok(pmax <= A * r, "T2")
    # (T3): S <= m/(4A) + 16A^2 and b <= 2 A S  =>  m < 64 A^3
    S = Fr(m, 4 * A) + 16 * A * A
    if b <= 2 * A * S:
        g.ok(m < 64 * A ** 3, "T3")
    # (T5): S |e0| <= r m and b <= 2 A S  =>  |e0| < 2 A r
    S2 = Fr(random.randint(1, m * 1000), 1000)
    if b <= 2 * A * S2:
        e0max = (r * m) / S2
        g.ok(e0max < 2 * A * r, "T5")
    # (T6): |q e0 - 2 p tau| <= K*2Ar + 2*Ar*K = 4 K A r <= 64 K G A^3 when r <= 16 G A^2  (fq_align with G' = 32 G A^3, A' = 1)
    Gg = random.randint(1, 100)
    K = random.randint(1, 10 ** 6)
    rr = random.randint(1, 16 * Gg * A * A)
    g.ok(K * (2 * A * rr) + 2 * (A * rr) * K <= 5 * K * (32 * Gg * A ** 3) * 1, "T6 fits fq_align")
    g.ok(2 * A * rr <= 32 * Gg * A ** 3 and A * rr <= 2 * (32 * Gg * A ** 3), "fq_align hypotheses")
# sizes implied by hbig : 4 G^2 A1^7 <= m with 48 * LL * A <= A1, LL >= 2
for _ in range(5000):
    A = random.randint(1, 50)
    Gg = random.randint(1, 50)
    A1 = 48 * random.randint(2, 40) * A
    m = 4 * Gg ** 2 * A1 ** 7 + random.randint(0, 100)
    g.ok(64 * A ** 3 <= m, "64 A^3 <= m")
    g.ok(2 * Gg * (16 * Gg * A ** 3) < m, "2 G |p| < m")
g.done()

# ---------------------------------------------------------------- R: routes and the contributed ledger
g = G("R the contributor's own ledger (referee C's numbers)")
g.ok(2564 * 10 * 300 == 7692000, "H^300")
g.ok(Fr(2564 * 10) * Fr(2904, 10) == 7445856, "A^12 = H^290.4")
g.ok(2564 * 10 * 242 == 6204880, "H^242")
g.ok(abs(2564 * 10 * 225 + log10(4) - 5769000.6) < 0.01, "4 H^225")
g.note("declared H^300 = 10^7692000; used A^12 = H^290.4 = 10^7445856; additivity 4H^225 = 10^5769000.6; direct discards H^242 = 10^6204880")
g.note("route A has no inequality A <= m^(1/12): its Frequency lemma has the size condition 4 G^2 (48 LL A)^7 <= m, binding is 2^63 G^4 Theta^9 <= m")
g.done()


def route_model(lam10, linear, freq, verbose=False):
    """log10 of the m needed, exact constants (no rounding to powers of L), at log10(Lambda) = lam10.
    linear: 'l1' (64 L^2) or 'lp' (uniform, C1 = 2.5e5, dual form); freq: 'F12B' or 'new'."""
    lam2 = 2 * lam10 + log10(64)
    C1 = log10(2.5e5)
    nQ = 16

    def forcing(n2, n3):  # log10 A with b <= A |E|
        if linear == 'l1':
            return n2 + n3 + lam2
        return (101 * (C1 + n2) + 100 * n3) / 99

    def rel(Gg, A):       # heights (q, tau) and the A that the frequency lemma sees
        if freq == 'new':
            return log10(32) + Gg + 3 * A, log10(32) + Gg + 3 * A
        A_ = A + log10(48) + lam10
        return log10(4) + Gg + 5 * A_, Gg + 3 * A_

    def binary(W, Gg, K):
        if linear == 'l1':
            Bm = log10(32) + W
            Pi = W
            if freq == 'new':
                Ac = log10(2 * nQ) + Bm
                Rc = log10(16) + Gg + 2 * Ac
            else:
                Ac = log10(2 * nQ) + Bm + log10(48) + lam10
                Rc = Gg + 2 * Ac
            # Theta > (12 Rc Bm)^2 * nQ K Pi * (Pi+2)^2 * W
            Th = 2 * (log10(12) + Rc + Bm) + log10(nQ) + K + 3 * Pi + log10(4) + W
        else:
            Bm = (100 * log10(400 / 19) + 101 * W) / 99
            Ac = log10(2 * nQ) + Bm
            Rc = log10(16) + Gg + 2 * Ac
            # eps^2 = W^1.01 / Theta^0.99, Pi = W^1.01 Theta^0.01
            base = 2 * (log10(12) + Rc + Bm) + log10(nQ) + K + log10(4) + 1.01 * W + 3 * 1.01 * W
            Th = base / 0.96
        Af = log10(2 * nQ) + Th
        if freq == 'new':
            need = log10(4 * 16 ** 4) + 4 * Gg + 9 * Af
        else:
            Af += log10(48) + lam10
            need = log10(8) + 4 * Gg + 11 * Af
        return Th, need

    Wfam = lam2 if linear == 'l1' else C1
    # short case
    A_s = forcing(log10(11), log10(11))
    qh, th = rel(log10(121), A_s)
    K_s = max(qh, th + log10(2))
    Th_s, need_s = binary(log10(16) + Wfam, log10(242), K_s)
    S = log10(16) + Th_s
    # long case
    G2 = 2 * (log10(2) + S)
    A2 = forcing(log10(20), log10(2) + S)
    q2, t2 = rel(G2, A2)
    q = 2 * q2
    UV = q2 + t2
    G3 = log10(35) + 3 * UV
    r3, K3 = rel(G3, A2)
    B = log10(3) + q + r3
    C = log10(3) + max(q + K3, r3 + UV)
    D = 2 * B + UV
    Z = log10(3) + r3 + B + UV
    ent = max(Z + UV, q + 2 * C, B + UV + C)
    W = log10(10) + D + Wfam + log10(1.7)
    GK = log10(64) + max(D, ent)
    Th, need = binary(W, GK, GK)
    if verbose:
        return dict(S=S, D=D, W=W, Theta=Th, need=need)
    return need


g = G("R routes (floating point model with the exact constants; indicative)")
for name, lin, fr in [("A0  l1 linear, F12B frequency lemma", 'l1', 'F12B'),
                      ("A   l1 linear, log-free frequency lemma", 'l1', 'new'),
                      ("B   uniform l^1.01 linear, log-free frequency lemma", 'lp', 'new')]:
    # fixed point: m = 10^M, Lambda = M * log2(10)
    M = 8.0e6
    for _ in range(60):
        lam10 = log10(M * log2(10) + 1)
        M = route_model(lam10, lin, fr)
    at8 = route_model(log10(8e6 * log2(10) + 1), lin, fr)
    g.ok(True)
    g.note("%-52s needs 10^%.0f at Lambda(10^8000000); self-consistent threshold 10^%.0f" % (name, at8, M))
d = route_model(log10(8e6 * log2(10) + 1), 'l1', 'new', verbose=True)
g.note("route A, exact constants, at 10^8000000: log10 S = %.1f, D = %.0f, W = %.0f, Theta = %.0f, need = %.0f"
       % (d["S"], d["D"], d["W"], d["Theta"], d["need"]))
g.note("route A as designed (rows rounded to powers of L): L^%d <= m; at L = 2^24 this is 10^%.0f, at 10^8000000 (L = 26575425) it is 10^%.0f"
       % (MAXEXP[0], MAXEXP[0] * log10(2 ** 24), MAXEXP[0] * log10(26575425)))
g.done()

# ---------------------------------------------------------------- Y: uniform linear lemma (route B only)
g = G("Y uniform linear lemma on small data (floating point; route B only)")


def linLab(m, B, s, y0, i):
    n = (B + s * i) % m
    return n + (1 if y0 <= n else 0)


P_ = 101 / 100
R_ = 202 / 201
mxn = 0.0
mxd = -1e9
mxK = 0.0
mxV = 0.0
for m in [7, 12, 30, 60, 64, 105]:
    b = m + 1
    env = {j: (3.0 if j == 0 else 3.0 / (2 * abs(j) - 1)) for j in sres(m)}
    Kc = sum(v ** R_ for v in env.values())
    mxK = max(mxK, Kc)
    for _ in range(25):
        s = random.choice([random.randint(0, m - 1), m // 2, m // 3, 0, 1])
        gs = gcd(s, m) if s else m
        N = random.randint(1, min(3 * m // gs, m + 2))
        B = random.randint(0, m - 1)
        y0 = random.randint(0, m)
        Gl = {l: abs(sum(e1(l * (B + s * i) / m) for i in range(N))) for l in range(m)}
        Vc = sum((Gl[l] / m) ** R_ for l in range(m))
        mxV = max(mxV, Vc)
        tot = 0.0
        for h in sres(b):
            Eh = abs(sum(e1(h * linLab(m, B, s, y0, i) / b) for i in range(N)))
            dom = sum(env[j] * Gl[(h + j) % m] for j in sres(m))
            g.ok(Eh <= dom + 1e-7, "domination m=%d" % m)
            mxd = max(mxd, Eh - dom)
            tot += (Eh / b) ** P_
        mxn = max(mxn, tot ** (1 / P_))
# the telescoping bound for the p-series: rho_j = j^(-1/201), rho_j^202 <= 201 (rho_{j-1} - rho_j)
for j in list(range(2, 3000)) + [10 ** 6, 10 ** 9]:
    rj = j ** (-1 / 201)
    rj1 = (j - 1) ** (-1 / 201)
    g.ok(rj ** 202 <= 201 * (rj1 - rj) * (1 + 1e-9), "telescoping j=%d" % j)
ps = sum(j ** (-R_) for j in range(1, 200000))
g.ok(ps <= 202)
# Young on Z/m, exponents (r, r; p), random nonnegative sequences
for _ in range(300):
    m = random.randint(2, 40)
    Kq = [random.random() ** 3 for _ in range(m)]
    Vq = [random.random() ** 3 for _ in range(m)]
    conv = [sum(Kq[j] * Vq[(h - j) % m] for j in range(m)) for h in range(m)]
    lhs = sum(x ** P_ for x in conv) ** (1 / P_)
    rhs = sum(x ** R_ for x in Kq) ** (1 / R_) * sum(x ** R_ for x in Vq) ** (1 / R_)
    g.ok(lhs <= rhs * (1 + 1e-9), "Young")
# the integer form of the three-factor Hoelder inequality: (sum x^200 y z)^202 <= (sum x^202)^200 (sum y^202)(sum z^202)
for _ in range(300):
    n = random.randint(1, 30)
    xs = [random.uniform(0.8, 1.0) for _ in range(n)]
    ys = [random.uniform(0.8, 1.0) for _ in range(n)]
    zs = [random.uniform(0.8, 1.0) for _ in range(n)]
    lhs = 202 * math.log(sum(x ** 200 * y * z for x, y, z in zip(xs, ys, zs)))
    rhs = 200 * math.log(sum(x ** 202 for x in xs)) + math.log(sum(y ** 202 for y in ys)) + math.log(sum(z ** 202 for z in zs))
    g.ok(lhs <= rhs + 1e-9, "Hoelder 200+1+1")
g.note("largest l^1.01 norm of a block's normalised transform: %.3f  (constant of the design for route B: (1222*209)^(201/202) = %.0f)"
       % (mxn, (1222 * 209) ** (201 / 202)))
g.note("domination |E(h)| <= sum_j env(j)|G_(h+j)|: largest difference %.3f; sum env^r* <= %.1f (bound 1222); sum (|G_l|/m)^r* <= %.2f (bound 205)"
       % (mxd, mxK, mxV))
g.note("sum_{j<200000} j^(-202/201) = %.3f <= 202" % ps)
g.done()

print()
print("TOTAL: %d groups, %d checks, %d failures" % (len(GROUPS), sum(x.n for x in GROUPS), FAILS))
