# Referee A, PR 258: the indexed family rebuilt from the recorded definitions, exact fractions.
# Standard library only. Size limit: every enumeration is asserted below LIMIT items.
from fractions import Fraction as F
from itertools import combinations, permutations
from collections import Counter
import sys

LIMIT = 3_000_000


def lam(b, j):
    return 1 - F(2 * j, b)


def fresh(hist, nletters, x):
    return x != 0 and x not in hist[:nletters]


def windows(p, R, n, l, t):
    b, B = p * R, R ** (n + 1)
    sub = lambda a, c: max(a - c, 0)
    return (2 * B <= b ** n and B * p ** sub(n, l) <= b ** n and
            B <= b ** sub(n, t) and B * p ** sub(n, t) <= b ** sub(n, l))


def bin_dev(p, R, hist, j, c, t, centre="weighted", zero=True):
    b = p * R
    k = min(j, t)
    letters = [y for y in range(b) if y % R == c and (zero or y != 0)]
    val = F(sum(fresh(hist, 2 * k, y) for y in letters), p)
    if centre == "weighted":
        u = F(len(letters), p) * lam(b, k)
    else:  # ordinary centre lambda_j
        u = lam(b, j)
    return val - u


class Words:
    """All x < b^n, digits units first; class tallies for E = 1 and E = R."""

    def __init__(self, p, R, n):
        self.p, self.R, self.n, self.b = p, R, n, p * R
        assert self.b ** n <= LIMIT
        self.mods = [R ** n, R ** (n + 1)]
        self.size = {m: Counter() for m in self.mods}
        self.distinct = []  # (x, digit tuple) with distinct digits
        self.rep = {m: Counter() for m in self.mods}
        for x in range(self.b ** n):
            dg = tuple(x // self.b ** q % self.b for q in range(n))
            for m in self.mods:
                self.size[m][x % m] += 1
            if len(set(dg)) == n:
                self.distinct.append((x, dg))
            else:
                for m in self.mods:
                    self.rep[m][x % m] += 1

    def charge(self):
        """max over classes, positions, letters of count*p/|W| on distinct words."""
        out = {}
        for m in self.mods:
            cnt = Counter()
            for x, dg in self.distinct:
                for q, y in enumerate(dg):
                    cnt[(x % m, q, y)] += 1
            out[m] = max(F(v * self.p, self.size[m][c]) for (c, q, y), v in cnt.items())
        return out

    def devs(self, hist, j, mode="lean"):
        S = set(y for y in range(1, self.b) if y not in hist[:2 * j])
        good = {m: Counter() for m in self.mods}
        for x, dg in self.distinct:
            if all(y in S for y in dg):
                for m in self.mods:
                    good[m][x % m] += 1
        out = []
        L = lam(self.b, j) ** self.n
        for m in self.mods:
            for c in range(m):
                W = self.size[m][c]
                if mode == "lean":
                    out.append(F(good[m][c], W) - L)
                elif mode == "renorm":
                    out.append(F(good[m][c], W - self.rep[m][c]) - L)
                elif mode == "record_w":  # C4.44 target w * lambda^n
                    out.append(F(good[m][c], W) - F(W - self.rep[m][c], W) * L)
        return out


def family_devs(p, R, n, s, hist, j, words, extras=(), bincentre="weighted", zero=True, wmode="lean"):
    devs = []
    for c in range(R):
        for t in range(s + 1):
            devs.append(("bin", c, t, bin_dev(p, R, hist, j, c, t, bincentre if t < j else "weighted", zero)))
    wd = words.devs(hist, j, wmode)
    k = 0
    for m in words.mods:
        for c in range(m):
            devs.append(("word", m, c, wd[k])); k += 1
    for e in extras:
        devs.append(("extra",) + e[:2] + (e[2](hist, j),))
    return devs


def pair_extra(p, R):
    b = p * R
    def dev(hist, j):
        h = F(sum(fresh(hist, 2 * min(j, 2), y) and fresh(hist, 2 * min(j, 11), y + 1) for y in range(1, 31)), 30)
        return h - lam(b, min(j, 2)) * lam(b, min(j, 11))
    return ("pair", "(y,y+1)", dev)


def under(p, R, hist):
    return max(Counter(y % R for y in hist).values(), default=0) <= p // 2


def part_59():
    p, R, n, j, s = 59, 2, 3, 7, 11
    b = p * R
    print("== p=59 R=2 n=3 j=7 s=11 ==")
    print("windows(1,2):", windows(p, R, n, 1, 2), " 40(n+1)<=3p:", 40 * (n + 1) <= 3 * p,
          " 8j<=b:", 8 * j <= b, " i<s:", j + n < s)
    w = Words(p, R, n)
    ch = w.charge()
    print("max letter mass * p: ordinary", ch[R ** n], float(ch[R ** n]), " narrow", ch[R ** (n + 1)], float(ch[R ** (n + 1)]))
    maxrep = {m: max(F(w.rep[m][c], w.size[m][c]) for c in range(m)) for m in w.mods}
    print("max repeat fraction 1-w: ordinary", maxrep[R ** n], float(maxrep[R ** n]), " narrow", maxrep[R ** (n + 1)], float(maxrep[R ** (n + 1)]),
          " bound 2n(n-1)/p =", F(2 * n * (n - 1), p))
    for hist in [tuple(range(1, 15)), tuple(range(2, 30, 2))]:
        assert len(set(hist)) == 2 * j and 0 not in hist and under(p, R, hist)
        base = family_devs(p, R, n, s, hist, j, w)
        Dv = max(abs(d[-1]) for d in base)
        arg = max(base, key=lambda d: abs(d[-1]))
        withx = family_devs(p, R, n, s, hist, j, w, extras=[pair_extra(p, R)])
        Dx = max(abs(d[-1]) for d in withx)
        print("hist", hist[:3], "...: D vacant", Dv, float(Dv), "attained by", arg[:3], "| D with pair", Dx, float(Dx))
        # balance read-off: |spare(2j)/p - lambda_j| <= D for both bins
        for c in range(R):
            sp = sum(1 for y in range(b) if y % R == c and fresh(hist, 2 * j, y))
            assert abs(F(sp, p) - lam(b, j)) <= Dv
        # mutants
        rn = family_devs(p, R, n, s, hist, j, w, wmode="renorm")
        print("   mutant renormalised: D", float(max(abs(d[-1]) for d in rn)), " classes changed",
              sum(a[-1] != c[-1] for a, c in zip(base, rn) if a[0] == "word"))
        rw = family_devs(p, R, n, s, hist, j, w, wmode="record_w")
        print("   C4.44 centre w*lam^n: D", float(max(abs(d[-1]) for d in rw)),
              " max |word dev| lean", float(max(abs(d[-1]) for d in base if d[0] == 'word')),
              " record_w", float(max(abs(d[-1]) for d in rw if d[0] == 'word')))
        oc = family_devs(p, R, n, s, hist, j, w, bincentre="ordinary")
        print("   mutant ordinary centre on early bins: D", float(max(abs(d[-1]) for d in oc)))
        nz = family_devs(p, R, n, s, hist, j, w, zero=False)
        Dnz = max(abs(d[-1]) for d in nz)
        sp0 = sum(1 for y in range(b) if y % R == 0 and fresh(hist, 2 * j, y))
        print("   mutant zero left out (weighted centre (p-1)/p*lam): D", float(Dnz),
              " bin0 dev Lean", float(F(sp0, p) - lam(b, j)), " mutant", float(nz[s][-1]))
        # regime chosen without extras: fine branch selected at D vacant, extra slot exceeds it
        ex = withx[-1][-1]
        print("   regime without extras: D_vacant < 1/10:", Dv < F(1, 10), " |pair dev| =", abs(ex), float(abs(ex)),
              " exceeds D_vacant:", abs(ex) > Dv)


def part_small():
    p, R, n, s = 5, 2, 4, 5
    b = p * R
    print("== p=5 R=2 n=4 ==  windows(1,2):", windows(p, R, n, 1, 2))
    w = Words(p, R, n)
    ch = w.charge()
    print("max letter mass * p: ordinary", ch[R ** n], " narrow", ch[R ** (n + 1)])
    pairs = empty = changed = 0
    for jj in range(5):
        for hist in combinations(range(1, b), 2 * jj):
            S = set(range(1, b)) - set(hist)
            good = {m: Counter() for m in w.mods}
            for x, dg in w.distinct:
                if all(y in S for y in dg):
                    for m in w.mods:
                        good[m][x % m] += 1
            for m in w.mods:
                for c in range(m):
                    pairs += 1
                    g = good[m][c]
                    empty += g == 0
                    changed += F(g, w.size[m][c]) != F(g, w.size[m][c] - w.rep[m][c])
    print("class/history pairs", pairs, "no survivors", empty, "changed by renormalising", changed)
    # repeats present in every class?
    print("classes with repeats:", sum(1 for m in w.mods for c in range(m) if w.rep[m][c] > 0), "of", R ** n + R ** (n + 1))


def part_p3():
    p, R = 3, 2
    b = p * R
    hs = list(permutations(range(1, b), 4))
    bad = 0
    spur = set()
    for h in hs:
        for jj in range(3):
            for c in range(R):
                for t in range(4):
                    k = min(jj, t)
                    direct = F(len([y for y in range(b) if y % R == c and y != 0 and y not in h[:2 * k]]), p)
                    d = bin_dev(p, R, h, jj, c, t)
                    if d != direct - lam(b, k):
                        bad += 1
        # odd bin, deadline 0, depth 1, ordinary centre
        spur.add(bin_dev(p, R, h, 1, 1, 0, centre="ordinary"))
    print("== p=3 R=2 == ordered histories", len(hs), "mismatches", bad,
          "ordinary-centre deviation of odd bin, deadline 0, depth 1:", spur)


def part_witness():
    # R = 1, n = 1, p = 29, j = 0, s = 2: every hypothesis of indexed_four, vacant extras
    p, R, n, s = 29, 1, 1, 2
    print("== witness p=29 R=1 n=1 j=0 s=2 ==  windows(0,0):", windows(p, R, n, 0, 0),
          " 40(n+1)<=3p:", 40 * (n + 1) <= 3 * p)
    w = Words(p, R, n)
    d = family_devs(p, R, n, s, (), 0, w)
    print("   D_0 =", max(abs(x[-1]) for x in d), "slots (unsigned)", len(d), "+ b^40 extras")


if __name__ == "__main__":
    part_p3()
    part_witness()
    part_small()
    part_59()
    sys.stdout.flush()
