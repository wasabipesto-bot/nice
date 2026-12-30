#!/usr/bin/env python3
"""Referee B, pull request 260: own enumeration of the continued draw and the Taylor step.

Built from the recorded text only (C4.36 sections 5-6, C4.44 3.2-3.3, C4.51, C4.52, C4.62 entries):
  - frozen history of 2j letters (r lower pairs, then k word pairs, square before cube);
  - n+1 new pairs drawn WITHOUT killing: each letter uniform among the spare (unused, nonzero) letters
    of the bin forced by the word class (word w = C mod R^(k+n+1), digits from the units; the forced
    offset at position q is t * p^(-q) mod R, t = ((C - low) mod R^(q+1)) / R^q);
  - J = every bin holds at most floor(p/2) used letters after the first n new pairs (k+n word pairs);
    Jf = the same after all n+1 (the mutant "mask through the last pair");
  - test: atoms (letters, weight), deadlines d_q, centre ordinary lambda_l^a or weighted
    w * prod lambda_min(l,d_q), lambda_l = 1 - 2l/b; H_l = weight of atoms whose letters are nonzero
    and unused in the first 2*min(l,d_q) letters; delta_l = H_l - centre_l; Z = delta_(i+1) - delta_i,
    i = j + n (Lean's shorter depth).
Exponentials by rational enclosures: Taylor degree NT with Lagrange remainder 3|x|^(NT+1)/(NT+1)! for
|x| <= 1, rounded outward to a dyadic grid.
Untracked letters (no test names them) are merged by their residue modulo R^(n+1), which is all that the
forced offsets and the cap can see; this merge is compared with plain letter-by-letter enumeration.
Size limit: MAXLEAVES leaves per case.
"""
import random
import sys
from fractions import Fraction as F
from math import gcd

NT = 30
SCALE = 2 ** 200
MAXLEAVES = 400000
_ecache = {}


