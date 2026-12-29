"""Referee B, PR 230: exact evaluation of `term` on tiny cases (rates vacuous there), own code.

Three independent computations per test and sign, as formal sums  sum_k coeff_k * exp(t * k):
  REC  the record's objects: roots, CRT words (O §2), redraw of the top l pairs in two independent classes mod R^l
       (O §3.2), cutoff weight, H_i from the remaining sets S_min(i,d_q) (C4.44 notation), centre by the record;
  LEAN a transcription of the Lean definitions `term` -> C4.46 `timed` (respects on the two strings, stat, center);
  DRAW the weighted shorter root (own inverse at depth j) followed by the letter-by-letter killed draw (O §3.4),
       also the draw to the end without killing times the survival indicator.
"""
import random
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as F
from itertools import product
from math import prod

getcontext().prec = 60
LIMIT = 3_000_000  # roots x redraw pairs per case, checked before enumerating


def digits(x, b, n):
    out = []
    for _ in range(n):
        out.append(x % b)
        x //= b
    assert x == 0
    return out


def interleave(A, B):
    path = []
    for a, c in zip(A, B):
        path += [a, c]
    return path


def weight(path, p, R):
    """Cutoff weight of O §2 on a list of letters."""
    if any(x == 0 for x in path) or len(set(path)) != len(path):
        return F(0)
    cnt = {}
    for x in path:
        cnt[x % R] = cnt.get(x % R, 0) + 1
    w = F(1)
    for c, k in cnt.items():
        if k > p // 2:
            return F(0)
        mc = p - 1 if c == 0 else p
        w *= F(p ** k, prod(range(mc - k + 1, mc + 1)))
    return w


def roots(p, i, a0):
    return [a0 + p * h for h in range(p ** (i - 1))]


def words_at(y, p, R, i):
    c = pow(R, -i, p ** i)
    return [R ** i * ((c * pow(y, e, p ** i)) % p ** i) for e in (2, 3)]


# ---------------- record: H_i, centre ----------------
def H_rec(path, test, i):
    atoms, dues = test["atoms"], test["dues"]
    tot = F(0)
    for wa, tup in atoms:
        ok = True
        for q, x in enumerate(tup):
            h = min(i, dues[q])
            used = set(path[:2 * h])  # letters of the first h pairs
            if x == 0 or x in used:
                ok = False
                break
        if ok:
            tot += wa
    return tot


def lam(b, j, mut=False):
    return 1 - F(j if mut else 2 * j, b)


def center_rec(test, i, b, mut_w=False, mut_lam=False):
    if test["weighted"]:
        w = F(1) if mut_w else sum(a for a, _ in test["atoms"])
        return w * prod((lam(b, min(i, d), mut_lam) for d in test["dues"]), start=F(1))
    return lam(b, i, mut_lam) ** len(test["dues"])


def add(acc, k, v):
    if v:
        acc[k] = acc.get(k, 0) + v


def sub(A, B):
    out = dict(A)
    for k, v in B.items():
        add(out, k, -v)
    return {k: v for k, v in out.items() if v != 0}


def value(fs, t):
    t = Decimal(t.numerator) / Decimal(t.denominator)
    return sum((Decimal(v.numerator) / Decimal(v.denominator)) * (t * Decimal(k.numerator) / Decimal(k.denominator)).exp()
               for k, v in fs.items()) if fs else Decimal(0)


