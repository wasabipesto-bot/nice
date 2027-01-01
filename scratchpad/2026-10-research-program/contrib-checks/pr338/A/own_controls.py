# Referee A, PR 338: own controls, written from the Lean definitions (not from check.py). Exact arithmetic only.
from fractions import Fraction as Fr
from math import floor, ceil
import sys

def letter(b, k, u):            # Lumen.Endpoint.letter: floor(b^(k+1) u) - b floor(b^k u)
    return floor(b**(k+1) * u) - b * floor(b**k * u)

def written(b, s, t):           # Lumen.UniformTransfer.written b s t j, j < 2s
    return [letter(b, s - 1 - j // 2, t**2 if j % 2 == 0 else t**3) for j in range(2 * s)]

def event(b, s, Z, t):
    w = written(b, s, t)
    return len(set(w)) == 2 * s and all(a in Z for a in w)

def nat_digits_msd(b, n):       # (Nat.digits b n).reverse
    out = []
    while n:
        n, r = divmod(n, b); out.append(r)
    return out[::-1]

def left_word(b, x, s):         # Lumen.Full.leftWord
    B = b**s
    return nat_digits_msd(b, (x * B)**2)[:s] + nat_digits_msd(b, (x * B)**3)[:s]

def low_digits(b, n, s): return [n // b**i % b for i in range(s)]
def low(b, y, s): return low_digits(b, y**2, s) + low_digits(b, y**3, s)
def win(b, Q, s, eta, h):
    start = (Q**s * eta)**3 // b**(2 * s)
    return low_digits(b, start + Q**s * (3 * eta**2) * h, s)

def wide(N, xi):                # Finset.Ico ceil(N/2 - xi) ceil(199N/200 - xi)
    return list(range(ceil(N / 2 - xi), ceil(Fr(199, 200) * N - xi)))

def origin(p, b, s, h, r):      # least a < D, a = p^s h mod p^(2s), a = r mod b-1
    M, D = p**(2 * s), (b - 1) * p**(2 * s)
    c = [a for a in range(p**s * h, D, M) if a % (b - 1) == r]
    assert len(c) == 1
    return c[0]

def row(p, b, s, h, r, E, W, x):
    M, B = p**(2 * s), b**s
    lw = left_word(b, x, s)
    return (x >= p**s * h and (x - p**s * h) % M == 0 and B <= 2 * x and x < B and (x - r) % (b - 1) == 0
            and len(set(lw)) == len(lw) and not (set(lw) & E) and not (set(lw) & W))

def case(p, Q, st):
    b = p * Q; s = b // 10; assert b == 10 * s
    B, P, M, D = b**s, p**s, p**(2 * s), (b - 1) * p**(2 * s)
    N = Fr(B, D)
    band = [x for x in range(B) if B <= 2 * x and 200 * x < 199 * B]
    for x in band:                           # GRPlaces: lengths 2sk, top digits = letters
        t = Fr(x, B)
        for k in (2, 3):
            assert len(nat_digits_msd(b, (x * B)**k)) == 2 * s * k
        lw = left_word(b, x, s)
        assert lw == [letter(b, j, t**2) for j in range(s)] + [letter(b, j, t**3) for j in range(s)]
        assert sorted(lw) == sorted(written(b, s, t))
    lifted = {}
    byres = {}
    for x in band: byres.setdefault((x % M, x % (b - 1)), []).append(x)
    for h in range(P):
        for r in range(b - 1):
            a = origin(p, b, s, h, r); xi = Fr(a, D)
            js = wide(N, xi)
            xs = []
            for j in js:
                assert j >= 0
                x = a + D * j
                assert Fr(j) / 1 + xi == Fr(x, D) and (j + xi) / N == Fr(x, B)
                t = (j + xi) / N
                assert Fr(1, 2) <= t < Fr(199, 200)
                xs.append(x)
                st['samples'] += 1
                st['left_equal'] += t == Fr(1, 2)
                w = written(b, s, t)
                st['zero'] += 0 in w
                st['repeat'] += len(set(w)) < 2 * s
                lw = left_word(b, x, s)
                st['reverse_differs'] += [d for k in (0, 1) for d in lw[k*s:(k+1)*s][::-1]] != lw
            # right edge: is the first excluded index exactly at 199/200?
            stop = ceil(Fr(199, 200) * N - xi)
            st['right_equal'] += (stop + xi) / N == Fr(199, 200)
            direct = byres.get((P * h, r), [])  # band is increasing
            assert direct == xs, (p, Q, h, r)       # bijection, both directions
            assert len(set(xs)) == len(js)           # injective
            lifted[(h, r)] = xs
            st['shifts_nonempty'] += bool(h and xs)
        for r in range(b - 1):
            st['succ_residue_differs'] += lifted[(h, (r + 1) % (b - 1))] != lifted[(h, r)]
    for h in range(P):
        for eta in range(P):
            y = Q**s * eta
            r = (-y) % (b - 1)
            E, W = set(low(b, y, s)), set(win(b, Q, s, eta, h))
            assert len(E) <= 2 * s and len(W) <= s
            Z = set(range(b)) - (E | W); assert len(Z) >= 7 * s
            a = origin(p, b, s, h, r); xi = Fr(a, D)
            good = [j for j in wide(N, xi) if event(b, s, Z, (j + xi) / N)]
            rows = [x for x in range(P * h, B, M) if row(p, b, s, h, r, E, W, x)]  # other x fail row's first clause
            assert [a + D * j for j in good] == rows, (p, Q, h, eta)
            st['mask_tests'] += 1
            st['overlap_nonempty_grid'] += bool(E & W) and bool(lifted[(h, r)])
            st['success'] += len(good)
            st['success_nonzero_h'] += len(good) if h else 0

if __name__ == '__main__':
    st = {k: 0 for k in ['samples', 'left_equal', 'right_equal', 'zero', 'repeat', 'reverse_differs',
                         'succ_residue_differs', 'shifts_nonempty', 'mask_tests', 'overlap_nonempty_grid',
                         'success', 'success_nonzero_h']}
    for p, Q in [(2, 5), (5, 2), (2, 10), (5, 4), (2, 15), (3, 10)]:
        case(p, Q, st)
        print(p, Q, dict(st)); sys.stdout.flush()
    print('FINAL', st)
