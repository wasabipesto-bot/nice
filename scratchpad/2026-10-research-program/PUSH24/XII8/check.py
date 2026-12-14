#!/usr/bin/env python3
"""XII-8 check: exact and numerical tests of every lemma of PROOF.md and of the conclusion of Theorem 3.

    python3 -I check.py [directory with the data and run outputs]  > check.out      (exit 0 iff every part passes)

Needs (same directory unless given): lib8.py, thresh.py, pairs.txt (PUSH24/XII6/run1e6), tab_G{3,4,8,9}_th07.out and
tab_sample_G*.out (restab), gapG3.{0,1}.out, fresh89.out, gapG3.*.txt, fresh89.txt (bridge runs), win.*.txt,
win.meta.txt, win_out.*.txt (mkwin / wincol).  Takes a few minutes: run it on eventeo, not on ivory.
Parts: A Lemma 1 | B Lemma 2 | C Lemma 3 | D Lemma 4, Cor 4' | E Theorem 2 on real windows | F Lemma 5 | G Lemma 6 |
H Lemma 7 | I Lemma A | J Corollary A | K Computation T | L Lemma 8 | M data set, criterion | N exact collisions, gap run.
"""
import sys, os, math, cmath, random, glob, collections, time
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from fractions import Fraction
from lib8 import *
import thresh

DATA = sys.argv[1] if len(sys.argv) > 1 else HERE
def path(name):
    p = os.path.join(DATA, name)
    if os.path.exists(p): return p
    alt = os.path.join(HERE, '..', 'XII6', 'run1e6', name)
    return alt if os.path.exists(alt) else p

FAILS = []
T0 = time.time()
def check(tag, cond, msg):
    print('[%s] %s: %s' % (tag, 'ok  ' if cond else 'FAIL', msg)); sys.stdout.flush()
    if not cond: FAILS.append(tag + ' ' + msg)

rnd = random.Random(8128)
def e1(x): return cmath.exp(2j * math.pi * x)
def primes_between(lo, hi): return [p for p in range(lo, hi) if isprime(p)]

