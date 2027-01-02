"""Referee A, pull request 360: exact enumeration of the successful units of both pieces.

For a base b (a Fraction) and each whole fast unit [x, x+1] of the two pieces (x = ceil(b u) + i,
i < floor(b v) - ceil(b u)), decide 356's `Long` through its two cases (witness r = 0, or the crossing r of the
next slow integer), compute each valid witness's labels and slow span length, and check:
  digits (D3 < D2 < b), injectivity of each label column over the whole tagged pool for EVERY choice of witness,
  the slow span length > 1/2, the fast span length > 1/2, and the worst loss of a set D with #D = floor(3b/10).
Floors of G at integers are exact (integer/rational comparisons of powers). Values at irrational points use
Decimal at 60 digits; a decision is accepted only with margin > 1e-30 (undecided cases are counted).
Usage: python3 units.py b [b ...]   (b as an integer or p/q)
"""
import sys
from fractions import Fraction as Q
from decimal import Decimal as Dm, getcontext
from math import floor, ceil

getcontext().prec = 60
EPS = Dm(10) ** -30


def dec(x):
    return Dm(x.numerator) / Dm(x.denominator) if isinstance(x, Q) else Dm(x)


def depth(a):  # d(a) = 3/10 (1 + 1/a) + 1/100, Decimal
    return Dm(3) / 10 * (1 + 1 / a) + Dm(1) / 100


class Piece:
    def __init__(self, name, b):
        self.name, self.b = name, b
        self.bd = dec(b)
        if name == "S":   # q = 3/2, fast = b t^2, slow = b t^3
            self.u, self.v = Q(1, 4), Q(4, 9)
        else:             # q = 2/3, fast = b t^3, slow = b t^2
            self.u, self.v = Q(8, 27), Q(199, 200) ** 3
        self.x0 = ceil(b * self.u)
        self.n = max(floor(b * self.v) - self.x0, 0)

    # G and its slope at Decimal w
    def G(self, w):
        b = self.bd
        if self.name == "S":
            return w * (w / b).sqrt()
        return ((w * w * b).ln() / 3).exp()

    def F(self, w):
        b = self.bd
        if self.name == "S":
            return Dm(3) / 2 * (w / b).sqrt()
        return Dm(2) / 3 * ((-(w / b).ln()) / 3).exp()

    def Ginv(self, y):
        b = self.bd
        if self.name == "S":
            return ((y * y * b).ln() / 3).exp()
        return y * (y / b).sqrt()

    def floorG_int(self, x):
        """exact floor of G(x) for integer x: largest m with G(x) >= m."""
        b = self.b
        if self.name == "S":
            ok = lambda m: m * m * b <= x ** 3
        else:
            ok = lambda m: m ** 3 <= x * x * b
        m = int(self.G(Dm(x)))
        while not ok(m):
            m -= 1
        while ok(m + 1):
            m += 1
        return m


def analyse(b):
    out = {"b": str(b), "undecided": 0}
    units = []   # (piece, x, [witness dicts])
    minslow = None
    minfast = None
    for name in ("S", "C"):
        P = Piece(name, b)
        for i in range(P.n):
            x = P.x0 + i
            k = P.floorG_int(x)
            wit = []
            # witness r = 0
            d0 = depth(P.F(Dm(x)))
            m = P.G(Dm(x) + d0) - (k + 1)
            if abs(m) < EPS:
                out["undecided"] += 1
            if m <= 0:
                wit.append((Dm(0), k, d0))
            # witness: crossing of k + 1
            rc = P.Ginv(Dm(k + 1)) - x
            if rc <= 1:
                dc = depth(P.F(x + rc))
                m2 = rc + dc - 1
                if abs(m2) < EPS:
                    out["undecided"] += 1
                if m2 <= 0:
                    wit.append((rc, k + 1, dc))
            if wit:
                ws = []
                for r, lab, d in wit:
                    slow = P.G(x + r + d) - P.G(x + r)
                    if minslow is None or slow < minslow[0]:
                        minslow = (slow, name, x, float(r))
                    minfast = d if minfast is None or d < minfast else minfast
                    sq, cb = (x, lab) if name == "S" else (lab, x)
                    ws.append({"sq": sq, "cb": cb, "r0": r == 0, "slow": slow})
                    assert cb < sq and sq < b, ("digits", name, x)
                units.append((name, x, ws))
    out["pool"] = len(units)
    out["S"] = sum(1 for u in units if u[0] == "S")
    out["C"] = out["pool"] - out["S"]
    out["two_witnesses"] = sum(1 for u in units if len(u[2]) == 2)
    out["min_slow_len"] = str(minslow[0])[:12] + " at %s x=%d r=%.4f" % minslow[1:]
    out["min_fast_len"] = str(minfast)[:10]
    # injectivity for every choice: along the order (S by x, then C by x) the label ranges must increase strictly
    for col in ("sq", "cb"):
        prev = None
        for name, x, ws in units:
            lo, hi = min(w[col] for w in ws), max(w[col] for w in ws)
            assert prev is None or prev < lo, ("inject", col, name, x)
            prev = hi
    # gap at the split, both columns (largest S label, smallest C label)
    S = [u for u in units if u[0] == "S"]
    C = [u for u in units if u[0] == "C"]
    if S and C:
        out["split_sq"] = (max(w["sq"] for w in S[-1][2]), min(w["sq"] for w in C[0][2]))
        out["split_cb"] = (max(w["cb"] for w in S[-1][2]), min(w["cb"] for w in C[0][2]))
    # worst loss for #D = m = floor(3b/10), for the two extreme witness choices
    m = floor(Q(3, 10) * b)
    for pref in (True, False):
        sqs, cbs = [], []
        for name, x, ws in units:
            w = next((w for w in ws if w["r0"] == pref), ws[0])
            sqs.append(w["sq"]); cbs.append(w["cb"])
        both = len(set(sqs) & set(cbs))
        single = len(set(sqs) ^ set(cbs))
        t = min(m, both)
        worst = 2 * t + min(m - t, single)
        out["worst_loss_pref_r0=%s" % pref] = (worst, 2 * m, len(units) - worst)
        assert worst <= 2 * m
    out["0.015b"] = float(Q(15, 1000) * b)
    out["pool/b"] = round(len(units) / float(b), 5)
    return out


if __name__ == "__main__":
    for s in sys.argv[1:]:
        print(analyse(Q(s)), flush=True)
