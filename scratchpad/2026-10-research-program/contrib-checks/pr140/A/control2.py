"""Referee A, PR 140, second control (my own code): for the 18 'repeat' digits (d = +-2 any r; d = +-3, r even),
j = 14..40, each end: scan EVERY position p in [a - 300, a + 300], a = m // (180 |d^3|), for a cube-cube pair
(p, p + g0) with g0 = m/18 (|d| = 2) or m/36 (|d| = 3), inside the window 2 <= p, 10 (p + g0 + 5) <= m.
High end: positions p, p+g0; low end: -(p+g0), -p. Exact integers."""
def cube(m, X, k):
    return ((m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2) // (2 * m ** 3)) % (m + 1)

tot = {'found': 0, 'missing': 0}
for j in range(14, 41):
    m = 4 * 3 ** j
    for r in range(7):
        for d in (2, -2, 3, -3):
            if abs(d) == 3 and r % 2 == 1:
                continue
            x = m // 6 * r + d
            if not 0 < x < m:
                continue
            X = x ** 3
            g0 = m // 18 if abs(d) == 2 else m // 36
            a = m // (180 * abs(d) ** 3)
            for l in (1, -1):
                hit = None
                for p in range(max(2, a - 300), a + 301):
                    assert 10 * (p + g0 + 5) <= m
                    if l == 1:
                        e = cube(m, X, p) == cube(m, X, p + g0)
                    else:
                        e = cube(m, X, -(p + g0)) == cube(m, X, -p)
                    if e:
                        hit = p
                        break
                if hit is None:
                    tot['missing'] += 1
                    print(f'j={j} r={r} d={d} l={l}: NO pair near a={a}', flush=True)
                else:
                    tot['found'] += 1
                    if j <= 15:
                        print(f'j={j} r={r} d={d} l={l}: pair at p={hit} (a={a}, p-a={hit-a})', flush=True)
print(tot)
