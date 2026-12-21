"""Referee A, PR 140: exact controls with my own code (no contributed code).
For m = 4*3^j, j = 14..22, every candidate x = (m/6) r + d (d in +-2, +-3, r = 0..6, 0 < x < m) and each end:
 - the 18 'repeat' digits: first cube-cube pair (p, p + g0), g0 = m/18 (d = +-2) or m/36 (d = +-3), with
   p scanned upward from 2 (high end: positions p, p+g0; low end: -(p+g0), -p), inside the window
   2 <= p, 10 (p + g0 + 5) <= m; cap on positions scanned.
 - the six odd-r d = +-3 digits: my certificate's affine witnesses (gen_cert.py output) evaluated at
   t = (3^(j-5) - 1)/2, labels compared by exact integer arithmetic, window bounds checked.
Labels: cube label at k: floor((m+1) x^3 (m^2 k (k-1) + 2 m k + 2) / (2 m^3)) mod (m+1) (the package's
Lumen.Wall.digit with X = x^3); square label floor((m+1) x^2 (s + m a) / m^2) mod (m+1).
"""
import sys

CAP = 60000

# my certificate's witnesses (from logs/gen_cert.log): (r, d, l) -> (alpha, beta, gamma, delta)
# cube position k = l*(alpha t + beta), square address a = gamma t + delta
WIT = {
    (1, -3, 1): (12, -1, 1, -87), (1, -3, -1): (72, 1, 133, -1701),
    (1, 3, 1): (36, 1, 121, 511), (1, 3, -1): (48, -1, 73, 949),
    (3, -3, 1): (24, 1, 27, -201), (3, -3, -1): (24, 0, 9, -176),
    (3, 3, 1): (24, -1, 63, 285), (3, 3, -1): (24, 0, 81, 257),
    (5, -3, 1): (192, 0, 95, -14161), (5, -3, -1): (108, 1, 113, -3946),
    (5, 3, 1): (180, 0, 47, 12084), (5, 3, -1): (120, -1, 173, 5730),
}


def cube(m, X, k):
    return ((m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2) // (2 * m ** 3)) % (m + 1)


def square(m, x, s, a):
    return ((m + 1) * x * x * (s + m * a) // (m * m)) % (m + 1)


def small_model():
    """all x in (0, m) with (2 | x, 2m | x^3 - 8s) or (3 | x, 9m | 2x^3 - 54s), s = +-1, for m = 4*3^j, 3 <= j <= 11:
    exactly the candidates (m/6) r + d, d in {+-2, +-3}, 0 < x < m?"""
    for j in range(3, 12):
        m = 4 * 3 ** j
        found = set()
        for x in range(1, m):
            X = x ** 3
            for s in (1, -1):
                if x % 2 == 0 and (X - 8 * s) % (2 * m) == 0:
                    found.add(x)
                if x % 3 == 0 and (2 * X - 54 * s) % (9 * m) == 0:
                    found.add(x)
        cands = {m // 6 * r + d for r in range(7) for d in (2, -2, 3, -3) if 0 < m // 6 * r + d < m}
        extra = found - cands
        print(f'small model j={j} m={m}: solutions {len(found)}, candidates {len(cands)}, '
              f'solutions outside the list {sorted(extra)}, candidates that are no solution {len(cands - found)}',
              flush=True)


def main():
    small_model()
    tot = {'pair': 0, 'cert': 0, 'notfound': 0}
    for j in range(14, 23):
        m = 4 * 3 ** j
        t = (3 ** (j - 5) - 1) // 2
        assert m == 972 * (2 * t + 1)
        for r in range(7):
            for d in (2, -2, 3, -3):
                x = m // 6 * r + d
                if not 0 < x < m:
                    continue
                X = x ** 3
                for l in (1, -1):
                    if abs(d) == 3 and r % 2 == 1:
                        al, be, ga, de = WIT[(r, d, l)]
                        k = l * (al * t + be)
                        a = ga * t + de
                        if l == 1:
                            assert 1 <= a and 10 * (a + 4) <= m and 2 <= k and 10 * (k + 5) <= m
                        else:
                            assert 3 <= a and 10 * (a + 2) <= m and -m <= 10 * k and k <= -1
                        assert cube(m, X, k) == square(m, x, l, a), (j, r, d, l)
                        tot['cert'] += 1
                        continue
                    g0 = m // 18 if abs(d) == 2 else m // 36
                    found = None
                    p = 2
                    while 10 * (p + g0 + 5) <= m and p < 2 + CAP:
                        if l == 1:
                            e = cube(m, X, p) == cube(m, X, p + g0)
                        else:
                            e = cube(m, X, -(p + g0)) == cube(m, X, -p)
                        if e:
                            found = p
                            break
                        p += 1
                    if found is None:
                        tot['notfound'] += 1
                        print(f'j={j} r={r} d={d} l={l}: no pair at gap {g0} in first {CAP} positions', flush=True)
                    else:
                        tot['pair'] += 1
                        print(f'j={j} r={r} d={d} l={l}: pair at p={found}, gap {g0}', flush=True)
    print(tot)


if __name__ == '__main__':
    main()
