#!/usr/bin/env python3
"""Word list for the digit-string test of v2 (b a c v per line).  Random bases b mod 5 != 1, random words, and the
extreme words (a = m, a = 1, c = 0, c = m, v = 1, v = L - 1) at each chosen base."""
import random
random.seed(20261220)
out = []


def base(lo, hi):
    while True:
        b = random.randint(lo, hi)
        if b % 5 != 1:
            return b


def add_extremes(b):
    m, L = b - 1, (b + 3) // 5
    for a, c, v in [(m, 0, 1), (m, 0, L - 1), (1, 0, 1), (1, m, L - 1), (1, 0, L - 1), (m, m - 1, 1),
                    (m - 1, m, L - 1), (m, 1, L // 2)]:
        if a != c:
            out.append((b, a, c, v))


for _ in range(150):
    b = base(101, 3000)
    L = (b + 3) // 5
    a = random.randint(1, b - 1)
    c = random.choice([x for x in (random.randint(0, b - 1), 0, b - 1) if x != a])
    out.append((b, a, c, random.randint(1, L - 1)))
for _ in range(150):
    b = base(3001, 200000)
    L = (b + 3) // 5
    a = random.randint(1, b - 1)
    c = random.randint(0, b - 1)
    if c == a:
        c = 0 if a else 1
    out.append((b, a, c, random.randint(1, L - 1)))
for b in [102, 103, 104, 105, 2000, base(3001, 50000), base(50001, 200000)]:
    add_extremes(b)
for b, a, c, u, v in [(100665, 21770, 100662, 9557, 10576), (101625, 10710, 101622, 11968, 8357),
                      (104265, 21622, 104262, 10204, 10649)]:
    out.append((b, a, c, v))
for x in out:
    print(*x)
