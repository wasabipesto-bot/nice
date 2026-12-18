"""Validate cert.c digit formulas against big-integer definitions, and the cube-root lifting against brute force.
Run on the M4 in the work directory (needs ./cert)."""
import random
import subprocess as sp
import sys


def run(args):
    return sp.run(['./cert'] + [str(a) for a in args], capture_output=True, text=True, check=True).stdout.split()


def defs(m, x, J):
    b = m + 1
    X = x**3
    hc = [(b * (pow(b, j - 1, m**3) * X % m**3)) // m**3 for j in range(1, J + 1)]  # digit j>=1 of (x/m)^3
    hs = [(b * (pow(b, j - 1, m**2) * x * x % m**2)) // m**2 for j in range(1, J + 1)]
    bj = b**J
    Nc = (-X * pow(m**3, -1, bj)) % bj
    lc = [(Nc // b**j) % b for j in range(J)]  # digit j>=0 of b-adic -X/m^3
    Ns = (x * x * pow(m * m, -1, bj)) % bj
    ls = [(Ns // b**j) % b for j in range(J)]  # digit j of b-adic x^2/m^2
    return hc, hs, lc, ls


def check_digits(m, xs, J):
    bad = 0
    for x in xs:
        hc, hs, lc, ls = defs(m, x, J)
        c_hi = list(map(int, run(['D', m, x, 'c', 0] + [j - 1 for j in range(1, J + 1)])))
        s_hi = list(map(int, run(['D', m, x, 's', 0] + list(range(1, J + 1)))))
        c_lo = list(map(int, run(['D', m, x, 'c', 1] + [-j - 1 for j in range(J)])))
        s_lo = list(map(int, run(['D', m, x, 's', 1] + list(range(2, J)))))
        bad += (c_hi != hc) + (s_hi != hs) + (c_lo != lc) + (s_lo != ls[2:])
        if (c_hi != hc) or (s_hi != hs) or (c_lo != lc) or (s_lo != ls[2:]):
            print('MISMATCH', m, x, c_hi != hc, s_hi != hs, c_lo != lc, s_lo != ls[2:])
    return bad


def check_roots(m, i, e):
    got = list(map(int, run(['R', m, e])))
    want = []
    for y in range(1, m):
        if e * y >= m:
            break
        if y % 3 == 0:
            continue
        if y % 2 == 0 and not (e == 2 and i == 3):
            continue
        want.append(e * y)
    return got == sorted(want), len(got)


def main():
    rnd = random.Random(62)
    tot = 0
    nb = 0
    for (i, j) in [(3, 3), (4, 3), (3, 4), (5, 5), (8, 3), (3, 7), (6, 6)]:
        m = 2**i * 3**j
        xs = list(range(1, m)) if m <= 300 else [rnd.randrange(1, m) for _ in range(40)]
        xs += [1, 2, 3, m - 1, m // 2, m // 3, m // 2 + 1]
        xs = [x for x in xs if 0 < x < m]
        tot += len(xs)
        nb += check_digits(m, xs, 30)
    # larger bases, longer positions
    for (i, j) in [(10, 9), (5, 12), (20, 3), (30, 15)]:
        m = 2**i * 3**j
        xs = [rnd.randrange(1, m) for _ in range(10)]
        tot += len(xs)
        nb += check_digits(m, xs, 25)
    print('digit validation: digits tested', tot, 'mismatching sequences', nb)
    for (i, j) in [(3, 3), (4, 3), (3, 4), (5, 5), (8, 3), (3, 7), (6, 6), (3, 9), (7, 4)]:
        m = 2**i * 3**j
        for e in (1, 2, 3):
            ok, n = check_roots(m, i, e)
            print('roots', i, j, m, 'e', e, 'ok' if ok else 'FAIL', n)


if __name__ == '__main__':
    main()