# ------------------------------------------------------------------ A, B: Lemmas 1 and 2 on random words
def part_AB():
    bad = tot = zero = 0; below = {2: 0, 3: 0}; badB = totB = 0
    for trial in range(300):
        b = rnd.randint(12, 160); m = b - 1
        L = rnd.randint(8, 36); u = rnd.randint(1, L - 1); v = L - u
        a = rnd.randint(1, m); c = rnd.randint(0, m)
        if a == c: continue
        for deg in (2, 3):
            T = power_terms(L, a, c, v, deg); ex = exact_digits(b, a, c, u, v, deg)
            assert sum(abs(z) for z in T.values()) <= (2 * m) ** deg and sum(T.values()) == 0
            exps = sorted(T)
            for k in range(deg * L):
                estar = max(e for e in exps if e <= k)
                r = rho(b, T, k, deg)
                if r == 0: zero += 1; continue
                ok = form_digit(b, T, k, deg) == ex[k]
                if k - estar >= deg + 1:
                    tot += 1; bad += (not ok)
                    if deg == 2 and seg_sum(T, k) % m != 0:
                        N, B, l = square_ap(b, T, k); totB += 1
                        y = N + (1 if N + B >= m else 0)
                        if not (y == ex[k] and (l - B - y) % b == 0 and 1 <= B < m): badB += 1
                        if k + 1 < 2 * L and max(e for e in exps if e <= k + 1) == estar and rho(b, T, k + 1, 2) != 0:
                            l2 = square_ap(b, T, k + 1)[2]
                            if (l2 - l + B) % m != 0: badB += 1
                elif not ok: below[deg] += 1
    check('A', bad == 0 and tot > 10000, 'Lemma 1: %d digits (margin >= p+1, rho != 0) of 300 random words equal the closed form; %d mismatches; '
          '%d positions with rho = 0 skipped; below the margin the form fails %d (squares) and %d (cubes) times' % (tot, bad, zero, below[2], below[3]))
    check('B1', badB == 0 and totB > 3000, 'Lemma 2(a),(b): y = N + [N + B >= m] = -B + l (mod b), l an AP with step -B: %d positions, %d failures' % (totB, badB))
    # Lemma 2(c): periodicity m/g of the two end runs, on class words with a long run
    nper = 0; badper = 0
    for G, M in ((9, 23), (9, 31), (9, 43), (3, 37), (4, 29), (8, 17), (8, 23)):
        m = G * M; b = m + 1; L = -(-b // 5); cd = sorted(class_digits(G, M))
        g = CLASSES[G][0]; per = m // g
        for a in cd[:4]:
            for c in cd[-3:]:
                if a == c: continue
                for (u, v) in ((L - 2, 2), (2, L - 2), (L // 2, L - L // 2)):
                    ex = exact_digits(b, a, c, u, v, 2)
                    for k in range(L + v + 3, 2 * L - 1 - per):
                        nper += 1; badper += (ex[k] != ex[k + per])
                    for k in range(3, v - per):
                        nper += 1; badper += (ex[k] != ex[k + per])
    check('B2', badper == 0 and nper > 500, 'Lemma 2(c): digits of the end runs have period m/g: %d comparisons on class words, %d failures' % (nper, badper))

# ------------------------------------------------------------------ C: Lemma 3
def part_C():
    bad = 0; n = 0
    for _ in range(2000):
        a = rnd.randint(1, 500); c = rnd.randint(0, 500)
        if a == c: continue
        u = rnd.randint(1, 60); v = rnd.randint(1, 60)
        T3 = cube_coeffs(a, c, u, v); segs, sq = designated(a, c, u, v); w = min(u, v)
        for name, lo, ln, X in segs:
            n += 1
            if X != seg_sum(T3, lo) or ln != w or lo not in T3 and lo != 0: bad += 1
            if any(lo < e < lo + w for e in T3): bad += 1
            if not any(e == lo + w for e in T3): bad += 1
    check('C1', bad == 0, 'Lemma 3(d): X = sum of Y_f above the segment, the segment has length w and no exponent inside, %d segments of 2,000 random (a, c, u, v), %d failures' % (n, bad))
    mx = 0.0; badlin = 0; nlin = 0
    for G in (3, 4, 8, 9):
        for M in (1009, 2003, 4001):
            m = G * M; b = m + 1; L = -(-b // 5)
            cd = sorted(class_digits(G, M))
            if len(cd) < 2: continue
            for _ in range(3):
                a, c = rnd.sample(cd, 2)
                u = rnd.randint(int(0.36 * L), int(0.64 * L)); v = L - u
                T3 = cube_coeffs(a, c, u, v); segs, sq = designated(a, c, u, v); T1, T2, n2 = windows(u, v)
                for name, lo, ln, X in segs:
                    if X % M == 0: continue
                    k0 = lo + T1 + 3
                    W1 = sum(f * y for f, y in T3.items() if f > lo)
                    for k in (lo + 4, k0, lo + 2 * T1 + 2):
                        lhs = (M * cube_phase(b, T3, k)) % 1
                        rhs = (Fraction(X, G * m * m) + Fraction(W1 - (k + 1) * X, G * m)) % 1
                        nlin += 1; badlin += (lhs != rhs)
                    for j in range(1, 2 * G):
                        U = sum((T1 - abs(kk)) / T1 ** 2 * e1(float((j * M * cube_phase(b, T3, k0 + kk)) % 1)) for kk in range(-T1 + 1, T1))
                        mx = max(mx, abs(abs(U) - DT(T1, j * X, G * m)))
    check('C2', badlin == 0 and nlin > 100, 'Lemma 3(c): M*phi(k) = X/(G m^2) + (W1 - (k+1)X)/(G m) mod 1, exactly, %d positions of class words, %d failures' % (nlin, badlin))
    check('C3', mx < 1e-12, 'Lemma 3(c): | |U(jM)| - D_T(jX/(Gm)) | <= %.2e over all 1 <= j < 2G on class words (M = 1009, 2003, 4001)' % mx)

# ------------------------------------------------------------------ D: Lemma 4 and Corollary 4'
def part_D():
    worst = 0.0
    for _ in range(400):
        r = rnd.randint(2, 400); a = rnd.randint(1, r - 1)
        while math.gcd(a, r) != 1: a = rnd.randint(1, r - 1)
        T = rnd.randint(1, r); beta = rnd.random(); k0 = rnd.randint(-1000, 1000)
        S = sum((T - abs(k)) / T ** 2 * e1(((a * ((k0 + k) * (k0 + k - 1) // 2)) % r) / r + beta * (k0 + k)) for k in range(-T + 1, T))
        worst = max(worst, abs(S) / (math.sqrt(r) / T))
    check('D1', worst <= 1 + 1e-9, 'Lemma 4: |sum| <= sqrt(r)/T for 400 random (a, r, beta, T <= r, k0); largest ratio %.6f' % worst)
    worst = 0.0; n = 0
    for G in (3, 4, 8, 9):
        for M in (1009, 2003, 3001):
            m = G * M; b = m + 1; L = -(-b // 5); m3 = m ** 3
            cd = sorted(class_digits(G, M))
            if len(cd) < 2: continue
            for _ in range(2):
                a, c = rnd.sample(cd, 2)
                u = rnd.randint(int(0.4 * L), int(0.6 * L)); v = L - u
                T3 = cube_coeffs(a, c, u, v); segs, sq = designated(a, c, u, v); T1, T2, n2 = windows(u, v)
                for name, lo, ln, X in segs:
                    if X % M == 0: continue
                    k0 = lo + T1 + 3; rh = [rho(b, T3, k0 + kk, 3) for kk in range(-T1 + 1, T1)]
                    bound = math.sqrt(m / math.gcd(X, m)) / T1
                    hs = [rnd.randint(1, 2 * m - 1) for _ in range(60)] + [1, 2, G, m - 1, m + 1, 2 * m - 1]
                    for h in hs:
                        if h % M == 0: continue
                        U = sum((T1 - abs(kk)) / T1 ** 2 * e1(((h * rh[kk + T1 - 1]) % m3) / m3) for kk in range(-T1 + 1, T1))
                        worst = max(worst, abs(U) / bound); n += 1
    check('D2', worst <= 1 + 1e-9 and n > 2500, "Corollary 4': |U(h)| <= sqrt(m/d)/T1 for %d (window, h) with M not dividing h; largest ratio %.4f" % (n, worst))

# ------------------------------------------------------------------ E: Theorem 2 on real windows
def cert_case(b, G, a, c, u, v, lo, X, d2, d3, T1, T2, qstart, pstart):
    """windows Q = [qstart, qstart + 2 T1 - 1) of n^3 and P = [pstart, pstart + 2 T2 - 1) of n^2 (inside the segments);
    returns (collision_free, sum (1), Phi, mass ratio, largest non-resonant |U|/rho, largest resonant error)"""
    m = b - 1; M = m // G; L = u + v; m3 = m ** 3; n2 = -(-T2 // 2)
    Q = list(range(qstart, qstart + 2 * T1 - 1)); P = list(range(pstart, pstart + 2 * T2 - 1))
    ysq = [d2[p] for p in P]; ycu = [d3[k] for k in Q]
    free = len(set(ysq)) == len(ysq) and not (set(ysq) & set(ycu))
    T2t = power_terms(L, a, c, v, 2); T3 = power_terms(L, a, c, v, 3)
    kc = P[T2 - 1]
    lv = {p: square_ap(b, T2t, p)[2] for p in P}; B = square_ap(b, T2t, kc)[1]
    aa = [lv[kc + i] for i in range(T2)]; bb = [(-j * B) % m for j in range(T2)]
    if len(set(aa)) < T2 or len(set(bb)) < T2: return None
    for i in range(T2):
        for j in range(T2):
            assert lv[kc + i - j] == (aa[i] - bb[j]) % m
    sa = sorted(range(T2), key=lambda i: aa[i]); sb = sorted(range(T2), key=lambda j: bb[j])
    if aa[sa[T2 - n2]] >= bb[sb[n2 - 1]]: I, J, eps = sa[T2 - n2:], sb[:n2], 0
    else: I, J, eps = sa[:n2], sb[T2 - n2:], 1
    for i in I:
        for j in J:
            assert (aa[i] - bb[j] >= 0) == (eps == 0)
            assert (d2[kc + i - j] - (-B + eps * m + aa[i] - bb[j])) % b == 0
    rh = [rho(b, T3, k, 3) for k in Q]; k0i = T1 - 1
    s1 = 0.0; mass = 0.0; nonres = 0.0; reserr = 0.0
    rhobound = math.sqrt(m / math.gcd(X, m)) / T1
    for h in range(-2 * b + 1, 2 * b):
        Fh = Fhat(h / b)
        Ph = sum(e1(-h * aa[i] / b) for i in I) / n2; Qh = sum(e1(h * bb[j] / b) for j in J) / n2
        V = e1(-h * (-B + eps * m) / b) * Ph * Qh
        U = sum((T1 - abs(kk)) / T1 ** 2 * e1(((h * rh[k0i + kk]) % m3) / m3) for kk in range(-T1 + 1, T1))
        s1 += Fh * (e1(-h / (2 * b)) * V * U).real; mass += Fh * abs(V)
        if h % M != 0 and 1 <= abs(h) <= 2 * m - 1: nonres = max(nonres, abs(U) / rhobound)
        if h % M == 0 and h != 0: reserr = max(reserr, abs(abs(U) - DT(T1, (h // M) * X, G * m)))
    return free, s1, Phi(b, G, X, T1, n2), mass * n2 / b, nonres, reserr

def part_E():
    """Theorem 2 is proved for any windows of 2T1 - 1 and 2T2 - 1 consecutive positions inside the two segments (the
    proof uses nothing else); short windows of real words are often collision-free, which makes the test possible."""
    nfree = ncoll = 0; maxs1 = -9.0; minphi = float('inf'); maxmass = 0.0; maxnon = 0.0; maxres = 0.0; pos_coll = 0; tries = 0
    lam = {3: 3, 4: 2, 8: 2, 9: 3}
    while nfree < 60 and tries < 20000:
        tries += 1
        G = rnd.choice((3, 4, 8, 9)); M = rnd.choice([p for p in (23, 29, 31, 37, 41, 43, 47, 53, 59, 61) if G % p])
        m = G * M; b = m + 1
        if b % 5 == 1: continue
        L = -(-b // 5)
        a = lam[G] * rnd.randint(1, (m - 1) // lam[G]); c = lam[G] * rnd.randint(0, (m - 1) // lam[G])
        if a == c or (a * a) % m == 0 or (c * c) % m == 0: continue
        if any(z % G for z in (a ** 3, a * a * c, a * c * c, c ** 3)): continue
        u = rnd.randint(L // 3, L - L // 3); v = L - u; w = min(u, v); W = max(u, v)
        if w < 9: continue
        d2 = exact_digits(b, a, c, u, v, 2); d3 = exact_digits(b, a, c, u, v, 3)
        segs, sq = designated(a, c, u, v)
        for name, lo, ln, X in segs:
            if X % M == 0: continue
            T1 = rnd.randint(2, min(9, (w - 3) // 2, M)); T2 = rnd.randint(2, min(11, (W - 3) // 2))
            qstart = rnd.randint(lo + 4, lo + w - (2 * T1 - 1))
            if u >= v: pstart = rnd.randint(L + v + 3, 2 * L - 1 - (2 * T2 - 1))
            else: pstart = rnd.randint(3, v - (2 * T2 - 1))
            Q = range(qstart, qstart + 2 * T1 - 1); P = range(pstart, pstart + 2 * T2 - 1)
            ysq = [d2[p] for p in P]; free0 = len(set(ysq)) == len(ysq) and not (set(ysq) & {d3[k] for k in Q})
            if not free0 and ncoll >= 40: continue
            r = cert_case(b, G, a, c, u, v, lo, X, d2, d3, T1, T2, qstart, pstart)
            if r is None: continue
            free, s1, ph, mass, non, res = r
            maxmass = max(maxmass, mass); maxnon = max(maxnon, non); maxres = max(maxres, res)
            if free:
                nfree += 1; maxs1 = max(maxs1, s1); minphi = min(minphi, ph)
            else:
                ncoll += 1; pos_coll += (s1 > 0)
    check('E1', nfree >= 60 and maxs1 <= 1e-9, 'Theorem 2, inequality (1): the sum over |h| < 2b is <= 0 on %d collision-free window pairs of real words, m = G*M up to 549 (largest value %.3e)' % (nfree, maxs1))
    check('E2', minphi >= 0.5, 'Theorem 2: Phi >= 1/2 on every collision-free window pair (smallest Phi %.3f: at these sizes the non-resonant part alone exceeds 1/2, so this line is implied; the chain is tested by E1, E3, E4)' % minphi)
    check('E3', maxmass <= 1 + 1e-9, '[X5.4], [X5.5] for the middle windows: the split is verified on every I x J; sum_h F|V| <= b/n2 (largest ratio %.10f)' % maxmass)
    check('E4', maxnon <= 1 + 1e-9 and maxres < 1e-9, 'every non-resonant |U(h)| <= rho (largest ratio %.4f); resonant |U(jM)| = D_T (largest error %.1e)' % (maxnon, maxres))
    check('E5', pos_coll > 0, 'not vacuous: among %d window pairs with a collision the sum (1) is positive %d times' % (ncoll, pos_coll))

# ------------------------------------------------------------------ F: Lemma 5
def part_F():
    ok = True
    for G in (3, 4, 8, 9):
        for th in (0.07, 0.0885):
            prev = None
            for m in [int(1e5 * 1.07 ** i) for i in range(140)]:
                E = thresh.E(th, G, m)
                if prev is not None and E >= prev: ok = False
                prev = E
    check('F1', ok, 'Lemma 5(a): E(theta, G, m) is decreasing on a grid of 140 values of m in [1e5, 1.3e9] (G = 3, 4, 8, 9; theta = 0.07, 0.0885)')
    worst = 0.0; n = 0
    for G in (3, 4, 8, 9):
        for M in (30011, 100003, 250007):
            m = G * M; b = m + 1; L = -(-b // 5)
            for w in range(-(-7 * m // 100), L // 2 + 1, 1 + L // 1500):
                T1 = (w - 3) // 2; T2 = (L - w - 3) // 2; n2 = -(-T2 // 2)
                err = math.sqrt(M) / T1 * (b / n2 - 0.5)
                worst = max(worst, err / thresh.E(0.07, G, m)); n += 1
    check('F2', worst <= 1.0, 'Lemma 5(a): err <= E(7/100, G, m) for %d (m, w), w in [7m/100, L/2]; largest ratio %.5f' % (n, worst))
    worst = 0.0; n = 0
    for _ in range(20000):
        G = rnd.choice((3, 4, 8, 9)); M = rnd.choice((30011, 100003, 1000003)); m = G * M; b = m + 1
        w = rnd.randint(-(-7 * m // 100), (m + 5) // 10); T1 = (w - 3) // 2
        X = rnd.randrange(1, G * m)
        if rnd.random() < 0.5: X = rnd.choice((1, 2, 3, G)) * rnd.randint(1, 3000) + rnd.choice((0, m, 2 * m))    # near-resonant cases
        cG = G * m / (0.07 * m - 5); B = 0.0
        for j in range(1, 2 * G):
            d = abs(cen(j * X, G * m)); B += 2 * Fhat(j * M / b) * (1.0 if d == 0 else min(1.0, (cG / d) ** 2))
        R = Rres(b, G, X, T1); n += 1
        worst = max(worst, R - B)
    check('F3', worst <= 1e-12, 'Lemma 5(b): resonant part <= B(X) for %d random (G, m, w, X), half of them near resonance; largest excess %.2e' % (n, worst))
    ok = True
    for G in (3, 4, 8, 9):
        s = sum(2 * Fhat(j / G) for j in range(1, 2 * G))
        if abs(s - (G - 0.5)) > 1e-12: ok = False
        for b in (1001, 100001, 10 ** 7 + 1):
            M = (b - 1) / G
            if sum(2 * Fhat(j * M / b) for j in range(1, 2 * G)) > G - 0.5 + 4 * G / b: ok = False
    check('F4', ok, 'Lemma 5(c): sum_{j>=1} 2F(j/G) = G - 1/2 and the bound G - 1/2 + 4G/b')

# ------------------------------------------------------------------ G: Lemma 6
def part_G():
    ok = True; n = 0
    plist = primes_between(11, 400) + rnd.sample(primes_between(400, 6000), 40)
    for G in (3, 4, 8, 9):
        g, lam, q, taus = CLASSES[G]
        for M in plist:
            m = G * M
            br = {}
            for x in range(1, m):
                t = in_class(G, x, m)
                if t is not None: br[x] = t
            cd = class_digits(G, M); n += len(cd)
            if br != cd: ok = False
            for x, tau in cd.items():
                xp, r = divmod(x, lam)
                if r or x % M == 0: ok = False
                t = tau // {3: 9, 4: 8, 8: 8, 9: 27}[G]
                if G == 3 and not (0 < xp < M and (3 * xp ** 3 - t) % M == 0): ok = False
                if G == 8 and not (xp % 2 == 1 and (xp ** 3 - t) % (4 * M) == 0 and (xp - t) % 4 == 0): ok = False
                if G == 4 and not ((xp ** 3 - t) % (2 * M) == 0 and (xp - t) % 2 == 0): ok = False
                if G == 9 and not ((2 * xp ** 3 - t) % (3 * M) == 0 and (xp + t) % 3 == 0): ok = False
            ds = list(cd)
            for _ in range(20):
                if len(ds) >= 1:
                    x, y, z = (rnd.choice(ds) for _ in range(3))
                    if (x * y * z) % G: ok = False
    check('G1', ok, 'Lemma 6: the classes by brute force over every x < m equal the construction from cube roots for %d primes M per G (11 <= M < 6000); '
          'normal forms and G | xyz hold (%d class digits)' % (len(plist), n))
    ok = True; n = 0
    SMALLP = primes_between(5, 3000); BIGP = [p for p in range(6100000, 6100400) if isprime(p)] + [p for p in range(1000000, 1000300) if isprime(p)]
    for _ in range(3000):
        p = rnd.choice(SMALLP) if rnd.random() < 0.5 else rnd.choice(BIGP)
        r = rnd.randrange(1, p); rts = cube_roots(r, p); n += 1
        expect = 1 if p % 3 == 2 else (3 if pow(r, (p - 1) // 3, p) == 1 else 0)
        if len(rts) != expect or any(pow(x, 3, p) != r for x in rts) or len(set(rts)) != len(rts): ok = False
    for p in (109, 163, 487, 1459, 39367, 472393):          # p - 1 divisible by high powers of 3
        if not isprime(p): continue
        for r in range(1, min(p, 400)):
            rts = cube_roots(r, p); n += 1
            expect = 3 if pow(r, (p - 1) // 3, p) == 1 else 0
            if len(rts) != expect or any(pow(x, 3, p) != r for x in rts): ok = False
    check('G2', ok, 'cube roots modulo a prime: %d (p, r) incl. primes with 3^k | p - 1: every root cubes to r, their number is Euler\'s' % n)

# ------------------------------------------------------------------ H: Lemma 7
def lemma7_ok(G, m, a):
    c = m - a; Gm = G * m; a3 = a ** 3
    X1 = 3 * a * c * c - 2 * c ** 3; X7 = 3 * a * a * c - 2 * a ** 3
    X5 = a ** 3 + 3 * a * c * c - 6 * a * a * c; X3 = c ** 3 - 6 * a * c * c + 3 * a * a * c
    ok = (X1 - 5 * a3) % Gm == 0 and (X5 - 10 * a3) % Gm == 0 and (X3 + 10 * a3) % Gm == 0
    ok = ok and (X7 + 5 * a3 - (4 * m if G == 8 else 0)) % Gm == 0
    ta, tc = in_class(G, a, m), in_class(G, c, m)
    ok = ok and ta is not None and tc == -ta
    M = m // G
    ok = ok and all(X % M for X in (X1, X3, X5, X7))
    for j in range(1, 2 * G):
        if G in (3, 4, 8):
            C = {3: 30, 4: 20 * abs(ta) // 8, 8: 10 * abs(ta) // 8}[G]
            z5 = Fraction(j * X5, Gm) % 1; z3 = Fraction(-j * X3, Gm) % 1
            tgt = {Fraction(j * C, m) % 1, Fraction(-j * C, m) % 1}
            ok = ok and z5 in tgt and z3 == z5
        else:
            z1 = Fraction(j * X1, Gm) % 1; z7 = Fraction(-j * X7, Gm) % 1
            tgt = {(Fraction(j, 2) + Fraction(15 * j, 2 * m)) % 1, (Fraction(j, 2) - Fraction(15 * j, 2 * m)) % 1}
            ok = ok and z1 in tgt and z7 == z1
    return ok

def part_H(pairs):
    n = 0; bad = 0; byG = collections.Counter()
    for (b, a, c, K, J) in pairs:
        m = b - 1
        if a + c != m: continue
        G, M = cofactor(m)
        if G not in CLASSES: continue
        n += 1; byG[G] += 1; bad += (not lemma7_ok(G, m, a))
    nf = 0
    for G in (3, 4, 8, 9):
        for M in rnd.sample(primes_between(10 ** 5, 10 ** 5 + 20000), 25):
            for a in class_digits(G, M):
                nf += 1; bad += (not lemma7_ok(G, G * M, a))
    check('H', bad == 0 and n > 400, 'Lemma 7: the congruences mod G m, tau(c) = -tau(a), M not dividing X and the reduced phases, exactly, on the %d pairs '
          'a + c = m of the data set %s and %d fresh class digits (G = 3, 4, 8, 9); %d failures' % (n, dict(byG), nf, bad))

# ------------------------------------------------------------------ I, J: Lemma A and Corollary A
H_G = {3: 360, 8: 496, 9: 702, 4: 240}
MA = {3: 121024, 8: 5903326, 9: 725355, 4: 1206829}
def part_I():
    # the displayed congruences (they hold for every class pair, every j, every representative eta)
    bad = 0; n = 0
    for G in (3, 4, 8, 9):
        div = {3: 9, 4: 8, 8: 8, 9: 27}[G]; lam = CLASSES[G][1]
        for M in rnd.sample(primes_between(1000, 60000), 15):
            m = G * M; cd = class_digits(G, M); ds = sorted(cd)
            for a in ds:
                for c in ds:
                    if a == c: continue
                    ap, cp = a // lam, c // lam; ta, tc = cd[a] // div, cd[c] // div
                    Xp = 3 * ap * ap * cp - 2 * ap ** 3
                    assert lam ** 3 * Xp == 3 * a * a * c - 2 * a ** 3
                    for j in range(1, 2 * G):
                        n += 1
                        if G in (4, 8):
                            eta = cen(j * Xp, (8 if G == 8 else 2) * M)
                            bad += ((eta + 2 * j * ta) ** 3 - 27 * j ** 3 * ta * ta * tc) % M != 0
                            bad += abs(cen(j * (3 * a * a * c - 2 * a ** 3), G * m)) != 8 * abs(eta)
                        elif G == 3:
                            eta = cen(3 * j * Xp, M)
                            bad += ((eta + 2 * j * ta) ** 3 - 27 * j ** 3 * tc) % M != 0
                            bad += abs(cen(j * (3 * a * a * c - 2 * a ** 3), G * m)) != 9 * abs(eta)
                        else:
                            eta = cen(j * Xp, 3 * M)
                            bad += (8 * (eta + j * ta) ** 3 - 27 * j ** 3 * tc) % M != 0
                            bad += abs(cen(j * (3 * a * a * c - 2 * a ** 3), G * m)) != 27 * abs(eta)
    check('I1', bad == 0, 'Lemma A: the congruence for (eta + 2 j t_a)^3 (resp. 8(eta + j t_a)^3) modulo M and d_j = 8, 9, 27 |eta|: %d (pair, j) of 15 primes per G; %d failures' % (n, bad))
    def iscube(n):
        r = round(abs(n) ** (1 / 3))
        return any((r + d) ** 3 == abs(n) for d in (-1, 0, 1))
    ok = all((iscube(ta * ta * tc) == (abs(ta) == abs(tc))) for ta in (1, -1, 3, -3) for tc in (1, -1, 3, -3))
    ok = ok and all((iscube(ta * ta * tc) == (abs(ta) == abs(tc))) for ta in range(-4, 5) for tc in range(-4, 5) if ta and tc)
    ok = ok and (61 + 2 * 15 * 3) ** 3 + 27 * 15 ** 3 * 27 == MA[8] and (29 + 2 * 7 * 4) ** 3 + 27 * 7 ** 3 * 64 == MA[4]
    ok = ok and (39 + 10) ** 3 + 27 * 125 == MA[3] and 8 * (25 + 17) ** 3 + 27 * 17 ** 3 == MA[9]
    ok = ok and (H_G[8] - 1) // 8 == 61 and (H_G[4] - 1) // 8 == 29 and (H_G[3] - 1) // 9 == 39 and (H_G[9] - 1) // 27 == 25
    check('I2', ok, 'Lemma A: t_a^2 t_c is a cube exactly when |t_a| = |t_c| (both tables); the four bounds 121,024; 5,903,326; 725,355; 1,206,829 and the ranges of eta')
    # the conclusion on primes above the bounds
    bad = 0; n = 0; mind = {}
    for G in (3, 4, 8, 9):
        ps = []
        cand = MA[G] + 1
        while len(ps) < 6:
            if isprime(cand): ps.append(cand)
            cand += 1
        rich = 0
        while len(ps) < 14 or rich < 4:
            cand = rnd.randrange(MA[G] + 1, 12 * MA[G])
            if isprime(cand) and (len(ps) < 14 or len(class_digits(G, cand)) >= 3):
                ps.append(cand); rich += (len(class_digits(G, cand)) >= 3)
        for M in ps:
            m = G * M; ds = sorted(class_digits(G, M))
            for a in ds:
                for c in ds:
                    if a == c or a + c == m: continue
                    for X in (3 * a * c * c - 2 * c ** 3, 3 * a * a * c - 2 * a ** 3):
                        dmin = min(abs(cen(j * X, G * m)) for j in range(1, 2 * G)); n += 1
                        mind[G] = min(mind.get(G, 10 ** 18), dmin)
                        if dmin < H_G[G] or X % M == 0: bad += 1
    check('I3', bad == 0 and len(mind) == 4, 'Lemma A, conclusion: d_j(X1), d_j(X7) >= h_G for all j on at least 14 primes above the bound per G, at least 4 of them with generic pairs (%d cubes); least distances %s' % (n, mind))

def part_J():
    rows = []
    ok = True
    for G, Mb in ((3, 400000), (8, MA[8] + 1), (9, MA[9] + 1), (4, MA[4] + 1)):
        m = G * Mb; b = m + 1
        cG = G * m / (0.07 * m - 5); RA = (G - 0.5 + 4 * G / b) * (cG / H_G[G]) ** 2
        E = thresh.E(0.07, G, m); tot = RA + E + eps_b(b)
        rows.append('G=%d: M >= %d: R_A = %.4f, E = %.4f, sum = %.4f' % (G, Mb, RA, E, tot))
        if tot >= 0.5: ok = False
    check('J', ok, 'Corollary A: R_A + E + eps < 1/2 at the bounds: ' + '; '.join(rows))

# ------------------------------------------------------------------ K: Computation T
def py_table_prime(G, M, theta=0.07):
    m = G * M; b = m + 1; L = -(-b // 5); Gm = G * m
    cd = class_digits(G, M); ds = sorted(cd)
    Fj = [0.0] + [Fhat(j * M / b) for j in range(1, 2 * G)]
    cG = G * m / (theta * m - 5); maxB = 0.0; npairs = 0
    for a in ds:
        for c in ds:
            if a == c or a + c == m: continue
            npairs += 1
            Xs = [3 * a * c * c - 2 * c ** 3, 3 * a * a * c - 2 * a ** 3, a ** 3 + 3 * a * c * c - 6 * a * a * c, c ** 3 - 6 * a * c * c + 3 * a * a * c]
            Bs = []
            for X in Xs:
                if X % M == 0: Bs.append(1e9); continue
                acc = 0.0
                for j in range(1, 2 * G):
                    d = abs(cen(j * X, Gm)); t = 1.0 if d == 0 else min(1.0, (cG / d) ** 2); acc += 2 * Fj[j] * t
                Bs.append(acc)
            Bp = max(min(Bs[0], Bs[2], Bs[1]), min(Bs[0], Bs[3], Bs[1]))
            maxB = max(maxB, Bp)
    E = 8 * math.sqrt(M) * b / ((theta * m - 4) * (L - theta * m - 4))
    return len(ds), npairs, maxB, maxB + E + eps_b(b)

EXPECT_T = {3: (20000, 1100000, 83452, 333192, 343543, 0.000520, 1332), 8: (20000, 6100000, 416984, 13339520, 48313, 0.000140, 5968),
            9: (20000, 800000, 61689, 245304, 38183, 0.000168, 11637), 4: (20000, 1300000, 97759, 10143792, 193247, 0.000732, 1792)}
def part_K():
    ok = True; msgs = []
    for G in (3, 8, 9, 4):
        fn = path('tab_G%d_th07.out' % G)
        tl = [ln for ln in open(fn) if ln.startswith('T ')]
        if len(tl) != 1: ok = False; continue
        t = tl[0].replace(',', ' ').replace(':', ' ').split()
        lo, hi = int(t[4].strip('[')), int(t[5].strip(')'))
        primes, pairs = int(t[7]), int(t[9]); lastfail = int(t[t.index('1/2') + 1]); maxB = float(t[t.index('B') + 1]); mind = int(t[-1])
        exp = EXPECT_T[G]
        if (lo, hi, primes, pairs, lastfail, mind) != (exp[0], exp[1], exp[2], exp[3], exp[4], exp[6]) or abs(maxB - exp[5]) > 1e-6: ok = False
        if hi <= max(MA[G], 400000) or lastfail != M_GEN[G]: ok = False
        if any(ln.startswith('B ') for ln in open(fn)): ok = False
        msgs.append('G=%d [%d, %d): %d primes, %d pairs, max B %.6f, last prime with Phi >= 1/2: %d' % (G, lo, hi, primes, pairs, maxB, lastfail))
    check('K1', ok, 'Computation T: the summary lines of restab are those quoted in PROOF.md, the ranges reach beyond the bounds of Lemma A, no pair has B > 0.05: ' + '; '.join(msgs))
    ok = True; n = 0; worst = 0.0
    for G in (3, 8, 9, 4):
        for fn in sorted(glob.glob(path('tab_sample_G%d_*.out' % G))):
            for ln in open(fn):
                t = ln.split()
                if not t or t[0] != 'P': continue
                M = int(t[1]); nd, npairs, maxB, ph = py_table_prime(G, M); n += 1
                if nd != int(t[2]) or npairs != int(t[3]): ok = False
                worst = max(worst, abs(maxB - float(t[4])) / max(1e-30, maxB), abs(ph - float(t[5])))
    check('K2', ok and n >= 1000 and worst < 1e-6, 'Computation T: an independent Python implementation reproduces digits, pairs, max B and Phi of restab for %d primes (largest deviation %.1e)' % (n, worst))
    # monotone use: every prime of the table above M_GEN has Phi < 1/2 is the statement of the T line; re-test a sample directly
    bad = 0; n = 0
    for G in (3, 8, 9, 4):
        cand = M_GEN[G] + 1; ps = []
        while len(ps) < 5:
            if isprime(cand): ps.append(cand)
            cand += 1
        assert isprime(M_GEN[G])
        if py_table_prime(G, M_GEN[G])[3] < 0.5: bad += 1
        for M in ps:
            n += 1
            if py_table_prime(G, M)[3] >= 0.5: bad += 1
    check('K3', bad == 0, 'Theorem 3(a) at the thresholds: Phi >= 1/2 at M = 343,543; 48,313; 38,183; 193,247 and < 1/2 at the next 5 primes of each G (Python)')

# ------------------------------------------------------------------ L: Lemma 8
def part_L():
    ok = True; msgs = []
    rows = [(3, 9), (8, 24), (9, 27), (4, 8), (4, 16), (4, 24), (4, 32)]
    for (G, tau) in rows:
        th, m0 = EXC_M0[(G, tau)]
        bd, y = thresh.exc_sup(G, tau, th, m0, cells=60000)
        if bd >= 0.5: ok = False
        msgs.append('(G=%d, |tau|=%d, theta=%.4f, m0=%d): %.5f' % (G, tau, th, m0, bd))
    check('L1', ok, 'Lemma 8: the bound of sup Phi over all m >= m0 and all splits, 60,000 cells: ' + '; '.join(msgs))
    # exact Phi for every integer w at several m >= m0, from real class digits
    bad = 0; n = 0; worstgap = -9.0; nm = 0
    for (G, tau) in rows:
        th, m0 = EXC_M0[(G, tau)]
        bd = thresh.exc_sup(G, tau, th, m0, cells=20000)[0]
        Ms = []; cand = -(-m0 // G)
        while len(Ms) < 12:
            if len(Ms) >= 4: cand = rnd.randrange(-(-m0 // G), 6 * m0 // G)
            if isprime(cand) and (G * cand + 1) % 5 != 1:
                cd = class_digits(G, cand)
                if any(abs(t) == tau for t in cd.values()): Ms.append(cand)
            cand += 1
        for idx, M in enumerate(Ms):
            m = G * M; b = m + 1; L = -(-b // 5); cd = class_digits(G, M); nm += 1
            a = min(x for x, t in cd.items() if abs(t) == tau); c = m - a
            X5 = a ** 3 + 3 * a * c * c - 6 * a * a * c; X3 = c ** 3 - 6 * a * c * c + 3 * a * a * c; X1 = 3 * a * c * c - 2 * c ** 3
            wlo = math.ceil(th * m); stride = 1 if idx < 2 else 13
            for w in range(wlo, L // 2 + 1, stride):
                for (u, v) in ((L - w, w), (w, L - w)):
                    T1, T2, n2 = windows(u, v)
                    X = X1 if G == 9 else (X5 if u >= v else X3)
                    ph = Phi(b, G, X, T1, n2); n += 1
                    worstgap = max(worstgap, ph - bd)
                    if ph >= 0.5 or ph > bd + 1e-12: bad += 1
    check('L2', bad == 0, 'Lemma 8 against the exact Phi of Theorem 2: %d (m, w, orientation) at %d values of m >= m0 with real class digits a, c = m - a; '
          'Phi <= bound < 1/2 every time (largest Phi - bound = %.5f)' % (n, nm, worstgap))
    # the remark on case (c)
    v = 2 * Fhat(1 / 8) * (math.sin(0.5 * math.pi) / (0.5 * math.pi)) ** 2
    check('L3', v > 0.40, 'Remark (c): for G = 8, tau = +-8, a + c = m the j = 1 term is >= 2F(1/8) sinc^2(1/2) = %.4f' % v)

# ------------------------------------------------------------------ M: the data set
def part_M(pairs):
    cnt = collections.Counter(); bad = 0; nphi = 0; maxphi = 0.0; wviol = 0; minw = {}; outside = 0; badG = 0
    for (b, a, c, K, J) in pairs:
        m = b - 1; L = -(-b // 5); G, M = cofactor(m)
        if G not in CLASSES:
            cnt[('G=%d' % G, 'no class (m = 2 mod 4: no nice number at all)')] += 1
            if not (G == 6 and m % 4 == 2): badG += 1
            continue
        ta = in_class(G, a, m); tc = in_class(G, c, m)
        if ta is None or tc is None: outside += 1; continue
        ulo, uhi = max(1, L - J), min(K, L - 1)
        wmin = min(min(u, L - u) for u in (ulo, uhi))
        minw[G] = min(minw.get(G, 9.0), wmin / m)
        kind = covered(G, m, a, c, wmin)
        exc = (a + c == m)
        if kind is None:
            above = (not exc and M > M_GEN[G]) or (exc and (G, abs(ta)) in EXC_M0 and m >= EXC_M0[(G, abs(ta))][1])
            if above: wviol += 1
            cnt[('G=%d' % G, 'a+c=m' if exc else 'generic', 'below the threshold' if not above else 'split too unbalanced')] += 1
            continue
        cnt[('G=%d' % G, 'a+c=m' if exc else 'generic', 'in scope')] += 1
        us = {ulo, uhi, (ulo + uhi) // 2}
        if G != 4: us |= set(range(ulo, uhi + 1, 197))
        for u in us:
            ph = best_segment(b, G, a, c, u, L - u)[3]; nphi += 1; maxphi = max(maxphi, ph)
            if ph >= 0.5: bad += 1
    msg = '; '.join('%s: %d' % (' '.join(k), n) for k, n in sorted(cnt.items()))
    check('M1', outside == 0 and badG == 0 and len(pairs) == 24235,
          'every end-passing pair of the data set (%d pairs, 1e5 < b <= 1e6) has m = G*M, M the largest prime factor, G in {3, 4, 6, 8, 9}, and for G != 6 both '
          'digits in the class of G: ' % len(pairs) + msg)
    check('M2', bad == 0 and nphi > 1000 and wviol == 0, 'Theorem 3 on the data set: every pair in scope has Phi < 1/2 at the extreme splits, the midpoint and (G != 4) every 197th '
          'admissible split (%d evaluations, largest Phi %.4f); no pair above its threshold has an admissible split outside the hypothesis on w; '
          'least w/m over the admissible splits by G: %s' % (nphi, maxphi, {g: round(x, 4) for g, x in sorted(minw.items())}))

# ------------------------------------------------------------------ N: exact collisions and the gap run
def part_N():
    meta = [ln.split() for ln in open(path('win.meta.txt'))]
    key = {}
    for t in meta: key[tuple(map(int, t[3:9]))] = t
    n = 0; bad = 0; nosh = 0; srcs = collections.Counter(); minshare = 10 ** 9; witbad = 0; sqd = 0; maxphi = 0.0
    for fn in sorted(glob.glob(path('win_out.*.txt'))):
        for ln in open(fn):
            t = ln.split()
            if t[0] != 'V': bad += 1; continue
            b, a, c, u, v, clo, T1, T2, shared, sqdup, kc, ks, val = map(int, t[1:])
            mt = key.pop((b, a, c, u, v, clo), None)
            if mt is None: bad += 1; continue
            n += 1; srcs[(mt[0], mt[1], 'G=' + mt[2])] += 1
            m = b - 1; G, M = cofactor(m); L = u + v
            if covered(G, m, a, c, min(u, v)) != mt[1]: bad += 1
            name, lo, X, ph = best_segment(b, G, a, c, u, v); maxphi = max(maxphi, ph)
            if lo != clo or ph >= 0.5 or (T1, T2) != windows(u, v)[:2]: bad += 1
            if shared == 0 and sqdup == 0: nosh += 1
            sqd += (sqdup > 0); minshare = min(minshare, shared)
            if shared:
                T3 = power_terms(L, a, c, v, 3); T2t = power_terms(L, a, c, v, 2)
                inwin = (clo + 4 <= kc <= clo + 2 * T1 + 2) and ((L + v + 3 <= ks <= L + v + 2 * T2 + 1) if u >= v else (3 <= ks <= 2 * T2 + 1))
                if not inwin or form_digit(b, T3, kc, 3) != val or form_digit(b, T2t, ks, 2) != val: witbad += 1
    check('N1', bad == 0 and not key and n > 300, 'wincol output: %d words, each in the scope of Theorem 3 with the designated segment of least Phi (< 1/2, largest %.4f); '
          'by source: %s' % (n, maxphi, dict(sorted(srcs.items()))))
    check('N2', nosh == 0 and witbad == 0, 'conclusion of Theorem 3 on exact digits: every word has a cube digit of the window Q equal to a square digit of the window P '
          '(least number of shared values %d; %d words also have a repeated square digit); every witness (position in n^3, position in n^2, value) '
          'is reproduced by the closed forms of Lemma 1 (%d failures)' % (minshare, sqd, witbad))
    # the bridge runs
    for tag, files, lists, expect in (('N3', ['gapG3.0.out', 'gapG3.1.out'], ['gapG3.0.txt', 'gapG3.1.txt'], (3, 1000000, 1101000)),
                                      ('N4', ['fresh89.out'], ['fresh89.txt'], None)):
        bases = [int(x) for f in lists for x in open(path(f)).read().split()]
        if expect:
            G, lo, hi = expect
            want = sorted(G * M + 1 for M in range(-(-lo // G), -(-hi // G)) if isprime(M))
            okl = sorted(bases) == want
        else:
            okl = all(cofactor(bb - 1)[0] in (8, 9) and 10 ** 6 <= bb - 1 < 1050000 for bb in bases) and len(bases) == 1000
        seen = []; nice = 0; badl = 0; np_ = 0; nw = 0; done = 0; pairs = 0; inc = 0; exc_ = 0
        for f in files:
            for ln in open(path(f)):
                t = ln.split()
                if not t: continue
                if t[0] == 'S':
                    seen.append(int(t[1])); kv = dict(x.split('=') for x in t[2:] if '=' in x)
                    nice += int(kv['nice']); badl += int(kv['bad']); pairs += int(kv['pairs'])
                elif t[0] == 'P':
                    np_ += 1; bb, aa, cc = int(t[1]), int(t[2]), int(t[3]); GG = cofactor(bb - 1)[0]
                    inc += (in_class(GG, aa, bb - 1) is not None and in_class(GG, cc, bb - 1) is not None); exc_ += (aa + cc == bb - 1)
                elif t[0] == 'W': nw += 1; nice += (t[-1] == 'NICE')
                elif t[0] == 'ALLDONE': done += int(t[1])
                elif t[0] == 'FAIL': badl += 1
        check(tag, okl and sorted(seen) == sorted(bases) and done == len(bases) and nice == 0 and badl == 0 and np_ == pairs,
              'bridge (XII6 binary) on %d bases %s: complete, %d end-passing pairs (%d of them pairs of class digits, %d with a + c = m), %d words through the congruence, NICE %d, self-check failures %d'
              % (len(bases), 'b = 3M + 1, M prime, 1e6 <= 3M < 1,101,000' if expect else 'b = 8M + 1 and 9M + 1, 1e6 <= m < 1.05e6', np_, inc, exc_, nw, nice, badl))

def read_pairs():
    out = []
    for ln in open(path('pairs.txt')):
        t = ln.split()
        if t and t[0] == 'P': out.append(tuple(map(int, t[1:6])))
    return out

if __name__ == '__main__':
    pairs = read_pairs()
    for name, fn in (('AB', part_AB), ('C', part_C), ('D', part_D), ('E', part_E), ('F', part_F), ('G', part_G), ('H', lambda: part_H(pairs)),
                     ('I', part_I), ('J', part_J), ('K', part_K), ('L', part_L), ('M', lambda: part_M(pairs)), ('N', part_N)):
        t = time.time(); fn(); print('    (part %s: %.1f s)' % (name, time.time() - t)); sys.stdout.flush()
    print('total %.1f s' % (time.time() - T0))
    if FAILS:
        print('FAILED: %d' % len(FAILS))
        for f in FAILS: print('  ' + f)
        sys.exit(1)
    print('ALL PASSED')
    sys.exit(0)