class Case:
    def __init__(self, p, R, r, m, l, a0):
        self.p, self.R, self.r, self.m, self.l, self.a0 = p, R, r, m, l, a0
        self.i = r + m
        self.k = m - l
        self.b = p * R
        i, b = self.i, self.b
        assert p ** (i - 1) * p ** (2 * l) <= LIMIT, "case too large"
        assert 2 * i <= b
        self.obs = {}  # path -> weight / #roots   (original roots)
        self.red = {}  # path -> weight / (#roots * p^(2l))   (redrawn)
        N = p ** (i - 1)
        for y in roots(p, i, a0):
            V = words_at(y, p, R, i)
            D = [digits(v, b, i) for v in V]
            path = tuple(interleave(*D))
            w = weight(path, p, R)
            if w:
                add(self.obs, path, w / N)
            W = [v // b ** r for v in V]
            low = path[:2 * r]
            for j2 in range(p ** l):
                for j3 in range(p ** l):
                    W2 = (W[0] + b ** self.k * R ** l * j2) % b ** m
                    W3 = (W[1] + b ** self.k * R ** l * j3) % b ** m
                    up = interleave(digits(W2, b, m), digits(W3, b, m))
                    pth = low + tuple(up)
                    w2 = weight(pth, p, R)
                    if w2:
                        add(self.red, pth, w2 / (N * p ** (2 * l)))
        self.drawn, self.unkilled = self.draw()

    def draw(self):
        """Shorter roots at depth j with their own inverse, weight on 2j letters, then the killed draw."""
        p, R, b, i, l, a0 = self.p, self.R, self.b, self.i, self.l, self.a0
        j = i - l
        killed, unk = {}, {}
        Nj = p ** (j - 1)
        for y in roots(p, j, a0):
            V = words_at(y, p, R, j)
            D = [digits(v, b, j) for v in V]
            pre = interleave(*D)
            w = weight(pre, p, R)
            if not w:
                continue
            self._extend(list(pre), [V[0], V[1]], j, w / Nj, killed, unk, True)
        return killed, unk

    def _extend(self, path, P, L, mass, killed, unk, alive):
        p, R, b, i = self.p, self.R, self.b, self.i
        if L == i:
            if alive:
                add(killed, tuple(path), mass)
            ok = weight(path, p, R) != 0  # survival indicator on the unkilled path
            if ok:
                add(unk, tuple(path), mass)
            return
        self._slot(path, P, L, 0, mass, killed, unk, alive)

    def _slot(self, path, P, L, e, mass, killed, unk, alive):
        p, R, b = self.p, self.R, self.b
        if e == 2:
            self._extend(path, P, L + 1, mass, killed, unk, alive)
            return
        Pe = P[e]
        assert Pe % R ** L == 0
        q = Pe // R ** L
        c = (-q * pow(p ** L, -1, R)) % R if R > 1 else 0
        used = set(path)
        letters = [c + R * u for u in range(p) if c + R * u != 0 and c + R * u not in used]
        kc = sum(1 for x in path if x % R == c)
        killed_here = kc >= p // 2
        if not letters:
            assert not alive or killed_here
            return  # stuck: already beyond the cap, survival indicator zero
        for d in letters:
            P2 = list(P)
            P2[e] = Pe + b ** L * d
            assert P2[e] % R ** (L + 1) == 0
            self._slot(path + [d], P2, L, e + 1, mass / len(letters), killed, unk, alive and not killed_here)


def score(dist, test, i, b, sigma, center_fn, H_fn):
    u = center_fn(test, i, b)
    out = {}
    for path, w in dist.items():
        add(out, sigma * (H_fn(path, test, i) - u), w)
    return out


# ---------------- Lean transcription (respects / stat / center) ----------------
def respects(tup, dues, d, v):
    for q, x in enumerate(tup):
        if x == 0:
            return False
        for jj, letter in enumerate(v):
            if d + jj // 2 < dues[q] and letter == x:
                return False
    return True


def respects_mut(tup, dues, d, v):  # deadline off by one: d + j/2 <= due
    for q, x in enumerate(tup):
        if x == 0:
            return False
        for jj, letter in enumerate(v):
            if d + jj // 2 <= dues[q] and letter == x:
                return False
    return True


def make_H_lean(r, resp=respects):
    def H(path, test, i):
        lo, up = path[:2 * r], path[2 * r:]
        return sum((wa for wa, tup in test["atoms"]
                    if resp(tup, test["dues"], 0, lo) and resp(tup, test["dues"], r, up)), F(0))
    return H


def center_lean(test, i, b):
    if test["weighted"]:
        return sum(a for a, _ in test["atoms"]) * prod((1 - F(2 * min(i, d), b) for d in test["dues"]), start=F(1))
    return (1 - F(2 * i, b)) ** len(test["dues"])


def H_O(path, test, i):
    """O §3.3 statistic: the probability that the sampled tuple has DISTINCT letters all in S_i (law = test['law'])."""
    used = set(path[:2 * i])
    return sum((wa for wa, tup in test["law"]
                if len(set(tup)) == len(tup) and all(x != 0 and x not in used for x in tup)), F(0))


# ---------------- families ----------------
def family(case, n, rng):
    p, R, b, i, r, j = case.p, case.R, case.b, case.i, case.r, case.i - case.l
    s = i + 1
    fam = []
    for c in range(R):
        for d in sorted({0, 1, r, j + 1, i, s}):
            atoms = [(F(1, p), (c + R * u,)) for u in range(p)]
            fam.append(dict(name=f"bin{c}@{d}", atoms=atoms, dues=[d], weighted=True))
    for mod, kind in ((R ** n, "ord"), (R ** (n + 1), "nar")):
        for C in range(mod):
            ws = [w for w in range(b ** n) if w % mod == C]
            if not ws:
                continue
            law = [(F(1, len(ws)), tuple(digits(w, b, n))) for w in ws]
            atoms = [(a, t) for a, t in law if len(set(t)) == len(t)]  # repeats discarded, not renormalised
            fam.append(dict(name=f"{kind}{C}-O", atoms=atoms, dues=[s] * n, weighted=False, law=law))
            fam.append(dict(name=f"{kind}{C}-L", atoms=atoms, dues=[s] * n, weighted=True))
    for x in range(6):
        ar = 3 if x < 4 else (2 if x == 4 else 0)
        na = rng.randint(1, 4)
        atoms = []
        for _ in range(na):
            atoms.append((F(rng.randint(0, 3), 12), tuple(rng.randrange(b) for _ in range(ar))))
        if x == 3:
            atoms.append((F(1, 12), (0, 1, 2)[:ar]))  # a tuple containing zero
        dues = [rng.choice([0, 1, r, r + 1, j, j + 1, i, s]) for _ in range(ar)]
        fam.append(dict(name=f"extra{x}", atoms=atoms, dues=dues, weighted=bool(x % 2)))
    return fam


def run_case(p, R, r, m, l, a0, n, seed, ts=(F(7, 10), F(2))):
    rng = random.Random(seed)
    cs = Case(p, R, r, m, l, a0)
    i, b = cs.i, cs.b
    Hl = make_H_lean(r)
    Hm = make_H_lean(r, respects_mut)
    eq_drawn = cs.drawn == cs.red
    eq_unk = cs.unkilled == cs.drawn
    fam = family(cs, n, rng)
    stats = dict(tests=len(fam), rec_eq_lean=0, gap_eq_term=0, nonzero=0, mut_dead=0, mut_w=0, mut_lam=0,
                 mut_O=0, O_ok=0)
    sums = {str(t): dict(full=Decimal(0), plus=Decimal(0), nodead0=Decimal(0)) for t in ts}
    for test in fam:
        for sigma in (1, -1):
            rec = sub(score(cs.obs, test, i, b, sigma, center_rec, H_rec), score(cs.red, test, i, b, sigma, center_rec, H_rec))
            lean = sub(score(cs.obs, test, i, b, sigma, center_lean, Hl), score(cs.red, test, i, b, sigma, center_lean, Hl))
            gap = sub(score(cs.obs, test, i, b, sigma, center_rec, H_rec), score(cs.drawn, test, i, b, sigma, center_rec, H_rec))
            stats["rec_eq_lean"] += rec == lean
            stats["gap_eq_term"] += gap == lean
            stats["nonzero"] += bool(lean)
            mut = sub(score(cs.obs, test, i, b, sigma, center_lean, Hm), score(cs.red, test, i, b, sigma, center_lean, Hm))
            stats["mut_dead"] += mut != lean
            if test["weighted"]:
                cw = lambda tt, ii, bb: center_rec(tt, ii, bb, mut_w=True)
                mw = sub(score(cs.obs, test, i, b, sigma, cw, H_rec), score(cs.red, test, i, b, sigma, cw, H_rec))
                stats["mut_w"] += mw != rec
            cl = lambda tt, ii, bb: center_rec(tt, ii, bb, mut_lam=True)
            ml = sub(score(cs.obs, test, i, b, sigma, cl, H_rec), score(cs.red, test, i, b, sigma, cl, H_rec))
            stats["mut_lam"] += ml != rec
            if "law" in test:  # O's own statistic vs the assignment (repeats weight zero, first centre)
                Ofs = sub(score(cs.obs, test, i, b, sigma, center_rec, H_O), score(cs.red, test, i, b, sigma, center_rec, H_O))
                stats["O_ok"] += Ofs == rec
                # mutant: repeated tuples kept with their weight
                tm = dict(test, atoms=test["law"])
                mo = sub(score(cs.obs, tm, i, b, sigma, center_rec, H_rec), score(cs.red, tm, i, b, sigma, center_rec, H_rec))
                stats["mut_O"] += mo != Ofs
            for t in ts:
                v = abs(value(lean, t))
                sums[str(t)]["full"] += v
                if sigma == 1:
                    sums[str(t)]["plus"] += v
                if not test["name"].endswith("@0"):
                    sums[str(t)]["nodead0"] += v
    print(f"case p={p} R={R} r={r} m={m} l={l} (k={m-l}) a0={a0} n={n}: obs mass {float(sum(cs.obs.values())):.6f}"
          f" redrawn mass {float(sum(cs.red.values())):.6f}; redrawn == killed draw: {eq_drawn};"
          f" killed draw == unkilled draw x survival: {eq_unk}")
    print("   ", stats)
    for t in ts:
        d = sums[str(t)]
        print(f"    t={float(t)}: sum|term| = {d['full']:.12e}; one sign only {d['plus']:.12e};"
              f" without deadline-0 bins {d['nodead0']:.12e}")
    ok = (eq_drawn and eq_unk and stats["rec_eq_lean"] == 2 * len(fam) and stats["gap_eq_term"] == 2 * len(fam))
    return ok, stats, sums


if __name__ == "__main__":
    cases = [
        (5, 4, 2, 2, 1, 2, 2, 1),   # R composite, words of length 2
        (5, 4, 2, 2, 2, 3, 1, 2),   # l = m (k = 0), other unit class
        (5, 6, 2, 2, 1, 2, 1, 3),   # R = 6
        (5, 6, 2, 2, 2, 4, 1, 4),   # R = 6, k = 0, a0 = 4
        (5, 6, 2, 3, 1, 2, 1, 5),   # i = 5, 0 < k < m
        (7, 3, 2, 2, 1, 2, 1, 6),   # R prime
        (7, 4, 2, 2, 1, 3, 1, 7),   # p = 7, R composite, a0 = 3
        (5, 3, 1, 2, 1, 2, 1, 8),   # p = 5, R prime, i = 3
    ]
    sel = [int(x) for x in sys.argv[1:]] or range(len(cases))
    allok = True
    for idx in sel:
        ok, _, _ = run_case(*cases[idx])
        allok &= ok
    print("ALL IDENTITIES HOLD" if allok else "SOME IDENTITY FAILS")
