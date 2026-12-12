"""T4: the advisor's all-shifts box certificate (round-2 answer, Section 6), copied verbatim except LO/HI from argv."""
from math import isqrt

import sys
LO = int(sys.argv[1])
HI = int(sys.argv[2])

def primes_upto(n):
    sieve = bytearray(b'\x01') * (n + 1)
    sieve[0:2] = b'\x00\x00'
    for d in range(2, isqrt(n) + 1):
        if sieve[d]:
            count = (n - d*d) // d + 1
            sieve[d*d:n+1:d] = b'\x00' * count
    return [i for i in range(2, n + 1) if sieve[i]]

def cube_root_of_unity(p):
    # p prime, p == 1 mod 3
    e = (p - 1) // 3
    g = 2
    while True:
        w = pow(g, e, p)
        if w != 1:
            assert (w*w + w + 1) % p == 0
            return w
        g += 1

def odd_lift(x, p):
    x %= p
    return x if x & 1 else x + p

def gap_ok(points, M):
    if not points:
        return False
    a = sorted(set(points))
    gap = a[0] + M - a[-1]
    for x, y in zip(a, a[1:]):
        gap = max(gap, y - x)
    # Slightly stronger than the required 0.288*M.
    return 1000 * gap < 287 * M

# Bounds have denominator 1000.
# sign is the coefficient of 4*k in z.
BOXES = (
    ("H1", +1,   5, 285),
    ("H2", +1, 610, 900),
    ("L",  -1, 715, 960),
)

def certify_box(p, slopes, sign, h0, h1):
    M = 2*p
    invs = {V: pow(V, -1, M) for V in slopes}
    active = dict(invs)
    points = {V: [] for V in slopes}

    first = 150*M // 1000 + 1
    last = (290*M - 1) // 1000

    accepted = 0
    checkpoint = 32

    for k in range(first, last + 1):
        z = (-k*k + sign*4*k - 2) % M
        if not (h0*M < 1000*z < h1*M):
            continue

        accepted += 1
        for V, inv in active.items():
            points[V].append((inv*z) % M)

        if accepted == checkpoint:
            done = [
                V for V in active
                if gap_ok(points[V], M)
            ]
            for V in done:
                del active[V]
            if not active:
                return []
            checkpoint *= 2

    return [
        (V, points[V])
        for V in active
        if not gap_ok(points[V], M)
    ]

def verify():
    failures = []
    tested_primes = 0

    for p in primes_upto(HI - 1):
        if p < LO or p % 3 != 1:
            continue

        tested_primes += 1
        w = cube_root_of_unity(p)

        slopes = set()
        for R in (w, w*w % p):
            for t in (-1, +1):
                slopes.add(odd_lift(R, p))
                slopes.add(odd_lift(
                    2*t + (2*t - 1)*R, p
                ))
                slopes.add(odd_lift(
                    2*t - 1 + 2*t*R, p
                ))

        for name, sign, h0, h1 in BOXES:
            bad = certify_box(p, slopes, sign, h0, h1)
            for V, pts in bad:
                failures.append((p, name, V, len(pts)))
                print("FAILED:", failures[-1])

    print("Primes tested:", tested_primes)
    print("Failures:", len(failures))
    return failures

if __name__ == "__main__":
    verify()
