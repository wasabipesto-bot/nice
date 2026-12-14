# Advisor turn-2 involution experiment, code copied verbatim from its answer (section 2.4).

from random import Random
from math import gcd

FACTORS = {
    9:  [7],
    10: [3, 11, 31],
    11: [23],
    14: [3, 43, 127],
    15: [7, 31, 151],
}


def fifth_root_floor(x):
    lo, hi = 0, 1
    while hi**5 <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**5 <= x:
            lo = mid
        else:
            hi = mid
    return lo


def involution(p, d):
    # a = -1 mod d, +1 mod m
    m = p // d
    assert gcd(d, m) == 1
    a = 1 + m * ((-2 * pow(m, -1, d)) % d)
    a %= p
    assert a*a % p == 1
    return a


def digit_set(x, k):
    length = (x.bit_length() + k - 1) // k
    mask = (1 << k) - 1
    data = x.to_bytes((x.bit_length() + 7) // 8, 'little')

    s = set()
    acc = bits = count = 0

    for byte in data:
        acc |= byte << bits
        bits += 8
        while bits >= k and count < length:
            s.add(acc & mask)
            acc >>= k
            bits -= k
            count += 1

    if count < length:
        s.add(acc)

    return s, length


def parameters(k, a, A, B):
    b = 1 << k
    p = b - 1
    L = (b + 3) // 5
    E = L - 3

    q = (a*a - 1) // p
    inv = pow(2*a, -1, p)

    h = ((A-q)*inv) % p
    d0 = ((B+q)*inv) % p

    exponent = {1: 1, 2: 3, 3: 2}[k % 4]
    U = fifth_root_floor(b**exponent)

    return E, h, d0, U


def make_root(k, a, A, B, J, T):
    b = 1 << k
    p = b - 1
    E, h, d0, U = parameters(k, a, A, B)

    H = h + p*J + p*p*U
    t = d0 + p*T
    bE = 1 << (k*E)

    n = H*bE + a*((bE-1)//p) + t
    return n


def precarry(k, a, A, B):
    # J=T=0 suffices for individual string multiplicities.
    b = 1 << k
    p = b - 1
    M = p**3
    E, h, d0, U = parameters(k, a, A, B)

    alpha = a + p*h
    beta = -a + p*d0

    W = [
        pow(alpha, 3, M),
        (pow(alpha, 3, M)*pow(b, E, M)
         + 3*alpha*alpha*beta) % M,
        (-beta**3 * pow(b, -E, M)) % M,
    ]

    ratios = []

    for w in W:
        S = set()
        for r in range(E):
            S.add(w // (p*p))
            w = (w*b) % M
        ratios.append(len(S)/E)

    return ratios


def experiment(k, trials=64):
    b = 1 << k
    p = b - 1
    L = (b + 3) // 5

    A = p // 10
    B = 3*p // 5

    for d in FACTORS[k]:
        a0 = involution(p, d)

        for a in (a0, p-a0):
            rng = Random(100000*k + a)

            ratios = precarry(k, a, A, B)
            scores = []
            cube_scores = []
            square_scores = []
            best = None

            for _ in range(trials):
                J = rng.randrange(p)
                T = rng.randrange(p)
                n = make_root(k, a, A, B, J, T)

                x = n*n
                S, ls = digit_set(x, k)
                C, lc = digit_set(x*n, k)

                assert (n.bit_length()+k-1)//k == L
                assert ls + lc == b

                D = len(S | C)
                scores.append(D/b)
                cube_scores.append(len(C)/b)
                square_scores.append(len(S)/b)

                if best is None or D > best[0]:
                    best = (D, J, T)

            print(
                "k", k, "d", d, "a", a,
                "precarry", [round(x, 5) for x in ratios],
                "square", round(sum(square_scores)/trials, 5),
                "cube", round(sum(cube_scores)/trials, 5),
                "mean", round(sum(scores)/trials, 5),
                "best", round(best[0]/b, 5),
                "J,T", best[1:],
            )


for k in (9, 10, 11, 14, 15):
    experiment(k)
