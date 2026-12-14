"""Independent completeness check of gap.py's output on 14,287,922 <= m <= 2^24 - 2, and of 200 random digits.
Standard library only; imports nothing from XII5 / XII7.

  python3 -I verify_ext.py prep  OUT SAMPLES      # sieve, check OUT's block lines, write 200 random (m, x)
  python3 -I verify_ext.py pairs SAMPLES ENDS     # check ends.c's collisions with closed-form digit formulas

prep: own sieve of Eratosthenes up to 2^24; the B lines of OUT must tile [LO, HI] contiguously, with no other line
(no U line, nothing else), nundecided = 0, and per block: nprimes = own count, ndigits = sum over the block's primes
of (number of x with x^3 = tau mod m, 1 <= |tau| <= 12) - 2, counted by Euler's criterion (m = 2 mod 3: one root per
tau; m = 1 mod 3: three roots iff tau^((m-1)/3) = 1); x = 1, m - 1 (tau = 1, -1) are excluded as in gap.py.
pairs: for each line of ENDS, both ends have a collision; the two digits are recomputed by closed forms:
  high: digit j >= 1 after the point of R/Q is floor(b * (R b^(j-1) mod Q) / Q);
  low:  digit j of the b-adic -R/Q (0 < R < Q, gcd(Q, b) = 1) is floor(b * (R b^(-j-1) mod Q) / Q)
        (XII2 Lemma N(i), periodicity argument); x^2/m^2 = 1 + (-(m^2 - x^2)/m^2), carry handled explicitly;
and positions lie in the windows (low: 0..E0-1; high: z2+1..E0-3 squares, z3+1..E0-4 cubes, z2, z3 recomputed),
x^3 = tau (mod m) with 1 <= |tau| <= 12 and x not in {1, m-1}.
"""
import sys, random

LO, HI = 14287922, 16777214          # inclusive
TAUS = [t for t in range(-12, 13) if t != 0]


def sieve(n):
    s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
    i = 2
    while i * i <= n:
        if s[i]:
            s[i * i::i] = bytes(len(range(i * i, n + 1, i)))
        i += 1
    return s


def ndig(m):
    if m % 3 == 2:
        return len(TAUS) - 2
    e = (m - 1) // 3
    return sum(3 for t in TAUS if pow(t % m, e, m) == 1) - 2


def prep(out, samples):
    s = sieve(HI + 1)
    P = [m for m in range(LO, HI + 1) if s[m]]
    print('own sieve: %d primes in [%d, %d], first %d, last %d' % (len(P), LO, HI, P[0], P[-1]))
    nd = {m: ndig(m) for m in P}
    print('digits expected (|tau| <= 12, x not 1, m-1): %d; per-prime values %s'
          % (sum(nd.values()), sorted(set(nd.values()))))
    nxt = LO; tp = td = 0; nblocks = 0; mx = 0; bad = 0
    with open(out) as fh:
        for line in fh:
            f = line.split()
            if not f or f[0] != 'B' or len(f) != 7:
                print('UNEXPECTED LINE', line.rstrip()); bad += 1; continue
            lo, hi, npr, ndg, st, nu = map(int, f[1:])
            if lo != nxt:
                print('GAP/OVERLAP at', lo, 'expected', nxt); bad += 1
            ps = [m for m in range(lo, hi + 1) if s[m]]
            if npr != len(ps) or ndg != sum(nd[m] for m in ps) or nu != 0:
                print('BLOCK MISMATCH', line.rstrip(), len(ps), sum(nd[m] for m in ps)); bad += 1
            nxt = hi + 1; tp += npr; td += ndg; nblocks += 1; mx = max(mx, st)
    if nxt != HI + 1:
        print('COVERAGE ENDS AT', nxt - 1); bad += 1
    print('output: %d block lines, %d primes, %d digits, max steps %d, problems %d' % (nblocks, tp, td, mx, bad))
    rng = random.Random(20261214)
    with open(samples, 'w') as fh:
        k = 0
        while k < 200:
            m = rng.choice(P)
            t = rng.choice(TAUS)
            xs = [x for x in cube_roots(m, t) if x not in (1, m - 1)]
            if not xs:
                continue
            fh.write('%d %d\n' % (m, rng.choice(xs))); k += 1
    return bad


