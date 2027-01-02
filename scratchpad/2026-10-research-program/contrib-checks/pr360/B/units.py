"""Referee B, pull request 360: rebuild the successful units of 358 from the definitions and test the end
statements of 360 (digits, unique_labels, loss, split order, strict half-unit spans) on exact data.

Objects (from the Lean text of 356/358, not from the contribution's code):
  piece 1: q = 3/2, fast coordinate w = b t^2 on [b/4, 4b/9], slow Y(w) = b (w/b)^(3/2) = b t^3
  piece 2: q = 2/3, fast coordinate w = b t^3 on [8b/27, b (199/200)^3], slow Y(w) = b (w/b)^(2/3) = b t^2
  units: x = ceil(b u) + i, 0 <= i < floor(b v) - ceil(b u)
  Long: some r in [0,1], r = 0 or Y(x+r) an integer, r + d(s) <= 1 with s = slope at x+r, d(s) = 31/100 + 3/(10 s),
        and floor Y constant on [x+r, x+r+d) <=> Y(x+r+d) <= floor Y(x+r) + 1 (Y continuous increasing).
All witnesses r are enumerated (Lean picks one by choice, so every choice must work).
Decisions at 90 significant digits; any decision closer than 1e-70 is counted as a tie and listed.
Usage: python3 units.py b1 b2 ...   or   python3 units.py range LO HI   (small-b survey, one line per failure)
"""
import sys
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Q
from math import isqrt, ceil, floor

getcontext().prec = 90
EPS = Dm(10) ** -70
TIES = []
THIRD = Dm(1) / 3


