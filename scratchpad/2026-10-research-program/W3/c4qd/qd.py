#!/usr/bin/env python3
"""C4QD checks (run on the M4 only).

  qd.py lemmaD b P            Lemma D (suffix digits of Proposition F's family) and the P = 3 lag, random eta
  qd.py lemmaX b              Lemma X2 (prefix square list = digits of P^(3s) j^2), Proposition F, P = 3, e = 0, s even
  qd.py tree b P [dmax]       exact count of eta mod P^d with the 2d low digits of y^2, y^3 distinct (y = Q^gamma eta)
                              against the model P^d (b)_(2d) / b^(2d); also the forced level-0 classes
Definitions as in W3/C4-Q.md section 1 and Proposition F (pinned L, s, e)."""
import sys, random
from math import gcd

def params(b):
    L = (b + 3) // 5; s = L // 2; e = L - 2 * s
    return L, s, e

def propF(b, P):
    L, s, e = params(b)
    Q = b // P
    assert P * Q == b and gcd(P, Q) == 1
    g = (s + e) // 2; h = s + e - g; gam = -(-(2 * s + e - g) // 2)
    Mx = P ** (2 * s + e) * Q ** g; My = Q ** gam
    return L, s, e, Q, g, h, gam, Mx, My

def digits(n, b, k):
    out = []
    for _ in range(k):
        out.append(n % b); n //= b
    return out  # low first

def alldigits_top(n, b):
    out = []
    while n:
        out.append(n % b); n //= b
    return out[::-1]

def commonTop(b, u, v, k):
    du, dv = alldigits_top(u, b), alldigits_top(v, b)
    if len(du) != len(dv):
        return []
    out = []
    for a, c in zip(du, dv):
        if a != c or len(out) == k:
            break
        out.append(a)
    return out

def lemmaD(b, P, trials=3000):
    L, s, e, Q, g, h, gam, Mx, My = propF(b, P)
    bad = 0; lagbad = 0
    rnd = random.Random(1)
    for _ in range(trials):
        eta = rnd.randrange(1, P ** s * Q ** (s - gam))
        y = My * eta
        for j, (pw, name) in enumerate(((2, 'sq'), (3, 'cu'))):
            N = y ** pw
            dl = digits(N, b, s)
            for k in range(s):
                Qinv = pow(Q, -(k + 1), P ** (k + 1))
                m = (N * Qinv) % P ** (k + 1)
                if dl[k] != (Q * m) // P ** k:
                    bad += 1
        if P == 3:
            # cube digit k depends only on eta mod 3^k (k >= 1): change digit k of eta
            k = rnd.randrange(1, s)
            eta2 = eta + 3 ** k * rnd.randrange(1, 3)
            d1 = digits((My * eta) ** 3, b, s); d2 = digits((My * eta2) ** 3, b, s)
            if d1[k] != d2[k]:
                lagbad += 1
    # level 0: digit0(y^2) == digit0(y^3) iff y^2 (y-1) = 0 mod P
    forced = sum(1 for r in range(P) if (pow(r, 2, P) * (r - 1)) % P != 0 and (My * r) % P == r * (My % P) % P)
    print(f"lemmaD b={b} P={P} Q={Q} s={s} e={e} gamma={gam}: digit-formula failures {bad} of {trials*2*s};"
          f" P=3 lag failures {lagbad}; residues y mod P with digit0(y^2) != digit0(y^3): "
          f"{[r for r in range(P) if (r*r*(r-1)) % P != 0]}")

def lemmaX(b, trials=3000):
    P = 3
    L, s, e, Q, g, h, gam, Mx, My = propF(b, P)
    assert e == 0 and s % 2 == 0
    B = b ** s; U = b ** (s + e)
    jlo = -(-(U // b) // Mx); jhi = (B - 1) // 2 // Mx
    rnd = random.Random(2); bad = 0; n = 0; short = 0
    for _ in range(trials):
        j = rnd.randrange(jlo, jhi + 1)
        x = Mx * j
        assert U // b <= x <= (B - 1) // 2
        N = P ** (3 * s) * j * j
        D2 = commonTop(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
        dn = alldigits_top(N, b)
        if len(dn) < s:
            short += 1
        n += 1
        if D2 != dn[:s] and len(dn) == s:
            bad += 1
    print(f"lemmaX b={b} s={s}: j in [{jlo},{jhi}] ({jhi-jlo+1} values); D-square == digits(27^s j^2) failures {bad} "
          f"of {n - short} (with len = s); {short} samples with len(N) < s")

def tree(b, P, dmax=None):
    L, s, e, Q, g, h, gam, Mx, My = propF(b, P)
    if dmax is None:
        dmax = s
    counts = [0] * (dmax + 1)
    counts[0] = 1
    # DFS over eta mod P^d; node = (d, eta representative, used digit set)
    stack = [(0, 0)]
    while stack:
        d, eta = stack.pop()
        if d == dmax:
            continue
        for t in range(P):
            et = eta + t * P ** d
            y = My * et
            d2 = digits(y * y, b, d + 1); d3 = digits(y * y * y, b, d + 1)
            labs = d2 + d3
            if len(set(labs)) == 2 * (d + 1):
                counts[d + 1] += 1
                stack.append((d + 1, et))
    out = []
    for d in range(1, dmax + 1):
        model = P ** d
        for i in range(2 * d):
            model = model * (b - i) / b
        out.append(f"d={d}: {counts[d]} (model {model:.4g}, ratio {counts[d]/model if model else 0:.3f})")
    print(f"tree b={b} P={P} Q={Q} s={s} e={e} gamma={gam}:")
    print("  " + "\n  ".join(out))

def lin(b, P, trials=400):
    """Lemma BL: for K <= k <= min(2K-1, s-1), f_k(eta0 + P^K t) - f_k(eta0) = t * slope_k mod 1, slope rational."""
    from fractions import Fraction as Fr
    L, s, e, Q, g, h, gam, Mx, My = propF(b, P)
    rnd = random.Random(3); bad = 0; n = 0
    for _ in range(trials):
        K = rnd.randrange(1, max(2, s // 2 + 1))
        eta0 = rnd.randrange(P ** K)
        y0 = My * eta0
        for pw in (2, 3):
            for k in range(K, min(2 * K, s)):
                Qb = pow(Q, -(k + 1), P ** (k + 1))
                f = lambda y: Fr((Qb * y ** pw) % P ** (k + 1), P ** (k + 1))
                slope = Fr((pw * Qb * y0 ** (pw - 1) * My) % P ** (k + 1 - K), P ** (k + 1 - K))
                for t in (1, 2, rnd.randrange(P ** K)):
                    y = My * (eta0 + P ** K * t)
                    n += 1
                    if (f(y) - f(y0) - t * slope) % 1 != 0:
                        bad += 1
    print(f"lin b={b} P={P} s={s}: block-linearity failures {bad} of {n}")

if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'lin':
        lin(int(sys.argv[2]), int(sys.argv[3]))
    if cmd == 'lemmaD':
        lemmaD(int(sys.argv[2]), int(sys.argv[3]))
    elif cmd == 'lemmaX':
        lemmaX(int(sys.argv[2]))
    elif cmd == 'tree':
        tree(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]) if len(sys.argv) > 4 else None)
