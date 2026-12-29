"""Referee A, pull request 228: an independent exact test of the identity (2) of C4.36 at small sizes.

Projected side: every root y = a0 + p*t mod p^i, CRT words R^i*(R^-i y^e mod p^i), every pair of
offsets (independent), top l pairs refreshed by adding b^j*R^l*a_e mod b^i; weight and payoff on the
refreshed path.  Drawn side: roots mod p^j with their own CRT words at depth j (inverse R^l*c reduced),
the class C_e of the top word mod R^l from v + b^j C = 0 mod R^(j+l), each next letter's bin from C_e
and the letters already drawn, uniform among the remaining nonzero letters of the bin, killed when the
bin already holds floor(p/2) letters.  Both are compared as measures on whole paths (every payoff).
Mutants must differ from the projected side.  Memory: refuses any case with more than 4e6 terms.
"""
from fractions import Fraction as Fr
from collections import defaultdict
import sys

LIMIT = 4_000_000


def falling(m, k):
    out = 1
    for t in range(k):
        out *= m - t
    return out


def weight(path, p, R, cap_shift=0, zero_bin_p=False):
    if any(x == 0 for x in path) or len(set(path)) != len(path):
        return Fr(0)
    cnt = defaultdict(int)
    for x in path:
        cnt[x % R] += 1
    w = Fr(1)
    for c, k in cnt.items():
        if k > p // 2 + cap_shift:
            return Fr(0)
        m = p if (c != 0 or zero_bin_p) else p - 1
        w *= Fr(p ** k, falling(m, k))
    return w


