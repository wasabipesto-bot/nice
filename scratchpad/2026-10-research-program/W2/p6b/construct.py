#!/usr/bin/env python3
"""Explicit roots for P6 at large b (report W2/P6-TEMPLATES.md, sections 3-5).

For a base b and a root class r it builds, by exact integer arithmetic, the members used in the proof:
  * cube-template pairs (families F1, F2, F0) for labels t, members  A b^K + u b^H + R(b^g),  g = 4, H = 160;
  * W-type quadruples for delta_D, delta_E, delta_F, members  A b^K + u b^H + w b^(4H) + R(b^g), w in {0, m},
    g = 3, H = 39;
  * Q-type pairs for delta_D, delta_F, members  A b^K + X b^H + R(b^g),  X with 13 base-b digits <= (b-1)//12,
    g = 27, H = 351;
checks membership in I_b and in the class, computes the actual digit histograms of n^2 and n^3, and compares every
difference vector with the predicted one.  It then evaluates Phi = (v_2, v_5, phi_1, phi_2, s) on the five extra
vectors and checks that their images generate M (determinant +-3).  With --full it also uses every label
t = 4..m and computes the exact index of the span of all difference vectors in Z^m (must be b - 1).

Usage: construct.py [--full] [--tsample N] [--classes K] b [b ...]
"""
import random
import sys
from collections import Counter

# ---------------------------------------------------------------- digits

_pow_cache = {}


def _powers(b, n):
    """list P with P[k] = b^(2^k), up to the first exceeding n"""
    key = b
    P = _pow_cache.get(key)
    if P is None:
        P = [b]
        _pow_cache[key] = P
    while P[-1] <= n:
        P.append(P[-1] * P[-1])
    return P


def digits(n, b):
    """base-b digits of n >= 1 (most significant first), divide and conquer"""
    if n < b:
        return [n]
    P = _powers(b, n)  # P[k] = b^(2^k); last entry exceeds n
    k = len(P) - 2     # P[k] <= n < P[k+1] = b^(2^(k+1))
    while P[k] > n:
        k -= 1

    def rec(x, k):
        # x < b^(2^(k+1)): exactly 2^(k+1) digits, zero padded
        if k < 0:
            return [x]
        q, r = divmod(x, P[k])
        return rec(q, k - 1) + rec(r, k - 1)

    out = rec(n, k)
    i = 0
    while out[i] == 0:
        i += 1
    return out[i:]


def digits_naive(n, b):
    out = []
    while n:
        n, d = divmod(n, b)
        out.append(d)
    return out[::-1] or [0]


def hist(n, b):
    d2 = digits(n * n, b)
    d3 = digits(n * n * n, b)
    assert len(d2) + len(d3) == b, "n not in I_b"
    return Counter(d2 + d3)


def vsub(a, c):
    v = Counter(a)
    v.subtract(c)
    return {k: x for k, x in v.items() if x}


def vadd(*vs):
    v = Counter()
    for w in vs:
        for k, x in w.items():
            v[k] += x
    return {k: x for k, x in v.items() if x}


def vscale(a, s):
    return {k: s * x for k, x in a.items() if x}


def Ht(V, b):
    """H~(V): sum over the nonzero base-b digits d of V of (e_d - e_0)"""
    v = Counter()
    if V == 0:
        return {}
    for d in digits(V, b):
        if d:
            v[d] += 1
            v[0] -= 1
    return {k: x for k, x in v.items() if x}


# ---------------------------------------------------------------- base data

def base_data(b):
    m = b - 1
    j = {2: 0, 3: 1, 4: 2, 0: 3}[b % 5]
    K = (b - 2 - j) // 5
    # A = ceil(b^theta0), theta0 = 0, 1/3, 1/2, 2/3 by j
    if j == 0:
        A = 1
    else:
        num, den = {1: (1, 3), 2: (1, 2), 3: (2, 3)}[j]
        # smallest A with A^den >= b^num
        A = int(round((b ** num) ** (1.0 / den)))
        while A ** den < b ** num:
            A += 1
        while A > 1 and (A - 1) ** den >= b ** num:
            A -= 1
    target = b * (b - 1) // 2 % m
    roots = [r for r in range(m) if (r * r * (r + 1) - target) % m == 0]
    return m, K, A, roots


def poly_eval(R, y):
    """R as dict exponent -> coefficient"""
    return sum(c * y ** e for e, c in R.items())


def poly_pow_coeffs(R, p):
    out = {0: 1}
    for _ in range(p):
        new = Counter()
        for e1, c1 in out.items():
            for e2, c2 in R.items():
                new[e1 + e2] += c1 * c2
        out = dict(new)
    return [c for c in out.values() if c]


# ---------------------------------------------------------------- constructions

def member(b, A, K, R, g, parts):
    """n = A b^K + sum(P b^E for (P, E) in parts) + R(b^g)"""
    n = A * b ** K + sum(P * b ** E for P, E in parts) + poly_eval(R, b ** g)
    return n