def icbrt(n):
    x = int(round(n ** (1.0 / 3))) if n < 2**900 else 1 << (n.bit_length() // 3)
    while x ** 3 > n:
        x -= 1
    while (x + 1) ** 3 <= n:
        x += 1
    return x


def cmp(a, b, what):
    d = a - b
    if abs(d) < EPS:
        TIES.append((what, str(a)[:30], str(b)[:30]))
        return 0
    return 1 if d > 0 else -1


def dfloor(z):
    return int(z.to_integral_value(rounding="ROUND_FLOOR"))


class Piece:
    def __init__(self, q, u, v, b):
        self.q, self.b, self.B = q, b, Dm(b)
        self.lo, self.hi = Q(b) * u, Q(b) * v       # fast range in scaled units (exact rationals)
        self.start = ceil(self.lo)
        self.units = max(floor(self.hi) - self.start, 0)

    def Y(self, w):
        if self.q == "3/2":
            return (w ** 3 / self.B).sqrt()
        return (self.B * w * w) ** THIRD

    def slope(self, w):
        if self.q == "3/2":
            return Dm(3) / 2 * (w / self.B).sqrt()
        return Dm(2) / 3 * (self.B / w) ** THIRD

    def floorY_int(self, x):  # exact floor of Y at an integer x
        if self.q == "3/2":
            return isqrt(x ** 3 // self.b)       # m^2 b <= x^3
        return icbrt(self.b * x * x)              # m^3 <= b x^2

    def witness_w(self, m):  # Y(w) = m
        if self.q == "3/2":
            return (Dm(m) ** 2 * self.B) ** THIRD
        return (Dm(m) ** 3 / self.B).sqrt()

    def witnesses(self, x):
        """All (w, floorY(w), e) with the Long conditions met, for the unit [x, x+1]."""
        out = []
        m0 = self.floorY_int(x)
        m1 = self.floorY_int(x + 1)  # integers m with Y(x) < m <= Y(x+1) are m0+1 .. m1
        cands = [(Dm(x), m0, "r=0")] + [(self.witness_w(m), m, "slow") for m in range(m0 + 1, m1 + 1)]
        for w, m, kind in cands:
            s = self.slope(w)
            d = Dm(31) / 100 + Dm(3) / (10 * s)
            e = w + d
            if cmp(e, Dm(x + 1), "end<=x+1") > 0:
                continue
            if cmp(self.Y(e), Dm(m + 1), "slow top") > 0:
                continue
            out.append((w, m, e, s, d, kind))
        return out


def pieces(b):
    return [Piece("3/2", Q(1, 4), Q(4, 9), b), Piece("2/3", Q(8, 27), Q(199, 200) ** 3, b)]


def analyse(b, masks=64, full=True):
    P1, P2 = pieces(b)
    rows = []  # (piece, i, list of (D2, D3)) in the order piece 1 then piece 2
    stat = dict(b=b, succ1=0, succ2=0, units1=P1.units, units2=P2.units, minslow=None, minfastw=None,
                mingap=None, fits_fail=0, digit_fail=0, point_fail=0, multi=0, rzero=0, slowb=0, both=0)
    for pn, P in ((1, P1), (2, P2)):
        for i in range(P.units):
            x = P.start + i
            W = P.witnesses(x)
            if not W:
                continue
            stat["succ%d" % pn] += 1
            if len(W) > 1:
                stat["multi"] += 1
            labels = []
            for (w, m, e, s, d, kind) in W:
                Yw, Ye = P.Y(w), P.Y(e)
                if kind == "r=0":
                    stat["rzero"] += 1
                    if Yw == Dm(m):
                        stat["both"] += 1
                else:
                    stat["slowb"] += 1
                # Fits for both spans (strict half width, top)
                fw = e - w - Dm(1) / 2
                sw = Ye - Yw - Dm(1) / 2
                ok = (cmp(fw, 0, "fast wide") > 0 and cmp(e, Dm(x + 1), "fast top") <= 0 and
                      cmp(sw, 0, "slow wide") > 0 and cmp(Ye, Dm(m + 1), "slow top2") <= 0 and
                      dfloor(w) == x)
                if not ok:
                    stat["fits_fail"] += 1
                stat["minslow"] = sw if stat["minslow"] is None else min(stat["minslow"], sw)
                stat["minfastw"] = fw if stat["minfastw"] is None else min(stat["minfastw"], fw)
                if pn == 1:
                    D2, D3, sqlo, cblo = x, m, w, Yw
                else:
                    D2, D3, sqlo, cblo = m, x, Yw, w
                g = sqlo - cblo - 1
                stat["mingap"] = g if stat["mingap"] is None else min(stat["mingap"], g)
                if not (0 <= D3 < D2 < b):
                    stat["digit_fail"] += 1
                # labels are the floors of b t^2, b t^3 at points t of the portion (start and 99% along)
                if full:
                    for frac in (Dm(1) / 1000, Dm(999) / 1000):  # interior points (the start is a tie)
                        wf = w + frac * d
                        t = (wf / P.B).sqrt() if pn == 1 else (wf / P.B) ** THIRD
                        f2, f3 = dfloor(P.B * t * t), dfloor(P.B * t * t * t)
                        if (f2, f3) != (D2, D3):
                            stat["point_fail"] += 1
                labels.append((D2, D3))
            rows.append((pn, i, labels))
    # unique labels under every choice: consecutive successful units strictly ordered in both labels
    order_fail = []
    for (pa, ia, la), (pb, ib, lb) in zip(rows, rows[1:]):
        for k in (0, 1):
            if max(l[k] for l in la) >= min(l[k] for l in lb):
                order_fail.append((pa, ia, pb, ib, "D2" if k == 0 else "D3", la, lb))
    allD2 = [l[0] for _, _, la in rows for l in la]
    allD3 = [l[1] for _, _, la in rows for l in la]
    stat["order_fail"] = len(order_fail)
    stat["inj"] = (len(set(allD2)) == len(allD2) and len(set(allD3)) == len(allD3))
    stat["pool"] = len(rows)
    # mutant: slow label read at the unit's left end x (floor Y(x)) instead of at the portion's start
    alt = [(P1 if pn == 1 else P2).floorY_int((P1 if pn == 1 else P2).start + i) for pn, i, _ in rows]
    a1 = [a for (pn, _, _), a in zip(rows, alt) if pn == 1]
    a2 = [a for (pn, _, _), a in zip(rows, alt) if pn == 2]
    stat["alt_slow_label_collisions"] = (len(a1) - len(set(a1)), len(a2) - len(set(a2)))
    stat["alt_label_differs"] = sum(1 for (pn, i, la), a in zip(rows, alt) if a != la[0][1 if pn == 1 else 0])
    # loss: choice = first witness; label graph (vertices digits, edges units), exact max coverage
    edges = [la[0] for _, _, la in rows]
    loss_fail = 0
    import random
    rnd = random.Random(b)
    digits_used = sorted(set(d for e in edges for d in e))
    for _ in range(masks):
        k = rnd.randint(0, max(1, len(digits_used) // 3))
        D = set(rnd.sample(digits_used, min(k, len(digits_used))))
        lost = sum(1 for e in edges if e[0] in D or e[1] in D)
        if lost > 2 * len(D):
            loss_fail += 1
    stat["loss_fail"] = loss_fail
    # max coverage: components of the degree<=2 graph
    adj = {}
    for a, c in edges:
        adj.setdefault(a, []).append(c)
        adj.setdefault(c, []).append(a)
    maxdeg = max((len(v) for v in adj.values()), default=0)
    seen, T2, T1 = set(), 0, 0
    for v in adj:
        if v in seen:
            continue
        comp, stack = [], [v]
        seen.add(v)
        while stack:
            z = stack.pop()
            comp.append(z)
            for y in adj[z]:
                if y not in seen:
                    seen.add(y)
                    stack.append(y)
        E = sum(len(adj[z]) for z in comp) // 2
        T2 += E // 2
        T1 += E % 2
    kD = (3 * b) // 10
    cover = 2 * min(kD, T2) + min(kD - min(kD, T2), T1)
    stat["maxdeg"] = maxdeg
    stat["min_clean_at_3b/10"] = len(edges) - cover
    # M3 mutant: loss <= 2#D - 1 must fail: a digit that is the D2 of one unit and the D3 of another
    deg2 = sorted(v for v, nb in adj.items() if len(nb) == 2)
    stat["digits_of_degree_2"] = len(deg2)
    if deg2:
        D = {deg2[0]}
        lost = sum(1 for e in edges if e[0] in D or e[1] in D)
        stat["M3_instance"] = (deg2[0], "lost", lost, "with #D=1")
    return stat, order_fail


def fmt(z):
    return "None" if z is None else "%.12f" % float(z)


if __name__ == "__main__":
    args = sys.argv[1:]
    if args and args[0] == "range":
        lo, hi = int(args[1]), int(args[2])
        first = {}
        for b in range(lo, hi + 1):
            st, of = analyse(b, masks=8, full=False)
            bad = []
            if st["digit_fail"]:
                bad.append("digits")
            if st["order_fail"] or not st["inj"]:
                bad.append("labels")
            if st["fits_fail"]:
                bad.append("fits")
            if st["loss_fail"]:
                bad.append("loss")
            for k in bad:
                first.setdefault(k, b)
            if bad:
                print(b, bad, "minslow", fmt(st["minslow"]), "mingap", fmt(st["mingap"]),
                      "orderfail", of[:1])
        print("RANGE", lo, hi, "first failure per statement:", first, "ties", len(TIES))
    else:
        for a in args:
            b = int(a)
            st, of = analyse(b)
            st = {k: (fmt(v) if isinstance(v, Dm) else v) for k, v in st.items()}
            print(st)
            if of:
                print("ORDER FAILURES", of[:3])
        print("ties", len(TIES), TIES[:5])
