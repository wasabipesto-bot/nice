#!/usr/bin/env python3
"""Independent checker for CERT2 lines of gen2.py (no shared code).

Line: CERT2 b Q r | n_0 n_1 ... n_K | S_1 ; S_2 ; ...
Checks: every n_i in I_b, in A_b, n_i = r mod Q, (b-1) | Q, distinct; every difference vector v (all b coordinates)
has sum 0 and sum d*v_d = 0 mod b-1; each S_j has b-1 distinct indices; the determinants of the (b-1)x(b-1)
matrices [v_i (coordinates d = 1..b-1), i in S_j] are computed by Chinese remaindering modulo primes up to the
Hadamard bound (a different algorithm from the generator's fraction-free elimination); gcd of them must be b-1.
Usage: check2.py FILE...
"""
import math
import sys


def digits_dc(x, b):
    if x < b:
        return [x]
    k, p = 1, b
    while p * p <= x:
        p *= p
        k *= 2
    hi, lo = divmod(x, p)
    low = digits_dc(lo, b) if lo else [0]
    low += [0] * (k - len(low))
    return low + digits_dc(hi, b)


def histogram(n, b):
    h = [0] * b
    for d in digits_dc(n * n, b) + digits_dc(n * n * n, b):
        h[d] += 1
    return h


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True


def det_mod(M, p):
    n = len(M)
    A = [[x % p for x in row] for row in M]
    det = 1
    for c in range(n):
        piv = None
        for i in range(c, n):
            if A[i][c]:
                piv = i
                break
        if piv is None:
            return 0
        if piv != c:
            A[c], A[piv] = A[piv], A[c]
            det = -det
        det = det * A[c][c] % p
        inv = pow(A[c][c], p - 2, p)
        for i in range(c + 1, n):
            if A[i][c]:
                f = A[i][c] * inv % p
                A[i] = [(x - f * y) % p for x, y in zip(A[i], A[c])]
    return det % p


def det_crt(M):
    # Hadamard bound
    logb = sum(0.5 * math.log2(max(1, sum(x * x for x in row))) for row in M)
    need = int(logb) + 3  # bits for |det| plus sign
    primes, prod, bits = [], 1, 0
    q = (1 << 62) - 57
    while bits < need:
        while not is_prime(q):
            q -= 2
        primes.append(q)
        prod *= q
        bits = prod.bit_length() - 1
        q -= 2
    x, mod = 0, 1
    for p in primes:
        r = det_mod(M, p)
        # combine x mod `mod` with r mod p
        t = ((r - x) * pow(mod, p - 2, p)) % p
        x += mod * t
        mod *= p
    if x > mod // 2:
        x -= mod
    return x


def histogram_split(n, b):
    h2, h3 = [0] * b, [0] * b
    for d in digits_dc(n * n, b):
        h2[d] += 1
    for d in digits_dc(n * n * n, b):
        h3[d] += 1
    return h2, h3


def check_split(line):
    """CERT2S: separate histograms of n^2 and n^3; target gcd (b-1)^2."""
    head, ns_part, sub_part = line.split("|")
    _, b, Q, r = head.split()
    b, Q, r = int(b), int(Q), int(r)
    ns = [int(t) for t in ns_part.split()]
    subsets = [[int(t) for t in s.split()] for s in sub_part.split(";")]
    m = b - 1
    c = b * (b - 1) // 2
    for n in ns:
        assert len(digits_dc(n * n, b)) + len(digits_dc(n ** 3, b)) == b
        assert (n * n * (n + 1) - c) % m == 0 and (n - r) % Q == 0
    a2, a3 = histogram_split(ns[0], b)
    V = [None]
    for n in ns[1:]:
        g2, g3 = histogram_split(n, b)
        v2 = [g2[d] - a2[d] for d in range(b)]
        v3 = [g3[d] - a3[d] for d in range(b)]
        assert sum(v2) == 0 and sum(v3) == 0
        assert sum(d * v2[d] for d in range(b)) % m == 0 and sum(d * v3[d] for d in range(b)) % m == 0
        V.append(v2[1:] + v3[1:])
    g = 0
    for S in subsets:
        assert len(S) == 2 * m and len(set(S)) == 2 * m
        g = math.gcd(g, det_crt([V[i] for i in S]))
    return g == m * m, b, Q, r, len(ns), g, len(subsets)


def check(line):
    if line.startswith("CERT2S"):
        return check_split(line)
    head, ns_part, sub_part = line.split("|")
    _, b, Q, r = head.split()
    b, Q, r = int(b), int(Q), int(r)
    ns = [int(t) for t in ns_part.split()]
    subsets = [[int(t) for t in s.split()] for s in sub_part.split(";")]
    m = b - 1
    assert Q % m == 0 and len(set(ns)) == len(ns)
    c = b * (b - 1) // 2
    for n in ns:
        assert len(digits_dc(n * n, b)) + len(digits_dc(n ** 3, b)) == b, "not in I_b"
        assert (n * n * (n + 1) - c) % m == 0, "not in A_b"
        assert (n - r) % Q == 0, "not in class"
    h0 = histogram(ns[0], b)
    V = [None]
    for n in ns[1:]:
        h = histogram(n, b)
        v = [h[d] - h0[d] for d in range(b)]
        assert sum(v) == 0 and sum(d * v[d] for d in range(b)) % m == 0
        V.append(v[1:])
    g = 0
    dets = []
    for S in subsets:
        assert len(S) == m and len(set(S)) == m and all(1 <= i < len(ns) for i in S)
        D = det_crt([V[i] for i in S])
        dets.append(D)
        g = math.gcd(g, D)
    return g == m, b, Q, r, len(ns), g, len(subsets)


def main():
    tot = ok = 0
    for fn in sys.argv[1:]:
        for line in open(fn):
            if not line.startswith("CERT2"):  # CERT2 and CERT2S
                continue
            good, b, Q, r, k, g, t = check(line)
            tot += 1
            ok += good
            print(f"{'OK ' if good else 'BAD'} b={b} Q={Q} r={r} roots={k} dets={t} gcd={g}")
    print(f"SUMMARY certificates={tot} ok={ok}")


if __name__ == "__main__":
    main()
