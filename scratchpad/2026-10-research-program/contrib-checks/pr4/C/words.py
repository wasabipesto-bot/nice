#!/usr/bin/env python3
"""Referee C, PR4: choose the test words and write their block files (uses gen.py).  Own code.

usage: words.py scale outdir      (scale in tiny, 1000, 10000, 100000)
writes outdir/<name>.blk and outdir/manifest.txt with lines:  name K J J0 R0
"""
import sys, os
from math import gcd
from random import Random
import gen


def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


def first_m(lo, cof):
    """least m = cof * p >= lo with p prime (cof = 1: m prime)."""
    p = max(2, -(-lo // cof))
    while not is_prime(p) or (cof > 1 and gcd(p, cof) > 1):
        p += 1
    return cof * p


def klass(m, mult, modfac, taus):
    """digits x in 1..m with mult*x^3 = tau (mod modfac*m) for some tau in taus; returns list of (x, tau)."""
    mod = modfac * m
    want = {t % mod: t for t in taus}
    out = []
    for x in range(1, m + 1):
        r = (mult * x * x * x) % mod
        if r in want:
            out.append((x, want[r]))
    return out


def main():
    scale, outdir = sys.argv[1], sys.argv[2]
    os.makedirs(outdir, exist_ok=True)
    rng = Random(20261214)
    words = []  # (name, b, a, c, u, v, verify)

    def add(name, b, a, c, u, v, verify=True):
        L = u + v
        assert u >= 1 and v >= 1 and 1 <= a <= b - 1 and 0 <= c <= b - 1
        words.append((name, b, a, c, u, v, verify))

    if scale == 'tiny':
        # full bin range (J = (m^3-1)/2, m odd): the expansion identity on real blocks, to rounding error
        for m in (27, 31, 35, 45):
            b = m + 1
            L = m - 1
            a, c = rng.randrange(1, m + 1), rng.randrange(0, m + 1)
            add(f"tiny_m{m}_gen", b, a, c, L // 2, L - L // 2)
        add("tiny_m45_slow", 46, 3, 42, 22, 22)
        K, J0, R0, minlen = 10, 1, 3, 6
        man = []
        for (name, b, a, c, u, v, ver) in words:
            m = b - 1
            J = (m ** 3 - 1) // 2
            path = os.path.join(outdir, name + ".blk")
            with open(path, 'w') as f:
                nb, st = gen.emit(f, b, a, c, u, v, ver, minlen, maxsplit=4)
            print(name, b, a, c, u, v, nb, st)
            assert st['mismatch'] == 0 and st['mismatch0'] == 0
            man.append(f"{name} {K} {J} {J0} {R0}")
        open(os.path.join(outdir, "manifest.txt"), 'w').write("\n".join(man) + "\n")
        return

    s = int(scale)
    par = {1000: (24, 200, 5, 9, 20), 10000: (20, 120, 8, 24, 50), 100000: (14, 60, 12, 60, 200)}[s]
    K, J, J0, R0, minlen = par
    big = s >= 100000

    def Lof(b):
        return -(-b // 5)

    # 1. prime m, generic
    m = first_m(s, 1); b = m + 1; L = Lof(b)
    add(f"prime_gen_bal", b, rng.randrange(1, m), rng.randrange(1, m), L // 2, L - L // 2)
    if not big:
        add(f"prime_gen_short", b, rng.randrange(1, m), rng.randrange(1, m), L - 5, 5)

    # 2. smooth m
    m = {1000: 1008, 10000: 10080, 100000: 100800}[s]; b = m + 1; L = Lof(b)
    a, c = rng.randrange(1, m), rng.randrange(1, m)
    while gcd(a, m) > 1 or gcd(c, m) > 1:
        a, c = rng.randrange(1, m), rng.randrange(1, m)
    add("smooth_gen_bal", b, a, c, L // 2, L - L // 2)
    add("smooth_gen_v2", b, a, c, L - 2, 2, verify=not big)
    add("smooth_rep", b, a, a, L // 2, L - L // 2, verify=not big)
    if not big:
        add("smooth_gen_v5", b, a, c, L - 5, 5)
        add("smooth_c0_bal", b, a, 0, L // 2, L - L // 2)
        add("smooth_c0_long", b, a, 0, L - 2, 2)
        add("smooth_u1", b, a, c, 1, L - 1)
        add("smooth_u2", b, a, c, 2, L - 2)
        add("smooth_v1", b, a, c, L - 1, 1)
        add("smooth_gen_quarter", b, a, c, L // 4, L - L // 4)
    # digits with a large gcd with m
    add("smooth_gcd_a2_c3", b, 2, 3, L // 2, L - L // 2, verify=not big)
    if not big:
        add("smooth_gcd_a6_c14", b, 6, 14, L // 2, L - L // 2)
        add("smooth_gcd_a30_c6", b, 30, 6, L // 3, L - L // 3)
        add("smooth_gcd_am2", b, m // 2, m // 3, L // 2, L - L // 2)

    # 3. m = 3p, x^3 = +-9 (mod 3m)
    m = first_m(s, 3)
    while True:
        cl = klass(m, 1, 3, (9, -9))
        plus = [x for x, t in cl if t == 9]
        if len(plus) >= 2:
            break
        m = first_m(m + 1, 3)
    b = m + 1; L = Lof(b)
    a, c = plus[0], plus[1]
    add("s3p_generic_pair_bal", b, a, c, L // 2, L - L // 2)
    add("s3p_short_v2", b, a, c, L - 2, 2, verify=not big)
    if not big:
        add("s3p_sum_m_bal", b, a, m - a, L // 2, L - L // 2)
        add("s3p_generic_pair_quarter", b, c, a, L // 4, L - L // 4)
        add("s3p_rep", b, a, a, L // 2, L - L // 2)

    # 4. m = 9p, 2x^3 = +-27 (mod 9m)
    m = first_m(s, 9)
    while True:
        cl = klass(m, 2, 9, (27, -27))
        if len(cl) >= 2:
            break
        m = first_m(m + 1, 9)
    b = m + 1; L = Lof(b)
    xs = [x for x, t in cl]
    add("s9p_pair_bal", b, xs[0], xs[1], L // 2, L - L // 2, verify=not big)
    if not big:
        add("s9p_pair_short", b, xs[0], xs[-1], L - 3, 3)

    # 5. m = 8p, x^3 = +-8, +-24 (mod 4m)
    if not big:
        m = first_m(s, 8)
        while True:
            cl = klass(m, 1, 4, (8, -8, 24, -24))
            if len(cl) >= 2:
                break
            m = first_m(m + 1, 8)
        b = m + 1; L = Lof(b)
        xs = [x for x, t in cl]
        add("s8p_pair_bal", b, xs[0], xs[1], L // 2, L - L // 2)

    # 6. m a power of two: digits with 2-adic valuation 1, 2, 3
    m = {1000: 1024, 10000: 16384, 100000: 65536}[s]; b = m + 1; L = Lof(b)
    o1, o2 = 2 * rng.randrange(1, m // 16) + 1, 2 * rng.randrange(1, m // 16) + 1
    add("pow2_v1_odd", b, 2 * o1, o2, L // 2, L - L // 2, verify=not big)
    add("pow2_v2_v1", b, 4 * o1, 2 * o2, L // 2, L - L // 2, verify=not big)
    add("pow2_v3_v3", b, 8 * o1, 8 * o2, L // 2, L - L // 2, verify=not big)

    man = []
    for (name, b, a, c, u, v, ver) in words:
        path = os.path.join(outdir, name + ".blk")
        with open(path, 'w') as f:
            nb, st = gen.emit(f, b, a, c, u, v, ver, minlen)
        print(name, "b", b, "a", a, "c", c, "u", u, "v", v, "blocks", nb, "verified" if ver else "unverified", st, flush=True)
        assert st['mismatch'] == 0 and st['mismatch0'] == 0, "formula (1) mismatch"
        man.append(f"{name} {K} {J} {J0} {R0}")
    open(os.path.join(outdir, "manifest.txt"), 'w').write("\n".join(man) + "\n")


if __name__ == '__main__':
    main()
