#!/usr/bin/env python3
"""Referee B, PR 322: exact checks written from the definitions (own code, standard library only).

Part 1: prob (Lean definitions read literally) against A_j by direct fractional-digit extraction.
Part 2: generic lemmas (used_*, joint, slot/occurs, lower/upper_digit, lo, high, join,
        last_letters, extend, observed, refreshed, pass_cast, add_one, add_pair) exhaustively.
Part 3: position and sliced on rational points, integer boundary cases included.
Part 4: equal_gap and at_split: 320's delta from its own definition against prob - factor*prob.
Part 5: factor against the record's p_i/p_(i-1).
Part 6: mutants.
Size limit: every loop is bounded by explicit caps; WORK counts evaluations and aborts above MAXWORK.
"""
from fractions import Fraction as Fr
from itertools import combinations, product
from math import floor, ceil
import sys

MAXWORK = 60_000_000
WORK = [0]
def tick(k=1):
    WORK[0] += k
    if WORK[0] > MAXWORK:
        print("ABORT: work cap reached"); sys.exit(2)

def natsub(a, b): return a - b if a > b else 0
def toNat(k): return k if k > 0 else 0
def fl(x): return floor(x)            # exact for Fraction
def fract(x): return x - floor(x)

# ---------- Lean definitions, read literally ----------
def bins_digits(b, n, u, v):          # Lumen.Bins.digits b n u v : Fin (2n) -> Fin b
    return tuple(((u if j % 2 == 0 else v) // b**(j // 2)) % b for j in range(2*n))
def readPair(b, n, u): return bins_digits(b, n, u[0], u[1])
def used(x): return frozenset(x)
def letters(b, n, u): return used(readPair(b, n, u))
def slot(b, u, j): return (u[0] if j % 2 == 0 else u[1]) // b**(j // 2) % b
def address(P, z): return (toNat(fl(P*z[0])), toNat(fl(P*z[1])))
def full(b, i, t): return address(b**i, (t*t, t*t*t))
def mark(Z, n, S): return 1 if (S <= Z and len(S) == n) else 0
def passAt(b, i, Z, t):
    S = letters(b, i, full(b, i, t)); return 1 if (S <= Z and len(S) == 2*i) else 0
def window(xi, N, x, w): return range(ceil(N*x - xi), ceil(N*(x+w) - xi))
def sample(xi, N, j): return (j + xi) / N
def prob(b, i, Z, N, xi):
    W = window(xi, N, Fr(1, 2), Fr(1, 4))
    if len(W) == 0: return Fr(0)
    return Fr(sum(passAt(b, i, Z, sample(xi, N, j)) for j in W), len(W))
def choices(z, n): return natsub(z, n) * natsub(natsub(z, n), 1)
def factor(b, z, n): return Fr(choices(z, 2*n), b*b)
def forbidden(b, Z): return frozenset(a for a in range(b) if a not in Z)
def ok(F, x): return len(set(x)) == len(x) and all(a not in F for a in x)
def apart(x, y): return not (set(x) & set(y))
def clean(F, x, y): return 1 if (ok(F, x) and ok(F, y) and apart(x, y)) else 0
def shift_digits(R, t): return (fl(R*t*t), fl(R*t*t*t))
def headPair(k): return (toNat(k[0]), toNat(k[1]))
def torus(z): return (fract(z[0]), fract(z[1]))
def curve(R, t): return (R*t*t, R*t*t*t)
def combine(L, u, j): return (j[0] + L*u[0], j[1] + L*u[1])
def nodes(q): return [(x, y) for x in range(q) for y in range(q)]
def delta(b, m, R, N, xi, p, q, K):   # Lumen.Redraw.delta, from its definition
    W = window(xi, N, Fr(1, 2), Fr(1, 4))
    if len(W) == 0: return Fr(0)
    tot = Fr(0)
    for j in W:
        t = sample(xi, N, j)
        x = p(shift_digits(R, t)); z = torus(curve(R, t)); u = address(b**natsub(m, 1), z)
        s = sum(K(x, q(combine(b, u, a))) for a in nodes(b)); tick(b*b)
        tot += K(x, q(address(b**m, z))) - Fr(s, b*b)
    return tot / len(W)

# ---------- own reading of the record ----------
def frac_digit(x, k, b): return fl(b**k * x) % b          # k-th fractional digit, floor convention
def record_clean(b, i, Z, t):
    word = [frac_digit(t*t, k, b) for k in range(1, i+1)] + [frac_digit(t**3, k, b) for k in range(1, i+1)]
    return 1 if (len(set(word)) == 2*i and all(a in Z for a in word)) else 0
def record_sample(N, xi):
    lo = fl(N*Fr(1, 2) - xi) - 3; hi = fl(N*Fr(3, 4) - xi) + 3
    return [j for j in range(lo, hi+1) if Fr(1, 2) <= (j+xi)/N < Fr(3, 4)]
def record_A(b, i, Z, N, xi):
    W = record_sample(N, xi)
    if not W: return None
    return Fr(sum(record_clean(b, i, Z, (j+xi)/N) for j in W), len(W))
def falling(z, k):
    r = 1
    for a in range(k): r *= (z - a)
    return r
def p_rec(b, z, i): return Fr(falling(z, 2*i), b**(2*i))

def subsets(n):
    for k in range(n+1):
        for c in combinations(range(n), k): yield frozenset(c)

NS = [Fr(7), Fr(40), Fr(97, 2), Fr(64)]
XIS = [Fr(0), Fr(1, 3), Fr(-5, 7), Fr(5, 2), Fr(-3), Fr(999, 1000)]

def part1():
    cnt = bad = term = 0
    for b in (2, 3, 4, 5):
        for Z in subsets(b):
            for i in range(0, 4):
                for N in NS:
                    for xi in XIS:
                        a = record_A(b, i, Z, N, xi); lp = prob(b, i, Z, N, xi); cnt += 1; tick(50)
                        if a != lp: bad += 1; print("P1 MISMATCH", b, sorted(Z), i, N, xi, a, lp)
    # count sample points with a terminating square or cube at depth <= 3 (integer b^k t^2 or b^k t^3)
    for b in (2, 3, 4, 5):
        for N in NS:
            for xi in XIS:
                for j in record_sample(N, xi):
                    t = (j+xi)/N
                    if any((b**k*t*t).denominator == 1 or (b**k*t**3).denominator == 1 for k in range(1, 4)): term += 1
    # b = 10, a few Z
    for Z in [frozenset(range(10)), frozenset(range(8)), frozenset({0, 2, 5, 6, 7, 9}), frozenset()]:
        for i in range(0, 3):
            for N in NS:
                for xi in XIS:
                    a = record_A(10, i, Z, N, xi); lp = prob(10, i, Z, N, xi); cnt += 1
                    if a != lp: bad += 1; print("P1 MISMATCH b10", sorted(Z), i, N, xi, a, lp)
    print(f"P1 prob vs direct A_j: {cnt} cases, {bad} mismatches; sample points with a terminating t^2 or t^3 at depth<=3: {term}")
    # reading order: position j of readPair at full b i t
    b, i, t = 10, 3, Fr(5, 8)   # t^2 = 0.390625, t^3 = 0.244140625
    w = readPair(b, i, full(b, i, t))
    print("P1 order example b=10 i=3 t=5/8: t^2=0.390625 t^3=0.244140625, readPair positions 0..5 =", w,
          "(position 2k: digit i-k of t^2, 2k+1: digit i-k of t^3)")

def part2():
    bad = 0; n_cases = 0
    # used_le, used_full, used_ok, used_apart, joint: all words of length <= 3 over b <= 3
    for b in (1, 2, 3):
        for n in range(0, 4):
            for x in product(range(b), repeat=n):
                Ux = used(x); tick()
                if len(Ux) > n: bad += 1; print("used_le", x)
                if (len(Ux) == n) != (len(set(x)) == len(x)): bad += 1
                for Z in subsets(b):
                    F = forbidden(b, Z)
                    if ok(F, x) != (len(Ux) == n and Ux <= Z): bad += 1; print("used_ok", b, x, Z)
                for l in range(0, 3):
                    for y in product(range(b), repeat=l):
                        if apart(x, y) != (not (Ux & used(y))): bad += 1
                        for Z in subsets(b):
                            n_cases += 1
                            if clean(forbidden(b, Z), x, y) != mark(Z, n+l, Ux | used(y)): bad += 1; print("joint", x, y, Z)
    print(f"P2 used_le/used_full/used_ok/used_apart/joint: {n_cases} joint cases, {bad} failures")
    bad = 0; c = 0
    # add_one, add_pair: all b <= 5, all Z subset range b, all S subset range(b+2) (letters outside range b included), all n with #S <= n <= b+2
    for b in range(1, 6):
        for Z in subsets(b):
            for S in subsets(b+2):
                for n in range(len(S), b+3):
                    c += 1; tick(b*b)
                    lhs1 = sum(mark(Z, n+1, S | {a}) for a in range(b))
                    if lhs1 != natsub(len(Z), n) * mark(Z, n, S): bad += 1; print("add_one", b, Z, S, n)
                    lhs2 = sum(mark(Z, n+2, S | {a1, a2}) for (a1, a2) in nodes(b))
                    if lhs2 != choices(len(Z), n) * mark(Z, n, S): bad += 1; print("add_pair", b, Z, S, n)
    # diagonal pairs always fail; b = 0 (range empty)
    diag_pass = sum(mark(Z, n+2, S | {a}) for b in range(1, 6) for Z in subsets(b) for S in subsets(b) for n in [len(S)] for a in range(b))
    print(f"P2 add_one/add_pair: {c} cases (b=1..5, all Z, S incl. letters >= b, n >= #S), {bad} failures; diagonal pairs passing: {diag_pass}")
    # without the hypothesis Z subset range b: add_pair fails?
    Zb = frozenset({0, 5}); lhs = sum(mark(Zb, 2, frozenset({a1, a2})) for (a1, a2) in nodes(3))
    print(f"P2 hypothesis Z subset range b dropped: b=3, Z={{0,5}}, S=empty, n=0: sum={lhs}, choices*mark={choices(2,0)} (must differ)")
    # without #S <= n: add_one
    S = frozenset({0, 1}); Z = frozenset({0, 1, 2})
    print(f"P2 hypothesis #S<=n dropped: b=3 Z={{0,1,2}} S={{0,1}} n=1: add_one lhs={sum(mark(Z,2,S|{a}) for a in range(3))}, rhs={natsub(3,1)*mark(Z,1,S)}")
    # slot/occurs/lower_digit/upper_digit/lo/high/join/last_letters/extend/observed/refreshed/pass_cast
    bad = 0; c = 0
    for b in (1, 2, 3, 4):
        for m in range(0, 3):
            for j in range(0, 2*m + 4):
                for v in range(0, b**m):   # hypothesis v < b^m
                    for uu in range(0, 30):
                        c += 1; tick()
                        if j < m and (v + b**m*uu)//b**j % b != v//b**j % b: bad += 1; print("lower_digit", b, m, j, v, uu)
                        if (v + b**m*uu)//b**(m+j) != uu//b**j: bad += 1; print("upper_digit", b, m, j, v, uu)
    for b in (1, 2, 3, 4):
        for m in range(0, 3):
            for r in range(0, 3):
                vs = nodes(b**m)
                us = [(x, y) for x in range(0, b**r + 2) for y in range(0, b**r + 2)]
                for v in vs:
                    for u in us:
                        c += 1; tick(4)
                        w = combine(b**m, u, v)
                        for j in range(2*m):
                            if slot(b, w, j) != slot(b, v, j): bad += 1; print("lo", b, m, u, v, j)
                        for j in range(0, 2*r + 2):
                            if slot(b, w, 2*m + j) != slot(b, u, j): bad += 1; print("high", b, m, u, v, j)
                        if letters(b, r+m, w) != letters(b, r, u) | letters(b, m, v): bad += 1; print("join", b, r, m, u, v)
                        S = letters(b, r+m, w)
                        if S != frozenset(slot(b, w, j) for j in range(2*(r+m))): bad += 1; print("occurs")
                        for Z in subsets(b):
                            F = forbidden(b, Z)
                            if clean(F, readPair(b, r, u), readPair(b, m, v)) != mark(Z, 2*(r+m), S): bad += 1; print("observed", b, r, m, u, v, Z)
                            lhs = sum(clean(F, readPair(b, r, u), readPair(b, m+1, combine(b, v, a))) for a in nodes(b)); tick(b*b)
                            if lhs != choices(len(Z), 2*(r+m)) * mark(Z, 2*(r+m), S): bad += 1; print("refreshed", b, r, m, u, v, Z)
                        for a in nodes(b):
                            if letters(b, r, u) | letters(b, m+1, combine(b, v, a)) != frozenset({a[0], a[1]}) | letters(b, r, u) | letters(b, m, v): bad += 1; print("extend")
        for a in nodes(b):
            if letters(b, 1, a) != frozenset(a): bad += 1; print("last_letters", b, a)
    # 'high' without v in nodes(b^m): find a failure
    hfail = None
    for b in (2, 3):
        for m in (1, 2):
            v = (b**m, 0); u = (1, 0)
            if slot(b, combine(b**m, u, v), 2*m) != slot(b, u, 0): hfail = (b, m, v, u); break
        if hfail: break
    print(f"P2 slot/occurs/lower/upper/lo/high/join/extend/observed/refreshed/last_letters: {c} cases, {bad} failures; 'high' without v in nodes: failure at {hfail}")
    # pass_cast is definitional: passAt = mark Z (2i) letters
    bad = 0
    for b in (2, 3, 5):
        for i in range(0, 3):
            for t in [Fr(k, 97) for k in range(48, 73)] + [Fr(1, 2), Fr(5, 8), Fr(2, 3)]:
                for Z in subsets(b):
                    if passAt(b, i, Z, t) != mark(Z, 2*i, letters(b, i, full(b, i, t))): bad += 1
    print(f"P2 pass_cast: {bad} failures")

def part3():
    bad = 0; c = 0; ints = 0
    pts = set()
    for den in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 16, 25, 27, 32, 81, 97, 125):
        for num in range(0, 3*den):
            pts.add(Fr(num, den))
    for b in (2, 3, 4, 5, 10):
        for r in range(0, 4):
            for m in range(0, 4):
                for x in pts:
                    c += 1; tick()
                    lhs = toNat(fl(b**(r+m) * x))
                    rhs = toNat(fl(b**m * fract(b**r * x))) + b**m * toNat(fl(b**r * x))
                    if (b**r * x).denominator == 1: ints += 1
                    if lhs != rhs: bad += 1; print("position", b, r, m, x)
    # negative x: failure expected (hypothesis 0 <= x)
    x = Fr(-1, 4); b = 2; r = m = 1
    lhs = toNat(fl(b**(r+m) * x)); rhs = toNat(fl(b**m * fract(b**r * x))) + b**m * toNat(fl(b**r * x))
    print(f"P3 position: {c} cases ({ints} with integer b^r x), {bad} failures; x=-1/4,b=2,r=m=1: lhs={lhs} rhs={rhs} (must differ)")
    bad = 0; c = 0
    for b in (2, 3, 4, 5, 10):
        for r in range(0, 4):
            for m in range(0, 4):
                for t in [p for p in pts if p <= 2]:
                    c += 1; tick()
                    lhs = full(b, r+m, t)
                    rhs = combine(b**m, headPair(shift_digits(Fr(b)**r, t)), address(b**m, torus(curve(Fr(b)**r, t))))
                    if lhs != rhs: bad += 1; print("sliced", b, r, m, t)
    t = Fr(-1, 2); b = 2; r = m = 1
    print(f"P3 sliced: {c} cases (t in [0,2]), {bad} failures; t=-1/2 (outside hypothesis): {full(b,r+m,t)} vs "
          f"{combine(b**m, headPair(shift_digits(Fr(b)**r, t)), address(b**m, torus(curve(Fr(b)**r, t))))}")

def gap_sides(b, Z, r, m, N, xi, mutant=None):
    """left: 320's delta with p = readPair b r o headPair, q = readPair b (m+1), K = clean(forbidden b Z);
    right: prob_(r+m+1) - factor * prob_(r+m)."""
    F = forbidden(b, Z)
    left = delta(b, m+1, Fr(b)**r, N, xi, lambda k: readPair(b, r, headPair(k)), lambda u: readPair(b, m+1, u),
                 lambda x, y: clean(F, x, y))
    if mutant is None:
        right = prob(b, r+m+1, Z, N, xi) - factor(b, len(Z), r+m) * prob(b, r+m, Z, N, xi)
    else:
        right = mutant(b, Z, r, m, N, xi)
    return left, right

def part4():
    bad = 0; c = 0; nz = 0
    for b in (2, 3, 4):
        for Z in subsets(b):
            for r in range(0, 3):
                for m in range(0, 2):
                    for N in NS:
                        for xi in XIS:
                            l, rr = gap_sides(b, Z, r, m, N, xi); c += 1
                            if l != rr: bad += 1; print("equal_gap", b, sorted(Z), r, m, N, xi, l, rr)
                            if l != 0: nz += 1
    for Z in [frozenset(range(10)), frozenset({0, 2, 5, 6, 7, 9}), frozenset(range(3, 10))]:
        for r in range(0, 2):
            for N in (Fr(40), Fr(97, 2)):
                for xi in (Fr(0), Fr(-5, 7)):
                    l, rr = gap_sides(10, Z, r, 0, N, xi); c += 1
                    if l != rr: bad += 1; print("equal_gap b10", sorted(Z), r, N, xi, l, rr)
                    if l != 0: nz += 1
    print(f"P4 equal_gap: {c} cases, {bad} mismatches, {nz} with a nonzero gap")
    # boundary-heavy samples: grid points with terminating t^2 or t^3 at the depth read
    bad = c = hits = 0
    for b in (2, 4, 8):
        Zs = list(subsets(b)) if b <= 4 else [frozenset(range(8)), frozenset({0, 1, 2, 4, 6}), frozenset({0, 3, 5, 7}), frozenset(), frozenset(range(1, 8)), frozenset({0, 4})]
        for Z in Zs:
            for r in range(0, 3):
                for m in range(0, 2):
                    for N in (Fr(8), Fr(16), Fr(32)):
                        xi = Fr(0)
                        l, rr = gap_sides(b, Z, r, m, N, xi); c += 1
                        if l != rr: bad += 1; print("equal_gap boundary", b, sorted(Z), r, m, N, l, rr)
                        for j in window(xi, N, Fr(1, 2), Fr(1, 4)):
                            t = sample(xi, N, j)
                            if (b**(r+m+1)*t*t).denominator == 1 or (b**(r+m+1)*t**3).denominator == 1: hits += 1
    print(f"P4 equal_gap on boundary-heavy samples (b=2,4,8, N=8,16,32, xi=0): {c} cases, {bad} mismatches, {hits} (case, point) pairs with a terminating t^2 or t^3 at the depth read")
    # at_split: delta b m (b^(i-m)) ... = prob_i - factor(i-1) prob_(i-1), 0 < m <= i
    bad = 0; c = 0
    for b in (2, 3):
        for Z in subsets(b):
            for i in range(1, 4):
                for m in range(1, i+1):
                    for N in (Fr(40), Fr(97, 2)):
                        for xi in (Fr(0), Fr(-5, 7), Fr(5, 2)):
                            F = forbidden(b, Z)
                            l = delta(b, m, Fr(b)**(i-m), N, xi, lambda k: readPair(b, i-m, headPair(k)),
                                      lambda u: readPair(b, m, u), lambda x, y: clean(F, x, y))
                            rr = prob(b, i, Z, N, xi) - factor(b, len(Z), i-1) * prob(b, i-1, Z, N, xi); c += 1
                            if l != rr: bad += 1; print("at_split", b, sorted(Z), i, m, N, xi, l, rr)
    # m = 0 in at_split (hypothesis 0 < m dropped)
    b, Z, i, N, xi = 2, frozenset({0, 1}), 1, Fr(40), Fr(0); F = forbidden(b, Z)
    l0 = delta(b, 0, Fr(b)**i, N, xi, lambda k: readPair(b, i, headPair(k)), lambda u: readPair(b, 0, u), lambda x, y: clean(F, x, y))
    r0 = prob(b, i, Z, N, xi) - factor(b, len(Z), i-1) * prob(b, i-1, Z, N, xi)
    print(f"P4 at_split: {c} cases, {bad} mismatches; m=0 (hypothesis dropped) b=2 Z={{0,1}} i=1 N=40: delta={l0}, gap={r0}")
    # example numbers
    l, rr = gap_sides(3, frozenset({0, 1, 2}), 1, 0, Fr(97, 2), Fr(-5, 7))
    print(f"P4 example b=3 Z=all r=1 m=0 N=97/2 xi=-5/7: delta={l} = gap={rr}")

def part5():
    agree = differ = undef = 0; ex = None
    for b in range(2, 12):
        for z in range(0, b+1):
            for i in range(1, b+2):
                f = factor(b, z, i-1)
                if p_rec(b, z, i-1) == 0:
                    undef += 1
                    if ex is None: ex = (b, z, i, f)
                    continue
                if f == p_rec(b, z, i) / p_rec(b, z, i-1): agree += 1
                else: differ += 1; print("factor differs", b, z, i)
    # L without max / integer subtraction comparison
    print(f"P5 factor vs p_i/p_(i-1): {agree} agree where p_(i-1)>0, {differ} differ; {undef} cases with p_(i-1)=0 (ratio 0/0), e.g. b,z,i,factor={ex}")
    # boundary z = 2i-2 and 2i-1
    print("P5 z=2i-2, 2i-1 at b=10,i=3:", [(z, factor(10, z, 2), p_rec(10, z, 3)/p_rec(10, z, 2)) for z in (4, 5)])

def part6():
    # mutants against equal_gap (320's delta fixed) and add_pair
    def m_denom(b, Z, r, m, N, xi):
        f = Fr(choices(len(Z), 2*(r+m)), b*(b-1))
        return prob(b, r+m+1, Z, N, xi) - f * prob(b, r+m, Z, N, xi)
    def prob_drop0(b, i, Z, N, xi):
        # cube word with its leading zeros dropped: letters of t^3 = digits of floor(b^i t^3) without leading zeros
        W = window(xi, N, Fr(1, 2), Fr(1, 4))
        tot = 0
        for j in W:
            t = sample(xi, N, j); u = full(b, i, t)
            sq = [(u[0] // b**k) % b for k in range(i)]
            cu = [(u[1] // b**k) % b for k in range(i)]
            while cu and cu[-1] == 0: cu.pop()       # highest positions are the leading digits
            word = sq + cu
            tot += 1 if (len(set(word)) == len(word) and set(word) <= Z) else 0
        return Fr(tot, len(W)) if len(W) else Fr(0)
    def m_drop0(b, Z, r, m, N, xi):
        return prob_drop0(b, r+m+1, Z, N, xi) - factor(b, len(Z), r+m) * prob_drop0(b, r+m, Z, N, xi)
    def m_sq(b, Z, r, m, N, xi):
        z, n = len(Z), 2*(r+m)
        return prob(b, r+m+1, Z, N, xi) - Fr(natsub(z, n)**2, b*b) * prob(b, r+m, Z, N, xi)
    def m_nomax(b, Z, r, m, N, xi):
        z, n = len(Z), 2*(r+m)
        return prob(b, r+m+1, Z, N, xi) - Fr((z-n)*(z-n-1), b*b) * prob(b, r+m, Z, N, xi)
    def prob_closed(b, i, Z, N, xi):
        W = [j for j in range(ceil(N/2 - xi), fl(3*N/4 - xi) + 1)]
        return Fr(sum(passAt(b, i, Z, sample(xi, N, j)) for j in W), len(W)) if W else Fr(0)
    def m_closed(b, Z, r, m, N, xi):
        return prob_closed(b, r+m+1, Z, N, xi) - factor(b, len(Z), r+m) * prob_closed(b, r+m, Z, N, xi)
    for name, mut in [("denominator b(b-1)", m_denom), ("leading zero of cube dropped", m_drop0),
                      ("(z-n)^2 in choices", m_sq), ("L without max (integer subtraction)", m_nomax),
                      ("closed window [1/2,3/4]", m_closed)]:
        fails = c = 0; first = None
        for b in (2, 3, 4):
            for Z in subsets(b):
                for r in range(0, 2):
                    for m in range(0, 2):
                        for N in (Fr(40), Fr(64), Fr(97, 2)):
                            for xi in (Fr(0), Fr(-5, 7)):
                                l, rr = gap_sides(b, Z, r, m, N, xi, mutant=mut); c += 1
                                if l != rr:
                                    fails += 1
                                    if first is None: first = (b, sorted(Z), r, m, N, xi, l, rr)
        print(f"P6 mutant [{name}]: equal_gap fails in {fails}/{c} cases; first: {first}")
    # mutant against add_pair directly (the count): b(b-1) is not a count mutation; the nomax and square mutants:
    c = f1 = f2 = 0
    for b in range(1, 6):
        for Z in subsets(b):
            for S in subsets(b):
                for n in range(len(S), b+3):
                    lhs2 = sum(mark(Z, n+2, S | {a1, a2}) for (a1, a2) in nodes(b)); c += 1
                    z = len(Z)
                    if lhs2 != natsub(z, n)**2 * mark(Z, n, S): f1 += 1
                    if lhs2 != (z-n)*(z-n-1) * mark(Z, n, S): f2 += 1
    print(f"P6 add_pair mutants: (z-n)^2 fails {f1}/{c}; integer (z-n)(z-n-1) fails {f2}/{c}")
    # the worked examples of FIRST.md section 6
    print("P6 FIRST examples: b=2 Z={0,1} i=1 N=4 xi=0: half-open prob", prob(2, 1, frozenset({0, 1}), Fr(4), Fr(0)),
          "closed", prob_closed(2, 1, frozenset({0, 1}), Fr(4), Fr(0)),
          "; drop-zero prob at N=400:", prob_drop0(2, 1, frozenset({0, 1}), Fr(400), Fr(0)),
          "vs", prob(2, 1, frozenset({0, 1}), Fr(400), Fr(0)))

if __name__ == "__main__":
    which = sys.argv[1:] or ["1", "2", "3", "4", "5", "6"]
    for w in which:
        {"1": part1, "2": part2, "3": part3, "4": part4, "5": part5, "6": part6}[w]()
        sys.stdout.flush()
    print("work units:", WORK[0])
