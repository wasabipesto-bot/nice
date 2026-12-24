#!/usr/bin/env python3
"""Round 11 design: direct tests of frozen statements at the smallest primes (exact integer arithmetic only).

Definitions copied from the package (F12S/Defs.lean, Lumen/Address.lean, Lumen/Labels.lean):
  LowOK b x v   : the low v b-adic digits of x^2/m^2 and of -x^3/m^3 (m = b - 1) are 2v distinct values
  HighOK b x u  : the digits lead0+1 .. u-3 after the point of x^2/m^2 and lead0+1 .. u-4 of x^3/m^3 are distinct
  JGe b x E     : exists v, E <= v <= Lw b - 1, LowOK b x v          (so J(x) = the largest such v)
  KGe b x E     : E <= 7 or exists u, E <= u <= Lw b - 1, HighOK b x u
  digit m u = floor((m+1) fract u); square m x e a = digit m (x^2 (e + m a)/m^2);
  phase m x k = x^3 k(k-1)/2 + x^3 k/m + x^3/m^2;  cube label = digit m (phase m x k / m)

mode `ends`  : the ACTUAL ends J(x), K(x) of digits of base 8P + 1 (statements C5 special_digits, E3 end_Qodd,
               E4 even_end_list, E5 wallW with E6 top_ends8, O1-O3 as odd_ends8) for: the two special digits,
               every even digit 2y with Q y^3 = 8Ph + t (Q <= 9, 0 < |t| <= 17, gcd(h, Q) = 1), odd digits with a
               relation of case I or case II of small height, and random digits.
mode `count2`, `count6` : C4 count_hit for v0 = +-2 resp. +-6: for EVERY admissible pair (y, ys) of the prime, both
               cube orientations, both square orientations and three pairs of lengths (Ec, Es) with the SHORTEST
               square window that the hypothesis `hlen` allows: the number of common labels must be positive.
Run (eventeo, one process): nice -n 19 python3 -I t_ends.py P mode [budget_seconds]
"""
import sys
import time
import random
from array import array
from math import gcd
from fractions import Fraction as Fr

T0 = time.time()


def cdiv(p, q):
    return (p + q - 1) // q


def E8(P):
    return cdiv(5994 * P, 10000)


def is_prime(n):
    if n < 2 or n % 2 == 0:
        return n == 2
    i = 3
    while i * i <= n:
        if n % i == 0:
            return False
        i += 2
    return True


# ------------------------------------------------------------------ the ends, by the package's definitions
class Ends:
    def __init__(self, P):
        self.P = P
        self.m = 8 * P
        self.b = self.m + 1
        self.L = cdiv(self.b, 5)
        self.seen = bytearray(self.b)

    def J(self, x, cap):
        """largest v <= min(cap, L-1) with LowOK b x v (0 if none)"""
        b, m = self.b, self.m
        q2, q3 = m * m, m * m * m
        p2, p3 = x * x, -x ** 3
        seen = self.seen
        touched = []
        v = 0
        lim = min(cap, self.L - 1)
        while v < lim:
            d2 = p2 % b                      # m^2 = 1 (mod b)
            p2 = (p2 - d2 * q2) // b
            d3 = (-p3) % b                   # m^3 = -1 (mod b)
            p3 = (p3 - d3 * q3) // b
            if seen[d2] or seen[d3] or d2 == d3:
                break
            seen[d2] = 1
            seen[d3] = 1
            touched.append(d2)
            touched.append(d3)
            v += 1
        for d in touched:
            seen[d] = 0
        return v

    def K(self, x, cap):
        """largest u <= min(cap, L-1) with HighOK b x u (HighOK holds vacuously for small u)"""
        b, m = self.b, self.m
        q2, q3 = m * m, m * m * m
        p2, p3 = x * x, x ** 3

        def lead0(p, q):
            return 0 if q <= b * p else (1 if q <= b * b * p else 2)

        z2, z3 = lead0(p2, q2), lead0(p3, q3)
        seen = self.seen
        touched = []
        r2, r3 = p2, p3
        j2 = j3 = 0                          # digits generated so far
        u = 0
        lim = min(cap, self.L - 1)
        ok = True
        while u < lim and ok:
            u1 = u + 1
            # HighOK b x u1 needs square digits j in [z2+1, u1-3] and cube digits j in [z3+1, u1-4]
            while j2 < u1 - 3 and ok:
                j2 += 1
                d, r2 = divmod(b * r2, q2)
                if j2 >= z2 + 1:
                    if seen[d]:
                        ok = False
                    else:
                        seen[d] = 1
                        touched.append(d)
            while j3 < u1 - 4 and ok:
                j3 += 1
                d, r3 = divmod(b * r3, q3)
                if j3 >= z3 + 1:
                    if seen[d]:
                        ok = False
                    else:
                        seen[d] = 1
                        touched.append(d)
            if ok:
                u = u1
        for d in touched:
            seen[d] = 0
        return u


