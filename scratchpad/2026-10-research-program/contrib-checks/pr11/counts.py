"""PR 11 review: own exact recount of D for the roots in c6-perturb.

Reviewer's own code (standard library only). Roots are rebuilt from the
formulas (Lean definitions for k = 9, 10, 11 with natural-number semantics,
and the row data transcribed from check.py for all rows).  Digits of n^2, n^3
in base b = 2^k are read as k-bit slices of the binary expansion (no division),
an independent route from the contribution's repeated divmod.
"""


def nsub(x, y):          # Lean Nat subtraction
    return x - y if x >= y else 0


def ndiv(x, y):          # Lean Nat division
    return x // y


def lean_n9():
    b = 512
    return nsub(6 * ndiv(nsub(b**103, 1), 511), 182) + 511**2 * nsub(nsub(4 * b**59, b**57), 468)


def lean_second9():
    b = 512
    return nsub(6 * ndiv(nsub(b**103, 1), 511), 182) + 511**2 * nsub(10 * b**58 + 2 * b**2, 468)


def lean_n10():
    b = 1024
    x = ndiv(nsub(1236 * b**204, 13378), 23) + 529 * (973 * b**120 + 9 * b**175)
    return nsub(x, 529 * (5 * b**110 + 6 * b**119 + b**121 + 5 * b**108 + 5 * b**176))


def lean_n11():
    b = 2048
    plus = (1629 * b**355 + 3 * b**357 + 15 * b**358 + 3 * b**359 + 6 * b**360 + 6 * b**361
            + 4 * b**363 + 5 * b**364 + 2 * b**365 + 9 * b**369)
    minus = (b**163 + 5 * b**209 + 2 * b**362 + 17 * b**366 + 3 * b**367 + 5 * b**368
             + 5 * b**371 + b**372)
    return nsub(ndiv(1364 * b**409 + 26476, 37) + 37**2 * plus, 37**2 * minus)


def notes_n9():      # integer formula of NOTES.md
    b = 512
    num = 6 * (b**103 - 1)
    assert num % 511 == 0
    return num // 511 - 182 + 511**2 * (4 * b**59 - b**57 - 468)


def notes_n10():
    b = 1024
    num = 1236 * b**204 - 13378
    assert num % 23 == 0
    return num // 23 + 23**2 * (973 * b**120 + 9 * b**175 - 5 * b**110 - 6 * b**119
                                - b**121 - 5 * b**108 - 5 * b**176)


rows = [  # transcribed from check.py: (k, d, a, r, {exp: coeff}, claimed D)
    (9, 511, 3072, -93008, {0: -468, 2: 2, 58: 10}, 388),
    (10, 23, 1236, -13378, {108: -5, 110: -5, 119: -6, 120: 973, 121: -1, 175: 9, 176: -5}, 769),
    (11, 37, 1364, 26476, {163: -1, 209: -5, 355: 1629, 357: 3, 358: 15, 359: 3,
                          360: 6, 361: 6, 362: -2, 363: 4, 364: 5, 365: 2, 366: -17,
                          367: -3, 368: -5, 369: 9, 371: -5, 372: -1}, 1500),
    (14, 16383, 7061504, -96234173, {1053: 1, 797: -1, 3271: -1, 3266: -1,
                                   3265: -1, 3260: -1, 3255: 1, 3250: 1, 3245: -1}, 11260),
    (15, 167, 9988, -364404, {583: -1, 3421: 1, 3426: 1, 3427: 1, 3425: -1,
                              6548: -1, 6547: 1, 6543: -1, 6538: 1}, 22208),
    (9, 511, 3072, -93008, {0: -468, 59: 4, 57: -1}, 388),
]


def row_root(k, d, a, r, terms):
    b = 2**k
    L = (b + 3) // 5
    num = a * b**(L - 1) + r
    exact = num % d == 0
    return num // d + d * d * sum(t * b**i for i, t in terms.items()), exact


def digits_pow2(x, k):
    """Base-2^k digits of x > 0, least significant first, via bit slicing."""
    s = bin(x)[2:]
    pad = (-len(s)) % k
    s = "0" * pad + s
    chunks = [int(s[i:i + k], 2) for i in range(0, len(s), k)]
    chunks.reverse()
    while chunks and chunks[-1] == 0:
        chunks.pop()
    return chunks


def score(k, n):
    b = 2**k
    sq, cu = digits_pow2(n * n, k), digits_pow2(n**3, k)
    bound = b ** ((b - 2) // 5 + 1)
    in_I = 0 <= n < bound and len(sq) + len(cu) == b
    D = len(set(sq) | set(cu))
    return len(sq), len(cu), in_I, D


def main():
    # self-test of the digit routine against divmod on small cases
    import random
    rnd = random.Random(1)
    for _ in range(200):
        k = rnd.randint(2, 16)
        x = rnd.getrandbits(rnd.randint(1, 400)) | 1
        y, ref = x, []
        while y:
            y, q = divmod(y, 2**k)
            ref.append(q)
        assert digits_pow2(x, k) == ref
    print("digit routine self-test ok")
    print("lean n9 == NOTES n9:", lean_n9() == notes_n9())
    print("lean n10 == NOTES n10:", lean_n10() == notes_n10())
    print("lean n9 == check.py row 7:", lean_n9() == row_root(*rows[5][:5])[0])
    print("lean second9 == check.py row 0:", lean_second9() == row_root(*rows[0][:5])[0])
    print("lean n10 == check.py row 1:", lean_n10() == row_root(*rows[1][:5])[0])
    print("lean n11 == check.py row 2:", lean_n11() == row_root(*rows[2][:5])[0])
    print("k d exact-seed len(n^2) len(n^3) inI D claimed 3b/4 D-3b/4")
    for k, d, a, r, terms, claimed in rows:
        n, ex = row_root(k, d, a, r, terms)
        s, c, ok, D = score(k, n)
        print(k, d, ex, s, c, ok, D, claimed, 3 * 2**k // 4, D - 3 * 2**k // 4, flush=True)


if __name__ == "__main__":
    main()
