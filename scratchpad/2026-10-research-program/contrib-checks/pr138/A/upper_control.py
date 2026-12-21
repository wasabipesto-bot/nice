"""PR 138 referee A: exact control of the six-pair argument (UpperRow) above 10^16 for 3 <= i <= 10.

For each i, the first three j with m = 2^i 3^j >= 10^16, and j = 40, 60: every candidate digit x = (m/6) r + d,
both ends l = +-1. Builds H, g, z as the written text says (even d: H = 162; odd d: H = 9*2^i, g = 3^(j-2) if
A/9 is even, else H = 9*2^(i-1), g = 2*3^(j-2)), the six starts of `locate`, and checks with the label
definition that at least one of the six pairs repeats; records the index of the first repeat and the margins
.199m <= |v| h t <= .201m, 2 <= t, 100 t <= m, 10(t+g+5) <= m in exact integers.
"""
from collections import Counter

h = 82944


def label(m, X, k):
    return ((m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2) // (2 * m ** 3)) % (m + 1)


def run():
    first = Counter()
    cases = 0
    for i in range(3, 11):
        js = [j for j in range(3, 80) if 2 ** i * 3 ** j >= 10 ** 16]
        for j in js[:3] + [40, 60]:
            m = 2 ** i * 3 ** j
            offs = [2, -2, 3, -3] + ([4, -4] if i == 3 else [])
            for d in offs:
                for r in range(7):
                    x = m // 6 * r + d
                    if not (0 < x < m):
                        continue
                    X, v = x ** 3, d ** 3
                    assert (2 * X - 2 * v) % m == 0
                    A = (2 * X - 2 * v) // m
                    if d % 2 == 0:
                        H = 162
                    else:
                        assert A % 9 == 0
                        H = 9 * 2 ** i if (A // 9) % 2 == 0 else 9 * 2 ** (i - 1)
                    assert m % H == 0 and h % H == 0 and H >= 18 and 4 * abs(v) <= 3 * H
                    g = m // H
                    for l in (1, -1):
                        zs = [z for z in range(H) if (X * (l * (2 * z + g) - 1) + A) % (2 * H) == 0]
                        assert zs, (i, j, d, r, l)
                        z = zs[0]
                        p = 5 * abs(v) * h
                        a = m // p
                        k = a + (z - a) % h
                        hitn = None
                        for n in range(6):
                            t = k + h * n
                            assert 2 <= t and 100 * t <= m and 10 * (t + g + 5) <= m
                            assert 199 * m <= 1000 * abs(v) * h * t <= 201 * m
                            if hitn is None and label(m, X, l * t) == label(m, X, l * (t + g)):
                                hitn = n
                        assert hitn is not None, ('six pairs fail', i, j, d, r, l)
                        first[hitn] += 1
                        cases += 1
    print("cases", cases, "first repeat index counts", dict(sorted(first.items())))


run()