def families(t):
    """(R, R', predicted vector) for label t, or None"""
    if t % 3 == 1 and t >= 4:
        lam = (t - 1) // 3
        return {0: 1, 1: 1, 3: lam}, {0: 1, 1: 1, 4: lam}, vadd({t: 1, 0: 1}, {1: -1}, {3 * lam: -1})
    if t % 3 == 2 and t >= 11:
        lam = (t - 8) // 3
        return {0: 1, 1: 2, 3: lam}, {0: 1, 1: 2, 4: lam}, vadd({t: 1, 0: 1}, {8: -1}, {3 * lam: -1})
    if t % 3 == 0 and t >= 6:
        lam = (t - 3) // 3
        return {0: 1, 1: 1, 6: 1, 8: lam}, {0: 1, 1: 1, 4: 1, 13: lam}, vadd({t: 1, 0: 1}, {3: -1}, {3 * lam: -1})
    return None


PAIRS = {  # name: (R, R')  same coefficient multiset
    "D": ({0: 1, 1: 1, 2: 1}, {0: 1, 1: 1, 3: 1}),
    "E": ({0: 1, 2: 1, 3: 2}, {0: 1, 1: 1, 2: 2}),
    "F": ({0: 1, 2: 1, 3: 1, 4: 1}, {0: 1, 1: 1, 3: 1, 4: 1}),
}


def delta(name):
    R, Rp = PAIRS[name]
    return vsub(Counter(poly_pow_coeffs(R, 2)), Counter(poly_pow_coeffs(Rp, 2)))


def kappa(name):
    R, Rp = PAIRS[name]
    return vsub(Counter(poly_pow_coeffs(R, 3)), Counter(poly_pow_coeffs(Rp, 3)))


