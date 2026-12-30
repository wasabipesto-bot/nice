#!/usr/bin/env python3
"""Referee B, pull request 262: own exact enumeration from the recorded definitions.

Written from C4.36 sections 2, 3.4, 4 to 6 (offset-words), C4.44 sections 2 and 3.1 to 3.3
(low-sampler) and the entries C4.45 to C4.52, C4.61, C4.62, plus the definitions of the
recorded modules and of pull request 258 read as statements. Not from the contributed check.py.

Index: i the SHORTER depth, j = i - n the lower depth, i + 1 the longer depth.
Exact arithmetic: Fractions. A formal exponential sum is a dict {v: coefficient} meaning
sum coefficient * exp(v * t); the right side of bound_T is a dict {v: (c0, c1)} meaning
sum (c0 + c1 * |t|) * exp(v * t).

Usage: b262.py MODE p R n s a0 jmax [extra]
"""
import sys
from fractions import Fraction as F
from itertools import product

SIZE_CAP = 3 * 10**7  # size limit: total draw leaves times tests per case


def inv(a, m):
    return pow(a, -1, m) if m > 1 else 0


def digits_of(N, b, L):
    out = []
    for _ in range(L):
        out.append(N % b)
        N //= b
    return out


def interleave(sq, cu):
    d = []
    for x, y in zip(sq, cu):
        d += [x, y]
    return d


def root_number(p, R, l, y, e, c):
    """The recorded word: R^l * (c * y^e mod p^l)."""
    return R**l * ((c * y**e) % p**l)


def root_number_crt(p, R, l, y, e):
    """Second construction: the multiple of p^l added to y^e mod p^l that is 0 mod R^l."""
    P, Q = p**l, R**l
    base = pow(y, e, P) if P > 1 else 0
    u = (-base * inv(P % Q, Q)) % Q if Q > 1 else 0
    N = base + P * u
    assert N % Q == 0 and N < (p * R)**l
    return N


