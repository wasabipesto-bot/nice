"""Referee A, PR 158: exact checks of the claims against tree.c output (own code).
usage: python3 -I analyze.py out/tree_*.txt
For each base and depth k:
 (3)  per valuation class: count <= N_class * F_k(sigma)/F_t(sigma)   (exact Fractions), and the total;
 (2)  prime powers: T_1 = b - p^floor(a/2) - 1, T_k <= T_1 * prod_{1<=i<k}(b-2i),
      per root-valuation class v: T_{i+1}^(v) <= (b-2i) T_i^(v), and at i=1, h=a-2v in {1,2}: <= (b-2^(4-h)) T_1^(v);
 TB.1 form: T_k <= (b-2) prod (b-2i) (observation only for composite b).
"""
import sys
from fractions import Fraction as Fr
from math import prod


def F(b, j, u):
    return prod((Fr(b - (2 * i - u), b) for i in range(1, j)), start=Fr(1))


def parse(path):
    b = K = None
    primes = []
    T = {}
    cls = {}
    for line in open(path):
        w = line.split()
        if not w:
            continue
        if w[0] == 'b':
            b, K = int(w[1]), int(w[3])
            primes = [tuple(map(int, x.split('^'))) for x in w[5:]]
        elif w[0] == 'T':
            T[int(w[1])] = int(w[2])
        elif w[0] == 'k':
            k = int(w[1])
            n = int(w[-1])
            v = tuple(int(x) for x in w[3:3 + len(primes)])
            cls.setdefault(k, {})[v] = n
    return b, K, primes, T, cls


def main():
    worst3 = []
    fails = []
    for path in sys.argv[1:]:
        b, K, primes, T, cls = parse(path)
        even = b % 2 == 0
        line = [f"b={b} K={K}"]
        for k in range(1, K + 1):
            if 2 * k > b:
                continue
            # enumerate all classes (including empty ones) for the total of (3)
            caps = [k * e for (_, e) in primes]
            total_bound = Fr(0)
            worst = Fr(0)
            from itertools import product as iprod
            for v in iprod(*[range(c + 1) for c in caps]):
                mass = Fr(1)
                for (p, e), vp, cap in zip(primes, v, caps):
                    mass *= Fr(1, p ** cap) if vp == cap else Fr(p - 1, p) * Fr(1, p ** vp)
                Ncl = mass * b ** k
                assert Ncl.denominator == 1
                sigma = 1 if (even and v[[p for p, _ in primes].index(2)] == 0) else 0
                t = min(k, 1 + max((2 * vp + 2 * (1 if p == 2 else 0)) // e for (p, e), vp in zip(primes, v)))
                bnd = Ncl * F(b, k, sigma) / F(b, t, sigma)
                total_bound += bnd
                cnt = cls.get(k, {}).get(v, 0)
                if cnt > bnd:
                    fails.append(("(3)-class", b, k, v, cnt, bnd))
                if bnd > 0 and cnt:
                    worst = max(worst, Fr(cnt) / bnd)
            if T[k] > total_bound:
                fails.append(("(3)-total", b, k, T[k], total_bound))
            tb1 = (b - 2) * prod((b - 2 * i for i in range(1, k)), start=1)
            if T[k] > tb1:
                fails.append(("TB1-form", b, k, T[k], tb1))
            line.append(f"k{k}:T={T[k]} T/(3)={(float(Fr(T[k]) / total_bound) if total_bound else float("nan")):.4f} maxclass={float(worst):.4f} T/TB1={(T[k]/tb1 if tb1 else float("nan")):.4f}")
            worst3.append((float(Fr(T[k]) / total_bound) if total_bound else 0.0, b, k))
        if len(primes) == 1:
            p, a = primes[0]
            first = b - p ** (a // 2) - 1
            if T[1] != first:
                fails.append(("T1-exact", b, T[1], first))
            # per-root-valuation counts (valuation fixed from depth 1 for survivors)
            vs = sorted({v[0] for k in cls for v in cls[k]})
            gl = []
            for k in range(1, K + 1):
                bound = first * prod((b - 2 * i for i in range(1, k)), start=1)
                if T[k] > bound:
                    fails.append(("(2)-total", b, k, T[k], bound))
            for v in vs:
                for i in range(1, K):
                    ti = cls.get(i, {}).get((v,), 0)
                    tn = cls.get(i + 1, {}).get((v,), 0)
                    lim = b - 2 * i
                    h = a - 2 * v
                    if p == 2 and v >= 1 and i == 1 and h in (1, 2):
                        lim = b - 2 ** (4 - h)
                    if tn > lim * ti:
                        fails.append(("(2)-grouped", b, v, i, tn, lim, ti))
                    if ti:
                        gl.append(f"v{v} i{i}: {tn}/{ti}={tn/ti:.3f} lim {lim}")
            line.append("GROUPED " + "; ".join(gl))
        print(" | ".join(line))
    print("max T/(3) over all (b,k):", max(worst3) if worst3 else None)
    print("FAILURES:", len(fails))
    for f in fails:
        print("  ", f)


main()
