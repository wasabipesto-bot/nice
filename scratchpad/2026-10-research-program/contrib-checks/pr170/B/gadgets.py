# pr170 referee B: both gadgets built from the definition of the window and tested on every pair.
# W(x, y) = floor((xB + y)^3 / b^L) mod B with L = floor((b+3)/5), s = floor(L/2), B = b^s (record, C4-PROVE §1).
# Usage: python3 gadgets.py one DMAX | two DMAX | mut1 D | mut2 D | mut3 D
import sys
from math import gcd
from itertools import product


def params(b):
    L = (b + 3) // 5
    s = L // 2
    return L, s, L - 2 * s


def window_digits(b, L, s, x, y):
    B = b ** s
    n = x * B + y
    W = (n ** 3 // b ** L) % B
    out = []
    for _ in range(s):
        W, r = divmod(W, b)
        out.append(r)
    assert W == 0
    return out, n


def blen(b, m):
    k = 0
    while m:
        m //= b
        k += 1
    return k


def setup_one(d):
    c = 10 * d + 1
    while c % 3 == 0:
        c += 10
    b = 3 * c * c + 9
    return c, b


def gadget_one(d, u, v, spacing=2, cshift=0):
    c, b = setup_one(d)
    L, s, e = params(b)
    assert e == 1 and s == (b - 2) // 10 and L == 2 * s + 1
    B = b ** s
    P = sum(u[i] * b ** (s - 2 * d - 2 - spacing * i) for i in range(d))
    Y = sum(v[j] * b ** (2 * d + 2 + spacing * j) for j in range(d)) + (d - sum(v)) * b ** (4 * d + 2)
    f = b - 2 - sum(u) - c - d
    assert 0 <= f < b
    x = B + P + f * b ** (s - 8 * d - 8)
    y = (c + cshift) + Y
    return b, L, s, x, y


def run_one(dmax, spacing=2, cshift=0, side=True):
    bad = 0
    tot = 0
    for d in range(1, dmax + 1):
        vecs = list(product((0, 1), repeat=d))
        xs = set()
        cnt = 0
        for u in vecs:
            for v in vecs:
                b, L, s, x, y = gadget_one(d, u, v, spacing, cshift)
                B = b ** s
                assert B <= x < b * B and 0 <= y < B
                xs.add(x)
                dig, n = window_digits(b, L, s, x, y)
                D = sum(p * q for p, q in zip(u, v))
                hit = 1 in dig
                ok = (hit == (D > 0))
                if side:
                    ok = ok and dig[0] == (1 if D > 0 else 0)
                    ok = ok and all(t % 3 == 0 for t in dig[1:])
                    ok = ok and blen(b, n * n) + blen(b, n ** 3) == b        # lambda(n) = b
                    ok = ok and (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1) == 0
                    ok = ok and n < b ** L and gcd(n, b) == 1
                    ok = ok and (x % (b - 1)) == ((-setup_one(d)[0] - d) % (b - 1))
                bad += (not ok)
                cnt += 1
        inj = (len(xs) == len(vecs))
        bad += (not inj)
        tot += cnt
        print(f"one d={d} b={b} s={s} pairs={cnt} injective={inj} cumulative_bad={bad}", flush=True)
    print(f"one TOTAL pairs={tot} bad={bad}")


def gadget_two(d, u, coef_shift=0):
    s = 4 * d + 10
    b = 10 * s + 2
    L, s2, e = params(b)
    assert s2 == s and e == 1
    B = b ** s
    h = s // 2
    E = sum((i + 1 + coef_shift) * u[i] * b ** (h + i) for i in range(d))
    return b, L, s, B + 1 + E, b, E


def run_two(dmax, coef_shift=0):
    bad = 0
    tot = 0
    for d in range(1, dmax + 1):
        vecs = list(product((0, 1), repeat=d))
        wins = {}
        xs = set()
        for u in vecs:
            b, L, s, x, y, E = gadget_two(d, u, coef_shift)
            B = b ** s
            assert B <= x < b * B and 0 <= y < B
            xs.add(x)
            dig, n = window_digits(b, L, s, x, y)
            W = sum(t * b ** k for k, t in enumerate(dig))
            if coef_shift == 0 and W != B // b + 3 + 6 * E + 3 * b:
                bad += 1
            wins[u] = set(dig)
        cnt = 0
        for v in vecs:
            F = {6 * (i + 1) for i in range(d) if v[i]}
            for u in vecs:
                D = sum(p * q for p, q in zip(u, v))
                bad += ((len(wins[u] & F) > 0) != (D > 0))
                cnt += 1
        inj = (len(xs) == len(vecs))
        bad += (not inj)
        tot += cnt
        print(f"two d={d} b={b} s={s} pairs={cnt} injective={inj} cumulative_bad={bad}", flush=True)
    print(f"two TOTAL pairs={tot} bad={bad}")


if __name__ == "__main__":
    mode, D = sys.argv[1], int(sys.argv[2])
    if mode == "one":
        run_one(D)
    elif mode == "two":
        run_two(D)
    elif mode == "mut1":          # spacing one between vector positions
        run_one(D, spacing=1, side=False)
    elif mode == "mut2":          # c - 1 in the suffix: constant coefficient below b, no carry
        run_one(D, cshift=-1, side=False)
    elif mode == "mut3":          # coefficients i+2 in E against the mask 6(i+1)
        run_two(D, coef_shift=1)
