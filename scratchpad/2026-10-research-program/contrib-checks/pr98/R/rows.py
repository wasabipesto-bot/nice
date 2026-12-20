"""Row constants, the remainder `rem` of PR 98 §1 (NB §1, §4, §5 costs), and the caps of NB cap.py,
all in rigorous interval arithmetic (ia.py). Derived from the PROOF.md texts only."""
import pickle, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import gcd
from ia import I, PI, abs_sin_pi, iroot, imin, imax, upq, dn

M = int(os.environ.get("RECOMP_M", "16000000"))
SUF = "" if M == 16_000_000 else "_M%d" % M
ROWS = [(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)]
# mu of NB §5 (millionths, rounded down there): an input cited from C12.66
MU = {(3, 3): 4778, (4, 4): 4549, (4, 8): 2886, (7, 7): 4992, (8, 8): 5001, (9, 9): 5924, (9, 27): 2009}
JMAX = 4096

a = F(1, 2) - F(1, M)
T0 = F(M, 20) - 3
PI2 = PI * PI
Y = 1 / (2 * PI2 * I(a * a))           # 1/(2 pi^2 a^2)
y0 = F(2) * a / 3
C = F(203, 1000)


def xs_for_g(g):
    """x_j intervals j=0..JMAX for w=.076g, h=.023999g"""
    fn = "xs_g%d.pkl" % g
    if os.path.exists(fn):
        return pickle.load(open(fn, "rb"))
    w = F(76, 1000) * g
    h = F(23999, 10 ** 6) * g
    xs = [I(w)]
    den = PI2 * I(h)
    for j in range(1, JMAX + 1):
        num = abs_sin_pi(w * j) * abs_sin_pi(h * j)
        xs.append(num / (den * (j * j)))
    pickle.dump(xs, open(fn, "wb"))
    return xs