def letters(V2, V3, b, depth):
    out = []
    for q in range(depth):
        out.append(V2 // b ** q % b)
        out.append(V3 // b ** q % b)
    return tuple(out)


def words(y, p, R, depth, inv):
    P = p ** depth
    return [R ** depth * (inv * pow(y, e, P) % P) for e in (2, 3)]


def projected(p, R, i, j, a0, tied=False):
    b, l = p * R, i - j
    inv = pow(R ** i, -1, p ** i)
    n_roots, n_off = p ** (i - 1), p ** l
    assert n_roots * n_off * (1 if tied else n_off) <= LIMIT
    law, observed = defaultdict(Fr), Fr(0)
    tot = Fr(1, n_roots * n_off * (1 if tied else n_off))
    for t in range(n_roots):
        V2, V3 = words(a0 + p * t, p, R, i, inv)
        observed += weight(letters(V2, V3, b, i), p, R) / n_roots
        for a2 in range(n_off):
            for a3 in ([a2] if tied else range(n_off)):
                W2 = (V2 + b ** j * R ** l * a2) % b ** i
                W3 = (V3 + b ** j * R ** l * a3) % b ** i
                path = letters(W2, W3, b, i)
                w = weight(path, p, R)
                if w:
                    law[path] += w * tot
    return dict(law), observed


def drawn(p, R, i, j, a0, mut=None):
    """mut in {None,'renorm','cube_first','cap_up','cap_down','no_delete','zero_p','inv_c'}."""
    b, l = p * R, i - j
    cap = p // 2 + (1 if mut == 'cap_up' else -1 if mut == 'cap_down' else 0)
    c_i = pow(R ** i, -1, p ** i)
    inv_j = (R ** l * c_i) % p ** j if mut != 'inv_c' else c_i
    assert inv_j == pow(R ** j, -1, p ** j) or mut == 'inv_c'
    law, stops, partial = defaultdict(Fr), 0, 0
    n_roots = p ** (j - 1)
    for t in range(n_roots):
        y = a0 + p * t
        v = words(y, p, R, j, inv_j)
        pre = letters(v[0], v[1], b, j)
        Mj = weight(pre, p, R, cap_shift=cap - p // 2, zero_bin_p=(mut == 'zero_p'))
        if not Mj:
            continue
        # class of the top l-digit word mod R^l: v/R^j + p^j C = 0 mod R^l
        Cs = [(-(ve // R ** j) * pow(p ** j, -1, R ** l)) % R ** l if l else 0 for ve in v]
        root_law = defaultdict(Fr)
        order = [1, 0] if mut == 'cube_first' else [0, 1]

        def rec(q, tops, path_top, mass):
            nonlocal stops
            if q == l:
                full = pre + tuple(x for pair in zip(*path_top) for x in pair) if l else pre
                root_law[full] += mass
                return
            # draw the pair at top position q, slot order as given
            def one(slot_idx, tops, path_top, mass):
                nonlocal stops
                if slot_idx == 2:
                    rec(q + 1, tops, path_top, mass)
                    return
                e = order[slot_idx]
                C = Cs[e]
                s = tops[e]  # integer value of the drawn top digits of word e
                need = (C - s) % R ** (q + 1)
                assert need % R ** q == 0
                off = (need // R ** q) * pow(p ** q, -1, R) % R if R > 1 else 0
                hist = list(pre) + [x for x in path_top[0][:q] + path_top[1][:q]]
                if slot_idx == 1 and mut != 'cube_old_hist':
                    hist.append(path_top[order[0]][q])
                used_bin = sum(1 for x in hist if x % R == off)
                avail = p if (off != 0 or mut == 'zero_p') else p - 1
                spare = [d for d in range(off, b, R) if d != 0 and (mut == 'no_delete' or d not in hist)]
                assert len(range(off, b, R)) == p
                if used_bin >= cap:
                    stops += 1
                    return
                if mut not in ('no_delete', 'zero_p', 'cube_old_hist'):
                    assert len(spare) == avail - used_bin
                denom = (avail - used_bin) if mut == 'zero_p' else len(spare)
                for d in spare:
                    nt = list(tops)
                    nt[e] = s + d * b ** q
                    npt = [list(path_top[0]), list(path_top[1])]
                    npt[e] = npt[e] + [d]
                    one(slot_idx + 1, nt, npt, mass / denom)
            one(0, tops, path_top, mass)

        rec(0, [0, 0], [[], []], Mj / n_roots)
        tot = sum(root_law.values(), Fr(0))
        if 0 < tot < Mj / n_roots:
            partial += 1
        if mut == 'renorm' and tot:
            for k_ in root_law:
                root_law[k_] *= (Mj / n_roots) / tot
        for k_, w in root_law.items():
            law[k_] += w
        assert len(law) <= LIMIT
    return dict(law), stops, partial


CASES = [(5, 3, 2, 1, 2), (5, 4, 4, 3, 2), (5, 4, 4, 2, 2), (5, 6, 4, 2, 2), (7, 4, 4, 2, 2), (7, 6, 3, 3, 2),
         (5, 2, 3, 1, 2), (5, 4, 4, 2, 3), (5, 6, 3, 1, 3), (7, 3, 3, 1, 3), (5, 1, 2, 1, 2), (7, 10, 3, 2, 4)]
MUTS = ['renorm', 'cube_first', 'cube_old_hist', 'cap_up', 'cap_down', 'no_delete', 'zero_p', 'inv_c', 'tied']

if __name__ == '__main__':
    mutant_hit = {m: 0 for m in MUTS}
    for case in CASES:
        p, R, i, j, a0 = case
        proj, obs = projected(*case)
        dr, stops, partial = drawn(*case)
        same = proj == dr
        print(case, 'l =', i - j, 'observed', obs, 'projected', sum(proj.values(), Fr(0)),
              'drawn', sum(dr.values(), Fr(0)), 'paths', len(proj), 'equal_as_measures', same,
              'stops', stops, 'partial', partial, flush=True)
        for m in MUTS:
            if m == 'tied':
                other = projected(*case, tied=True)[0]
            else:
                other = drawn(*case, mut=m)[0]
            if other != proj:
                mutant_hit[m] += 1
    print('mutants differing in how many of', len(CASES), 'cases:', mutant_hit)
