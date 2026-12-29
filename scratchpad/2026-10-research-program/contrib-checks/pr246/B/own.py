#!/usr/bin/env python3
# Referee B, pull request 246. Own program, written from the RECORDED text only
# (C4.36 = offset-words NOTES §3.4 draw, §4 tests and display (3), §5.1 event of (5);
# C4.54/C4.56 statements for the comparison quantities). Exact fractions throughout.
# Standard library only.
from fractions import Fraction as Fr
from functools import lru_cache
from math import gcd
import random


class Case:
    """Two words in base b = p*R; absolute positions 0..j0-1 frozen (a legal history),
    positions j0..j0+n drawn (n+1 pairs), targets C mod R^E, E = j0+n+1 (C4.36 §3.4:
    each word is fixed modulo R^E; the next offset solves w + b^t c = C mod R^(t+1))."""

    def __init__(self, p, R, n, j0, C, L, extra=()):
        self.p, self.R, self.n, self.j0 = p, R, n, j0
        self.b = p * R
        self.E = j0 + n + 1
        self.C = tuple(c % R ** self.E for c in C)
        self.L = (tuple(L[0]), tuple(L[1]))
        self.frozen = frozenset(L[0]) | frozenset(L[1]) | frozenset(extra)
        self.excl = self.frozen | {0}
        self.w0 = tuple(sum(d * self.b ** i for i, d in enumerate(Lk)) for Lk in self.L)

    def inS(self, d):
        return 0 < d < self.b and d not in self.frozen

    def offset(self, w, t, C):
        # direct from display (3): the residues c < R with w + b^t c = C mod R^(t+1)
        R = self.R
        return [c for c in range(R) if (w + self.b ** t * c - C) % R ** (t + 1) == 0]

    def S_list(self):
        return [d for d in range(1, self.b) if self.inS(d)]


def legal_case(p, R, n, j0, rng):
    """random targets and a random legal frozen history (distinct nonzero letters, right bins)."""
    b = p * R
    E = j0 + n + 1
    C = [rng.randrange(R ** E), rng.randrange(R ** E)]
    for _ in range(200):
        used = {0}
        L = [[], []]
        w = [0, 0]
        ok = True
        for t in range(j0):
            for k in (0, 1):
                cs = [c for c in range(R) if (w[k] + b ** t * c - C[k]) % R ** (t + 1) == 0]
                assert len(cs) == 1
                av = [cs[0] + R * i for i in range(p) if cs[0] + R * i not in used]
                if not av:
                    ok = False
                    break
                d = rng.choice(av)
                used.add(d)
                L[k].append(d)
                w[k] += d * b ** t
            if not ok:
                break
        if ok:
            return Case(p, R, n, j0, C, L)
    raise RuntimeError("no legal history")


# ---------------------------------------------------------------- brute force on letters
def brute(cs, slot, z, F, mode, avoid_last=False):
    """mode 'draw': the continued draw (each letter uniform among unused nonzero letters of
    its bin, square first, deleted); 'prop': each letter 1/p over the p letters of the bin,
    illegal letters contribute 0 (proposal average of the legality indicator).
    Event: letters of the first n pairs avoid F; at the last pair the slot letter is z.
    slot None = no event (mass). avoid_last = mutant: the other last letter avoids F too."""
    p, R, b, n, j0 = cs.p, cs.R, cs.b, cs.n, cs.j0
    F = frozenset(F)
    last_t = j0 + n

    def rec(t, ph, w, used):
        if t > last_t:
            return Fr(1)
        k = ph
        offs = cs.offset(w[k], t, cs.C[k])
        assert len(offs) == 1, "offset not unique"
        c = offs[0]
        avail = [c + R * i for i in range(p) if cs.inS(c + R * i) and (c + R * i) not in used]
        if mode == 'draw':
            if not avail:
                return Fr(0)
            wt = Fr(1, len(avail))
        else:
            wt = Fr(1, p)
        tot = Fr(0)
        last = (t == last_t)
        for d in avail:
            if slot is not None:
                if not last and d in F:
                    continue
                if last and k == slot and d != z:
                    continue
                if last and k != slot and avoid_last and d in F:
                    continue
            nw = list(w)
            nw[k] = w[k] + d * b ** t
            if ph == 0:
                tot += rec(t, 1, tuple(nw), used | {d})
            else:
                tot += rec(t + 1, 0, tuple(nw), used | {d})
        return wt * tot

    return rec(j0, 0, cs.w0, frozenset())


