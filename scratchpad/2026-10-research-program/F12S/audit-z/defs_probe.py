# Role Z (statement audit of conj12s): the Lean definitions of F12S/sketch/Design.lean transcribed literally
# (natural-number truncation included), with J and K computed as maxima WITHOUT assuming monotonicity, compared
# against referee C's ends_small.out (pr104/C) and the C12.15 kill test. Standard library only.
import sys
from math import gcd

def dig(b, y, i):
    return y // b ** i % b

def low_ok(b, x, v):
    # exists y, z < b^v with b^v | y m^2 - x^2 and b^v | z m^3 + x^3 (m = b - 1 a b-adic unit: unique y, z)
    mod = b ** v
    m = b - 1
    if mod == 1:
        y = z = 0
    else:
        y = (x * x * pow(m * m, -1, mod)) % mod
        z = (-(x ** 3) * pow(m ** 3, -1, mod)) % mod
    lst = [dig(b, y, i) for i in range(v)] + [dig(b, z, i) for i in range(v)]
    return len(set(lst)) == len(lst)

def frac_dig(b, p, q, j):
    return b ** j * p // q % b

def lead0(b, p, q):
    if q <= b * p: return 0
    if q <= b ** 2 * p: return 1
    return 2

def nsub(a, c):
    return a - c if a > c else 0

def high_ok(b, x, u):
    m = b - 1
    p2, q2, p3, q3 = x * x, m * m, x ** 3, m ** 3
    l2 = [frac_dig(b, p2, q2, j) for j in range(lead0(b, p2, q2) + 1, nsub(u, 2))]
    l3 = [frac_dig(b, p3, q3, j) for j in range(lead0(b, p3, q3) + 1, nsub(u, 3))]
    lst = l2 + l3
    return len(set(lst)) == len(lst)

def Lw(b):
    return (b + 4) // 5

def J(b, x):
    return max(v for v in range(0, Lw(b)) if low_ok(b, x, v))     # v <= Lw b - 1

def K(b, x):
    ks = [u for u in range(0, Lw(b)) if high_ok(b, x, u)]
    return max([7] + ks)

def nonmono(b, x):
    # report whether LowOK / HighOK fail to be downward closed (would make "exists a length >= E" differ from "max >= E")
    lo = [low_ok(b, x, v) for v in range(Lw(b))]
    hi = [high_ok(b, x, u) for u in range(Lw(b))]
    bad = lambda s: any((not s[i]) and s[i + 1] for i in range(len(s) - 1))
    return bad(lo), bad(hi)

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'small':
        want = {}
        for ln in open(sys.argv[2]):
            p = ln.split()
            if len(p) == 4:
                want[(int(p[0]), int(p[1]))] = (int(p[2]), int(p[3]))
        mism = 0; nm = 0
        for (m, x), (j, k) in sorted(want.items()):
            b = m + 1
            got = (J(b, x), K(b, x))
            if got != (j, k):
                mism += 1
                if mism <= 10: print('MISMATCH', m, x, 'lean', got, 'brute', (j, k))
            a, c = nonmono(b, x)
            if a or c: nm += 1
        print('pairs', len(want), 'mismatches', mism, 'non-monotone digits', nm)
    elif mode == 'k3':
        # C12.15 kill test: M = 619 fails (x' = 477, K = 244 >= 242), M = 631 holds for every class digit
        for M in (619, 631):
            m = 3 * M; b = m + 1
            U = (13 * m + 99) // 100
            worst = []
            for xp in range(1, M):
                if (3 * xp ** 3 - 1) % M == 0 or (3 * xp ** 3 + 1) % M == 0:
                    x = 3 * xp
                    worst.append((max(J(b, x), K(b, x)), xp, J(b, x), K(b, x)))
            worst.sort(reverse=True)
            print('M', M, 'U', U, 'class digits', len(worst), 'top', worst[:3],
                  'violations (end >= U)', sum(1 for w in worst if w[0] >= U))
    elif mode == 'ends':
        # endpoints x = 0 and x = m at a few bases
        for b in map(int, sys.argv[2:]):
            m = b - 1
            print('b', b, 'J(0)', J(b, 0), 'K(0)', K(b, 0), 'J(m)', J(b, m), 'K(m)', K(b, m),
                  'raw K(m)', max([u for u in range(Lw(b)) if high_ok(b, m, u)]))
