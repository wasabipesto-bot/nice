"""Referee B, pull request 256: exact evaluation of the continued draw and of the bounds of (4).

Written from the recorded text (C4.36 sections 3.4, 5, 5.1, 6; C4.51 to C4.53), not from the contributed check.py.
Exact fractions throughout. Notes' index: frozen depth j, step i -> i+1, i = j + n.

Draw: lower root letters (2r), then two words of length m = k+n+1 read from the units; each word keeps its class
mod R^m. At word position q the offset of the next digit is forced by the class and the lower digits. Square
then cube; each letter uniform among the spare letters of its bin (nonzero, unused anywhere earlier on the path);
no kill at the cap. The first n new pairs are enumerated letter by letter; the last pair is evaluated exactly
with the letters that no test names merged by multiplicity (they have identical effect on every quantity below).
"""
import sys
from fractions import Fraction as F
from collections import defaultdict
from math import gcd

LEAF_LIMIT = 3_000_000   # size limit: abort a case whose first-n-pair enumeration exceeds this


def dig(w, q, b):
    return w // b**q % b


def forced_offset(C, low, q, p, R):
    """Offset of digit q of a word in class C mod R^m whose digits below q sum to `low`."""
    if R == 1:
        return 0
    t = ((C - low) % R**(q + 1)) // R**q
    return t * pow(p**q % R, -1, R) % R


class Test:
    def __init__(self, name, atoms, due, weighted):
        self.name, self.atoms, self.due, self.weighted = name, atoms, tuple(due), weighted
        self.a = len(due)
        for tup, w in atoms:
            assert len(tup) == self.a and w >= 0
        assert sum(w for _, w in atoms) <= 1

    def letters(self):
        return {y for tup, _ in self.atoms for y in tup}

    def M(self, p):
        """Least M with sum over atoms sharing letter y at coordinate q of the weights <= M/p."""
        best = F(0)
        for q in range(self.a):
            acc = defaultdict(F)
            for tup, w in self.atoms:
                acc[tup[q]] += w
            if acc:
                best = max(best, max(acc.values()))
        return best * p

    def M_atom(self, p):
        return max((w for _, w in self.atoms), default=F(0)) * p

    def centre(self, l, b):
        lam = lambda d: 1 - F(2 * d, b)
        if self.weighted:
            c = sum((w for _, w in self.atoms), F(0))
            for t in self.due:
                c *= lam(min(l, t))
            return c
        return lam(l) ** self.a

    def H(self, l, use):
        """use: letter -> first path index where it occurs (absent: never)."""
        tot = F(0)
        for tup, w in self.atoms:
            ok = True
            for y, t in zip(tup, self.due):
                if y == 0:
                    ok = False
                    break
                u = use.get(y)
                if u is not None and u < 2 * min(l, t):
                    ok = False
                    break
            if ok:
                tot += w
        return tot

    def dev(self, l, use, b):
        return self.H(l, use) - self.centre(l, b)