def cube_roots(m, t):
    """All x with x^3 = t (mod m) (used only to draw the samples): m = 2 mod 3: x = t^((2m-1)/3); m = 1 mod 3:
    Cantor-Zassenhaus splitting of X^3 - t over F_m (gcd with (X + a)^((m-1)/3) - 1, random a). Not lib7's method."""
    t %= m
    if m % 3 == 2:
        return [pow(t, (2 * m - 1) // 3, m)]
    if pow(t, (m - 1) // 3, m) != 1:
        return []
    roots = set(); rng = random.Random(m * 31 + t)
    f = [(-t) % m, 0, 0, 1]                       # X^3 - t, low degree first
    todo = [f]
    while todo:
        g = todo.pop()
        if len(g) == 2:                           # linear c0 + c1 X
            roots.add((-g[0]) * pow(g[1], -1, m) % m); continue
        while True:
            a = rng.randrange(m)
            h = polpowmod([a, 1], (m - 1) // 3, g, m)
            h = polsub(h, [1], m)
            d = polgcd(g, h, m)
            if 1 < len(d) < len(g):
                todo.append(d); todo.append(poldiv(g, d, m)); break
    out = sorted(roots)
    assert len(out) == 3 and all(pow(x, 3, m) == t for x in out)
    return out


def trim(p):
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def polsub(a, b, m):
    n = max(len(a), len(b)); r = [0] * n
    for i, c in enumerate(a): r[i] = c
    for i, c in enumerate(b): r[i] = (r[i] - c) % m
    return trim(r)


def polmod(a, g, m):
    a = list(a); inv = pow(g[-1], -1, m)
    while len(a) >= len(g):
        c = a[-1] * inv % m; sh = len(a) - len(g)
        for i, gc in enumerate(g): a[sh + i] = (a[sh + i] - c * gc) % m
        a.pop(); trim(a)
    return trim(a) if a else [0]


def poldiv(a, g, m):
    a = list(a); inv = pow(g[-1], -1, m); q = [0] * (len(a) - len(g) + 1)
    while len(a) >= len(g) and any(a):
        c = a[-1] * inv % m; sh = len(a) - len(g); q[sh] = c
        for i, gc in enumerate(g): a[sh + i] = (a[sh + i] - c * gc) % m
        a.pop()
    return trim(q)


def polmul(a, b, m):
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i + j] = (r[i + j] + x * y) % m
    return trim(r)


def polpowmod(a, e, g, m):
    r = [1]; a = polmod(a, g, m)
    while e:
        if e & 1: r = polmod(polmul(r, a, m), g, m)
        a = polmod(polmul(a, a, m), g, m); e >>= 1
    return r


def polgcd(a, b, m):
    a, b = trim(list(a)), trim(list(b))
    while not (len(b) == 1 and b[0] == 0):
        a, b = b, polmod(a, b, m)
    inv = pow(a[-1], -1, m)
    return [c * inv % m for c in a]


def high_digit(R, Q, b, j):
    return b * (R * pow(b, j - 1, Q) % Q) // Q


def low_digit_neg(R, Q, b, j):                    # digit j of the b-adic -R/Q, 0 < R < Q
    return b * (R * pow(b, -(j + 1), Q) % Q) // Q


def low_square_digit(x, m, b, j):                 # digit j of the b-adic x^2/m^2 = 1 + (-(m^2 - x^2)/m^2)
    Q = m * m; R = Q - x * x
    i = 0
    while low_digit_neg(R, Q, b, i) == b - 1:     # carry of the +1 runs through digits equal to b - 1
        i += 1
    if j < i: return 0
    e = low_digit_neg(R, Q, b, j)
    return e + 1 if j == i else e


def pairs(samples, ends):
    S = [tuple(map(int, l.split())) for l in open(samples) if l.strip()]
    E = [tuple(map(int, l.split())) for l in open(ends) if l.strip()]
    assert [e[:2] for e in E] == S, 'ends output does not match the sample list'
    bad = 0; taus = {}; lc_max = hc_max = 0
    for (m, x, E0, z2, z3, lc, ls, ld, hc, hs, hd) in E:
        b = m + 1; ok = True
        t = pow(x, 3, m); t = t - m if t > m // 2 else t
        ok &= 1 <= abs(t) <= 12 and x not in (1, m - 1); taus[t] = taus.get(t, 0) + 1
        ok &= E0 == -(-m // 10)
        # z2, z3 from the closed form
        zz2 = 0
        while high_digit(x * x, m * m, b, zz2 + 1) == 0: zz2 += 1
        zz3 = 0
        while high_digit(x ** 3, m ** 3, b, zz3 + 1) == 0: zz3 += 1
        ok &= (zz2, zz3) == (z2, z3) and zz3 <= 2
        # low end
        ok &= 0 <= lc < E0 and 0 <= ls < E0
        if ok:
            ok &= low_digit_neg(x ** 3, m ** 3, b, lc) == ld == low_square_digit(x, m, b, ls)
        # high end
        ok &= z3 + 1 <= hc <= E0 - 4 and z2 + 1 <= hs <= E0 - 3
        if ok:
            ok &= high_digit(x ** 3, m ** 3, b, hc) == hd == high_digit(x * x, m * m, b, hs)
        if not ok:
            bad += 1; print('FAIL', m, x, E0, z2, z3, lc, ls, ld, hc, hs, hd)
        lc_max = max(lc_max, lc); hc_max = max(hc_max, hc)
    print('pairs: %d (m, x) checked, %d failures; tau histogram %s; largest low cube position %d, high %d'
          % (len(E), bad, dict(sorted(taus.items())), lc_max, hc_max))
    print('distinct m: %d, m range %d..%d' % (len({e[0] for e in E}), min(e[0] for e in E), max(e[0] for e in E)))
    return bad


if __name__ == '__main__':
    if sys.argv[1] == 'prep':
        sys.exit(1 if prep(sys.argv[2], sys.argv[3]) else 0)
    else:
        sys.exit(1 if pairs(sys.argv[2], sys.argv[3]) else 0)
