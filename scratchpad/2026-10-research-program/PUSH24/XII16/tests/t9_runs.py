#!/usr/bin/env python3
"""XII-16 test T9: Proposition 7 / Theorem B' on REAL digits of real bases above the threshold of Theorem L0
(m between 1.1*10^10 and 10^12), in the range of large divisors, by exact cube digits.

For a base m + 1 with m = G*P1*P2 (balanced), G*p1*P, G*P^2 and for real slow digits x (2, 3, 4, m-1, m-2, m-3, m-4;
real class digits of (3;1;9), (4;1;16), (7;1;49), (9;2;27) built from cube roots; unit digits with x^3 = +-tau/q), the
longest run of consecutive positions on which the cube digit Z is injective is measured, starting at k = -1 downwards
(the low end: this run length is >= J(x)), at k = 2 upwards (>= K(x) - 6), and at two random places.  The wall bound
B = law_Bp(m, x, Q) (minimum over the divisors D of m) must be >= each run (Proposition 7: no injective run longer
than B anywhere).  Runs are cut at CAP positions; a run that reaches CAP with B > CAP is 'undecided', not a failure.
usage: t9_runs.py NM SEED CAP"""
import sys, random, math
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

NM, seed, CAP = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
random.seed(seed)


def rp(lo, hi):
    while True:
        p = random.randrange(lo, hi) | 1
        if p % 3 == 2 and p % 5 and is_prime(p):
            return p


def run_len(b, X, k0, step, cap):
    seen = set()
    k = k0
    n = 0
    while n < cap:
        z = Z(b, X, k)
        if z in seen:
            return n
        seen.add(z)
        n += 1
        k += step
    return n


def mk(*parts):
    f = {}
    for n in parts:
        for p, e in (factor(n) if n < 10 ** 6 else {n: 1}).items():
            f[p] = f.get(p, 0) + e
    return f


tot = und = 0
bad = []
worst = (0, None)
shapes = []
for i in range(NM):
    G = random.choice([3, 4, 7, 8, 9, 12, 1, 28, 36])
    P1 = rp(40000, 120000)
    P2 = rp(max(P1, 12 * 10 ** 9 // (G * P1)), 3 * max(P1, 12 * 10 ** 9 // (G * P1)))
    shapes.append(('G.P1.P2', mk(G, P1, P2)))
    p1 = random.choice([1013, 5003, 20021])
    shapes.append(('G.p1.P', mk(G, p1, rp(12 * 10 ** 9 // (G * p1), 40 * 10 ** 9 // (G * p1)))))
    Pq = rp(math.isqrt(12 * 10 ** 9 // G) + 1, 2 * math.isqrt(12 * 10 ** 9 // G))
    shapes.append(('G.P^2', mk(G, Pq, Pq)))
for shape, fac in shapes:
    m = set_divisors(fac)
    b = m + 1
    digs = []       # (x, Q, label)
    for x, lab in ((2, '2'), (3, '3'), (4, '4'), (m - 1, 'm-1'), (m - 2, 'm-2'), (m - 3, 'm-3'), (m - 4, 'm-4')):
        digs.append((x, 1, lab))
    # real class digits from cube roots (all odd prime factors of the cofactor are 2 mod 3 or small)
    try:
        if m % 3 == 0 and m % 9 != 0:                     # (3;1;9): x = 3x', 3 x'^3 = +-1 (mod M), M = m/3
            M = m // 3
            fM = {p: e for p, e in fac.items()}
            fM[3] -= 1
            if fM[3] == 0: del fM[3]
            if math.gcd(3, M) == 1:
                xp = cuberoot_mod(pow(3, -1, M), fM)
                if xp: digs.append((3 * xp % m, 1, '(3;1;9)'))
        if m % 4 == 0 and m % 8 != 0:                     # (4;1;16): x = 4y, 4 y^3 = +-1 (mod M), M = m/4
            M = m // 4
            fM = {p: e for p, e in fac.items() if p != 2}
            y = cuberoot_mod(pow(4, -1, M), fM)
            if y: digs.append((4 * y % m, 1, '(4;1;16)'))
        if m % 7 == 0 and m % 49 != 0 and m % 2 == 1:     # (7;1;49): x = 7x', 7 x'^3 = +-1 (mod M), M = m/7
            M = m // 7
            fM = {p: e for p, e in fac.items() if p != 7}
            xp = cuberoot_mod(pow(7, -1, M), fM)
            if xp: digs.append((7 * xp % m, 1, '(7;1;49)'))
        if m % 9 == 0 and m % 27 != 0 and m % 2 == 1:     # (9;2;27): x = 3x', 2 x'^3 = 1 (mod 3M), M = m/9
            M = m // 9
            fM = {p: e for p, e in fac.items() if p != 3}
            fM[3] = 1
            xp = cuberoot_mod(pow(2, -1, 3 * M), fM)
            if xp: digs.append((3 * xp % m, 2, '(9;2;27)'))
        f2 = {p: e for p, e in fac.items()}
        if all(p % 3 == 2 or p in (3, 7) for p in fac) and m % 2 == 1 and m % 3 != 0:
            for q, tau in ((2, 1), (1, 5), (3, -2)):
                if math.gcd(q * tau, m) == 1:
                    xu = cuberoot_mod(tau * pow(q, -1, m) % m, f2)
                    if xu: digs.append((xu, q, 'unit q=%d tau=%d' % (q, tau)))
    except ValueError:
        pass
    for x, Q, lab in digs:
        X = x ** 3
        if centred(Q * X, m) == 0:
            continue
        lb = law_Bp(m, x, Q)
        if lb is None:
            continue
        B, desc = lb
        cap = min(CAP, int(B) + 50)
        starts = [(-1, -1), (2, 1), (random.randrange(-m, m), 1), (random.randrange(-m, m), -1)]
        for k0, st in starts:
            n = run_len(b, X, k0, st, cap)
            tot += 1
            if n > B:
                bad.append((shape, m, x, Q, lab, k0, st, n, float(B), desc))
            elif n >= cap and B > cap:
                und += 1
            if n < cap and n / float(B) > worst[0]:
                worst = (n / float(B), (shape, m, lab, k0, n, float(B), desc))
print("runs measured:", tot, " undecided (cut at CAP):", und, " FAILURES (run longer than the wall bound):", len(bad))
for f in bad[:20]:
    print("  FAIL", f)
print("largest run/bound among the decided runs:", worst)