def run_case(p, R, n, lower, w1, w2, k, tests, out, direct=False, agg1=True):
    b = p * R
    m = k + n + 1
    assert len(lower) % 2 == 0
    r = len(lower) // 2
    j, i = r + k, r + k + n
    C1, C2 = w1 % R**m, w2 % R**m
    frozen = list(lower)
    for q in range(k):
        frozen += [dig(w1, q, b), dig(w2, q, b)]
    cap = p // 2
    avail = [p - (1 if c == 0 else 0) for c in range(R)]
    cnt0 = [0] * R
    for y in frozen:
        cnt0[y % R] += 1
    legal = len(set(frozen)) == len(frozen) and 0 not in frozen
    under = max(cnt0) <= cap
    coarse_hyp = (gcd(p, R) == 1 and legal and under and 3 * (cap + 2 * (n + 1)) <= 2 * p and R <= p**n)
    hi = 2 * (i + 1) <= b
    tracked = set()
    for z in tests:
        tracked |= z.letters()
    tracked.discard(0)
    # frozen part of `use`
    use0 = {}
    for idx, y in enumerate(frozen):
        if y in tracked and y not in use0:
            use0[y] = idx
    groups = defaultdict(F)
    lost = [F(0)]
    leaves = [0]

    def rec(path, low1, low2, cnt, prob, use):
        pos = len(path) - 2 * r
        q, side = pos // 2, pos % 2
        if q == k + n:
            leaves[0] += 1
            if leaves[0] > LEAF_LIMIT:
                raise RuntimeError("leaf limit")
            s1 = forced_offset(C1, low1, q, p, R)
            s2 = forced_offset(C2, low2, q, p, R)
            key = (tuple(sorted(use.items())), tuple(cnt), s1, s2)
            groups[key] += prob
            return
        C, low = (C1, low1) if side == 0 else (C2, low2)
        s = forced_offset(C, low, q, p, R)
        used = set(path)
        spare = [y for y in range(s, b, R) if y != 0 and y not in used]
        if not spare:
            lost[0] += prob
            return
        pr = prob / len(spare)
        for y in spare:
            cnt[s] += 1
            nu = use
            if y in tracked:
                nu = dict(use)
                nu[y] = len(path)
            if side == 0:
                rec(path + [y], low1 + y * b**q, low2, cnt, pr, nu)
            else:
                rec(path + [y], low1, low2 + y * b**q, cnt, pr, nu)
            cnt[s] -= 1

    def rec1(plen, cnt, prob, use):
        """R = 1: one bin, offsets constant; letters no test names are merged by multiplicity."""
        if plen == 2 * r + 2 * (k + n):
            leaves[0] += 1
            if leaves[0] > LEAF_LIMIT:
                raise RuntimeError("leaf limit")
            key = (tuple(sorted(use.items())), tuple(cnt), 0, 0)
            groups[key] += prob
            return
        size = avail[0] - cnt[0]
        if size <= 0:
            lost[0] += prob
            return
        trs = [y for y in tracked if y not in use]
        cnt[0] += 1
        for y in trs:
            nu = dict(use)
            nu[y] = plen
            rec1(plen + 1, cnt, prob / size, nu)
        if size > len(trs):
            rec1(plen + 1, cnt, prob * (size - len(trs)) / size, use)
        cnt[0] -= 1

    if R == 1 and agg1:
        rec1(len(frozen), list(cnt0), F(1), dict(use0))
    else:
        rec(list(frozen), sum(dig(w1, q, b) * b**q for q in range(k)),
            sum(dig(w2, q, b) * b**q for q in range(k)), list(cnt0), F(1), dict(use0))

    # last pair, aggregated: per group the list of (probability, square letter, cube letter), untracked = None
    glist = []   # (use, J, J_last, equal, [(pr, y1, y2)])
    base = 2 * r + 2 * (k + n)
    for (useitems, cnt, s1, s2), prob in groups.items():
        use = dict(useitems)
        J = max(cnt) <= cap
        cnt2 = list(cnt)
        cnt2[s1] += 1
        cnt2[s2] += 1
        Jl = max(cnt2) <= cap
        size1 = avail[s1] - cnt[s1]
        if size1 <= 0:
            lost[0] += prob
            continue
        tr1 = [y for y in tracked if y % R == s1 and y not in use]
        opts1 = [(y, F(1, size1)) for y in tr1]
        if size1 > len(tr1):
            opts1.append((None, F(size1 - len(tr1), size1)))
        pairs = []
        for y1, pr1 in opts1:
            # the cube's bin loses the square's letter when the offsets coincide
            size2 = avail[s2] - cnt[s2] - (1 if s1 == s2 else 0)
            if size2 <= 0:
                lost[0] += prob * pr1
                continue
            tr2 = [y for y in tracked if y % R == s2 and y not in use and y != y1]
            opts2 = [(y, F(1, size2)) for y in tr2]
            if size2 > len(tr2):
                opts2.append((None, F(size2 - len(tr2), size2)))
            for y2, pr2 in opts2:
                pairs.append((prob * pr1 * pr2, y1, y2))
        glist.append((use, J, Jl, s1 == s2, pairs))
    total = sum(pr for g in glist for pr, _, _ in g[4])
    PJ = sum(pr for g in glist if g[1] for pr, _, _ in g[4])
    PJl = sum(pr for g in glist if g[2] for pr, _, _ in g[4])
    eq = {g[3] for g in glist}
    res = dict(p=p, R=R, n=n, j=j, i=i, b=b, total=total, lost=lost[0], PJ=PJ, PJl=PJl, eq=eq,
               coarse=coarse_hyp, hi=hi, leaves=leaves[0], tests={}, direct=0)
    for z in tests:
        a = z.a
        M = z.M(p)
        Ma = z.M_atom(p)
        P = 2 * a * (M + 1)
        Cc = (2 + 4 * 9**(n + 1)) * a
        dj = z.dev(j, use0, b)
        drop = z.centre(i, b) - z.centre(i + 1, b)
        st = dict(minZ=None, maxZ=None, maxabs=F(0), EabsZ=F(0), EJZ=F(0), EJlZ=F(0), EZ2=F(0), EZ=F(0),
                  maxblock=F(0), M=M, Ma=Ma, P=P, C=Cc, dj=dj)
        for use, J, Jl, _, pairs in glist:
            di = z.dev(i, use, b)
            st['maxblock'] = max(st['maxblock'], abs(di - dj))
            # atoms alive at depth i and their letters on coordinates with deadline > i
            A = defaultdict(F)
            B = defaultdict(F)
            for tup, w in z.atoms:
                if w == 0:
                    continue
                alive = all(y != 0 and not (y in use and use[y] < 2 * min(i, t)) for y, t in zip(tup, z.due))
                if not alive:
                    continue
                L = sorted({y for y, t in zip(tup, z.due) if i < t})
                for y in L:
                    A[y] += w
                for u1 in range(len(L)):
                    for u2 in range(u1 + 1, len(L)):
                        B[(L[u1], L[u2])] += w
            for pr, y1, y2 in pairs:
                ls = F(0)
                if y1 is not None:
                    ls += A.get(y1, 0)
                if y2 is not None:
                    ls += A.get(y2, 0)
                if y1 is not None and y2 is not None:
                    ls -= B.get((min(y1, y2), max(y1, y2)), 0)
                Z = drop - ls
                if direct:
                    ua = dict(use)
                    if y1 is not None:
                        ua[y1] = base
                    if y2 is not None:
                        ua[y2] = base + 1
                    assert z.dev(i + 1, ua, b) - di == Z
                    res['direct'] += 1
                st['minZ'] = Z if st['minZ'] is None else min(st['minZ'], Z)
                st['maxZ'] = Z if st['maxZ'] is None else max(st['maxZ'], Z)
                st['maxabs'] = max(st['maxabs'], abs(Z))
                st['EabsZ'] += pr * abs(Z)
                st['EZ2'] += pr * Z * Z
                st['EZ'] += pr * Z
                if J:
                    st['EJZ'] += pr * Z
                if Jl:
                    st['EJlZ'] += pr * Z
        res['tests'][(z.name, z.weighted)] = st
    out.append(res)
    return res


def K_avoid(n):
    h = 2 * (n + 1)
    return (8 * (F(3, 2)**h - 1) * h + 4 + (n * n + 5 * n * n + 2 * n + 1)) * F(4, 3)**(2 * n + 1)


def rateK(n):
    return 3 * n * (K_avoid(n) + 1) + 4 * n * n * (9**(n + 1) + n + 1)


def G(n, a):
    return max(rateK(n), 10 * (2 + 4 * 9**(n + 1)) * a)
