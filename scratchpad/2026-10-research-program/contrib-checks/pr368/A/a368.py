"""Referee A, pull request 368: own exact checks of the covered-cut lemmas.

G(x) = m (x/m)^q, m = b*B, q = 3/2 or 2/3, p = 1/q.  Every comparison of G with a rational is decided
exactly with integers (q = 3/2: G(x) >= y iff x^3 >= m y^2; q = 2/3: iff m x^2 >= y^3).  Comparisons that
involve an irrational slope are evaluated in Decimal at 90 digits; the smallest absolute margin of every
such decision is printed (a margin below 1e-60 would be reported as an undecided tie).
"""
import sys, random
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext

getcontext().prec = 90
EPS = Dm("1e-60")
HALF = Dm(1) / 2


class Piece:
    def __init__(self, q, b, B):
        self.q, self.b, self.B, self.m = q, b, B, b * B
        self.qd = Dm(3) / 2 if q == Fr(3, 2) else Dm(2) / 3
        self.pd = Dm(1) / self.qd
        self.md = Dm(self.m)
        self.minmargin = None
        self.ties = 0

    # exact sign of G(x) - y for rationals x, y >= 0
    def cmp(self, x, y):
        x, y, m = Fr(x), Fr(y), self.m
        if self.q == Fr(3, 2):
            l, r = x ** 3, m * y ** 2
        else:
            l, r = m * x ** 2, y ** 3
        return (l > r) - (l < r)

    def floorG(self, x):
        n = int(float(self.m * (Fr(x) / self.m) ** float(self.q))) if x > 0 else 0
        n = max(n - 2, 0)
        while self.cmp(x, n + 1) >= 0:
            n += 1
        while n > 0 and self.cmp(x, n) < 0:
            n -= 1
        return n

    def maxpre(self, n):  # largest integer j >= 0 with G(j) <= n
        j = int(self.m * (n / self.m) ** (1 / float(self.q)))
        j = max(j - 2, 0)
        while self.cmp(j + 1, n) <= 0:
            j += 1
        while j > 0 and self.cmp(j, n) > 0:
            j -= 1
        return j

    # Decimal versions
    def Gd(self, x):
        return self.md * (Dm(x) / self.md) ** self.qd

    def Gpd(self, x):
        return self.qd * (Dm(x) / self.md) ** (self.qd - 1)

    def Ginv(self, y):
        return self.md * (Dm(y) / self.md) ** self.pd

    def note(self, margin):
        a = abs(margin)
        if self.minmargin is None or a < self.minmargin:
            self.minmargin = a
        if a < EPS:
            self.ties += 1
        return margin >= 0

    # slope band on the closed unit [k, k+1], exact (G' monotone)
    def inband(self, k):
        m = self.m
        if self.q == Fr(3, 2):  # G' = 1.5 sqrt(x/m): in [2/3,1] iff 16/81 <= x/m <= 4/9
            return 81 * k >= 16 * m and 9 * (k + 1) <= 4 * m
        return 27 * k >= 8 * m and k + 1 <= m  # G' = (2/3)(x/m)^(-1/3)


def depth(a):
    return Dm(31) / 100 + Dm(3) / (10 * a)


def long_candidates(P, k):
    """All offsets r allowed by `Long` on the fast unit [k, k+1]; each as (start, slope, abs slow label,
    slow width minus 1/2).  `Long` holds iff the list is non-empty."""
    out = []
    n0 = P.floorG(k)
    a = P.Gpd(k)
    dd = depth(a)
    top = P.Gd(Dm(k) + dd)
    if P.note(Dm(n0 + 1) - top):  # r = 0: fits below the next slow integer
        out.append((Dm(k), a, n0, top - P.Gd(k) - HALF, dd))
    n1 = P.floorG(k + 1)
    for n in range(n0 + 1, n1 + 1):  # slow crossings inside (k, k+1]
        if P.cmp(k + 1, n) == 0:
            continue  # r = 1: r + d(F r) > 1
        xs = P.Ginv(n)
        a = P.qd * (Dm(n) / P.md) ** (1 - P.pd)
        dd = depth(a)
        e = xs + dd
        ok1 = P.note(Dm(k + 1) - e)
        ok2 = P.note(Dm(n + 1) - P.Gd(e))
        if ok1 and ok2:
            out.append((xs, a, n, P.Gd(e) - Dm(n) - HALF, dd))
    return out


