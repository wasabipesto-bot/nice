#!/usr/bin/env python3
"""PUSH24/V probe: the digit-count vector of word(n) = digits(n^2) ++ digits(n^3) in small bases.

usage: python3 -I probe.py BASE MAXROOTS [hist]
  BASE      the base b (3..12)
  MAXROOTS  only length classes with at most this many roots are enumerated (all of them, exactly)
  hist      if given: also the lattice test, the model comparison and the support test (b <= 8)

A "length class" is the set of roots n with L digits in one of the four intervals cut at b^(L-2/3), b^(L-1/2),
b^(L-1/3); on it len(n^2) = w2, len(n^3) = w3 are constant, w = w2 + w3 in {5L-3, 5L-2, 5L-1, 5L}.

Everything is exact integer arithmetic except the model values (floats through lgamma) and the ratios.
"""
import sys, math, time
from math import lgamma, exp, log

SH = 16


def iroot_ceil(x, r):
    """least n >= 0 with n^r >= x"""
    if x <= 0:
        return 0
    n = int(round(x ** (1.0 / r)))
    while n ** r >= x:
        n -= 1
    while n ** r < x:
        n += 1
    return n


def make_table(b, t):
    """T[x] = packed digit counts of the t-digit zero-padded base-b expansion of x < b^t"""
    T = [0] * (b ** t)
    for x in range(b ** t):
        if x < b:
            T[x] = (1 << (SH * x)) + (t - 1)
        else:
            T[x] = T[x // b] - 1 + (1 << (SH * (x % b)))
    return T


def unpack(acc, b):
    return tuple((acc >> (SH * c)) & ((1 << SH) - 1) for c in range(b))


def pack(v):
    acc = 0
    for c, x in enumerate(v):
        acc += x << (SH * c)
    return acc


def classes(b, L):
    """the four length classes of roots with L digits: (lo, hi, w2, w3)"""
    c1 = iroot_ceil(b ** (3 * L - 2), 3)
    c2 = iroot_ceil(b ** (2 * L - 1), 2)
    c3 = iroot_ceil(b ** (3 * L - 1), 3)
    lo, hi = b ** (L - 1), b ** L
    c1 = min(max(c1, lo), hi); c2 = min(max(c2, c1), hi); c3 = min(max(c3, c2), hi)
    return [(lo, c1, 2 * L - 1, 3 * L - 2), (c1, c2, 2 * L - 1, 3 * L - 1),
            (c2, c3, 2 * L, 3 * L - 1), (c3, hi, 2 * L, 3 * L)]


def lattice_det(vecs, dim):
    """|det| of the lattice spanned by integer vectors of length dim (0 if the rank is < dim)"""
    basis = [None] * dim
    for v in vecs:
        v = list(v)
        for j in range(dim):
            if v[j] == 0:
                continue
            if basis[j] is None:
                basis[j] = v
                break
            a, c = basis[j][j], v[j]
            # extended Euclid: g = x*a + y*c
            x0, y0, x1, y1, r0, r1 = 1, 0, 0, 1, a, c
            while r1:
                q = r0 // r1
                r0, r1 = r1, r0 - q * r1
                x0, x1 = x1, x0 - q * x1
                y0, y1 = y1, y0 - q * y1
            g, x, y = r0, x0, y0
            B = basis[j]
            newB = [x * B[i] + y * v[i] for i in range(dim)]
            newv = [(c // g) * B[i] - (a // g) * v[i] for i in range(dim)]
            basis[j] = newB
            v = newv
    det = 1
    for j in range(dim):
        if basis[j] is None:
            return 0
        det *= abs(basis[j][j])
    return det


def feasible_brute(b, k, maxL=400):
    """KFeasible b k by its definition (one n for both conditions); None if no class has length k*b"""
    w = k * b
    t = (k * (b * (b - 1) // 2)) % (b - 1)
    L = (w + 3) // 5
    for LL in (L, L + 1):
        if LL < 1:
            continue
        for (lo, hi, w2, w3) in classes(b, LL):
            if w2 + w3 != w or lo >= hi:
                continue
            for n in range(lo, min(hi, lo + b)):
                if (n * n + n ** 3 - t) % (b - 1) == 0:
                    return True
    return False


def feasible_closed(b, k):
    return (k * b) % 5 != 1 and not (b % 4 == 3 and k % 2 == 1)


def main():
    b = int(sys.argv[1]); maxroots = int(sys.argv[2]); want_hist = len(sys.argv) > 3 and b <= 8
    t0 = time.time()
    t = 1
    while b ** (t + 1) <= 70000:
        t += 1
    B = b ** t
    T = make_table(b, t)
    lf = [lgamma(i + 1) for i in range(400)]
    print(f"# base {b}; chunk {t} digits; classes with at most {maxroots} roots; hist={want_hist}")
    print("# columns: L w2 w3 w roots | k feas_brute feas_closed | knice first | model: naive, lead-corrected | ratios")
    L = 1
    summary = []
    while True:
        cls = classes(b, L)
        if cls[0][1] - cls[0][0] > maxroots and all(hi - lo > maxroots for (lo, hi, _, _) in cls):
            break
        for (lo, hi, w2, w3) in cls:
            nroots = hi - lo
            w = w2 + w3
            if nroots <= 0 or nroots > maxroots:
                continue
            c2 = -(-w2 // t); c3 = -(-w3 // t)
            padz = c2 * t - w2 + c3 * t - w3
            k = w // b if w % b == 0 else None
            target = pack([k] * b) if k is not None else -1
            hist = {}
            nk = 0; first = None
            if want_hist:
                for n in range(lo, hi):
                    x = n * n; y = x * n
                    acc = -padz
                    for _ in range(c2):
                        acc += T[x % B]; x //= B
                    for _ in range(c3):
                        acc += T[y % B]; y //= B
                    hist[acc] = hist.get(acc, 0) + 1
                    if acc == target and first is None:
                        first = n
                nk = hist.get(target, 0)
            elif k is not None:
                for n in range(lo, hi):
                    x = n * n; y = x * n
                    acc = -padz
                    for _ in range(c2):
                        acc += T[x % B]; x //= B
                    for _ in range(c3):
                        acc += T[y % B]; y //= B
                    if acc == target:
                        nk += 1
                        if first is None:
                            first = n
            line = f"L={L} w2={w2} w3={w3} w={w} roots={nroots}"
            if k is not None:
                fb = feasible_brute(b, k); fc = feasible_closed(b, k)
                line += f" | k={k} feas_brute={fb} feas_closed={fc} | knice={nk} first={first}"
                summary.append((k, w, nroots, fb, fc, nk, first))
            if want_hist:
                # residue classes and the congruence: sum_c c*N_c == n^2+n^3 (mod b-1) is checked for every vector
                # through the count of roots per residue computed independently
                Ar = [0] * (b - 1)
                for n in range(lo, min(hi, lo + (b - 1))):
                    pass
                per = [0] * (b - 1)
                for r in range(b - 1):
                    # roots n in [lo,hi) with n = r mod (b-1)
                    cnt = (hi - 1 - r) // (b - 1) - (lo - 1 - r) // (b - 1)
                    per[(r * r + r ** 3) % (b - 1)] += cnt
                byres = [0] * (b - 1)
                vecs_by_res = [[] for _ in range(b - 1)]
                for acc, cnt in hist.items():
                    v = unpack(acc, b)
                    assert sum(v) == w
                    r = sum(c * x for c, x in enumerate(v)) % (b - 1)
                    byres[r] += cnt
                    if len(vecs_by_res[r]) < 400:
                        vecs_by_res[r].append(v)
                cong_ok = (byres == per)
                # lattice of differences inside one residue class, in the coordinates 0..b-2; predicted det = b-1
                dets = []
                for r in range(b - 1):
                    vs = vecs_by_res[r]
                    if len(vs) < 2:
                        dets.append(None); continue
                    d = lattice_det([[vs[i][c] - vs[0][c] for c in range(b - 1)] for i in range(1, len(vs))], b - 1)
                    dets.append(d)
                line += f" | congruence_ok={cong_ok} lattice_det_by_residue={dets} (predicted {b-1})"
                # model comparison
                lw = lf[w] - w * log(b)

                def Enaive(v, r):
                    return per[r] * (b - 1) * exp(lw - sum(lf[x] for x in v))

                def Elead(v, r):
                    # two leading digits uniform on 1..b-1, the other w-2 uniform on 0..b-1
                    s = 0.0
                    base = lf[w - 2] - (w - 2) * log(b)
                    for a1 in range(1, b):
                        for a2 in range(a1, b):
                            u = list(v); u[a1] -= 1; u[a2] -= 1
                            if u[a1] < 0 or u[a2] < 0:
                                continue
                            mult = 1 if a1 == a2 else 2
                            s += mult * exp(base - sum(lf[x] for x in u))
                    return per[r] * (b - 1) * s / (b - 1) ** 2
                if k is not None:
                    v0 = tuple([k] * b); r0 = sum(c * k for c in range(b)) % (b - 1)
                    e1 = Enaive(v0, r0); e2 = Elead(v0, r0)
                    line += f" | centre: observed={nk} naive={e1:.3f} lead={e2:.3f}"
                    if e1 > 0:
                        line += f" ratio_naive={nk/e1:.3f} ratio_lead={nk/e2:.3f}"
                # total variation against the naive model, and the support test near the centre
                tv = 0.0; mass = 0.0
                for acc, cnt in hist.items():
                    v = unpack(acc, b)
                    r = sum(c * x for c, x in enumerate(v)) % (b - 1)
                    e = Enaive(v, r)
                    tv += abs(cnt - e); mass += e
                tv = 0.5 * (tv + max(0.0, nroots - mass)) / nroots
                line += f" | TV_naive={tv:.4f} distinct_vectors={len(hist)}"
                # support test: every lattice point of the coset within radius rad (sup norm, first b-1 coords)
                # with naive expectation >= 20 must be attained
                rad = 1
                while (2 * rad + 3) ** (b - 1) <= 150000:
                    rad += 1
                cen = [w // b] * b
                checked = 0; missing = 0; worst = 0.0
                rng = range(-rad, rad + 1)

                def rec(i, v, tot):
                    nonlocal checked, missing, worst
                    if i == b - 1:
                        last = w - tot
                        if last < 0:
                            return
                        vv = v + [last]
                        r = sum(c * x for c, x in enumerate(vv)) % (b - 1)
                        if per[r] == 0:
                            return
                        e = Enaive(vv, r)
                        if e >= 20:
                            checked += 1
                            o = hist.get(pack(vv), 0)
                            if o == 0:
                                missing += 1
                            z = abs(o - e) / math.sqrt(e)
                            if z > worst:
                                worst = z
                        return
                    for d in rng:
                        x = cen[i] + d
                        if x < 0:
                            continue
                        rec(i + 1, v + [x], tot + x)
                rec(0, [], 0)
                line += f" | support: lattice_points_with_E>=20 checked={checked} missing={missing} worst_z={worst:.2f}"
            print(line, flush=True)
        L += 1
        if time.time() - t0 > 270:
            print("# time limit reached, stopping")
            break
    print("# summary of classes with b | w:  k w roots feas_brute feas_closed knice first")
    for s in summary:
        print("#  ", *s)
    print(f"# done in {time.time()-t0:.1f} s")


if __name__ == "__main__":
    main()