def Phi(v, b):
    m = b - 1
    p = v.get(2, 0)
    q = v.get(5, 0)
    a = sum(x for d, x in v.items() if d % 3 == 1)
    c = sum(x for d, x in v.items() if d % 3 == 2)
    S = sum(d * x for d, x in v.items())
    assert sum(v.values()) == 0, "sum not zero"
    assert S % m == 0, "not in Lambda_triv"
    return (p, q, a, c, S // m)


def det(M):
    M = [list(map(int, r)) for r in M]
    n = len(M)
    from fractions import Fraction
    A = [[Fraction(x) for x in r] for r in M]
    d = Fraction(1)
    for i in range(n):
        piv = next((k for k in range(i, n) if A[k][i] != 0), None)
        if piv is None:
            return 0
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
            d = -d
        d *= A[i][i]
        for k in range(i + 1, n):
            f = A[k][i] / A[i][i]
            for j2 in range(i, n):
                A[k][j2] -= f * A[i][j2]
    return int(d)


def index_of_span(vecs, m):
    """exact index in Z^m (coordinates 1..m; coordinate 0 dropped) of the span of vecs, by sparse Hermite form with
    high labels first; returns (rank, product of pivots)"""
    rows = {}
    for v in vecs:
        v = {k: x for k, x in v.items() if k != 0 and x}
        while v:
            c = max(v)
            x = v[c]
            if c not in rows:
                if x < 0:
                    v = {k: -y for k, y in v.items()}
                rows[c] = v
                break
            r = rows[c]
            a = r[c]
            # extended gcd
            g0, s, t = a, 1, 0
            g1, s1, t1 = x, 0, 1
            while g1:
                qq = g0 // g1
                g0, g1 = g1, g0 - qq * g1
                s, s1 = s1, s - qq * s1
                t, t1 = t1, t - qq * t1
            if g0 < 0:
                g0, s, t = -g0, -s, -t
            keys = set(r) | set(v)
            nr = {k: s * r.get(k, 0) + t * v.get(k, 0) for k in keys}
            nv = {k: (a // g0) * v.get(k, 0) - (x // g0) * r.get(k, 0) for k in keys}
            rows[c] = {k: y for k, y in nr.items() if y}
            v = {k: y for k, y in nv.items() if y}
    prod = 1
    for c, r in rows.items():
        prod *= abs(r[c])
    return len(rows), prod


def check_base(b, full=False, tsample=40, nclasses=None, rng=None):
    m, K, A, roots = base_data(b)
    out = []
    ok = True
    if not roots:
        return [f"BASE {b} no root"], True
    if nclasses is not None and len(roots) > nclasses:
        roots = sorted(rng.sample(roots, nclasses))
    gC, HC = 4, 160        # cube templates
    gW, HW = 3, 39         # W-type
    gQ, HQ, J = 27, 351, 13  # Q-type
    P = (b - 1) // 12
    cond = {
        "cube": K >= 3 * HC + gC * (3 * 13 + 1) and HC >= gC * (3 * 13 + 1),
        "W": K >= 12 * HW + gW * 13 and HW >= gW * 13,
        "Q": K >= 3 * HQ + gQ * 13 and HQ >= gQ * 13 and 12 * A <= b - 1 and J * P >= m - 1,
    }
    out.append(f"BASE {b} m={m} K={K} A={A} classes={len(roots)} slot-conditions={cond}")
    if full:
        tlist = list(range(4, m + 1))
    else:
        tl = set(range(4, min(m, 40) + 1)) | set(range(max(4, m - 10), m + 1))
        pool = list(range(41, m - 10))
        tl |= set(rng.sample(pool, min(tsample, len(pool))))
        tlist = sorted(tl)
    for r in roots:
        vecs = []
        bad = 0
        nt = 0
        # cube templates
        for t in tlist:
            fam = families(t)
            if fam is None:
                continue
            R, Rp, pred = fam
            Rs = sum(R.values())
            u = (r - A - Rs) % m
            n1 = member(b, A, K, R, gC, [(u, HC)])
            n2 = member(b, A, K, Rp, gC, [(u, HC)])
            assert n1 % m == r % m and n2 % m == r % m
            v = vsub(hist(n1, b), hist(n2, b))
            nt += 1
            if v != pred:
                bad += 1
                out.append(f"  MISMATCH cube t={t} r={r} got={sorted(v.items())} pred={sorted(pred.items())}")
            vecs.append(v)
        # W-type
        Wimg = {}
        for name in ("D", "E", "F"):
            R, Rp = PAIRS[name]
            Rs = sum(R.values())
            u = (r - A - Rs) % m
            h = {}
            for w in (0, m):
                for lab, RR in (("R", R), ("Rp", Rp)):
                    n = member(b, A, K, RR, gW, [(u, HW), (w, 4 * HW)])
                    assert n % m == r % m
                    h[(w, lab)] = hist(n, b)
            v = vadd(h[(m, "R")], vscale(h[(0, "R")], -1), vscale(h[(m, "Rp")], -1), h[(0, "Rp")])
            dl = delta(name)
            pred = vadd(*[vscale(Ht(3 * m * s, b), x) for s, x in dl.items()])
            if v != pred:
                bad += 1
                out.append(f"  MISMATCH W{name} r={r} got={sorted(v.items())} pred={sorted(pred.items())}")
            Wimg[name] = Phi(v, b)
            vecs.append(v)
        # Q-type
        Qimg = {}
        for name in ("D", "F"):
            R, Rp = PAIRS[name]
            Rs = sum(R.values())
            tp = (r - A - Rs) % m
            Xd = []
            rem = tp
            for i in range(J):
                d = min(P, rem)
                Xd.append(d)
                rem -= d
            assert rem == 0
            X = sum(d * b ** i for i, d in enumerate(Xd))
            n1 = member(b, A, K, R, gQ, [(X, HQ)])
            n2 = member(b, A, K, Rp, gQ, [(X, HQ)])
            assert n1 % m == r % m and n2 % m == r % m
            v = vsub(hist(n1, b), hist(n2, b))
            dl = delta(name)
            parts = []
            for s, x in dl.items():
                parts.append(vscale(Ht(s, b), x))
                parts.append(vscale(Ht(3 * A * s, b), x))
                for d in Xd:
                    parts.append(vscale(Ht(3 * s * d, b), x))
            kp = kappa(name)
            parts.append(vadd(*[vscale({c: 1, 0: -1}, x) for c, x in kp.items()]))
            pred = vadd(*parts)
            if v != pred:
                bad += 1
                out.append(f"  MISMATCH Q{name} r={r} got={sorted(v.items())} pred={sorted(pred.items())}")
            Qimg[name] = Phi(v, b)
            vecs.append(v)
        rowsM = [Wimg["D"], Wimg["E"], Wimg["F"], Qimg["D"], Qimg["F"]]
        dt = det(rowsM)
        line = (f"  CLASS r={r} cube_pairs={nt} mismatches={bad} Phi(W_D,W_E,W_F,Q_D,Q_F)={rowsM} det={dt}")
        if abs(dt) != 3:
            bad += 1
        if full:
            rk, ix = index_of_span(vecs, m)
            line += f" rank={rk} index={ix} (target rank {m}, index {m})"
            if rk != m or ix != m:
                bad += 1
        out.append(line)
        if bad:
            ok = False
    return out, ok


def main():
    args = sys.argv[1:]
    full = False
    tsample = 40
    ncl = None
    bases = []
    i = 0
    while i < len(args):
        if args[i] == "--full":
            full = True
        elif args[i] == "--tsample":
            tsample = int(args[i + 1])
            i += 1
        elif args[i] == "--classes":
            ncl = int(args[i + 1])
            i += 1
        else:
            bases.append(int(args[i]))
        i += 1
    rng = random.Random(20261223)
    allok = True
    for b in bases:
        lines, ok = check_base(b, full=full, tsample=tsample, nclasses=ncl, rng=rng)
        for ln in lines:
            print(ln, flush=True)
        print(f"BASE {b} {'ALLOK' if ok else 'FAIL'}", flush=True)
        allok &= ok
    print("SUMMARY", "ALLOK" if allok else "FAIL")


if __name__ == "__main__":
    main()