def supports(P, n, cache):
    """364's `Supports` for the slow unit [n, n+1] of the inverse graph, decided independently:
    exists x in [G^-1(n), G^-1(n+1)] with min(floor x + 1, G^-1(n+1)) - x >= d(G'(x))."""
    if n in cache:
        return cache[n]
    x0, x1 = P.Ginv(n), P.Ginv(n + 1)
    j0 = P.maxpre(n)  # floor of G^-1(n)
    exact0 = P.cmp(j0, n) == 0
    cands = [(Dm(j0) if exact0 else x0, j0)]
    j = j0 + 1
    while P.cmp(j, n + 1) < 0:
        cands.append((Dm(j), j))
        j += 1
    res = False
    for x, fl in cands:
        y = min(Dm(fl + 1), x1)
        if P.note(y - x - depth(P.Gpd(x))):
            res = True
            break
    cache[n] = res
    return res


def masks(b, rng):
    yield "empty", set()
    yield "zero", {0}
    yield "low quarter", set(range(b // 4))
    yield "mult of 4", set(range(0, b, 4))
    yield "all", set(range(b))
    yield "top 3/10", set(range(b - (3 * b) // 10, b))
    for t in range(3):
        yield "random 3/10 #%d" % t, set(rng.sample(range(b), (3 * b) // 10))


def run(q, b, B, rng, out):
    P = Piece(q, b, B)
    m = m_ = P.m
    stats = dict(rows=0, units=0, kept=0, multi=0, label_bad=0, order_bad=0, inside_bad=0,
                 sup_bad=0, checks=0, rejected=0, charge_bad=0, count_bad=0, clipped=0,
                 clip_fail=0, rowsQ=0, minwidth=None, zeroth=0)
    cache = {}
    Pmin = -(-B // 8)
    for Pp in range(Pmin, B):  # Row q P B b: B/8 <= P, P+1 <= B
        base = b * Pp
        Qs = set()
        for i in range(b):
            if P.inband(base + i):
                Qs.add(P.floorG(base + i) // b)
        for Qq in sorted(Qs):
            cut = [i for i in range(b) if P.inband(base + i) and P.cmp(base + i, b * Qq) >= 0
                   and P.cmp(base + i + 1, b * Qq + b) <= 0]
            if not cut:
                continue
            u, v = cut[0], cut[-1] + 1
            assert cut == list(range(u, v))
            stats["rows"] += 1
            rowQ = (8 * Qq >= B and Qq + 1 <= B)
            stats["rowsQ"] += rowQ
            K = {}
            for i in range(u, v):
                stats["units"] += 1
                c = long_candidates(P, base + i)
                if c:
                    K[i] = c
            stats["kept"] += len(K)
            lo_img, hi_img = base + u, base + v  # image of the cut: [G(lo), G(hi)]
            prev_max = None
            for i in sorted(K):
                c = K[i]
                stats["multi"] += len(c) > 1
                labs = [n - b * Qq for (_, _, n, _, _) in c]
                if any(not (0 <= s < b) for s in labs):
                    stats["label_bad"] += 1
                if prev_max is not None and not (prev_max < min(labs)):
                    stats["order_bad"] += 1
                prev_max = max(labs)
                for (xs, a, n, wmarg, dd) in c:
                    # Inside: fast Fits (width > 1/2, top <= k+1), slow Fits (width > 1/2), left/right
                    okf = dd > HALF and xs >= base + i and xs + dd <= Dm(base + i + 1)
                    if not (okf and wmarg > 0):
                        stats["inside_bad"] += 1
                    if stats["minwidth"] is None or wmarg < stats["minwidth"]:
                        stats["minwidth"] = wmarg
                    if not supports(P, n, cache):
                        stats["sup_bad"] += 1
            for name, D in masks(b, rng):
                stats["checks"] += 1
                bad = {r for r in D if supports(P, b * Qq + r, cache)}
                for pick in (0, -1):  # first and last admissible offset
                    kept = [i for i in K if i not in D]
                    lab = {i: K[i][pick][2] - b * Qq for i in kept}
                    rej = [i for i in kept if lab[i] in D]
                    both = [i for i in kept if lab[i] not in D]
                    if pick == 0:
                        stats["rejected"] += len(rej)
                    if len(set(lab[i] for i in rej)) != len(rej) or not set(lab[i] for i in rej) <= bad:
                        stats["charge_bad"] += 1
                    if len(kept) - len(bad) > len(both):
                        stats["count_bad"] += 1
                    # negative control: charge only slow units wholly inside the image of the cut
                    inner = {r for r in bad if P.cmp(lo_img, b * Qq + r) <= 0
                             and P.cmp(hi_img, b * Qq + r + 1) >= 0}
                    miss = [i for i in rej if lab[i] not in inner]
                    if pick == 0:
                        stats["clipped"] += len(miss)
                    if len(rej) > len(inner):
                        stats["clip_fail"] += 1
    out.write("q=%s b=%d B=%d m=%d: %s\n" % (q, b, B, m_, {k: (str(v)[:12] if isinstance(v, Dm) else v)
                                                              for k, v in stats.items()}))
    out.write("   decimal decisions: smallest |margin| = %.3E, undecided (below 1e-60) = %d\n"
              % (P.minmargin, P.ties))
    return stats, P


def mutant_label_truncation(out):
    """Drop Cover.low: extend a cut below the slow parent; label = digit - bQ in natural subtraction."""
    q, b, B = Fr(3, 2), 216, 216
    P = Piece(q, b, B)
    for Pp in range(27, B):
        base = b * Pp
        for i in range(b - 1):
            if not (P.inband(base + i) and P.inband(base + i + 1)):
                continue
            n0, n1 = P.floorG(base + i), P.floorG(base + i + 1)
            c0, c1 = long_candidates(P, base + i), long_candidates(P, base + i + 1)
            if c0 and c1:
                Qq = (max(c1[0][2], c0[0][2]) // b) + 1  # a slow parent above both slow labels
                if c1[0][2] < b * Qq and P.cmp(base + i + 2, b * Qq + b) <= 0:
                    l0 = max(c0[0][2] - b * Qq, 0)
                    l1 = max(c1[0][2] - b * Qq, 0)
                    out.write("M-low: q=3/2 b=B=216 P=%d Q=%d fast i=%d,%d kept, slow digits %d,%d, "
                              "truncated labels %d,%d (collide: %s); Cover.low fails at i (G(k)<bQ: %s)\n"
                              % (Pp, Qq, i, i + 1, c0[0][2], c1[0][2], l0, l1, l0 == l1,
                                 P.cmp(base + i, b * Qq) < 0))
                    return


def mutant_weak_half():
    # Fits with lo + 1/2 <= hi in place of <: s = [0, 1/2], t = [1/2, 1]; both fit, s.hi <= t.lo,
    # digit s = digit t = 0.
    s, t = (Fr(0), Fr(1, 2)), (Fr(1, 2), Fr(1))
    fits = lambda w: w[0] >= 0 and w[0] + Fr(1, 2) <= w[1] and w[1] <= int(w[0]) + 1
    return fits(s) and fits(t) and s[1] <= t[0] and int(s[0]) == int(t[0])


def inversion_tests(out):
    rng = random.Random(7)
    worst = Dm(0)
    for q in (Fr(3, 2), Fr(2, 3)):
        P = Piece(q, 216, 216)
        for _ in range(200):
            x = Dm(rng.randint(1, 10 ** 8)) / Dm(10 ** 4)
            # turn: height p m (height q m x) = x
            y = P.Gd(x)
            back = P.md * (y / P.md) ** P.pd
            worst = max(worst, abs(back - x))
            # reciprocal: slope p (x^q) * slope q x = 1 (x > 0), slope q x = q x^(q-1)
            z = x / Dm(10 ** 5)
            sp = P.pd * (z ** P.qd) ** (P.pd - 1)
            sq = P.qd * z ** (P.qd - 1)
            worst = max(worst, abs(sp * sq - 1))
    out.write("turn/reciprocal at 400 random points: largest deviation %.2E\n" % worst)
    # exact instance: q = 3/2, x = m s^2 -> height = m s^3 (rational), back to m s^2
    m = 46656
    for s in (Fr(1, 2), Fr(2, 3), Fr(5, 9)):
        h = m * s ** 3
        assert (h / m) ** 2 == s ** 6  # (h/m)^(2/3) = s^2 exactly since s > 0
    out.write("turn exact at x = m s^2, s in {1/2, 2/3, 5/9}: ok\n")


def thresholds(out):
    T = 60000
    b0 = (32 * T ** 4) ** 5
    out.write("(32*60000^4)^5 = %d (%d digits, about %.4E)\n" % (b0, len(str(b0)), b0))
    out.write("0.006*b0 = %s ; B >= b0 ; 2T^2 = %d\n" % (Fr(6, 1000) * b0, 2 * T * T))
    # fast portion length bound: max d(a) on [2/3, 1] = d(2/3) = 31/100 + 9/20 = 19/25
    out.write("d(2/3) = %s, d(1) = %s, min a*d(a) = %s (at a = 2/3)\n"
              % (Fr(31, 100) + Fr(3, 10) * Fr(3, 2), Fr(61, 100), Fr(31, 100) * Fr(2, 3) + Fr(3, 10)))


if __name__ == "__main__":
    out = sys.stdout
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    rng = random.Random(368)
    if which in ("all", "misc"):
        thresholds(out)
        inversion_tests(out)
        out.write("M-weak-half: abstract instance with equal digits: %s\n" % mutant_weak_half())
        mutant_label_truncation(out)
    if which in ("all", "grid"):
        for (b, B) in ((216, 216), (100, 100), (64, 256), (40, 1000), (25, 400)):
            for q in (Fr(3, 2), Fr(2, 3)):
                run(q, b, B, rng, out)
                out.flush()
