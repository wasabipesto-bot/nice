#!/usr/bin/env python3
"""Referee C, PR4 (c12-effective): block generator for two-run words.  Own code, standard library only.

For a word n = [a]^u [c]^v in base b (m = b-1, L = u+v, any u, v >= 1; no niceness assumed) this
 * expands (m n)^p = (a b^L + (c-a) b^v - c)^p = sum_e Z_e b^e, p = 2, 3, all potential exponents kept;
 * on every interval [E_i, E_{i+1}) between successive junctions, positions k >= E_i + p + 1, computes the
   exact integer x_k = m^p * {F_p(k)/m}  (formula (1) of PROOF.md), i.e.
       p=2:  x_k = ( m (U-(k+1)X) + X ) mod m^2
       p=3:  x_k = ( m^2 P(k) + m (U-(k+1)X) + X ) mod m^3,  P(k) = sum_{e>k} Z_e C(e-k-1,2),
   and the label d_k = floor(b x_k / m^p);
 * (option --verify) compares d_k with the true digit of n^p (big integers) at every position with x_k != 0,
   and checks that at x_k = 0 the true digit is 0 or m;
 * writes the blocks for modes.c.

Output file format (text):
  W b a c u v
  per block:  B kind p lo hi X N q tau g nsub   (kind Q = quadratic cube block, L = linear block;
                                                 q,tau = least max(q,|tau|) with qX = tau mod m, tau != 0, or 0 0;
                                                 g = gcd(X,m))
              then N lines: k x_k
"""
import sys
from math import gcd


def expand(b, a, c, u, v, p):
    L = u + v
    base = [(L, a), (v, c - a), (0, -c)]
    co = {0: 1}
    for _ in range(p):
        new = {}
        for e1, z1 in co.items():
            for e2, z2 in base:
                new[e1 + e2] = new.get(e1 + e2, 0) + z1 * z2
        co = new
    return co


def digits_of(n, b):
    out = []
    while n:
        n, d = divmod(n, b)
        out.append(d)
    return out


def mods(x, m):
    x %= m
    return x - m if 2 * x > m else x


def min_relation(X, m):
    """least K = max(q,|tau|) with q X = tau (mod m), q >= 1, tau != 0 (signed least remainder)."""
    best = None
    q = 1
    while best is None or q <= best[0]:
        t = mods(q * X, m)
        if t != 0:
            K = max(q, abs(t))
            if best is None or K < best[0]:
                best = (K, q, t)
        q += 1
        if q > m:
            break
    return best  # (K, q, tau) or None


def blocks(b, a, c, u, v, p, verify=False, stats=None):
    m = b - 1
    L = u + v
    co = expand(b, a, c, u, v, p)
    E = sorted(co)
    mp = m ** p
    true = None
    n = 0
    for x in [a] * u + [c] * v:
        n = n * b + x
    ndig = None
    if verify:
        true = digits_of(n ** p, b)
        ndig = len(true)
    else:
        # number of digits of n^p without the big power: use exact integer comparison on n^p vs b^t
        t = p * L
        # n^p < b^(pL); count down
        np_ = n ** p
        while t > 0 and np_ < b ** (t - 1):
            t -= 1
        ndig = t
    out = []
    for i in range(len(E) - 1):
        lo, hi = E[i], E[i + 1]
        above = [(e, co[e]) for e in E[i + 1:]]
        X = sum(z for e, z in above)
        U = sum(e * z for e, z in above)
        a1 = U
        a2 = sum(e * e * z for e, z in above)
        ks, xs = [], []
        for k in range(lo + p + 1, min(hi, ndig)):
            if p == 2:
                x = (m * (U - (k + 1) * X) + X) % mp
            else:
                twoP = a2 - (2 * k + 3) * a1 + (k + 1) * (k + 2) * X
                assert twoP % 2 == 0
                x = (m * m * (twoP // 2) + m * (U - (k + 1) * X) + X) % mp
            if verify:
                if x != 0:
                    if (b * x) // mp != true[k]:
                        stats['mismatch'] += 1
                    stats['nonzero'] += 1
                else:
                    if true[k] not in (0, m):
                        stats['mismatch0'] += 1
                    stats['zero'] += 1
            if x == 0:
                # zero phase: the proof removes the position; a block is cut there
                if ks:
                    out.append((p, lo, hi, X, ks, xs))
                ks, xs = [], []
                continue
            ks.append(k)
            xs.append(x)
        if ks:
            out.append((p, lo, hi, X, ks, xs))
    return out


def emit(f, b, a, c, u, v, verify, minlen, maxsplit=32):
    m = b - 1
    stats = {'mismatch': 0, 'nonzero': 0, 'mismatch0': 0, 'zero': 0}
    f.write(f"W {b} {a} {c} {u} {v}\n")
    nb = 0
    for p in (2, 3):
        for (pp, lo, hi, X, ks, xs) in blocks(b, a, c, u, v, p, verify, stats):
            N = len(ks)
            if N < minlen:
                continue
            g = gcd(X, m)
            if p == 2:
                f.write(f"B L 2 {lo} {hi} {X} {N} 0 0 {g} 1\n")
                for k, x in zip(ks, xs):
                    f.write(f"{k} {x}\n")
                nb += 1
                continue
            # cube: linear split if m | qX for a small q
            qs = m // g  # least q with m | qX
            if qs <= maxsplit:
                for res in range(qs):
                    sub = [(k, x) for k, x in zip(ks, xs) if k % qs == res]
                    if len(sub) < max(2, minlen // qs):
                        continue
                    f.write(f"B L 3 {lo} {hi} {X} {len(sub)} 0 0 {g} {qs}\n")
                    for k, x in sub:
                        f.write(f"{k} {x}\n")
                    nb += 1
            else:
                rel = min_relation(X, m)
                K, q, tau = rel if rel else (0, 0, 0)
                f.write(f"B Q 3 {lo} {hi} {X} {N} {q} {tau} {g} 1\n")
                for k, x in zip(ks, xs):
                    f.write(f"{k} {x}\n")
                nb += 1
    f.write("E\n")
    return nb, stats


if __name__ == '__main__':
    # usage: gen.py out.txt b a c u v [verify 0/1] [minlen]
    out, b, a, c, u, v = sys.argv[1], *map(int, sys.argv[2:7])
    verify = bool(int(sys.argv[7])) if len(sys.argv) > 7 else False
    minlen = int(sys.argv[8]) if len(sys.argv) > 8 else 20
    with open(out, 'w') as f:
        nb, st = emit(f, b, a, c, u, v, verify, minlen)
    print(f"gen b={b} a={a} c={c} u={u} v={v} blocks={nb} verify={verify} {st}")
