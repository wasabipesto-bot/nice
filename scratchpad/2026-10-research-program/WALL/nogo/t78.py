"""Theorems 7-8 tests: true digits of members of the skeleton 1 - 2X^d + X^s (and 1 - X^s) with bounded
corrections, b = 2^K, K odd.  Uses gmpy2 (read-only venv) for the products.

Usage: python -I t78.py K [K ...]
For each member: lengths (root check), |S| = distinct square digits, D/b, and for every macroscopic cube
stretch (between consecutive exponents of U^3, U = p*n) the fraction of cube digits in S against |S|/b
(the cross-lane law of Lemma 2), plus the exact carry formula of the source's section 3.1 against the
true digits (mismatches counted; 10 positions excluded at the top and 16 at the bottom of a stretch).
"""
import random
import sys

import gmpy2
from gmpy2 import mpz


def digits(z, K):
    """base-2^K digits of z >= 0, least significant first."""
    z = int(z)
    mask = (1 << K) - 1
    raw = z.to_bytes((z.bit_length() + 7) // 8, 'little')
    out = []
    acc = 0
    bits = 0
    for x in raw:
        acc |= x << bits
        bits += 8
        while bits >= K:
            out.append(acc & mask)
            acc >>= K
            bits -= K
    if acc:
        out.append(acc)
    return out


def polypow(U, e):
    R = {0: 1}
    for _ in range(e):
        T = {}
        for k1, c1 in R.items():
            for k2, c2 in U.items():
                T[k1 + k2] = T.get(k1 + k2, 0) + c1 * c2
        R = {k: c for k, c in T.items() if c != 0}
    return R


def stretches(Ue):
    """(top exponent e, lower exponent) pairs for consecutive exponents of U^e."""
    ex = sorted(Ue)
    return [(ex[i + 1], ex[i]) for i in range(len(ex) - 1)]


def formula_digit(hi_res, t, p, e):
    """digit t positions below a breakpoint, from the source's exact carry formula."""
    if e == 3:
        A = hi_res % p
        V = (hi_res // p) % p
        W = hi_res // (p * p)
        vt_full = V + t * A
        v = vt_full % p
        z = (W + t * V + (t * (t - 1) // 2) * A + vt_full // p) % p
        return z + (z * p * p + (p + 1) * v * p + (p + 1) * A) // (p ** 3)
    else:
        A = hi_res % p
        V = hi_res // p
        w = (V + t * A) % p
        return w + (1 if w >= p - A else 0)


def analyse(name, K, U, out):
    b = 1 << K
    p = b - 1
    L = (b + 3) // 5
    Ub = sum(mpz(c) * mpz(b) ** k for k, c in U.items())
    if Ub % p != 0 or Ub <= 0:
        out.append(f"{name}: not an integer root candidate")
        return None
    n = Ub // p
    n2 = n * n
    n3 = n2 * n
    d2 = digits(n2, K)
    d3 = digits(n3, K)
    l2, l3 = len(d2), len(d3)
    isroot = (l2 + l3 == b)
    seen2 = bytearray(b)
    for x in d2:
        seen2[x] = 1
    S = sum(seen2)
    seen = bytearray(seen2)
    for x in d3:
        seen[x] = 1
    D = sum(seen)
    q = S / b
    lines = [f"{name}: K={K} b={b} L={L} len(n)={len(digits(n, K))} len(n^2)={l2} len(n^3)={l3} root={isroot} "
             f"|S|/b={S/b:.5f} D/b={D/b:.5f} (cap 0.6+0.4*|S|/b={0.6+0.4*min(q, 0.4):.5f})"]
    worst = 0.0
    total_pos = 0
    total_in = 0
    expected_in = 0.0
    mism = {2: [0, 0], 3: [0, 0]}
    for e, dig in ((2, d2), (3, d3)):
        Ue = polypow(U, e)
        pe = p ** e
        for top, low in stretches(Ue):
            hi = sum(c * pow(b, k - top, pe) for k, c in Ue.items() if k >= top) % pe
            j_hi = top - 1 - 10
            j_lo = low + 16
            if j_hi - j_lo < 50:
                continue
            cnt = 0
            inS = 0
            for j in range(j_lo, j_hi + 1):
                t = top - 1 - j
                if j < len(dig):
                    true = dig[j]
                else:
                    true = 0
                fd = formula_digit(hi, t, p, e)
                mism[e][1] += 1
                if fd != true:
                    mism[e][0] += 1
                if e == 3:
                    cnt += 1
                    inS += seen2[true]
            if e == 3:
                frac = inS / cnt
                sd = (q * (1 - q) / cnt) ** 0.5
                A = hi % p
                As = A if A <= p // 2 else A - p
                worst = max(worst, abs(frac - q))
                total_pos += cnt
                total_in += inS
                expected_in += cnt * q
                lines.append(f"   cube stretch [{j_lo},{j_hi}] len={cnt} A={As:+d} in-S={frac:.5f} vs |S|/b={q:.5f} "
                             f"diff={frac-q:+.5f} ({(frac-q)/sd:+.1f} sd)")
    lines.append(f"   cross-lane: cube positions tested={total_pos} in S={total_in} expected={expected_in:.1f} "
                 f"worst stretch |diff|={worst:.5f}; carry formula mismatches: square {mism[2][0]}/{mism[2][1]}, "
                 f"cube {mism[3][0]}/{mism[3][1]}")
    out.extend(lines)
    return D / b


def members(K, rng):
    b = 1 << K
    p = b - 1
    L = (b + 3) // 5
    s = L - 1
    res = []
    lam_lo = 1 if K % 4 == 1 else int(gmpy2.iroot(mpz(b), 3)[0]) + 2
    # K = 1 mod 4: lengths (2L-1, 3L-2) need lam^3 < b; K = 3 mod 4: (2L-1, 3L-1) need b^(1/3) <= lam < b^(1/2)
    lam_hi = int(gmpy2.iroot(mpz(b), 3)[0]) - 1 if K % 4 == 1 else int(gmpy2.isqrt(mpz(b))) - 2
    # the source's Test G member
    d = (2 * s) // 5
    c_hi = 1 if K % 4 == 1 else int(gmpy2.iroot(mpz(b), 3)[0]) + 1
    res.append(("G (1-2X^d+X^s, d=2s/5)", {s: 1 + p * c_hi, d: -2, 0: 1}))
    if K % 4 == 1:
        c = (L + 1) // 2
        res.append(("F (repunit + c)", {L: 1, 0: -1 + p * c}))
    # random bounded corrections, skeleton 1-2X^d+X^s, d random
    for i in range(3):
        d = rng.randrange(s // 6, (5 * s) // 6)
        lam = rng.randrange(lam_lo, lam_hi)
        U = {s: 1 + p * lam, d: -2 + p * rng.randrange(p) + p * p * rng.randrange(p),
             0: 1 + p * rng.randrange(p) + p * p * rng.randrange(p)}
        res.append((f"R{i} (1-2X^d+X^s + random pH+p^2T, d/s={d/s:.3f})", U))
    # basic skeleton 1 - X^s with random corrections (the C6M shape)
    for i in range(2):
        lam = rng.randrange(lam_lo, lam_hi)
        U = {s: 1 + p * lam, 0: -1 + p * rng.randrange(p) + p * p * rng.randrange(p)}
        res.append((f"B{i} (1-X^s + random corrections)", U))
    if K in (13, 17, 19):
        res.append(("C6M root (EXPERIMENTS C6M.1)", c6m(K)))
    return res


def c6m(k):
    b = 1 << k
    p = b - 1
    L = (b + 3) // 5
    E = L - 3
    h = -(-7 * p // 30) + 4
    d = p // 10 - 4
    M = E - 3 * h + 3 * d
    inv = lambda x: pow(x % p, -1, p)
    A = (-3 * inv(2) * h * h + 3 * inv(2) * h - inv(8)) % p
    B = (-3 * inv(2) * d * d - 3 * inv(2) * d - inv(8)) % p
    C = (6 * h * d + 3 * h * E + E * (E - 1) * inv(2) + (M + 1) ** 2 * inv(4)) % p
    J = ((C + B - 2 * A - 2) * inv(9)) % p
    T = ((B - A - 1) * inv(3) - J) % p
    Uc = int(gmpy2.iroot(mpz(b), 5)[0]) if k % 4 == 1 else int(gmpy2.iroot(mpz(b) ** 2, 5)[0])
    H = h + p * J + p * p * Uc
    tau = d + p * T
    return {E: p * H + 1, 0: p * tau - 1}


def main():
    rng = random.Random(20261222)
    for K in map(int, sys.argv[1:]):
        for name, U in members(K, rng):
            out = []
            analyse(name, K, U, out)
            print("\n".join(out))
            sys.stdout.flush()


if __name__ == "__main__":
    main()
