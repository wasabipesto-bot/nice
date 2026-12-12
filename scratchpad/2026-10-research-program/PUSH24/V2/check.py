#!/usr/bin/env python3
"""check.py -- exact checks for PUSH24/V2/PROOF.md (conjecture 5 by construction).

Run:  nice -n 19 timeout 300 python3 -I check.py        (standard library only, one thread)
Exit code 0 only if every check passes.  Nothing here is part of the proof; the checks look for errors in it.

T1  arithmetic of the base (Lemmas 2.1-2.6): b^P = 1 mod d^3, digits of a/p, the cosets K(delta), the lift, the
    averaged law u and its bounds, the orbit identity for prime p.
T2  the lattice Lambda and its generators d_c (Lemma 2.7), with the coefficient bound.
T3  the count formula (Lemma 1.2) against real digits, random rational site expansions.
T4  the structured root on real big integers in bases 8, 6, 10, 7, 12, 9: count formula == real digit counts;
    closed forms of the fractions in bulk columns (Lemmas 3.2, 3.3), the sign rule, the lift formula (Lemma 3.4).
T5  exact affineness in the offsets (Lemma 1.3 / 6.1) on real integers, base 8.
T6  switches (Lemma 7.2): the proof's own offset design, every switch setting, bases 8, 10, 7 (count formula);
    one switch on real integers in base 8.
T7  scaled-down end-to-end prediction on real integers (base 8): N(x + 5P, switch aligned) = N(x) + 5*Delta + d_c.
T8  the design of section 5: nominal offsets, marginals, the identity "ideal map = 5/b at t0", the Jacobian, and
    the interior condition IC(b) for every b in [20, 400].
T9  strings (Lemma 4.2): marginals and adjacent differences.
T10 lengths: l(n^2)+l(n^3) is never 1 mod 5; the leading coefficients A_{lambda,j} (Lemma 8.1).
T11 definition sanity: brute-force k-nice numbers in tiny bases (NOT produced by the construction).
T12 the limiting count map F(t) (Lemma 7.2) against the ideal map (Lemma 7.3) for a real design in base 8, m = 120.
"""
import sys, os, time, random, itertools
from math import gcd
from fractions import Fraction as Fr
from collections import Counter as Multiset

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import (digit_string, count_digits, pmul, pvalue, sites_of, merge_close, Counter, root_poly, mult_order,
                 ALPH)

T_START = time.time()
RESULTS = []


def report(name, ok, msg):
    RESULTS.append((name, ok))
    print(f"[{'PASS' if ok else 'FAIL'}] {name}: {msg}   ({time.time() - T_START:.1f}s)", flush=True)


def is_prime(n):
    return n >= 2 and all(n % r for r in range(2, int(n ** 0.5) + 1))


def base_data(b):
    p = b - 1
    d = p if p % 2 else 2 * p
    return p, d, d ** 3


def vadd(u, v, s=1):
    return [x + s * y for x, y in zip(u, v)]