def path_split(p, R, l, y, c, m):
    """Path of 2l letters read with split width m (r = l - m lower pairs, m word pairs)."""
    b = p * R
    r = l - m
    sq_num, cu_num = root_number(p, R, l, y, 2, c), root_number(p, R, l, y, 3, c)
    lo = interleave(digits_of(sq_num % b**r, b, r), digits_of(cu_num % b**r, b, r))
    hi = interleave(digits_of(sq_num // b**r, b, m), digits_of(cu_num // b**r, b, m))
    return lo + hi


def roots(p, l, a0):
    cnt = p**(l - 1) if l >= 1 else 1  # natural subtraction: l = 0 gives p^0
    return [a0 + p * a for a in range(cnt)], cnt


def mass_bins(p, R, d):
    """Bin product of C4.36 section 2: zero for zero, repeat, or cap exceeded."""
    if any(x == 0 for x in d) or len(set(d)) < len(d):
        return F(0)
    k = [0] * R
    for x in d:
        k[x % R] += 1
    w = F(1)
    for c in range(R):
        if k[c] > p // 2:
            return F(0)
        m = p - 1 if c == 0 else p
        ff = 1
        for q in range(k[c]):
            ff *= (m - q)
        w *= F(p**k[c], ff)
    return w


def mass_seq(p, R, d):
    """Sequential definition: product of rates p/(m_c - k_c), killed when k_c reaches floor(p/2)."""
    seen = set()
    k = [0] * R
    w = F(1)
    for x in d:
        if x == 0 or x in seen:
            return F(0)
        c = x % R
        if k[c] >= p // 2:
            return F(0)
        m = p - 1 if c == 0 else p
        w *= F(p, m - k[c])
        k[c] += 1
        seen.add(x)
    return w


class Family:
    """The indexed family of pull request 258 as recorded in the assignment: bins at deadlines
    0..s (weighted centre lambda_min(l,t)), ordinary and narrow word classes on [0, b^n) with
    deadline s, repeats at weight zero, denominator the class size, ordinary centre lambda_l^n;
    b^40 extra slots, vacant (delta = 0) except the listed nontrivial extras."""

    def __init__(self, p, R, n, s, extras=()):
        self.p, self.R, self.n, self.s = p, R, n, s
        self.b = b = p * R
        self.tests = []
        for c in range(R):
            for t in range(s + 1):
                self.tests.append(('bin', c, t))
        self.words = {}
        for E in (1, R):
            for C in range(R**n * E):
                ws = [tuple(digits_of(x, b, n)) for x in range(b**n) if x % (R**n * E) == C]
                self.words[(E, C)] = ws
                self.tests.append(('word', E, C))
        self.extras = list(extras)  # each: ('extra', atoms, weighted, deadlines); atoms [(w, tuple)]
        self.tests += self.extras
        self.vacant = b**40 - len(self.extras)

    def lam(self, l):
        return 1 - F(2 * l, self.b)

    def fresh_set(self, d, l):
        used = set(d[:2 * l])
        return set(x for x in range(1, self.b) if x not in used)

    def dev(self, test, l, d, cache=None):
        kind = test[0]
        if kind == 'bin':
            _, c, t = test
            u = min(l, t)
            S = self.fresh_set(d, u)
            val = F(sum(1 for x in S if x % self.R == c), self.p)
            return val - self.lam(u)
        if kind == 'word':
            _, E, C = test
            ws = self.words[(E, C)]
            S = self.fresh_set(d, l)
            good = sum(1 for w in ws if len(set(w)) == len(w) and all(x in S for x in w))
            return F(good, len(ws)) - self.lam(l)**self.n
        _, atoms, weighted, dl = test
        val = F(0)
        for wt, tup in atoms:
            if all(x in self.fresh_set(d, min(l, dl[q])) for q, x in enumerate(tup)):
                val += wt
        if weighted:
            cen = sum(wt for wt, _ in atoms)
            for q in range(len(dl)):
                cen *= self.lam(min(l, dl[q]))
        else:
            cen = self.lam(l)**len(dl)
        return val - cen

    def devs(self, l, d):
        return [self.dev(z, l, d) for z in self.tests]

    def lost(self, test, i, d):
        """Mass of atoms alive at i hit by the pair at position i (coordinates with deadline > i)."""
        kind = test[0]
        new = (d[2 * i], d[2 * i + 1])
        if kind == 'bin':
            _, c, t = test
            if not i < t:
                return F(0)
            S = self.fresh_set(d, min(i, t))
            return F(sum(1 for x in S if x % self.R == c and x in new), self.p)
        if kind == 'word':
            _, E, C = test
            if not i < self.s:
                return F(0)
            ws = self.words[(E, C)]
            S = self.fresh_set(d, i)
            hit = sum(1 for w in ws if len(set(w)) == len(w) and all(x in S for x in w)
                      and any(x in new for x in w))
            return F(hit, len(ws))
        _, atoms, weighted, dl = test
        tot = F(0)
        for wt, tup in atoms:
            alive = all(x in self.fresh_set(d, min(i, dl[q])) for q, x in enumerate(tup))
            hit = any(i < dl[q] and x in new for q, x in enumerate(tup))
            if alive and hit:
                tot += wt
        return tot

    def centre(self, test, l):
        kind = test[0]
        if kind == 'bin':
            return self.lam(min(l, test[2]))
        if kind == 'word':
            return self.lam(l)**self.n
        _, atoms, weighted, dl = test
        if weighted:
            cen = sum(wt for wt, _ in atoms)
            for q in range(len(dl)):
                cen *= self.lam(min(l, dl[q]))
            return cen
        return self.lam(l)**len(dl)


def add(dct, key, val):
    if val:
        dct[key] = dct.get(key, 0) + val
        if dct[key] == 0:
            del dct[key]


def potential(fam, devs):
    """V as {v: multiplicity}: each slot once per sign, vacant padding included."""
    V = {}
    for dv in devs:
        add(V, dv, 1)
        add(V, -dv, 1)
    add(V, F(0), 2 * fam.vacant)
    return V


def offset_next(p, R, digs, q):
    """Offset forced at position q by the low digits digs[0..q-1]: P + x b^q = 0 mod R^(q+1)."""
    if R == 1:
        return 0
    b = p * R
    P = sum(x * b**k for k, x in enumerate(digs[:q]))
    assert P % R**q == 0
    return (-(P // R**q) * inv(p**q % R, R)) % R


def draw(fam, d0, j, n):
    """Continued draw of n+1 pairs from the depth-j path d0 (2j letters): each letter uniform among
    the fresh letters (nonzero, unused) of its forced bin, square before cube, no cap kill.
    Yields (probability, full path of 2(j+n+1) letters). A bin with no fresh letter loses the mass."""
    p, R = fam.p, fam.R
    sq = d0[0::2]
    cu = d0[1::2]

    def rec(q, sq, cu, path, prob):
        if q == j + n + 1:
            yield prob, path
            return
        cs = offset_next(p, R, sq, q)
        opts = [x for x in range(cs, fam.b, R) if x != 0 and x not in path]
        for x in opts:
            path2 = path + [x]
            cc = offset_next(p, R, cu, q)
            opts2 = [y for y in range(cc, fam.b, R) if y != 0 and y not in path2]
            for y in opts2:
                yield from rec(q + 1, sq + [x], cu + [y], path2 + [y],
                               prob * F(1, len(opts) * len(opts2)))

    yield from rec(j, list(sq), list(cu), list(d0), F(1))


def survives(p, R, d, upto):
    k = [0] * R
    for x in d[:upto]:
        k[x % R] += 1
    return all(v <= p // 2 for v in k)


def ratio_bound(num_dict, rhs_dict, t, b):
    """Minimal K with sum num <= (K/b) sum rhs at real t, as a float pair (exact sums, float exp)."""
    import math
    T = sum(float(cf) * math.exp(float(v) * t) for v, cf in num_dict.items())
    Rv = sum((float(c0) + float(c1) * abs(t)) * math.exp(float(v) * t) for v, (c0, c1) in rhs_dict.items())
    return T, Rv, (T * b / Rv if Rv > 0 else None)


def dict_neq(a, b):
    keys = set(a) | set(b)
    return [k for k in keys if a.get(k, 0) != b.get(k, 0)]


def rhs_add(dct, v, c0, c1):
    a0, a1 = dct.get(v, (0, 0))
    dct[v] = (a0 + c0, a1 + c1)


def rhs_root(fam, M, devs, w, mutate=None, Dover=None, Vdevs=None):
    """Adds w*M*(1+|t|D)*V(devs) into a fresh dict (root-first integrand)."""
    out = {}
    D = max([abs(x) for x in devs] + [F(0)]) if Dover is None else Dover
    V = potential(fam, devs if Vdevs is None else Vdevs)
    if mutate == 'nopad':
        add(V, F(0), -2 * fam.vacant)
    if mutate == 'twosign':
        V = {k: 2 * v for k, v in V.items()}
    for v, mult in V.items():
        rhs_add(out, v, w * M * mult, w * M * mult * D)
    return out


def merge_rhs(acc, part):
    for v, (c0, c1) in part.items():
        rhs_add(acc, v, c0, c1)


def clean(d):
    return {k: v for k, v in d.items() if v != (0, 0)}


def mode_table(p, R, n, s, a0, jmax, extras):
    fam = Family(p, R, n, s, extras)
    b = p * R
    print(f"# table p={p} R={R} n={n} s={s} a0={a0} slots(non-vacant)={len(fam.tests)} vacant={fam.vacant}")
    print("j roots posmass zeromass exps_pos | mass_seq=bins path_checks orig_checks sum_checks | mutants")
    for j in range(jmax + 1):
        ys, cnt = roots(p, j, a0)
        cj = inv(R**j % p**j, p**j) if j else 0
        L = j + n + 1  # longer depth i+1
        cL = inv(R**L % p**L, p**L)
        pos = zero = 0
        mass_ok = path_ok = 0
        nu_rhs = {}
        slot_rhs = {}
        orig_root = {}
        orig_slot = {}
        muts = {k: {} for k in ('pj', 'twosign', 'Dother', 'Vother', 'nopad')}
        mut_slot_depth = {}
        mut_orig_pj = {}
        lowers = []
        for y in ys:
            dl = path_split(p, R, j, y, cj, 0) if j else []
            # path checks: CRT construction, changed inverses, every split width
            if j:
                alt = interleave(digits_of(root_number_crt(p, R, j, y, 2), b, j),
                                 digits_of(root_number_crt(p, R, j, y, 3), b, j))
                assert alt == dl
                for kk in (1, 2):
                    for m in range(j + 1):
                        assert path_split(p, R, j, y, cj + kk * p**j, m) == dl
                path_ok += 1
            for m in range(n + 1, L + 1):  # long splits, long inverse and a changed one
                for cc in (cL, cL + p**L):
                    lp = path_split(p, R, L, y, cc, m)
                    assert lp[:2 * j] == dl, (y, m)
            M1, M2 = mass_bins(p, R, dl), mass_seq(p, R, dl)
            assert M1 == M2
            mass_ok += 1
            if M1 == 0:
                zero += 1
                lowers.append((y, dl, M1, None))
                continue
            pos += 1
            devs = fam.devs(j, dl)
            lowers.append((y, dl, M1, devs))
        w = F(1, cnt)
        posl = [x for x in lowers if x[2] > 0]
        for idx, (y, dl, M, devs) in enumerate(posl):
            merge_rhs(nu_rhs, rhs_root(fam, M, devs, w))
            for v, mult in potential(fam, devs).items():
                add(orig_root, v, w * M * mult)
                add(mut_orig_pj, v, F(1, p**j) * M * mult)
            # mutants
            merge_rhs(muts['pj'], rhs_root(fam, M, devs, F(1, p**j)))
            merge_rhs(muts['twosign'], rhs_root(fam, M, devs, w, 'twosign'))
            merge_rhs(muts['nopad'], rhs_root(fam, M, devs, w, 'nopad'))
            other = posl[(idx + 1) % len(posl)][3]
            merge_rhs(muts['Dother'], rhs_root(fam, M, devs, w, Dover=max([abs(x) for x in other] + [F(0)])))
            merge_rhs(muts['Vother'], rhs_root(fam, M, devs, w, Vdevs=other))
            # slot-first with the long prefix (long inverse, split m = n+1 and m = L)
            for m in sorted({n + 1, L}):
                lp = path_split(p, R, L, y, cL, m)
                Ml = mass_bins(p, R, lp[:2 * j])
                ldevs = fam.devs(j, lp)
                Dl = max([abs(x) for x in ldevs] + [F(0)])
                ldevs1 = fam.devs(j + 1, lp)
                D1 = max([abs(x) for x in ldevs1] + [F(0)])
                tgt = slot_rhs.setdefault(m, {})
                for z, dv in enumerate(ldevs):
                    for sg in (1, -1):
                        rhs_add(tgt, sg * dv, w * Ml, w * Ml * Dl)
                        if m == n + 1:
                            rhs_add(mut_slot_depth, sg * dv, w * Ml, w * Ml * D1)
                rhs_add(tgt, F(0), w * Ml * 2 * fam.vacant, w * Ml * Dl * 2 * fam.vacant)
                if m == n + 1:
                    rhs_add(mut_slot_depth, F(0), w * Ml * 2 * fam.vacant, w * Ml * D1 * 2 * fam.vacant)
            # `original`: slot-first observed at every split width m <= j and two inverses
            for m in range(j + 1):
                for cc in (cj, cj + p**j):
                    op = path_split(p, R, j, y, cc, m) if j else []
                    Mo = mass_bins(p, R, op)
                    odevs = fam.devs(j, op)
                    acc = orig_slot.setdefault((m, cc - cj), {})
                    for dv in odevs:
                        add(acc, dv, w * Mo)
                        add(acc, -dv, w * Mo)
                    add(acc, F(0), w * Mo * 2 * fam.vacant)
        nu_rhs = clean(nu_rhs)
        sum_ok = all(not dict_neq(nu_rhs, clean(v)) for v in slot_rhs.values())
        orig_ok = all(not dict_neq(orig_root, v) for v in orig_slot.values())
        exps = sum(1 for v, (c0, c1) in nu_rhs.items() if c0 > 0)
        mres = []
        for k in ('pj', 'twosign', 'Dother', 'Vother', 'nopad'):
            mres.append(f"{k}:{'FAIL' if dict_neq(nu_rhs, clean(muts[k])) else 'same'}")
        mres.append(f"Ddepth+1:{'FAIL' if dict_neq(nu_rhs, clean(mut_slot_depth)) else 'same'}")
        mres.append(f"orig_pj:{'FAIL' if dict_neq(orig_root, mut_orig_pj) else 'same'}")
        print(f"{j} {cnt} {pos} {zero} {exps} | {mass_ok} {path_ok} "
              f"{'ok' if orig_ok else 'DIFF'}x{len(orig_slot)} {'ok' if sum_ok else 'DIFF'}x{len(slot_rhs)} | "
              + " ".join(mres))
        sys.stdout.flush()


def coeff(n, M):
    """Taylor.coeff n M of pull request 260 from the recorded definitions (C4.57, C4.61, C4.62)."""
    cost = n * n + 5 * n * n + (2 * n + 1)
    avoid = (8 * (F(3, 2)**(2 * (n + 1)) - 1) * (2 * (n + 1)) + (4 + cost)) * F(4, 3)**(2 * n + 1)
    rateK = 3 * n * (avoid + 1) + 4 * n * n * (3**(2 * (n + 1)) + (n + 1))
    coarse = (2 + 4 * 3**(2 * (n + 1))) * n
    constant = max(rateK, 10 * coarse)
    step = 2 * n * (M + 1)
    return constant + (4 * n + 1) * step * coarse


def mode_T(p, R, n, s, a0, jmax, extras, ts):
    import math
    fam = Family(p, R, n, s, extras)
    b = p * R
    K = coeff(n, 4)
    print(f"# T p={p} R={R} n={n} s={s} a0={a0} tests={len(fam.tests)} vacant={fam.vacant} coeff(n,4)={float(K):.6g}")
    for j in range(jmax + 1):
        i = j + n
        L = i + 1
        if i >= s:
            print(f"j={j}: i={i} >= s, skipped")
            continue
        ys, cnt = roots(p, j, a0)
        cj = inv(R**j % p**j, p**j) if j else 0
        cL = inv(R**L % p**L, p**L)
        w = F(1, cnt)
        T_slot = {}  # slot-first, long prefix
        T_root = {}  # root-first, lower path
        T_vac = 0
        rhs = {}
        rhs_nopad = {}
        per_slot = []  # (root idx, slot, contribution dict, M, devj, D)
        zchecks = leaves = jfail = nomass = 0
        for y in ys:
            dl = path_split(p, R, j, y, cj, 0) if j else []
            lp = path_split(p, R, L, y, cL, n + 1)[:2 * j]
            assert lp == dl
            M = mass_bins(p, R, dl)
            if M == 0:
                nomass += 1
                continue
            devj = fam.devs(j, dl)
            D = max([abs(x) for x in devj] + [F(0)])
            merge_rhs(rhs, rhs_root(fam, M, devj, w))
            merge_rhs(rhs_nopad, rhs_root(fam, M, devj, w, 'nopad'))
            contrib = {(z, sg): dict() for z in range(len(fam.tests)) for sg in (1, -1)}
            contrib2 = {(z, sg): dict() for z in range(len(fam.tests)) for sg in (1, -1)}
            for src, store in ((dl, contrib), (lp, contrib2)):
                for prob, path in draw(fam, src, j, n):
                    leaves += 1
                    assert leaves * max(1, len(fam.tests)) <= SIZE_CAP
                    if not survives(p, R, path, 2 * i):
                        jfail += 1
                        continue
                    for z, test in enumerate(fam.tests):
                        di = fam.dev(test, i, path)
                        di1 = fam.dev(test, i + 1, path)
                        Z = (fam.centre(test, i) - fam.centre(test, i + 1)) - fam.lost(test, i, path)
                        assert Z == di1 - di
                        zchecks += 1
                        for sg in (1, -1):
                            add(store[(z, sg)], sg * (di + Z), M * prob)
                            add(store[(z, sg)], sg * di, -M * prob)
            for key in contrib:
                for v, cf in contrib[key].items():
                    add(T_root, v, w * cf)
                per_slot.append((y, key, contrib[key], M, devj[key[0]], D))
            for key in sorted(contrib2):  # the other order: slots outer within the root
                for v, cf in contrib2[key].items():
                    add(T_slot, v, w * cf)
        same = not dict_neq(T_slot, T_root)
        print(f"j={j} i={i} roots={cnt} zero_mass={nomass} leaves={leaves} J=0 leaves={jfail} Z-identity checks={zchecks} "
              f"T orders equal={same} T exps={len(T_root)} (vacant slots: delta = 0 and Z = 0, contribution 0)")
        if not rhs:
            continue
        for t in ts:
            Tv, Rv, ratio = ratio_bound(T_root, rhs, t, b)
            _, Rv2, ratio2 = ratio_bound(T_root, rhs_nopad, t, b)
            # per slot and sign: smallest K with contribution <= M e^{sigma t delta_j} K (1+|t|D)/b
            worst = 0.0
            for (y, (z, sg), cd, M, dj, D) in per_slot:
                val = sum(float(cf) * math.exp(float(v) * t) for v, cf in cd.items())
                den = float(M) * math.exp(sg * float(dj) * t) * (1 + abs(t) * float(D)) / b
                if val > 0:
                    worst = max(worst, val / den)
            print(f"  t={t}: T={Tv:.6e} nu_j[(1+|t|D)V]={Rv:.6e} K'(=T*b/nu)={ratio:.6e} K'(no padding)={ratio2:.6e} "
                  f"per-slot K max={worst:.6e} coeff/K'(no padding)={float(K)/ratio2 if ratio2 and ratio2 > 0 else float('inf'):.3e}")
        sys.stdout.flush()


if __name__ == '__main__':
    mode = sys.argv[1]
    p, R, n, s, a0, jmax = map(int, sys.argv[2:8])
    extras = []
    if len(sys.argv) > 8 and sys.argv[8] == 'extra':
        # one nontrivial extra (pair test, weighted centre, deadlines inside the range) and one
        # ordinary-centred single-letter test with deadline s
        bb = p * R
        extras = [('extra', [(F(1, 2), (1, 2)), (F(1, 2), (bb - 1, 3 % bb if 3 % bb else 1))], True, (2, s)),
                  ('extra', [(F(1, bb - 1), (x,)) for x in range(1, bb)], False, (s,))]
    if mode == 'table':
        mode_table(p, R, n, s, a0, jmax, extras)
    else:
        mode_T(p, R, n, s, a0, jmax, extras, [0.25, 0.5, 1.0, 2.0, 4.0])
