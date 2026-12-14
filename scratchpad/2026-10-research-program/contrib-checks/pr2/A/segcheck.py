"""Referee A, PR2: own exact check of PROOF.md section 2 formulas and the
identities (2), (4), (5), (8), and the section 5 coefficient claims, against
big-integer digits of n^2, n^3 for two-run words.  Standard library only.
Written independently of the contribution's check.py (not read for code)."""
import sys, random
from fractions import Fraction as Fr
from math import gcd, comb, factorial
from collections import Counter

cnt = Counter()
fails = Counter()
examples = {}

def bad(key, info):
    fails[key] += 1
    examples.setdefault(key, info)

def Z_coeffs(a, c, u, v, p):
    L = u + v
    Z = {}
    for i in range(p + 1):
        for j in range(p + 1 - i):
            l = p - i - j
            co = factorial(p) // (factorial(i) * factorial(j) * factorial(l))
            val = co * a**i * (c - a)**j * (-c)**l
            e = i * L + j * v
            Z[e] = Z.get(e, 0) + val
    return Z  # keeps zero coefficients (junctions retained)

def digits_of(N, b):
    out = []
    while N:
        N, d = divmod(N, b)
        out.append(d)
    return out

def check_word(b, a, c, u, v, rng):
    m = b - 1
    L = u + v
    n = a * (b**L - b**v) // m + c * (b**v - 1) // m
    # sanity: digits of n are a^u c^v
    dn = digits_of(n, b)
    assert dn[:v] == [c] * v or (c == 0 and len(dn) <= L), (b, a, c, u, v)
    for p in (2, 3):
        N = n**p
        dg = digits_of(N, b)
        dg += [0] * (p * L - len(dg))  # pad leading zeros up to pL
        Z = Z_coeffs(a, c, u, v, p)
        assert sum(t * b**e for e, t in Z.items()) == (m * n)**p
        exps = sorted(Z)
        for idx, e0 in enumerate(exps):
            hi = exps[idx + 1] if idx + 1 < len(exps) else p * L
            above = [(e, t) for e, t in Z.items() if e > e0]
            if not above:
                continue
            X = sum(t for _, t in above)
            W = sum(e * t for e, t in above)
            hold = None
            for k in range(e0, min(hi, p * L)):
                if p == 2:
                    Fv = Fr(X, m) + W - (k + 1) * X
                    rem = (X + m * (W - (k + 1) * X)) % m**2
                else:
                    Pk = sum(t * comb(e - k - 1, 2) for e, t in above)
                    Fv = Pk + Fr(W - (k + 1) * X, m) + Fr(X, m * m)
                    rem = (m * m * Pk + m * (W - (k + 1) * X) + X) % m**3
                assert Fr(rem, m**p) == (Fv / m) % 1
                d = dg[k]
                if k < e0 + p + 1:
                    # margin positions: record whether formula happens to hold
                    cnt['margin positions'] += 1
                    if rem and (b * rem) // m**p != d:
                        cnt['margin positions where (1) fails'] += 1
                    continue
                if rem == 0:
                    cnt['zero phase'] += 1
                    if d not in (0, m):
                        bad('zero phase label not 0/m', (b, a, c, u, v, p, k, d))
                    continue
                pred = (b * rem) // m**p
                cnt[f'p{p} formula (1) tested'] += 1
                if pred != d:
                    bad('formula (1)', (b, a, c, u, v, p, k, d, pred))
                # (4): carry identity, residue identity, closeness; several R
                Y = (Fv / m) % 1
                fl = lambda x: x.numerator // x.denominator
                if fl(Fv + Y) - m * fl(Fv / m) != d:
                    bad('(4) carry', (b, a, c, u, v, p, k))
                for R in (rng.randint(2, 40), 7, 8, 12):
                    w = Fv % R
                    ell = fl(Fv / m) % R
                    if (fl(w + Y) - m * ell) % R != d % R:
                        bad('(4) residue', (b, a, c, u, v, p, k, R))
                    cnt['(4) residue tests'] += 1
                if abs(Fr(d, m) - Y) > Fr(1, m):
                    bad('(4) |d/m-Y|', (b, a, c, u, v, p, k))
                # (5)
                t = rng.randrange(m)
                lhs = Fr(t * d, m) % 1
                rhs = (t * Fv / m + Fr(t, m) * (Y - (Fv % R + Y) % 1)) % 1
                if lhs != rhs:
                    bad('(5)', (b, a, c, u, v, p, k, t))
                cnt['(5) tests'] += 1
                # (2): linear block structure.  For squares always; for cubes
                # when m | qX with q small (class split).
                if p == 2:
                    q = 1
                else:
                    q = m // gcd(X, m)
                    if q > 12:
                        continue
                Fm = Fv % m  # N + beta
                Nn = Fm.numerator // Fm.denominator
                beta = Fm - Nn
                lift = (beta + Fr(Nn, m) + beta / m)
                lift = lift.numerator // lift.denominator
                if lift not in (0, 1) or Nn + lift != d:
                    bad('(2) lift', (b, a, c, u, v, p, k))
                cnt[f'p{p} (2) tested'] += 1
                if hold is None:
                    hold = {}
                key = (k - e0) % q
                if key not in hold:
                    hold[key] = [k, Nn, beta, None]
                else:
                    k0, N0, b0, s = hold[key]
                    if beta != b0:
                        bad('(2) beta constant', (b, a, c, u, v, p, k))
                    i = (k - k0) // q
                    if s is None:
                        s = (Nn - N0) % m
                        hold[key][3] = s
                        # predicted step: square -X ; cube from formula
                        if p == 2 and s != (-X) % m:
                            bad('square slope -X', (b, a, c, u, v, k))
                    if (N0 + s * i) % m != Nn:
                        bad('(2) progression', (b, a, c, u, v, p, k))
                    cnt[f'p{p} progression tests'] += 1
                    # (8) inverse membership: index from label
                    g = gcd(s, m)
                    M = m // g
                    if M > 1:
                        tt = pow(s // g, -1, M)
                        e = d - Nn
                        if (d - e - N0) % g:
                            bad('(8) residue', (b, a, c, u, v, p, k))
                        elif (tt * ((d - e - N0) // g)) % M != i % M:
                            bad('(8) index', (b, a, c, u, v, p, k))
                        # fractional form {t(d-e-B)/m} = (i mod M)/M
                        if Fr(tt * (d - e - N0), m) % 1 != Fr(i % M, M):
                            bad('(8) frac form', (b, a, c, u, v, p, k))
                        cnt['(8) tests'] += 1
    # section 5 coefficients: mixed pieces and collapsed groups
    Z3 = Z_coeffs(a, c, u, v, 3)
    w0 = min(u, v)
    X1 = c * c * (3 * a - 2 * c)
    X7 = a * a * (3 * c - 2 * a)
    for lo, Xs in ((v, X1), (2 * L + v - w0, X7)):
        for k in range(lo, lo + w0):
            if sum(t for e, t in Z3.items() if e > k) != Xs:
                bad('section 5 mixed X', (b, a, c, u, v, k))
            cnt['mixed positions'] += 1
        # interval bounded by nearest exponents
        below = max(e for e in Z3 if e <= lo)
        if below != lo and any(lo < e < lo + w0 for e in Z3):
            bad('mixed interval crosses exponent', (b, a, c, u, v, lo))

def collapsed_check(b, a, c, u, v):
    """Negligible-run grouping: long gaps carry x^3, -2x^3, x^3."""
    L = u + v
    Z3 = Z_coeffs(a, c, u, v, 3)
    if v < u:
        x, groups = a, [[i * L + j * v for j in range(4 - i)] for i in range(4)]
    else:
        x, groups = c, [[i * L + j * v for i in range(s + 1) for j in [s - i]] for s in range(4)]
    spans = [(min(g), max(g)) for g in groups]
    want = [x**3, -2 * x**3, x**3]
    for gi in range(3):
        lo, hi = spans[gi][1], spans[gi + 1][0]
        for k in range(lo, hi):
            Xk = sum(t for e, t in Z3.items() if e > k)
            if Xk != want[gi]:
                bad('collapsed coefficient', (b, a, c, u, v, k, Xk, want[gi]))
            cnt['collapsed positions'] += 1

def words(rng):
    out = []
    bases = [50, 51, 64, 65, 97, 101, 109, 128, 145, 163, 217, 257, 289, 301, 433,
             541, 577, 649, 865, 1001, 1025, 1297, 1459, 1729, 2017, 2049, 2311,
             2593, 3001, 3457, 4097, 4375, 4801, 4999, 5000]
    for b in bases:
        m = b - 1
        Lst = -(-b // 5)
        fac = [f for f in range(2, m) if m % f == 0]
        big = max(fac) if fac else 1
        cand_a = {1, m, rng.randrange(1, b), big, m - big if m - big > 0 else 1}
        cand_c = {0, 1, m, rng.randrange(b), big}
        # c with c^3 = 0 mod m when exists (zero/degenerate cube coefficient)
        rad = 1
        for pr in range(2, m + 1):
            if m % pr == 0 and all(pr % q for q in range(2, int(pr**.5) + 1)):
                rad *= pr
        if rad < m:
            cand_c.add(rad)
        splits = [(1, Lst - 1), (Lst - 1, 1), (Lst // 2, Lst - Lst // 2),
                  (Lst // 3, Lst - Lst // 3), (2 * Lst // 3, Lst - 2 * Lst // 3)]
        if Lst % 2 == 0:
            splits.append((Lst // 2, Lst // 2))
        if Lst % 3 == 0:
            splits += [(Lst // 3, 2 * Lst // 3), (2 * Lst // 3, Lst // 3)]
        for a in sorted(cand_a):
            for c in sorted(cand_c):
                for (u, v) in rng.sample(splits, 2):
                    out.append((b, a, c, u, v))
        out.append((b, 7 % b or 1, 7 % b, Lst // 2, Lst - Lst // 2))  # a = c
    return out

if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 20261214)
    ws = words(rng)
    # small-L words in larger bases are cheap; keep all L = ceil(b/5) except
    # cap cost by subsampling bases > 3000
    done = 0
    bases_seen = set()
    for (b, a, c, u, v) in ws:
        if b > 2100 and rng.random() < 0.6:
            continue
        check_word(b, a, c, u, v, rng)
        collapsed_check(b, a, c, max(u, 4 * v) if v < u else u, v if v < u else max(v, 4 * u))
        done += 1
        bases_seen.add(b)
    print('words', done, 'bases', len(bases_seen), min(bases_seen), max(bases_seen))
    for k, val in sorted(cnt.items()):
        print(f'{k}: {val}')
    print('FAILURES:', dict(fails))
    for k, e in examples.items():
        print('example', k, e)