# ----------------------------------------------------------------------------------------------------------
# T1
# ----------------------------------------------------------------------------------------------------------
def law_closed(b, U):
    """law of floor(b R'/U), R' uniform on [0,U) minus multiples of p, by counting (exact Fractions)."""
    p = b - 1
    out = []
    for c in range(b):
        lo, hi = -((-c * U) // b), -((-(c + 1) * U) // b)
        mult = -((-hi) // p) - (-((-lo) // p))
        out.append(Fr(hi - lo - mult, U - U // p))
    return out


def t1():
    n_cos = 0
    for b in range(4, 80):
        p, d, P = base_data(b)
        assert pow(b, P, d ** 3) == 1
        for a in range(1, p):
            assert (b * a) // p == a and (b * a) % p == a          # fraction a/p: digit a, fixed by x -> bx
    for b in range(6, 41):
        p, d, P = base_data(b)
        N = d * d // p
        for kp in (1, 2):
            g = gcd(3 * kp, N)
            U = d * d // g
            assert gcd(3 * kp // g, p) == 1
            assert (d * gcd(3, d)) % (g * p) == 0
            assert U * 3 >= p * p
            hist = [0] * b
            tot = 0
            for delta in range(p):
                K = [xi for xi in range(d * d) if (xi - 3 * kp * delta) % (g * p) == 0]
                assert len(K) == d * d // (g * p)
                assert sorted((xi * b) % (d * d) for xi in K) == K            # x -> bx permutes the coset
                assert (0 in K) == (delta == 0)
                xi0 = K[len(K) // 3]
                ms = Multiset((xi0 + 3 * kp * p * dL) % (d * d) for dL in range(N))
                assert set(ms) == set(K) and len(set(ms.values())) == 1     # the lift is uniform on the coset
                ms = Multiset((xi0 + 3 * kp * p * dL) % (d * d) for dL in range(4 * p))
                assert set(ms) == set(K) and len(set(ms.values())) == 1     # also for dL uniform mod 4p
                if delta:
                    for xi in K:
                        hist[(b * xi) // (d * d)] += 1
                    tot += len(K)
                    if is_prime(p) and p >= 5:
                        # single orbit, digits {0..p} minus {p - a}
                        orb = []
                        x = K[0]
                        for _ in range(p):
                            orb.append((b * x) // (d * d)); x = (x * b) % (d * d)
                        a = (3 * kp * delta) % p
                        assert sorted(orb) == [c for c in range(b) if c != p - a] and len(K) == p
                n_cos += 1
            law = [Fr(hc, tot) for hc in hist]
            assert law == law_closed(b, U)
            assert all(abs(law[c] - Fr(1, b)) <= Fr(2, U - U // p) <= Fr(6, p * (p - 1)) for c in range(b))
            assert all(law[c] == law[p - c] for c in range(b))
            if is_prime(p) and p >= 5:
                assert law[0] == law[p] == Fr(1, p) and all(law[c] == Fr(p - 2, p * (p - 1)) for c in range(1, p))
    for b in range(41, 401):   # the closed form only
        p, d, P = base_data(b)
        for kp in (1, 2):
            U = d * d // gcd(3 * kp, d * d // p)
            law = law_closed(b, U)
            assert sum(law) == 1 and all(abs(x - Fr(1, b)) <= Fr(6, p * (p - 1)) for x in law)
            assert all(law[c] == law[p - c] for c in range(b))
    report("T1 arithmetic", True, f"b^P=1 mod d^3 (b<80); {n_cos} cosets K(delta) (b<=40): closed under x->bx, lift uniform, "
           "law = floor(bR'/U), bounds (2.5), symmetry; orbit identity for prime p; closed-form law to b=400")


# ----------------------------------------------------------------------------------------------------------
# T2
# ----------------------------------------------------------------------------------------------------------
def dvec(b, c):
    p = b - 1
    v = [0] * b
    if c < p:
        v[c + 1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1
    else:
        v[0] += 2; v[p] -= 1; v[1] -= 1; v[b - 5] += 1; v[b - 6] -= 1
    return v


def decompose(b, v):
    """coefficients a_1..a_p with v = sum a_c d_c (v in Lambda)"""
    p = b - 1
    assert sum(v) == 0 and sum(c * v[c] for c in range(b)) % p == 0
    mu = sum(c * v[c] for c in range(b)) // p
    a = [0] * (p + 1)
    a[p] = -mu
    v2 = vadd(v, dvec(b, p), -a[p])
    for i in range(1, p):
        a[i] = sum(v2[i + 1:])
    return a


def t2():
    rng = random.Random(2)
    n = 0
    for b in [7, 8, 9, 10, 13, 16, 20, 26, 32, 33, 50, 77]:
        p = b - 1
        for c in range(1, p + 1):
            dv = dvec(b, c)
            assert sum(dv) == 0 and sum(i * dv[i] for i in range(b)) == (0 if c < p else -p)
        for _ in range(60):
            B = rng.choice([1, 5, 1000])
            v = [rng.randint(-B, B) for _ in range(b)]
            v[0] -= sum(v)
            r = sum(c * v[c] for c in range(b)) % p          # fix the first moment with e_1 - e_0
            v[1] -= r; v[0] += r
            Bv = max(abs(x) for x in v)
            a = decompose(b, v)
            w = [0] * b
            for c in range(1, p + 1):
                w = vadd(w, dvec(b, c), a[c])
            assert w == v and max(abs(x) for x in a[1:]) <= (p + 1) * (p + 2) * Bv
            n += 1
    report("T2 lattice", True, f"{n} random vectors of Lambda decomposed into the d_c with |a_c| <= (p+1)(p+2)|v|, 12 bases")


# ----------------------------------------------------------------------------------------------------------
# T3
# ----------------------------------------------------------------------------------------------------------
def t3():
    rng = random.Random(1)
    tot = 0
    for (b, d) in [(8, 7), (6, 5), (10, 9), (7, 12), (12, 11)]:
        for expo in (2, 3):
            D = d ** expo
            P = mult_order(b, D)
            for trial in range(40):
                A = rng.choice([5, 50, 10 ** 6])
                w = P
                while b ** w <= 2 * D * A:
                    w += P
                r = rng.randint(2, 9)
                e = 0
                sites = []
                for k in range(r):
                    c = Fr(rng.randint(-A * D, A * D), D)
                    if rng.random() < 0.4:
                        c = Fr(rng.randint(-A, A))
                    if c == 0:
                        c = Fr(1, D)
                    sites.append((e, c))
                    e += w + P * rng.randint(0, 4)
                sites[-1] = (sites[-1][0], Fr(rng.randint(2, max(2, A))))
                s = sum(c for _, c in sites)
                c0 = sites[0][1] - (s - s.numerator // s.denominator)
                if c0 == 0:
                    c0 = Fr(1)
                sites[0] = (sites[0][0], c0)
                if abs(c0) > A:
                    continue
                U = pvalue(dict(sites), b)
                if U <= 0:
                    continue
                real, ln = count_digits(U, b)
                pred, pl = Counter(b, D, P, w).predict(sites)
                assert pred == real and pl == ln, (b, d, expo, sites)
                tot += 1
    report("T3 count formula", True, f"{tot} random rational site expansions (bases 8, 6, 10, 7, 12; denominators d^2, d^3): "
           "formula == real digit counts and lengths")


# ----------------------------------------------------------------------------------------------------------
# the structured root
# ----------------------------------------------------------------------------------------------------------
def b3_offsets(q, unit, sep):
    """q offsets = multiples of unit, x_1<..<x_q<2x_1, all sums of <= 3 offsets (and 0) >= sep*unit apart."""
    g = [0]
    while len(g) < q:
        c = g[-1] + 1
        while True:
            T = g + [c]
            sm = [sum(x) for x in itertools.combinations_with_replacement(T, 3)]
            if len(set(sm)) == len(sm):
                break
            c += 1
        g.append(c)
    X0 = sep * (3 * g[-1] + 1)
    offs = [X0 + sep * gj for gj in g]
    sums = sorted(sum(c) for r in range(0, 4) for c in itertools.combinations_with_replacement(offs, r))
    assert min(y - x for x, y in zip(sums, sums[1:])) >= sep and offs[-1] < 2 * offs[0]
    return [x * unit for x in offs], sums[-1] + sep


def macro(b, d, P, m, q, K0, rng, sepmult, lifts=None, Atop=None, Tm=None, xs=None, V=None):
    p = b - 1
    if xs is None:
        xs, Vm = b3_offsets(q, P, sepmult)
        V = P * Vm
    ups = pow(2, -1, p) if p % 2 else 1
    a = [[rng.randrange(p) for i in range(m)] for l in range(q + 1)]       # square residues per state and column
    c = [[(ups * a[l][i]) % p for i in range(m)] for l in range(q + 1)]    # column states mod p
    dd = [[0] * q for _ in range(m)]
    for j in range(1, q + 1):
        acc = 0
        for i in range(m):
            acc += c[j][i] - c[j - 1][i]
            dd[i][j - 1] = acc % p
    Dm = [[-p * K0 + dd[i][j] for j in range(q)] for i in range(m)]
    C = [p * K0 + (c[0][i] - (sum(dd[i - 1]) if i >= 1 else 0)) % p for i in range(m)]
    if lifts:
        C = [C[i] + p * lifts[i] for i in range(m)]
    Hc = (-(sum(C) + sum(map(sum, Dm)))) % p
    H = {0: Hc} if Hc else {}
    if Atop:
        H[Tm * P] = Atop
    return dict(b=b, d=d, P=P, p=p, m=m, q=q, V=V, xs=xs, a=a, c=c, C=C, Dm=Dm, H=H, Hc=Hc)


def analyse(M, do_real=True, w=None, merge=False):
    b, d, P, m, V, xs = (M[k] for k in ('b', 'd', 'P', 'm', 'V', 'xs'))
    n = root_poly(b, d, m, V, xs, M['C'], M['Dm'], M['H'])
    n2 = pmul(n, n)
    n3 = pmul(n2, n)
    if w is None:
        amax = max(max(abs(c) for c in n2.values()), max(abs(c) for c in n3.values()))
        w = P
        while b ** w <= 2 * d ** 3 * amax:
            w += P
    out = {'w': w}
    tot = [0] * b
    for expo, poly, D in ((2, n2, d * d), (3, n3, d ** 3)):
        S = sites_of(poly)
        if merge:
            S0, S = S, merge_close(S, w, b)
            out['merges%d' % expo] = len(S0) - len(S)
        cnt, ln = Counter(b, D, P, w).predict(S)
        out[expo] = (cnt, ln, S)
        tot = vadd(tot, cnt)
    out['tot'] = tot
    out['lens'] = (out[2][1], out[3][1])
    if do_real:
        N = pvalue(n, b)
        r2, l2 = count_digits(N * N, b)
        r3, l3 = count_digits(N ** 3, b)
        assert (r2, l2) == out[2][:2], "square: real digits != count formula"
        assert (r3, l3) == out[3][:2], "cube: real digits != count formula"
        out['real'] = True
    return out


def cstate(M, i, y):
    """integer state c_i(y) of the macro root (coefficients outside 0..m-1 are zero)"""
    m, q, xs, C, Dm = M['m'], M['q'], M['xs'], M['C'], M['Dm']
    v = 0
    if 0 <= i < m:
        v += C[i] + sum(Dm[i][j] for j in range(q) if xs[j] < y)
    if 0 <= i - 1 < m:
        v += sum(Dm[i - 1][j] for j in range(q) if xs[j] > y)
    return v


def suffix_fracs(S, D):
    suf = [0] * (len(S) + 1)
    for k in range(len(S) - 1, -1, -1):
        suf[k] = (suf[k + 1] + int(S[k][1] * D)) % D
    return suf


def check_bulk(M, out):
    """closed forms of the fractions in bulk columns (Lemmas 3.2, 3.3) and the sign rule"""
    b, d, P, p, m, q, V, xs = (M[k] for k in ('b', 'd', 'P', 'p', 'm', 'q', 'V', 'xs'))
    nchk = nsign = 0
    S = out[2][2]
    D2 = d * d
    suf = suffix_fracs(S, D2)
    for k in range(len(S) - 1):
        e, e1 = S[k][0], S[k + 1][0]
        col, y0 = divmod(e, V)
        band, i = divmod(col, m)
        bulk = (band == 0 and 2 <= i <= m - 1) or (band == 1 and 2 <= i <= m - 2)
        if not bulk:
            continue
        assert e1 <= (col + 1) * V
        y1 = e1 - col * V                       # the gap is (y0, y1) inside the column
        st = cstate(M, i, y0 + 1)
        assert suf[k + 1] == (2 * st * d) % D2, ("square fraction", col, y0)
        l = sum(1 for x in xs if x < y0 + 1)
        assert ((2 * p // d) * st) % p == M['a'][l][i]        # the prescribed square residue of that state
        if (2 * st) % d == 0:
            neg = S[k][1] < 0                   # digit p iff the site below is negative
            if neg:
                assert xs[0] <= y0 and y1 <= 2 * xs[0], ("sign rule", col, y0, y1)
            else:
                assert y1 <= xs[0] or y0 >= 2 * xs[0], ("sign rule", col, y0, y1)
            nsign += 1
        nchk += 1
    S = out[3][2]
    D3 = d ** 3
    suf = suffix_fracs(S, D3)
    for k in range(len(S) - 1):
        e = S[k][0]
        col, y0 = divmod(e, V)
        band, i = divmod(col, m)
        if band <= 2 and 3 <= i <= m - 1:
            kp = (1, 2, 1)[band]
            F = suf[k + 1]
            assert F % d == 0, ("cube bulk fraction must have denominator d^2", col, y0)
            xi = F // d
            dl = cstate(M, i - 1, y0 + 1) - cstate(M, i, y0 + 1)
            assert (xi - 3 * kp * dl) % (d * gcd(3, d)) == 0, ("cube fraction", col, y0)
            nchk += 1
    return nchk, nsign


def cube_bulk_numerators(M, out):
    """{(column, formal gap start offset): numerator xi over d^2} for bulk cube columns"""
    d, m, V = M['d'], M['m'], M['V']
    S = out[3][2]
    suf = suffix_fracs(S, d ** 3)
    res = {}
    for k in range(len(S) - 1):
        col, y0 = divmod(S[k][0], V)
        band, i = divmod(col, m)
        if band <= 2 and 3 <= i <= m - 1:
            res[(col, y0)] = suf[k + 1] // d
    return res


def t4():
    msgs = []
    for (b, d, m, q, K0) in [(8, 7, 8, 3, 3), (8, 7, 6, 4, 5), (6, 5, 7, 3, 2), (10, 9, 6, 2, 3), (7, 12, 6, 2, 3),
                             (12, 11, 5, 2, 2), (9, 16, 5, 2, 2)]:
        P = mult_order(b, d ** 3)      # a period of b modulo d^3 (the proof uses P = d^3, a multiple of it)
        p = b - 1
        M = macro(b, d, P, m, q, K0, random.Random(11), sepmult=8, Atop=d * d * 5, Tm=1)
        n = root_poly(b, d, m, M['V'], M['xs'], M['C'], M['Dm'], M['H'])
        amax = max(abs(c) for c in pmul(pmul(n, n), n).values())
        w = P
        while b ** w <= 2 * d ** 3 * amax * b ** 6:
            w += P
        sep = 5 * w // P + 2
        M = macro(b, d, P, m, q, K0, random.Random(11), sepmult=sep, Atop=d * d * 5, Tm=w // P)
        out = analyse(M, do_real=True)
        nchk, nsign = check_bulk(M, out)
        # the lift (Lemma 3.4): same residues, C_i -> C_i + p L_i; the square's sites/fractions keep their residues,
        # the cube's numerators move by exactly 3 k' p (L_{i-1} - L_i) modulo d^2
        rl = random.Random(5)
        lifts = [rl.randrange(4 * p) for _ in range(m)]
        ML = macro(b, d, P, m, q, K0, random.Random(11), sepmult=sep, Atop=d * d * 5, Tm=w // P, lifts=lifts)
        assert ML['xs'] == M['xs'] and ML['Dm'] == M['Dm']
        outL = analyse(ML, do_real=True)
        check_bulk(ML, outL)
        x0, xL = cube_bulk_numerators(M, out), cube_bulk_numerators(ML, outL)
        assert set(x0) == set(xL)
        for (col, y0), xi in x0.items():
            band, i = divmod(col, m)
            kp = (1, 2, 1)[band]
            assert (xL[(col, y0)] - xi - 3 * kp * p * (lifts[i - 1] - lifts[i])) % (d * d) == 0, ("lift", col, y0)
        msgs.append(f"b={b}(d={d},P={P},m={m},q={q},{(m + 1) * M['V']} digits; {nchk} gaps, {nsign} zero-residue)")
    report("T4 structured root", True, "real digits == count formula, bulk fractions, sign rule, lift formula: " + "; ".join(msgs))


# ----------------------------------------------------------------------------------------------------------
# T5
# ----------------------------------------------------------------------------------------------------------
def t5():
    b, d, P, m, q, K0 = 8, 7, 49, 6, 3, 3
    M = macro(b, d, P, m, q, K0, random.Random(3), sepmult=60, Atop=49 * 5, Tm=1)
    base = analyse(M, do_real=True)
    w = base['w']
    assert w == P

    def at(shift, real):
        M2 = dict(M)
        M2['xs'] = [x + P * s for x, s in zip(M['xs'], shift)]
        return analyse(M2, do_real=real, w=w)['tot']
    N0 = base['tot']
    deltas = []
    for j in range(q):
        e = [0] * q
        e[j] = 1
        N1 = at(e, True)
        e[j] = 2
        N2 = at(e, True)
        assert vadd(vadd(N2, N1, -2), N0) == [0] * b, "second difference"
        deltas.append(vadd(N1, N0, -1))
    shift = [3, -2, 4]
    pred = N0
    for j in range(q):
        pred = vadd(pred, deltas[j], shift[j])
    assert at(shift, True) == pred
    assert all(any(deltas[j]) for j in range(q))
    report("T5 affine", True, f"base 8, m={m}, q={q}, {(m + 1) * M['V']} digits: second differences 0 (real integers), "
           f"N(x+P(3,-2,4)) = N(x)+3D1-2D2+4D3 on real integers; D1={deltas[0]}")


# ----------------------------------------------------------------------------------------------------------
# T6 / T7  switches
# ----------------------------------------------------------------------------------------------------------
def switch_consts(b, d, P):
    p = b - 1
    L0 = d * d * ((p * p * pow(d * d, -1, b * b)) % (b * b))
    X = L0 ** 3
    assert L0 % (d * d) == 0 and X % (b * b) == 1 + (b - 6) * b
    h = P
    while b ** h <= 6 * X:
        h += P
    return L0, X, h


def proof_codes(ns):
    """the proof's labels (section 7.1): radix 16, atoms 16^(3nu-2), 16^(3nu-1), 16^(3nu)"""
    lab = {}
    for nu in range(1, ns + 1):
        E1, E2, E3 = 16 ** (3 * nu - 2), 16 ** (3 * nu - 1), 16 ** (3 * nu)
        lab[nu - 1] = dict(s=E1 + E2 + E3, u=3 * E1, v=3 * E2, w=3 * E3)
    return lab, 16 ** (3 * ns + 1)


def small_codes():
    """one switch, small labels found by search: all sums of <= 3 labels distinct except {s,s,s} = {u,v,w}"""
    def ok(labs):
        seen = {}
        for r in range(0, 4):
            for comb in itertools.combinations_with_replacement(sorted(labs), r):
                s = sum(labs[x] for x in comb)
                if s in seen and {comb, seen[s]} != {('s', 's', 's'), ('u', 'v', 'w')}:
                    return False
                seen[s] = comb
        return True
    for sg in range(2, 60):
        for al in range(1, sg):
            for be in range(al + 1, 3 * sg):
                ga = 3 * sg - al - be
                if ga <= be or len({al, be, ga, sg}) < 4:
                    continue
                labs = dict(s=sg, u=al, v=be, w=ga)
                if ok(labs):
                    th = max(labs.values()) + 1
                    while not ok(dict(labs, T=th)):
                        th += 1
                    return {0: labs}, th
    raise AssertionError


def build_H(b, d, P, lab, th, G, h, Z, cs, eta, Atop, Hc):
    L0, X, h_ = switch_consts(b, d, P)
    assert h == h_
    H = {}

    def add(e, c):
        H[e] = H.get(e, 0) + c
    if Hc:
        add(0, Hc)
    add(G * th, Atop)
    for nu, c in enumerate(cs):
        a = -((-c * b ** h) // (6 * X))
        assert 0 <= 6 * X * a - c * b ** h < b ** h
        s, u, v, w_ = (G * lab[nu][k] for k in 'suvw')
        w_ -= h
        assert u + v + w_ == 3 * s - h and s - Z[nu] > 0 and w_ > 0
        add(u, L0); add(v, L0); add(w_, L0 * a); add(s - Z[nu], L0); add(s + eta[nu], L0)
    return H


def switch_design(b, d, P, m, q, cs, codes, K0, seed, extra_sep=0, two_T=False):
    """all parameters in the proof's order (section 9): coefficients -> w -> guards -> G -> T -> macro separation"""
    p = b - 1
    rng = random.Random(seed)
    ns = len(cs)
    lab, th = codes
    L0, X, h = switch_consts(b, d, P)
    Atop = d * d * 3
    C = [p * K0 + rng.randrange(p) for i in range(m)]
    Dm = [[-p * K0 + rng.randrange(p) for j in range(q)] for i in range(m)]
    Hc = rng.randrange(p)
    # Definition 6.1, literally (j_max = 3 here: Atop < b^4)
    A0 = Fr(4, d) + sum(abs(x) for x in C) + sum(abs(x) for r in Dm for x in r) + Hc
    assert Atop < b ** 4
    Amax = max(b ** 4, L0 * b ** h)
    calA = 8 * (1 + A0) ** 3 * Amax ** 3 * b ** (h + 3 * P)
    w = P
    while b ** w <= 2 * d ** 3 * calA:
        w += P
    Z0 = w + 2 * h + 3 * P
    Z = [Z0 * 4 ** nu for nu in range(ns)]
    G = P * (-(-(w + 4 * h + 3 * Z[-1] + 3 * P) // P))
    T = G * th
    ext = (2 * T + 3 * P + w) if two_T else (3 * T + 2 * w)        # Theta = 3T + 2w in the proof
    xs, Vm = b3_offsets(q, P, -(-ext // P) + extra_sep)
    return dict(b=b, d=d, P=P, p=p, m=m, q=q, cs=cs, lab=lab, th=th, h=h, w=w, Z=Z, G=G, T=T, xs=xs, V=P * Vm, C=C,
                Dm=Dm, Hc=Hc, Atop=Atop, X=X)


def switch_eval(S, eta_bits, real, xshift=0):
    b, d, P = S['b'], S['d'], S['P']
    eta = [P * e for e in eta_bits]
    H = build_H(b, d, P, S['lab'], S['th'], S['G'], S['h'], S['Z'], S['cs'], eta, S['Atop'], S['Hc'])
    M = dict(b=b, d=d, P=P, m=S['m'], V=S['V'], xs=[x + xshift for x in S['xs']], C=S['C'], Dm=S['Dm'], H=H)
    out = analyse(M, do_real=real, w=S['w'], merge=True)
    assert out['merges2'] == 0 and out['merges3'] == len(S['cs']), "only the designed collisions may merge"
    return out['tot'], out['lens']


def dvecX(b, c, X):
    p = b - 1
    v = [0] * b
    if c < p:
        v[c + 1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1
    else:
        g = (X // b) % b
        assert g == b - 6
        v[0] += 2; v[p] -= 1; v[1] -= 1; v[g + 1] += 1; v[g] -= 1
    return v


def t6():
    msgs = []
    for (b, d, m, q, cs) in [(8, 7, 2, 1, [3]), (8, 7, 2, 2, [7, 2]), (8, 7, 3, 2, [1, 7, 4]), (10, 9, 2, 1, [9, 4]),
                             (7, 12, 2, 1, [6, 2]), (12, 11, 2, 1, [11])]:
        P = mult_order(b, d ** 3)
        S = switch_design(b, d, P, m, q, cs, proof_codes(len(cs)), K0=3, seed=3)
        ns = len(cs)
        res = {bits: switch_eval(S, bits, real=False) for bits in itertools.product((0, 1), repeat=ns)}
        ref, reflen = res[tuple([1] * ns)]
        for bits, (tot, lens) in res.items():
            exp = [0] * b
            for nu, e in enumerate(bits):
                if e == 0:
                    exp = vadd(exp, dvecX(b, cs[nu], S['X']))
            assert lens == reflen and vadd(tot, ref, -1) == exp, ("switch vector", b, bits)
        msgs.append(f"b={b} types {cs} ({2 ** ns} settings, w={S['w']}, T~{float(S['T']):.1e})")
    report("T6a switches (count formula, proof's design)", True,
           "N(setting) - N(all separated) = sum of d_c over aligned switches, lengths fixed: " + "; ".join(msgs))


def t67_real():
    b, d, P, m, q = 8, 7, 49, 4, 1
    c = 3
    S = switch_design(b, d, P, m, q, [c], small_codes(), K0=3, seed=4, extra_sep=8, two_T=True)
    t0 = time.time()
    N_sep, L_sep = switch_eval(S, (1,), real=True)
    t1 = time.time() - t0
    N_al, L_al = switch_eval(S, (0,), real=True)
    assert L_sep == L_al and vadd(N_al, N_sep, -1) == dvecX(b, c, S['X'])
    report("T6b one switch, real integers (w, Z, G as in Definition 6.1; small searched codes; macro separation 2T+3P+w)", True,
           f"base 8, type c={c}, {(m + 1) * S['V'] + S['T']} octal digits in n (cube {L_sep[1]} digits), "
           f"real == formula in both settings, N(aligned)-N(separated) = d_{c} = {dvecX(b, c, S['X'])}  [{t1:.1f}s per root]")
    N_x1, L1 = switch_eval(S, (1,), real=True, xshift=P)
    Delta = vadd(N_x1, N_sep, -1)
    N_new, L5 = switch_eval(S, (0,), real=True, xshift=5 * P)
    pred = vadd(vadd(N_sep, Delta, 5), dvecX(b, c, S['X']))
    assert N_new == pred and L5 == L_sep and any(Delta)
    report("T7 scaled-down end-to-end (NOT a k-nice number)", True,
           f"base 8: N(x+5P, aligned) == N(x, separated) + 5*Delta + d_{c} on real integers; Delta={Delta}; "
           f"predicted=measured={N_new}")


# ----------------------------------------------------------------------------------------------------------
# T8  the design of section 5
# ----------------------------------------------------------------------------------------------------------
def design(b, full=False):
    p, d, P = base_data(b)
    q = p + 1
    t1 = Fr(3, 20)
    N1 = (5 * p) // 4
    sigma = t1 / (N1 + Fr(1, 4))
    eps0 = sigma / 4 ** (q + 2)
    t = [t1 + (j - 1) * sigma + eps0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    z = t[-1]
    rho = eps0 / 12
    U1 = d * d // gcd(3, d * d // p)
    U2 = d * d // gcd(6, d * d // p)
    l1, l2 = law_closed(b, U1), law_closed(b, U2)
    u3 = [2 * x + y for x, y in zip(l1, l2)]               # 3u
    Q = Fr(5, b) - u3[0]
    Abar = [Q] + [(Fr(5, b) - u3[c]) / 2 for c in range(1, p)]
    assert sum(Abar) == 1 and u3[0] == u3[p]
    As0 = Q / (2 * (1 - t1))
    Astar = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
    Apr = [(Abar[a] - (1 + t1 - z) * Astar[a]) / (z - t1) for a in range(p)]
    assert sum(Apr) == 1
    eps = Fr(1, 20)
    wts = [(t[l] - t[l - 1]) / (z - t1) for l in range(1, p + 1)]      # w_1..w_p
    assert sum(wts) == 1
    thr = Fr(1, 2 * (p - 1))
    ic = min(Astar) >= thr and all(Apr[a] - eps * wts[a] >= thr for a in range(p))
    D = dict(b=b, p=p, q=q, t=t, z=z, rho=rho, sigma=sigma, eps0=eps0, u3=u3, Q=Q, Abar=Abar, Astar=Astar, Apr=Apr,
             eps=eps, wts=wts, ic=ic)
    if full:
        D['A'] = [[Apr[a] + eps * ((1 if a == l - 1 else 0) - wts[a]) for a in range(p)] for l in range(1, p + 1)]
    return D


def ideal_S(D, t):
    """the square's ideal digit vector S(t) (per unit mV, one band), t = list of q offsets"""
    p, Astar, A = D['p'], D['Astar'], D['A']
    S = [Fr(0)] * (p + 1)
    S[0] = (1 - t[0]) * Astar[0]
    tq = t[-1]
    for c in range(1, p):
        S[c] = (1 + t[0] - tq) * Astar[c] + sum((t[l] - t[l - 1]) * A[l - 1][c] for l in range(1, p + 1))
    S[p] = sum((t[l] - t[l - 1]) * A[l - 1][0] for l in range(1, p + 1)) + (2 * t[0] - tq) * Astar[0]
    return S


def t8():
    fails = []
    for b in range(20, 401):
        D = design(b)
        p, t, z = D['p'], D['t'], D['z']
        # generic offsets: order, x_q < 2x_1, 3x_q < 1
        assert all(t[j] < t[j + 1] for j in range(p)) and z < 2 * t[0] and 3 * z + D['eps0'] <= 1
        assert Fr(27, 100) - Fr(24, 1000 * p) <= z <= Fr(27, 100) + Fr(52, 1000 * p)
        assert all(wl <= Fr(67, 64 * p) for wl in D['wts'])
        if not D['ic']:
            fails.append(b)
    assert all(b < 216 for b in fails), fails
    assert not any(is_prime(b - 1) for b in fails), fails
    # separation of all sums of <= 3 nominal offsets (b = 20, 22, 26): at least eps0
    for b in (20, 22, 26):
        D = design(b)
        t = D['t']
        sums = sorted(sum(c) for r in range(0, 4) for c in itertools.combinations_with_replacement(t, r))
        assert min(y - x for x, y in zip(sums, sums[1:])) >= D['eps0'] and 1 - sums[-1] >= D['eps0']
    # the ideal map: value at t0, Jacobian
    for b in (20, 22, 26, 33, 77):
        D = design(b, full=True)
        p, t = D['p'], D['t']
        S0 = ideal_S(D, t)
        assert all(2 * S0[c] + D['u3'][c] == Fr(5, b) for c in range(b)), "ideal map at t0"
        for l in range(p):
            assert sum(D['A'][l]) == 1 and min(D['A'][l]) >= Fr(1, 2 * (p - 1)) if D['ic'] else True
        # Jacobian (rows c=0..p-1, columns t_1..t_p) by exact differences; structure and inverse bound
        J = []
        for j in range(p):
            tt = list(t)
            tt[j] += 1
            S1 = ideal_S(D, tt)
            J.append([S1[c] - S0[c] for c in range(p)])          # column j
        assert J[0][0] == -D['Astar'][0] and all(J[j][0] == 0 for j in range(1, p))
        for j in range(1, p):                                   # t_{j+1}: eps (e_{j-1} - e_j) on c = 1..p-1
            for c in range(1, p):
                assert J[j][c] == D['eps'] * ((1 if c == j - 1 else 0) - (1 if c == j else 0))
        assert sum(abs(x) for x in J[0]) + abs(sum(J[0])) <= 3
        # solve J tau = r for a random r by the back-substitution of Lemma 5.4 and check the bound
        rng = random.Random(b)
        r = [Fr(rng.randint(-5, 5)) for _ in range(p)]
        tau = [Fr(0)] * (p + 1)
        tau[0] = -r[0] / D['Astar'][0]
        for c in range(p - 1, 0, -1):
            rp = r[c] - J[0][c] * tau[0]
            tau[c] = (tau[c + 1] if c + 1 <= p - 1 else 0) - rp / D['eps']
        for c in range(p):
            assert sum(J[j][c] * tau[j] for j in range(p)) == r[c]
        iota = (1 + 3 / D['Astar'][0]) / D['eps']
        assert max(abs(x) for x in tau[:p]) <= iota * sum(abs(x) for x in r)
    report("T8 design", True, f"b in [20,400]: offsets generic and ordered; IC(b) fails exactly for b in {fails} "
           "(none >= 216, none with b-1 prime >= 19); ideal map = 5/b at t0 and Jacobian structure (b=20,22,26,33,77)")
    return fails


# ----------------------------------------------------------------------------------------------------------
# T9 strings
# ----------------------------------------------------------------------------------------------------------
def build_string(p, v, M0):
    lam = [(2 * (p - 1) * v[a] - 1) / (p - 2) for a in range(p)]
    assert all(x >= 0 for x in lam) and sum(lam) == 1
    n = [int(M0 * x) for x in lam]
    rem = M0 - sum(n)
    order = sorted(range(p), key=lambda a: (-(M0 * lam[a] - n[a]), a))
    for a in order[:rem]:
        n[a] += 1
    assert sum(n) == M0 and all(abs(n[a] - M0 * lam[a]) < 1 for a in range(p))
    s = []
    for a in range(p):
        for _ in range(n[a]):
            for r in range(p):
                if r != a:
                    s += [a, r]
    return s


def t9():
    msgs = []
    for b, M0 in [(20, 30), (26, 20), (33, 12)]:
        D = design(b, full=True)
        if not D['ic']:
            continue
        p = D['p']
        m = 2 * (p - 1) * M0
        worst_marg = worst_diff = 0
        for v in [D['Astar']] + D['A'][:3] + D['A'][-2:]:
            s = build_string(p, v, M0)
            assert len(s) == m
            cnt = Multiset(s)
            err = sum(abs(cnt[a] - m * v[a]) for a in range(p))
            assert err <= p * (p - 2)
            worst_marg = max(worst_marg, err)
            diffs = Multiset((s[i - 1] - s[i]) % p for i in range(1, m))
            derr = sum(abs(diffs[e] - 2 * M0) for e in range(1, p)) + diffs[0]
            assert derr <= 2 * p + 1 and diffs[0] <= p - 1
            worst_diff = max(worst_diff, derr)
        msgs.append(f"b={b}, m={m}: marginal error {float(worst_marg):.1f} <= p(p-2), difference error {worst_diff} <= 2p+1")
    report("T9 strings", True, "; ".join(msgs))


# ----------------------------------------------------------------------------------------------------------
# T10 lengths
# ----------------------------------------------------------------------------------------------------------
def iroot_ceil(N, k):
    lo, hi = 0, 1
    while hi ** k < N:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** k >= N:
            hi = mid
        else:
            lo = mid + 1
    return lo


def t10():
    rng = random.Random(9)
    for b in (2, 3, 7, 10, 20, 33):
        for _ in range(400):
            n = rng.randint(1, b ** rng.randint(1, 12))
            l = count_digits(n * n, b)[1] + count_digits(n ** 3, b)[1] if b <= 36 else None
            assert l % 5 != 1
    cnt = 0
    for b in (20, 26, 33):
        p, d, P = base_data(b)
        for j in range(3, 9):
            for lam, (lo, hi) in {2: (0, Fr(1, 3)), 3: (Fr(1, 3), Fr(1, 2)), 4: (Fr(1, 2), Fr(2, 3)), 5: (Fr(2, 3), 1)}.items():
                # least multiple of d^2 that is >= b^(j+lo), by an exact integer sixth root
                r6 = iroot_ceil(b ** (6 * j + int(6 * lo)), 6)
                A = d * d * (-(-r6 // (d * d)))
                assert A ** 6 >= b ** (6 * j + int(6 * lo))
                assert A ** 6 < b ** (6 * j + int(6 * hi)), "interval too short"
                l2 = len(digit_string(A * A, b))
                l3 = len(digit_string(A ** 3, b))
                assert l2 + l3 == 5 * j + lam
                cnt += 1
    report("T10 lengths", True, f"l(n^2)+l(n^3) != 1 mod 5 (2400 random n); {cnt} leading coefficients A (multiples of d^2) "
           "with l(A^2)+l(A^3) = 5j+lambda, lambda=2..5")


# ----------------------------------------------------------------------------------------------------------
# T11 brute force (definition sanity only)
# ----------------------------------------------------------------------------------------------------------
def t11():
    found = []
    for b in (2, 3, 4, 5):
        for n in range(1, 40000):
            c2, l2 = count_digits(n * n, b)
            c3, l3 = count_digits(n ** 3, b)
            tot = vadd(c2, c3)
            if (l2 + l3) % b == 0 and len(set(tot)) == 1:
                found.append((b, tot[0], n))
                if sum(1 for f in found if f[0] == b) >= 3:
                    break
    for b, k, n in found:
        assert (n * n + n ** 3 - k * (b * (b - 1) // 2)) % max(b - 1, 1) == 0     # Theorem F (a)
    report("T11 brute force (not the construction)", True,
           f"small k-nice numbers (b, k, n): {found}; each satisfies the length and residue conditions")


# ----------------------------------------------------------------------------------------------------------
# T12  the limiting map F against the ideal map (Lemmas 7.2, 7.3) at small scale
# ----------------------------------------------------------------------------------------------------------
def t12():
    b, d, P, p, q = 8, 7, 49, 7, 3
    u = [Fr(1, p)] + [Fr(p - 2, p * (p - 1))] * (p - 1) + [Fr(1, p)]
    bound = 2 * p * (p - 2) + 6 + 7 + 9 * p + 12
    out = []
    devs = {}
    for M0, highparts in [(5, [(49 * 5, 2)]), (10, [(49 * 5, 2), (49 * 123456, 3)]), (20, [(49 * 5, 2)])]:
        m = 2 * (p - 1) * M0
        rng = random.Random(12)

        def marg():   # an arbitrary realisable marginal (entries >= 1/(2(p-1)))
            lam = [rng.randint(1, 9) for _ in range(p)]
            s = sum(lam)
            return [Fr(x, s) * Fr(p - 2, 2 * (p - 1)) + Fr(1, 2 * (p - 1)) for x in lam]
        A = [marg() for _ in range(q)]
        A.append(A[0])                                   # first and last state share A_*
        strings = [build_string(p, v, M0) for v in A]
        ups = pow(2, -1, p)
        c = [[(ups * x) % p for x in st] for st in strings]
        dd = [[0] * q for _ in range(m)]
        for j in range(1, q + 1):
            acc = 0
            for i in range(m):
                acc += c[j][i] - c[j - 1][i]
                dd[i][j - 1] = acc % p
        Dm = [[-2 * p + dd[i][j] for j in range(q)] for i in range(m)]
        C = [2 * p + (c[0][i] - (sum(dd[i - 1]) if i >= 1 else 0)) % p for i in range(m)]
        Hc = (-(sum(C) + sum(map(sum, Dm)))) % p

        def Fid(t):
            tt = [Fr(0)] + list(t) + [Fr(1)]
            S = [Fr(0)] * b
            for l in range(q + 1):
                ln = tt[l + 1] - tt[l]
                for a in range(1, p):
                    S[a] += ln * A[l][a]
                if l == 0:
                    S[0] += ln * A[l][0]
                elif l < q:
                    S[p] += ln * A[l][0]
                else:
                    S[p] += (2 * t[0] - t[-1]) * A[l][0]
                    S[0] += (1 - 2 * t[0]) * A[l][0]
            return [m * (2 * S[cc] + 3 * u[cc]) for cc in range(b)]
        Fs = []
        w = 2 * P
        Tmax = max(Tm for _, Tm in highparts)
        xs, Vm = b3_offsets(q, P, (3 * Tmax * P + 2 * w) // P + 1)      # the same offsets for every high part
        V = P * Vm
        for (Atop, Tm) in highparts:
            tot = []
            for scale in (1, 2):
                M = dict(b=b, d=d, P=P, m=m, V=scale * V, xs=[scale * x for x in xs], C=C, Dm=Dm,
                         H={0: Hc, Tm * P: Atop})
                tot.append(analyse(M, do_real=False, w=w)['tot'])
            F = [Fr(y - x, V) for x, y in zip(*tot)]      # F(t) exactly: the constant E cancels
            t = [Fr(x, V) for x in xs]
            assert sum(F) == 5 * (m + 1)
            dev = sum(abs(x - y) for x, y in zip(F, Fid(t)))
            assert dev <= bound, (float(dev), bound)
            Fs.append((F, t, dev))
            devs[m] = dev
            out.append(f"m={m}: total mass {5 * (m + 1)}, ||F - F_id||_1 = {float(dev):.2f}")
        if len(Fs) == 2:
            # Lemma 7.2: the affine map F does not depend on the high part (same t, two leading terms)
            assert Fs[0][0] == Fs[1][0], "F must not depend on the high part"
    assert devs[240] <= devs[60] + 20, "the defect must not grow linearly with m"
    report("T12 limiting map vs ideal map", True,
           f"base 8, q={q} (p=7 prime, no lifts), F(t) from the count formula: " + "; ".join(out) +
           f"; proved bound (Lemma 7.3 before simplification) {bound}; the defect does not grow with m; "
           "F is identical for two different high parts (Lemma 7.2)")


def main():
    t1(); t2(); t3(); t4(); t5(); t6(); t8(); t9(); t10(); t11(); t12(); t67_real()
    bad = [n for n, ok in RESULTS if not ok]
    print(f"\n{len(RESULTS) - len(bad)}/{len(RESULTS)} checks passed in {time.time() - T_START:.1f}s")
    print("No k-nice number is produced by the construction here: its smallest instance is far beyond exact computation "
          "(see NOTES.md); T7 is a scaled-down analogue of the final step.")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    try:
        main()
    except AssertionError as ex:
        import traceback
        traceback.print_exc()
        print("CHECK FAILED:", ex)
        sys.exit(1)