def exp_encl(x):
    x = F(x)
    if x in _ecache:
        return _ecache[x]
    assert abs(x) <= 1, x
    s, term = F(0), F(1)
    for q in range(NT + 1):
        s += term
        term = term * x / (q + 1)
    rem = 3 * abs(term)
    lo, hi = s - rem, s + rem
    lo = F((lo.numerator * SCALE) // lo.denominator, SCALE)
    hi = F(-((-hi.numerator * SCALE) // hi.denominator), SCALE)
    _ecache[x] = (lo, hi)
    return lo, hi


def forced(R, p, C, low, q):
    if R == 1:
        return 0
    t = (C - low) % R ** (q + 1)
    assert t % R ** q == 0
    t //= R ** q
    return (t * pow(p, -q, R)) % R


def draw(p, R, n, k, frozen, classes, tracked):
    """Leaves (new letters with None for untracked, probability, J, Jf)."""
    b = p * R
    j = len(frozen) // 2
    r = j - k
    cap = p // 2
    mod = R ** (n + 1)
    used = set(frozen)
    types = []  # [key letter or None, representative, bin, multiplicity]
    for y in sorted(set(tracked)):
        if y != 0 and y not in used:
            types.append([y, y, y % R, 1])
    for res in range(mod):
        ys = [y for y in range(1, b) if y % mod == res and y not in used and y not in tracked]
        if ys:
            types.append([None, ys[0], res % R, len(ys)])
    counts0 = [sum(1 for y in frozen if y % R == c) for c in range(R)]
    lows = [sum(frozen[2 * r + 2 * v + s] * b ** v for v in range(k)) for s in (0, 1)]
    leaves = []

    def rec(s, lows, counts, taken, letters, prob, J):
        if len(leaves) > MAXLEAVES:
            raise RuntimeError("size limit")
        if s == 2 * n:
            J = max(counts) <= cap
        if s == 2 * (n + 1):
            leaves.append((tuple(letters), prob, J, max(counts) <= cap))
            return
        q, side = k + s // 2, s % 2
        off = forced(R, p, classes[side], lows[side], q)
        opts = [(ti, ty[3] - taken[ti]) for ti, ty in enumerate(types) if ty[2] == off and ty[3] - taken[ti] > 0]
        spare = sum(a for _, a in opts)
        if spare == 0:
            raise RuntimeError("no room")
        for ti, a in opts:
            ty = types[ti]
            nl = list(lows)
            nl[side] += ty[1] * b ** q
            nc = list(counts)
            nc[off] += 1
            taken[ti] += 1
            rec(s + 1, nl, nc, taken, letters + [ty[0]], prob * F(a, spare), J)
            taken[ti] -= 1

    rec(0, lows, counts0, [0] * len(types), [], F(1), None)
    assert sum(l[1] for l in leaves) == 1
    return leaves


class Test:
    def __init__(self, atoms, dues, weighted, b):
        self.atoms, self.dues, self.weighted, self.b = atoms, dues, weighted, b
        self.arity = len(dues)

    def lam(self, l):
        return 1 - F(2 * l, self.b)

    def centre(self, l):
        if self.weighted:
            c = sum(w for _, w in self.atoms)
            for d in self.dues:
                c *= self.lam(min(l, d))
            return c
        return self.lam(l) ** self.arity

    def H(self, path, l):
        tot = F(0)
        for lets, w in self.atoms:
            if all(y != 0 and y not in path[:2 * min(l, d)] for y, d in zip(lets, self.dues)):
                tot += w
        return tot

    def dev(self, path, l):
        return self.H(path, l) - self.centre(l)

    def M(self, p):
        best = F(0)
        for q in range(self.arity):
            marg = {}
            for lets, w in self.atoms:
                marg[lets[q]] = marg.get(lets[q], 0) + w
            if marg:
                best = max(best, max(marg.values()))
        return best * p


def evaluate(p, R, n, frozen, leaves, test, thetas, Mval=None, out=None, tag=""):
    """All quantities divided by E = exp(theta*delta_j(d)). Returns list of result dicts."""
    b = p * R
    j = len(frozen) // 2
    i = j + n
    M = test.M(p) if Mval is None else Mval
    a = test.arity
    B = 2 * a * (M + 1) / F(p)  # P_a / p
    dj = test.dev(frozen, j)
    groups = {}
    inputs_ok = True
    for lets, prob, J, Jf in leaves:
        path = list(frozen) + list(lets)
        di, di1 = test.dev(path, i), test.dev(path, i + 1)
        Z = di1 - di
        if 2 * (j + n) <= b and abs(di - dj) > n * B:
            inputs_ok = False
        if abs(Z) > B:
            inputs_ok = False
        key = (J, Jf, di - dj, Z)
        groups[key] = groups.get(key, 0) + prob
    L = sum(pr * abs(Z) for (J, Jf, v, Z), pr in groups.items())
    S = sum(pr * Z for (J, Jf, v, Z), pr in groups.items() if J)
    Sf = sum(pr * Z for (J, Jf, v, Z), pr in groups.items() if Jf)
    PJ = sum(pr for (J, Jf, v, Z), pr in groups.items() if J)
    PJf = sum(pr for (J, Jf, v, Z), pr in groups.items() if Jf)
    res = []
    for th in thetas:
        ht = (n + 1) * abs(th) * B <= 1
        if not ht:
            continue
        Alo = Ahi = Aflo = Afhi = F(0)
        pw_fail = 0
        pw_max = F(0)
        for (J, Jf, v, Z), pr in groups.items():
            if Z == 0 or th == 0:
                dlo = dhi = F(0)  # the two exponents are equal: the difference is exactly zero
            else:
                e0 = exp_encl(th * v)
                e1 = exp_encl(th * (v + Z))
                dlo, dhi = e1[0] - e0[1], e1[1] - e0[0]
            # pathwise local_error: |e^{th v}(e^{th Z}-1) - th Z| <= (4|th v| + |th Z|)|th Z|
            u = th * Z
            pb = (4 * abs(th * v) + abs(u)) * abs(u)
            dev_up = max(abs(dlo - u), abs(dhi - u))
            if dev_up > pb:
                pw_fail += 1
            if u != 0:
                pw_max = max(pw_max, dev_up / pb if pb else F(10 ** 9))
            if J:
                Alo += pr * dlo
                Ahi += pr * dhi
            if Jf:
                Aflo += pr * dlo
                Afhi += pr * dhi
        bound = (4 * n + 1) * th * th * B * L

        def absint(lo, hi):
            up = max(abs(lo), abs(hi))
            low = F(0) if lo <= 0 <= hi else min(abs(lo), abs(hi))
            return low, up

        main = absint(Alo - th * S, Ahi - th * S)
        pure_final = absint(Aflo - th * Sf, Afhi - th * Sf)
        mixed1 = absint(Alo - th * Sf, Ahi - th * Sf)
        mixed2 = absint(Aflo - th * S, Afhi - th * S)
        opp = absint(Alo + th * S, Ahi + th * S)
        mean2 = (4 * n + 1) * th * th * L * L
        r = dict(tag=tag, theta=th, B=B, M=M, a=a, L=L, S=S, Sf=Sf, PJ=PJ, PJf=PJf,
                 A=(Alo, Ahi), Af=(Aflo, Afhi), bound=bound, main=main, inputs_ok=inputs_ok,
                 holds=main[1] <= bound, pure_final_holds=pure_final[1] <= bound,
                 mixed1_fails=mixed1[0] > bound, mixed2_fails=mixed2[0] > bound,
                 opp_fails=opp[0] > bound, mean2_fails=main[0] > mean2,
                 factor=(main[1] / (th * th * B * L)) if th != 0 and B * L > 0 else None,
                 pw_fail=pw_fail, pw_max=pw_max, zero_ok=(th != 0 or (main[1] == 0)))
        res.append(r)
    return res


def mass(p, R, frozen):
    if len(set(frozen)) != len(frozen) or 0 in frozen:
        return F(0)
    out = F(1)
    for c in range(R):
        q = sum(1 for y in frozen if y % R == c)
        if q > p // 2:
            return F(0)
        size = p - (1 if c == 0 else 0)
        ff = 1
        for s in range(q):
            ff *= size - s
        out *= F(p ** q, ff)
    return out