def cube_roots_table(P, needed):
    tab = {c: [] for c in needed}
    for y in range(P):
        c = y * y * y % P
        if c in tab:
            tab[c].append(y)
    return tab


def mode_ends(P, budget):
    m = 8 * P
    E = E8(P)
    top = P + 1030
    cap = top + 5
    en = Ends(P)
    rng = random.Random(11)
    out = []
    # classes of digits
    needed = set()
    for Q in range(1, 10):
        qi = pow(Q, -1, P)
        for t in range(-17, 18):
            if t:
                needed.add(t * qi % P)
    for q in (1, 3, 5, 7):
        qi = pow(q, -1, P)
        for tau in range(-21, 22, 2):
            needed.add(tau * qi % P)
    roots = cube_roots_table(P, needed)
    even = {}
    for Q in range(1, 10):
        qi = pow(Q, -1, P)
        for t in range(-17, 18):
            if not t:
                continue
            for y0 in roots[t * qi % P]:
                for j in range(4):
                    y = y0 + j * P
                    if 1 <= y < 4 * P and (Q * y ** 3 - t) % m == 0 and gcd((Q * y ** 3 - t) // m, Q) == 1:
                        even[y] = (Q, t)
    odd = {}
    for tau in range(-21, 22, 2):
        for x0 in roots[tau % P]:
            for j in range(8):
                x = x0 + j * P
                if x % 2 == 1 and x < m and (x ** 3 - tau) % m == 0:
                    odd[x] = ("II", 1, tau)
    for q in (1, 3, 5, 7):
        qi = pow(q, -1, P)
        for tau in range(-21, 22, 2):
            for x0 in roots[tau * qi % P]:
                for j in range(8):
                    x = x0 + j * P
                    if x % 2 == 1 and x < m and (q * x ** 3 - tau) % (4 * P) == 0:
                        A = (q * x ** 3 - tau) // (4 * P)
                        if A % 2 == 1 and gcd(A, q) == 1:
                            odd[x] = ("I", q, tau)
    print(f"P = {P}: E8 = {E}, Etop = {top}, L = {en.L}; {len(even)} even digits with a relation Q <= 9, |t| <= 17; "
          f"{len(odd)} odd digits with a relation of case I (q <= 7) or II, |tau| <= 21", flush=True)

    def inlist(Q, t, y):
        t = abs(t)
        if y % 2 == 1:
            return (Q == 2 and t in (2, 6, 10, 14)) or (Q == 4 and t in (4, 12)) or (Q == 6 and t in (2, 10, 14))
        return Q in (2, 4, 6) and t == 8

    bad = []
    # 1. the two special digits
    for x in (4 * P + 2, 4 * P - 2):
        J, K = en.J(x, cap), en.K(x, cap)
        print(f"  special digit x = 4P{'+' if x > 4 * P else '-'}2: J = {J}, K = {K}  (statement: both < {E})")
        if J >= E or K >= E:
            bad.append(("special", x, J, K))
    # 2. even digits with a relation
    stats = {"list": [], "oddQ": [0, 0], "evenQ_notlist": [0, 0]}
    skipped = 0
    order = sorted(even.items(), key=lambda kv: (not inlist(kv[1][0], kv[1][1], kv[0]), kv[1], kv[0]))
    for y, (Q, t) in order:
        if time.time() - T0 > budget:
            skipped += 1
            continue
        x = 2 * y
        J, K = en.J(x, cap), en.K(x, cap)
        big = max(J, K)
        if big >= top:
            bad.append(("top_ends8", x, Q, t, J, K))
        if inlist(Q, t, y):
            wall = P + 4 * Q * 8 + 6
            stats["list"].append((Q, t, y % 2, J, K))
            if big >= wall:
                bad.append(("wallW", x, Q, t, J, K, wall))
        else:
            key = "oddQ" if Q % 2 else "evenQ_notlist"
            stats[key][0] += 1
            stats[key][1] = max(stats[key][1], big)
            if big >= E:
                bad.append((key, x, Q, t, J, K))
    lst = stats["list"]
    print(f"  even digits in the end list: {len(lst)}; with an end >= E8: {sum(1 for r in lst if max(r[3], r[4]) >= E)}; "
          f"largest end {max((max(r[3], r[4]) for r in lst), default=0)} (wall P + 32Q + 6, Etop {top})")
    for Q in (2, 4, 6):
        rows = [r for r in lst if r[0] == Q]
        if rows:
            mx = max(rows, key=lambda r: max(r[3], r[4]))
            print(f"     Q = {Q}: {len(rows)} digits; largest end {max(mx[3], mx[4])} = P + {max(mx[3], mx[4]) - P} at "
                  f"t = {mx[1]} (y {'odd' if mx[2] else 'even'}); wall P + {32 * Q + 6}; ends >= E8: "
                  f"{sum(1 for r in rows if max(r[3], r[4]) >= E)}")
    print(f"  even digits with odd Q <= 9: {stats['oddQ'][0]}, largest end {stats['oddQ'][1]} (statement E3: < {E})")
    print(f"  even digits with even Q, not in the list (Q = 8, or |t| not of the list): {stats['evenQ_notlist'][0]}, "
          f"largest end {stats['evenQ_notlist'][1]} (statement E4: < {E})")
    # 3. odd digits
    mxo = 0
    no = 0
    for x, info in sorted(odd.items()):
        if time.time() - T0 > budget:
            skipped += 1
            continue
        J, K = en.J(x, cap), en.K(x, cap)
        no += 1
        mxo = max(mxo, J, K)
        if max(J, K) >= E:
            bad.append(("odd", x, info, J, K))
    print(f"  odd digits with a small relation: {no}, largest end {mxo} (statement odd_ends8: < {E})")
    # 4. random digits
    mxr = 0
    nr = 0
    for i in range(600):
        if time.time() - T0 > budget:
            skipped += 1
            continue
        x = rng.randrange(1, m)
        J, K = en.J(x, cap), en.K(x, cap)
        nr += 1
        mxr = max(mxr, J, K)
        if max(J, K) >= E and not (x % 2 == 0 and (x // 2) in even and inlist(*even[x // 2], x // 2)):
            bad.append(("random", x, J, K))
    print(f"  random digits: {nr}, largest end {mxr}")
    print(f"  skipped for the time budget: {skipped}; elapsed {time.time() - T0:.0f} s")
    if bad:
        print("VIOLATIONS:", bad[:10])
        return 1
    print("t_ends ends: no statement violated")
    return 0


# ------------------------------------------------------------------ labels, fast and exact
def sq_array(m, x, eps, A, n):
    b = m + 1
    q = m * m
    step = (x * x * m) % q
    r = (x * x * (eps + m * A)) % q
    out = array('i', bytes(4 * n))
    for i in range(n):
        out[i] = (b * r) // q
        r += step
        if r >= q:
            r -= q
    return out


def cube_array(m, x, k_first, direction, n):
    """labels digit m (phase m x k / m) for k = k_first, k_first + direction, ... (n values)"""
    b = m + 1
    den = 2 * m ** 3
    x3 = x ** 3
    k = k_first
    f = (x3 * (k * (k - 1) * m * m + 2 * k * m + 2)) % den
    out = array('i', bytes(4 * n))
    c2 = (2 * x3 * m * m) % den
    if direction == 1:
        g = (x3 * (2 * k * m * m + 2 * m)) % den             # f(k+1) - f(k)
        for i in range(n):
            out[i] = (b * f) // den
            f += g
            if f >= den:
                f -= den
            g += c2
            if g >= den:
                g -= den
    else:
        g = (x3 * (2 * (k - 1) * m * m + 2 * m)) % den       # f(k) - f(k-1)
        for i in range(n):
            out[i] = (b * f) // den
            f -= g
            if f < 0:
                f += den
            g -= c2
            if g < 0:
                g += den
    return out


def slow_digit(m, u):
    fr = u - (u.numerator // u.denominator)
    return ((m + 1) * fr).__floor__()


def slow_square(m, x, e, a):
    return slow_digit(m, Fr(x * x * (e + m * a), m * m))


def slow_cube(m, x, k):
    ph = Fr(x ** 3 * (k * (k - 1) // 2)) + Fr(x ** 3 * k, m) + Fr(x ** 3, m * m)
    return slow_digit(m, ph / m)


def mode_count(P, v0abs, budget):
    m = 8 * P
    b = m + 1
    E = E8(P)
    rng = random.Random(3)
    lens = [(E, cdiv(8 * P - 5 * E, 5)), (cdiv(7 * P, 10), cdiv(8 * P - 5 * cdiv(7 * P, 10), 5)),
            (cdiv(4 * P, 5), cdiv(4 * P, 5))]
    for (Ec, Es) in lens:
        assert Ec >= E and 8 * P <= 5 * Es + min(5 * Ec, 4 * P) and 8 * P > 5 * (Es - 1) + min(5 * Ec, 4 * P)
    ncube = max(Ec for Ec, _ in lens)
    nsq = max(Es for _, Es in lens) - 4
    betas = (v0abs // 2, -(v0abs // 2))
    needed = {bt % P for bt in betas}
    roots = cube_roots_table(P, needed)
    ys_all = {}
    pairs = []
    for bt in betas:
        v0 = 2 * bt
        ylist = []
        for y0 in roots[bt % P]:
            for j in range(4):
                y = y0 + j * P
                if y % 2 == 1 and 1 <= y < 4 * P and (2 * y ** 3 - v0) % (4 * P) == 0 and \
                        ((2 * y ** 3 - v0) // (4 * P)) % 2 == 1:
                    ylist.append(y)
        yslist = []
        for sgn in (1, -1):
            for r0 in roots[(sgn * bt) % P]:
                for j in range(4):
                    ys = r0 + j * P
                    if ys % 2 == 1 and 1 <= ys < 4 * P:
                        assert (ys ** 6 - bt * bt) % P == 0
                        if v0abs == 2 and (ys * ys - 1) % P == 0:
                            continue
                        yslist.append(ys)
        yslist = sorted(set(yslist))
        for y in ylist:
            for ys in yslist:
                pairs.append((v0, y, ys))
        print(f"P = {P}, v0 = {v0}: {len(ylist)} cube digits y, {len(yslist)} square digits ys", flush=True)
    if not pairs:
        print("no admissible pair at this prime (the statement is vacuous here)")
        return 0
    if len(pairs) > 60:
        rng.shuffle(pairs)
        print(f"  {len(pairs)} pairs; a random 60 are tested")
        pairs = pairs[:60]
    ys_set = sorted({p[2] for p in pairs})
    y_set = sorted({p[1] for p in pairs})
    cubes = {}
    for y in y_set:
        cubes[(y, "high")] = cube_array(m, 2 * y, 2, 1, ncube)        # k = 2, 3, ...: prefix Ec - 6
        cubes[(y, "low")] = cube_array(m, 2 * y, -1, -1, ncube)       # k = -1, -2, ...: prefix Ec
        for _ in range(40):                                           # the fast code against the definitions
            i = rng.randrange(ncube)
            assert cubes[(y, "high")][i] == slow_cube(m, 2 * y, 2 + i)
            assert cubes[(y, "low")][i] == slow_cube(m, 2 * y, -1 - i)
    print(f"  cube labels of {len(y_set)} digits computed and spot-checked against the definitions, "
          f"{time.time() - T0:.0f} s", flush=True)
    stamp = array('i', bytes(4 * b))
    nchecks = 0
    minhits = None
    fails = []
    done_pairs = set()
    for ys in ys_set:
        for (eps, As, so) in ((1, 1, "high"), (-1, 3, "low")):
            if time.time() - T0 > budget:
                continue
            sq = sq_array(m, 2 * ys, eps, As, nsq)
            for _ in range(40):
                i = rng.randrange(nsq)
                assert sq[i] == slow_square(m, 2 * ys, eps, As + i)
            for i in range(nsq - 1, -1, -1):
                stamp[sq[i]] = i + 1
            for (v0, y, ys2) in pairs:
                if ys2 != ys:
                    continue
                for co in ("high", "low"):
                    cu = cubes[(y, co)]
                    for (Ec, Es) in lens:
                        nc = Ec - 6 if co == "high" else Ec
                        ns = Es - 4
                        hits = sum(1 for s in map(stamp.__getitem__, cu[:nc]) if 0 < s <= ns)
                        nchecks += 1
                        if minhits is None or hits < minhits[0]:
                            minhits = (hits, v0, y, ys, co, so, Ec, Es)
                        if hits == 0:
                            fails.append((v0, y, ys, co, so, Ec, Es))
                done_pairs.add((v0, y, ys))
            for i in range(nsq):
                stamp[sq[i]] = 0
    print(f"  {nchecks} windows pairs checked ({len(done_pairs)} of {len(pairs)} pairs (v0, y, ys) x 2 cube ends x 2 "
          f"square ends x 3 lengths (Ec, Es) = {lens}); fewest common labels: {minhits}; elapsed {time.time() - T0:.0f} s")
    if fails:
        print("VIOLATIONS (no common label):", fails[:10])
        return 1
    print("t_ends count: every tested window pair has a common label (count_hit holds on them)")
    return 0


if __name__ == "__main__":
    P = int(sys.argv[1])
    mode = sys.argv[2]
    budget = float(sys.argv[3]) if len(sys.argv) > 3 else 400.0
    assert is_prime(P) and P >= 2000000
    if mode == "ends":
        rc = mode_ends(P, budget)
    elif mode == "count2":
        rc = mode_count(P, 2, budget)
    elif mode == "count6":
        rc = mode_count(P, 6, budget)
    else:
        raise SystemExit("mode?")
    raise SystemExit(rc)
