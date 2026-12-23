#!/usr/bin/env python3
"""Numerical check of Theorem D's construction (P6-CONGRUENCE.md, section 4) at given bases.

For admissible b with K >= 13*32, every root class r: A = smallest integer >= b^theta0 (as in the proof),
u = (r - A - 3) mod m, n(w, R) = A b^K + u b^32 + w b^128 + R(b^3), R1 = {0,1,2}, R2 = {0,1,3}, w in {0, m}.
Checks: all four in I_b and in class r; the vector V = h(n(m,R1)) - h(n(0,R1)) - h(n(m,R2)) + h(n(0,R2)) equals
e_{b-9} + e_8 - e_{b-3} - e_2 - e_{b-6} - e_5 + 2 e_0 exactly.  Also checks the slot formula
h(n) = b e_0 + sum over slots of H~(values) for each of the four n (by recomputing the predicted histogram).
Usage: thmD_check.py b1 b2 ...
"""
import sys
from collections import Counter

sys.path.insert(0, __file__.rsplit('/', 1)[0] if '/' in __file__ else '.')
from mpart import interval, iroot_ceil  # exact interval of I_b

G = 32


def hist(n, b):
    h = Counter()
    for x in (n * n, n ** 3):
        while x:
            x, d = divmod(x, b)
            h[d] += 1
    return h


def htilde(v, b):
    h = Counter()
    while v:
        v, d = divmod(v, b)
        if d:
            h[d] += 1
            h[0] -= 1
    return h


def poly_pow(T, e):
    P = Counter({0: 1})
    for _ in range(e):
        Q = Counter()
        for i, x in P.items():
            for t in T:
                Q[i + t] += x
        P = Q
    return P


def predicted(b, A, u, w, T):
    from math import factorial
    h = Counter({0: b})
    for p in (2, 3):
        for al in range(p + 1):
            for be in range(p + 1 - al):
                for ga in range(p + 1 - al - be):
                    e = p - al - be - ga
                    c = factorial(p) // (factorial(al) * factorial(be) * factorial(ga) * factorial(e))
                    c *= A ** al * u ** be * w ** ga
                    if c == 0:
                        continue
                    for t, r in poly_pow(T, e).items():
                        h.update(htilde(c * r, b))
    return h


def main():
    for b in map(int, sys.argv[1:]):
        if b % 5 == 1 or b % 4 == 3:
            print(b, "not admissible")
            continue
        m = b - 1
        K = {2: (b - 2) // 5, 3: (b - 3) // 5, 4: (b - 4) // 5, 0: (b - 5) // 5}[b % 5]
        assert K >= 13 * G, "K too small"
        th = {2: (0, 1), 3: (1, 3), 4: (1, 2), 0: (2, 3)}[b % 5]  # theta0 = th[0]/th[1]
        A = iroot_ceil(b ** th[0], th[1]) if th[0] else 1
        lo, hi = interval(b)
        c = (b * (b - 1) // 2) % m
        roots = [r for r in range(m) if (r * r * (r + 1) - c) % m == 0]
        allok = True
        for r in roots:
            u = (r - A - 3) % m
            hs = {}
            for w in (0, m):
                for name, T in (("R1", (0, 1, 2)), ("R2", (0, 1, 3))):
                    n = A * b ** K + u * b ** G + w * b ** (4 * G) + sum(b ** (3 * t) for t in T)
                    assert lo <= n <= hi, "not in I_b"
                    assert (n - r) % m == 0 and (n * n * (n + 1) - b * (b - 1) // 2) % m == 0
                    h = hist(n, b)
                    hp = predicted(b, A, u, w, T)
                    if any(h[d] != hp[d] for d in set(h) | set(hp)):
                        allok = False
                        print("slot formula FAILS", b, r, w, name)
                    hs[(w, name)] = h
            V = Counter()
            for key, sgn in (((m, "R1"), 1), ((0, "R1"), -1), ((m, "R2"), -1), ((0, "R2"), 1)):
                for d, x in hs[key].items():
                    V[d] += sgn * x
            V = {d: x for d, x in V.items() if x}
            want = Counter({b - 9: 1, 8: 1, 0: 2})
            want.subtract({b - 3: 1, 2: 1, b - 6: 1, 5: 1})
            want = {d: x for d, x in want.items() if x}
            if V != want:
                allok = False
                print("V differs", b, r, V)
        print(f"b={b} K={K} A={A} roots={len(roots)} all_checks_ok={allok}")


if __name__ == "__main__":
    main()
