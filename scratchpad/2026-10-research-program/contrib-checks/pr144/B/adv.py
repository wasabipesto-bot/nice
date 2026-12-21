"""Referee B, PR 144: adversarial phases.  For a sample of keys that my exact covering accepts, scan many
real rows of each key (all four (Z, a) preimages, N over the residue class in [M, 1e9)/h), compute the real
starting phases (p, q) and count the terms that the tightest band (T = 128, start = stop = r) declares safe.
Rows with the fewest safe terms are those whose phases sit nearest the worst point of the key's torus.
Every safe term is checked against condition (1) exactly; the minimum count and every failure are reported.
Usage: python3 adv.py cov_all.txt NKEYS NPERKEY SEED
"""
import sys
from fractions import Fraction as Fr
from math import gcd
from random import Random
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.abspath(__file__)))  # own module rows.py
from rows import Row, starts, arcs, frac, in_arc, in_closed_arc, M, TOP


def preimages(h, z, A, B, g):
    out = []
    for Z in (z, -z):
        s = 1 if Z > 0 else -1
        for a in range(1, h):
            if gcd(a, h) != 1:
                continue
            for t in range(h):
                x = (Z + a * t) % h
                if gcd(x, h) != 1 or (x + Z) % h == 0:
                    continue
                G = h * (h - 1) // 2
                e = a * (x * x + Z * x + Z * Z) % h
                Ar = (a * a * (x + 2 * Z) + G * e) % h
                Br = (-a * a * (2 * x + Z) * pow(x * x, -1, h) + G * a) % h
                if (s * Ar % h, s * Br % h, gcd(e, h)) == (A, B, g):
                    out.append((Z, a, t))
    return out


def main():
    rng = Random(int(sys.argv[4]))
    acc = [tuple(map(int, l.split())) for l in open(sys.argv[1])]
    acc = [k for k in acc if k[5] == 1 and k[6] == 1]
    acc.sort(key=lambda k: -k[7])          # hardest accepted keys first (most band attempts)
    keys = acc[:int(sys.argv[2])]
    print("keys", [k[:5] + (k[7],) for k in keys])
    per = int(sys.argv[3])
    st = dict(rows=0, safe_terms=0, unsound=0, zero_safe=0, direct_miss=0)
    hist = {}
    worst = []
    for (h, z, A, B, g, _, _, _) in keys:
        pre = preimages(h, z, A, B, g)
        done = 0
        tries = 0
        while done < per and tries < 50 * per:
            tries += 1
            Z, a, t = rng.choice(pre)
            lo_j, hi_j = -(-(-(-M // h) - t) // h), ((TOP - 1) // h - t) // h
            N = t + h * rng.randint(lo_j, hi_j)
            if N < 3 or not (M <= h * N < TOP) or gcd(Z + a * N, h * N) != 1:
                continue
            row = Row(Z, h, a, N)
            assert row.key == (h, z, A, B, g)
            done += 1
            for eps in (1, -1):
                d = row.sgn * eps
                for (r, i) in starts(row, eps):
                    st["rows"] += 1
                    _, P0, V0, j0, Y0, tau = row.quantities(eps * r, eps, i)
                    w = row.sgn * (tau - i)
                    p = frac(row.sgn * Fr(V0, h ** 3) + max(w, 0))
                    q = frac(row.sgn * Fr(Y0, row.D * h ** 3) + (Fr(1, 10) if row.sgn < 0 else 0))
                    T = 128
                    lo = (T * M) // row.m
                    cnt, anyhit = 0, False
                    for n in range(160):
                        k = eps * (r + n * h)
                        C, P, V, j, Y, _ = row.quantities(k, eps, i)
                        ok1, _ = row.cond1(k, eps, j)
                        anyhit = anyhit or ok1
                        gs, gl, bs, bw, l, up = arcs(row, d, n, lo, T, r, r)
                        if gl > 0 and bw < 1 and in_arc(q, gs, gl) and not in_closed_arc(p, bs, bw):
                            cnt += 1
                            st["safe_terms"] += 1
                            if not ok1:
                                st["unsound"] += 1
                                print("UNSOUND", Z, h, a, N, eps, r, i, n)
                    hist[cnt] = hist.get(cnt, 0) + 1
                    if cnt == 0:
                        st["zero_safe"] += 1
                    if not anyhit:
                        st["direct_miss"] += 1
                        print("DIRECT-MISS", h, z, A, B, g, Z, a, N, eps, r, i)
                    worst.append((cnt, Z, h, a, N, eps, r, i, float(p), float(q)))
    worst.sort()
    print("SUMMARY", st)
    print("safe-term histogram (low end)", sorted(hist.items())[:12])
    print("fewest safe terms:", worst[:8])


if __name__ == "__main__":
    main()