class Row:
    def __init__(self, g, d):
        self.g, self.d = g, d
        self.e = d // g
        assert self.e * g == d
        self.w = F(76, 1000) * g
        self.h = F(23999, 10 ** 6) * g
        self.Z0 = F(M, d)
        self.x = xs_for_g(g)
        self.S = iroot(I(self.Z0), 2) / I(T0)
        self.b0 = 1 / (4 * iroot(I(T0), 2))
        self.s = self.S - self.b0           # exact s lies in this interval
        self.A = 1 / iroot(I(self.Z0), 4)   # Z0^(-1/4)
        self.sqrtZ0 = iroot(I(self.Z0), 2)

    def sqrt_over_Z0(self, k):
        return iroot(I(F(k) / self.Z0), 2)

    # ---------------- NB §1 ------------------------------------------------
    def costs(self):
        g, w, h, x = self.g, self.w, self.h, self.x
        a2 = I(a * a)
        main = I(w * a * a / g)
        fej = I(F(M) / (600 * T0)).sq()
        loss = I(w) * ((I(y0) - a2 / g) * fej + I(2 * g ** 3) / (3 * PI2 * PI2 * a2 * (64 ** 3)))
        ch = 1 / (PI2 * I(h))            # x_j <= ch / j^2
        sx = I(0)
        for j in range(1, JMAX + 1):
            sx = sx + x[j]
        u = 2 * sx + 2 * ch / JMAX
        base = self.S * (I(w) + u - I(w * y0))
        # axis
        ax = I(0)
        for k in range(1, JMAX + 1):
            p = (self.sqrt_over_Z0(k) - self.s).pos()
            if p.hi == 0:
                continue
            ax = ax + 2 * (I(w) * Y / (k * k) + I(y0) * x[k]) * p
        ax = ax + 4 * (I(y0) * ch + I(w) * Y) / (64 * self.sqrtZ0)
        tail = self.tail(u, ch)
        rem = main - loss - base - ax - tail
        self.parts = dict(main=main, loss=loss, base=base, axis=ax, tail=tail, rem=rem, u=u)
        self.rem = rem
        return self.parts

    def tail(self, u, ch):
        x = self.x
        v = 1 - I(y0)
        # K = sum_{i!=0} sqrt|i| y_i <= 2Y(sum_{i<=64} i^-3/2 + 1/4)
        kk = I(0)
        for i in range(1, 65):
            kk = kk + 1 / (iroot(I(i), 2) * i)
        K = 2 * Y * (kk + F(1, 4))
        # H = sum_{j!=0} sqrt|j| x_j
        hh = I(0)
        for j in range(1, JMAX + 1):
            hh = hh + iroot(I(j), 2) * x[j]
        H = 2 * hh + 4 * ch / 64
        # u' = sum_{|j|>64} x_j
        up_ = I(0)
        for j in range(65, JMAX + 1):
            up_ = up_ + x[j]
        uprime = 2 * up_ + 2 * ch / JMAX
        vprime = 2 * Y / 64
        best_x = best_y = None
        for B in (32, 64):
            rank = iroot(I(F(B ** 3) / (4 * self.Z0 * self.Z0)), 6)
            # x side: blocks of j in (64, 4096]
            U = I(0); V = I(0)
            for st in range(65, JMAX + 1, B):
                blk = range(st, st + B)
                mx = max(x[j].hi for j in blk)
                mv = max((iroot(I(j), 2) * x[j]).hi for j in blk)
                U = U + I(mx); V = V + I(mv)
            U = U + ch / (JMAX * JMAX) + ch / (B * JMAX)
            V = V + ch / iroot(I(JMAX ** 3), 2) + 2 * ch / (B * 64)
            U = 2 * U; V = 2 * V
            cx = 2 * self.A * (U * K + V * v) + rank * uprime * v
            # y side: blocks of i in (64, 4096], y_i <= Y/i^2
            Uy = I(0); Vy = I(0)
            for st in range(65, JMAX + 1, B):
                Uy = Uy + Y / (st * st)
                Vy = Vy + Y / (iroot(I(st), 2) * st)
            Uy = Uy + Y / (JMAX * JMAX) + Y / (B * JMAX)
            Vy = Vy + Y / iroot(I(JMAX ** 3), 2) + 2 * Y / (B * 64)
            Uy = 2 * Uy; Vy = 2 * Vy
            cy = 2 * self.A * (Uy * H + Vy * u) + rank * vprime * u
            if best_x is None or cx.hi < best_x.hi:
                best_x = cx
            if best_y is None or cy.hi < best_y.hi:
                best_y = cy
        return best_x + best_y

    # ---------------- caps (NB §5, cap.py description; (4) of NB §4) -------
    def xk(self, j):
        if j <= JMAX:
            return self.x[j]
        return I(0, (1 / (PI2 * I(self.h) * (j * j))).hi)

    _sq = {}

    @classmethod
    def sqhi(cls, q):
        q = F(q)
        v = cls._sq.get(q)
        if v is None:
            v = iroot(I(q), 2).hi
            cls._sq[q] = v
        return v

    def rhs4(self, L, N, r, cP_lo, KP, monotone=False):
        """upper bound of the right side of NB (4); with monotone=True replace gcd(k,r) by k
        (a bound that is nonincreasing in r)"""
        tot = F(0)
        Yh = Y.hi
        for k in range(1, 65):
            gk = k if monotone else gcd(k, r)
            al = self.sqhi(F(gk, r))
            sub = (iroot(I(k), 2).lo * cP_lo) if k <= KP else 0
            p = al - sub
            if p <= 0:
                continue
            tot += upq(2 * self.xk(k * N).hi * Yh / ((k * L) ** 2) * p)
        tot += (4 * Y / (3 * PI * (L * L * N * 64 * 8) * iroot(I(r), 2))).hi
        return tot

    def caps(self):
        mu = F(MU[(self.g, self.d)], 10 ** 6)
        # exclusion of L or N above 64
        ch = 1 / (PI2 * I(self.h))
        assert (6 * I(self.w) * Y / (65 * 65)).hi < mu
        assert (2 * Y * F(7, 5) * ch / (65 * 65)).hi < mu
        caps = {}
        for L in range(1, 65):
            for N in range(1, 65):
                if gcd(L, N) != 1:
                    continue
                q = L * L + N * N
                cP_lo = iroot(I(F(q) / self.Z0), 4).lo
                KP = min(64 // L, 64 // N)
                # exceptional: r^2 (L^2+N^2) < Z0
                r = 1
                while F((r + 1) ** 2 * q) < self.Z0:
                    r += 1
                if not F(r * r * q) < self.Z0:
                    continue
                # monotone upper bound: find the least rr with Fm(rr) < mu; all r >= rr fail
                if self.rhs4(L, N, 1, cP_lo, KP, True) < mu:
                    continue
                lo_, hi_ = 1, r + 1   # Fm(lo_) >= mu; hi_ = r+1 treated as failing
                if self.rhs4(L, N, r, cP_lo, KP, True) >= mu:
                    lo_ = r
                else:
                    while hi_ - lo_ > 1:
                        mid = (lo_ + hi_) // 2
                        if self.rhs4(L, N, mid, cP_lo, KP, True) >= mu:
                            lo_ = mid
                        else:
                            hi_ = mid
                r = min(r, lo_)
                while r >= 1:
                    if self.rhs4(L, N, r, cP_lo, KP) >= mu:
                        break
                    r -= 1
                if r >= 1:
                    caps[(L, N)] = r
                    nxt = self.rhs4(L, N, r + 1, cP_lo, KP) if F((r + 1) ** 2 * q) < self.Z0 else None
                    self.capmargin = getattr(self, "capmargin", [])
                    self.capmargin.append(((L, N), r, float(self.rhs4(L, N, r, cP_lo, KP) - mu),
                                           None if nxt is None else float(mu - nxt)))
        self.capd = caps
        return caps


if __name__ == "__main__":
    which = [tuple(map(int, s.split(","))) for s in sys.argv[1:]] or ROWS
    out = {}
    for g, d in which:
        R = Row(g, d)
        P = R.costs()
        print((g, d), {k: (float(v.lo) * 1e6, float(v.hi) * 1e6) for k, v in P.items()}, flush=True)
        cp = R.caps() if not SUF else {}
        print((g, d), "caps", cp, "count", sum(cp.values()), flush=True)
        cm = getattr(R, "capmargin", [])
        print((g, d), "cap margins (rhs(cap)-mu, mu-rhs(cap+1))", cm, flush=True)
        out[(g, d)] = dict(parts=P, caps=cp, S=R.S, b0=R.b0, s=R.s)
    pickle.dump(out, open("rows_%s%s.pkl" % ("_".join("%d-%d" % r for r in which), SUF), "wb"))
