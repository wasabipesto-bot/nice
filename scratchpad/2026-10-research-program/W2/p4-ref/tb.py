"""Referee check of (TB) (W2/P4-SINGLE-LABELS.md section 6): on how many full level-h blocks is the digit at the
band position p = (e, eL - h) (just below T_det(h), which starts at level eL - h + 1, hence inside Theta(h) for
every kappa >= 0) constant?  If constant (= w0) on a fibre, (TB) at (p, w0) cannot hold with an absolute C (see
REFEREE-P4.md).  Also checks (e, eL - h - 1) and (e, eL - h - 2).  Random full blocks of I_b, big integers."""
import math, random
random.seed(20261223)

def icbrt(x):
    if x < 2: return x
    r = 1 << ((x.bit_length() + 2) // 3)
    while True:
        y = (2 * r + x // (r * r)) // 3
        if y >= r: break
        r = y
    while r ** 3 > x: r -= 1
    while (r + 1) ** 3 <= x: r += 1
    return r

def croot(x, e):
    r = math.isqrt(x) if e == 2 else icbrt(x)
    return r if r ** e == x else r + 1

def interval(b):
    L = (b + 3) // 5; tau = (b + 3) % 5; P = b ** (L - 1)
    pts = [P, croot(b ** (3 * L - 2), 3), croot(b ** (2 * L - 1), 2), croot(b ** (3 * L - 1), 3), b ** L]
    return pts[tau], pts[tau + 1], L, tau

for b in [1002, 1003, 1004, 1005]:
    A, B, L, tau = interval(b)
    for h in [20, 60]:
        m = L - 1 - h; size = b ** m
        H0 = -(-A // size); H1 = B // size          # full blocks H in [H0, H1)
        res = {}
        for _ in range(400):
            H = random.randrange(H0, H1); lo = H * size; hi = lo + size - 1
            for e in (2, 3):
                for d in (0, 1, 2):
                    t = e * L - h - d
                    c = (lo ** e // b ** t) % b == (hi ** e // b ** t) % b and (hi ** e // b ** t) - (lo ** e // b ** t) < b
                    res[(e, d)] = res.get((e, d), 0) + c
        print(f"b={b} (mod 5={b%5}, tau={tau}) h={h}: fraction of 400 random full level-h blocks on which digit (e, eL-h-d) is constant: "
              + ", ".join(f"e={e},d={d}: {res[(e,d)]/400:.3f}" for e in (2, 3) for d in (0, 1, 2)))