def brute_H(cs, first, z, F):
    """direct count over FULL word pairs of the two block classes (C4.56's H with the word
    `first` selected): new letters distinct and in S, selected last letter z, both
    n-letter prefixes avoid F. Words enumerated as integers, digits read off."""
    p, R, b, n, j0, E = cs.p, cs.R, cs.b, cs.n, cs.j0, cs.E
    words = []
    for k in (0, 1):
        lst = []
        for V in range(b ** (n + 1)):
            if (cs.w0[k] + b ** j0 * V - cs.C[k]) % R ** E == 0:
                ds = [(V // b ** i) % b for i in range(n + 1)]
                if all(cs.inS(d) for d in ds) and len(set(ds)) == n + 1:
                    lst.append(ds)
        words.append(lst)
    F = frozenset(F)
    H = 0
    other = 1 - first
    for x in words[first]:
        if x[n] != z or any(d in F for d in x[:n]):
            continue
        sx = set(x)
        for y in words[other]:
            if any(d in F for d in y[:n]) or sx & set(y):
                continue
            H += 1
    return H


# ---------------------------------------------------------------- grouped exact computation
def grouped(cs, slot, z, F, mode, avoid_last=False):
    """same quantity as brute(), letters grouped by residue mod R^(E-t) at position t
    (the only information about a letter that later offsets use), letters of F u {z}
    tracked one by one. Uses invertibility of p mod R (coprime case only)."""
    p, R, b, n, j0, E = cs.p, cs.R, cs.b, cs.n, cs.j0, cs.E
    assert gcd(p, R) == 1
    F = frozenset(F)
    spec = frozenset(d for d in (F | ({z} if z is not None else set())) if cs.inS(d))
    last_t = j0 + n
    excl_all = cs.excl | spec

    def g(t):
        return R ** (E - t)

    cache_cnt = {}

    def cnt(rho, gg):
        key = (rho, gg)
        if key in cache_cnt:
            return cache_cnt[key]
        tot = (b - 1 - rho) // gg + 1 if rho < b else 0
        for d in excl_all:
            if d < b and d % gg == rho:
                tot -= 1
        cache_cnt[key] = tot
        return tot

    def coarsen(used, gg):
        dd = {}
        for rho, a in used:
            dd[rho % gg] = dd.get(rho % gg, 0) + a
        return tuple(sorted(dd.items()))

    def addu(used, rho):
        dd = dict(used)
        dd[rho] = dd.get(rho, 0) + 1
        return tuple(sorted(dd.items()))

    e_init = tuple(((cs.C[k] - cs.w0[k]) % R ** E) // R ** j0 for k in (0, 1))

    @lru_cache(maxsize=None)
    def rec(t, ph, e0, e1, used, uspec):
        if t > last_t:
            return Fr(1)
        k = ph
        e = (e0, e1)[k]
        gg = g(t)
        c = (e * pow(p, -t, R)) % R if R > 1 else 0
        uc = dict(used)
        groups = []
        for rho in range(c, gg, R):
            a = cnt(rho, gg) - uc.get(rho, 0)
            if a > 0:
                groups.append((rho, a))
        sp = [s for s in spec if s % R == c and s not in uspec]
        spare = sum(a for _, a in groups) + len(sp)
        if mode == 'draw':
            if spare == 0:
                return Fr(0)
            wt = Fr(1, spare)
        else:
            wt = Fr(1, p)
        last = (t == last_t)
        tot = Fr(0)

        def nxt(ne, nused, nuspec):
            if ph == 0:
                return rec(t, 1, ne, e1, nused, nuspec)
            return rec(t + 1, 0, e0, ne, coarsen(nused, g(t + 1)), nuspec)

        for rho, a in groups:
            if slot is not None and last and k == slot:
                continue
            ne = ((e - p ** t * rho) % gg) // R
            tot += a * nxt(ne, addu(used, rho), uspec)
        for s in sp:
            if slot is not None:
                if not last and s in F:
                    continue
                if last and k == slot and s != z:
                    continue
                if last and k != slot and avoid_last and s in F:
                    continue
            ne = ((e - p ** t * s) % gg) // R
            tot += nxt(ne, used, uspec | frozenset([s]))
        return wt * tot

    return rec(j0, 0, e_init[0], e_init[1], (), frozenset())


# ---------------------------------------------------------------- the tests of C4.36 §4
def word_count(cs, a, e, brute_force=False):
    """number of n-digit words w in [0, b^n), w = a mod R^e, with n distinct digits all in S;
    and the class size."""
    p, R, b, n = cs.p, cs.R, cs.b, cs.n
    size = (b ** n - 1 - a) // R ** e + 1 if a < b ** n else 0
    if brute_force:
        cntw = 0
        for w in range(a % R ** e, b ** n, R ** e):
            ds = [(w // b ** i) % b for i in range(n)]
            if all(cs.inS(d) for d in ds) and len(set(ds)) == n:
                cntw += 1
        return cntw, size
    excl = cs.excl

    def cnt(rho, gg):
        tot = (b - 1 - rho) // gg + 1 if rho < b else 0
        for d in excl:
            if d < b and d % gg == rho:
                tot -= 1
        return tot

    @lru_cache(maxsize=None)
    def rec(t, ec, used):
        gg = R ** (e - t)
        if t == n:
            return 1 if ec % gg == 0 else 0
        c = (ec * pow(p, -t, R)) % R if R > 1 else 0
        uc = dict(used)
        tot = 0
        for rho in range(c, gg, R):
            av = cnt(rho, gg) - uc.get(rho, 0)
            if av <= 0:
                continue
            ne = ((ec - p ** t * rho) % gg) // R
            dd = {}
            for r2, x in used:
                dd[r2 % (gg // R)] = dd.get(r2 % (gg // R), 0) + x
            dd[rho % (gg // R)] = dd.get(rho % (gg // R), 0) + 1
            tot += av * rec(t + 1, ne, tuple(sorted(dd.items())))
        return tot

    # carry at t = 0: (a - 0) mod R^e
    return rec(0, a % R ** e, ()), size


def tests(cs, brute_force=False):
    """bin fractions (p letters each, zero and frozen letters not in S) and the word-test
    fractions for EVERY ordinary (mod R^n) and narrow (mod R^(n+1)) class of n-digit words."""
    p, R, n = cs.p, cs.R, cs.n
    bins = [Fr(sum(1 for i in range(p) if cs.inS(c + R * i)), p) for c in range(R)] \
        if p * R < 10 ** 6 else None
    if bins is None:
        bins = []
        for c in range(R):
            bins.append(Fr(p - sum(1 for d in cs.excl if d % R == c), p))
    words = []
    for e in (n, n + 1):
        for a in range(R ** e):
            cw, sz = word_count(cs, a, e, brute_force)
            if sz == 0:      # empty class (outside Windows); Lean's division by zero would give 0
                continue
            words.append((e, a, Fr(cw, sz), cw, sz))
    return bins, words


def Dof(u, bins, words, n):
    return max([abs(x - u) for x in bins] + [abs(w[2] - u ** n) for w in words])


def windows(p, R, n):
    b = p * R
    M = R ** (n + 1)
    sub = lambda x, y: max(x - y, 0)
    for l in range(n + 1):
        for t in range(n + 1):
            if 2 * M <= b ** n and M * p ** sub(n, l) <= b ** n and M <= b ** sub(n, t) \
                    and M * p ** sub(n, t) <= b ** sub(n, l):
                return (l, t)
    return None


def block_classes(cs):
    """the block classes (n+1 drawn digits) of the two words, mod R^(n+1)."""
    p, R, n, j0, E = cs.p, cs.R, cs.n, cs.j0, cs.E
    out = []
    for k in (0, 1):
        e = ((cs.C[k] - cs.w0[k]) % R ** E) // R ** j0
        out.append((e * pow(p, -j0, R ** (n + 1))) % R ** (n + 1) if R > 1 else 0)
    return out


def bounds(p, R, n, u, D, f):
    T = 2 * (n + 1)
    N = T - 1
    c = n * n + 5 * n * f + 2 * n + 1
    E = 4 * (Fr(3, 2) ** T - 1) * (D + Fr(T, p))
    dl = Fr(R, p ** n) + 3 * D + Fr(c, p)
    K = (8 * (Fr(3, 2) ** T - 1) * T + 4 + 6 * n * n + 2 * n + 1) * Fr(4, 3) ** N
    return dict(T=T, N=N, c=c, E=E, delta=dl, rounding=(2 * E + dl) / u ** N,
                precise=E + (1 + E) * dl / u ** N, uniform=K * (D + Fr(1, p)), K=K)
