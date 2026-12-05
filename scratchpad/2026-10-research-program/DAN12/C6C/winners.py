#!/usr/bin/env python3
"""Q2: arithmetic of the winning parameters (families A and E): P/m, P^2 mod m, P^3 mod m.
For each k, compares the top members against all members of the family by rank statistics."""
import json, os, sys
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "out")
KS = [5, 6, 7, 9, 10, 11, 13, 14]


def sgn(x, m):
    x %= m
    return x - m if x > m // 2 else x


def near(x, m, qmax=8):
    """closest p/q (q<=qmax) to x/m; return (p/q, distance in units of 1/m)."""
    best = None
    for q in range(1, qmax + 1):
        p = round(x * q / m)
        d = abs(x - m * p / q)
        if best is None or d < best[1]:
            best = (f"{p}/{q}", d)
    return best


def main():
    for k in KS:
        p = os.path.join(OUT, f"k{k}_A.json")
        if not os.path.exists(p):
            continue
        d = json.load(open(p)); b = d["b"]; m = b - 1
        best = {}
        for par, v, _, _ in d["all"]:
            P = par[0]
            best[P] = max(best.get(P, 0), v[0])
        Ps = sorted(best, key=lambda P: -best[P])
        print(f"k={k} A: {len(Ps)} P in root range [{min(Ps)},{max(Ps)}]; top 6 P by best cov:")
        for P in Ps[:6]:
            print(f"   P={P} cov={best[P]} ({best[P]/b:.3f}) P^2 mod m={sgn(P*P, m)} P^3 mod m={sgn(P**3, m)}"
                  f" P^3/m~{near(P**3 % m, m)[0]} (off {near(P**3 % m, m)[1]:.0f}) pow2={P & (P-1) == 0}")
        pw = [P for P in Ps if P & (P - 1) == 0]
        if pw:
            ranks = [Ps.index(P) + 1 for P in pw]
            print(f"   powers of two in range: {pw}, ranks {ranks} of {len(Ps)}")
        e = os.path.join(OUT, f"k{k}_E.json")
        if os.path.exists(e):
            de = json.load(open(e))
            print(f"k={k} E top: " + "; ".join(f"{c}({c/b:.3f}) P={pp[0]} t={pp[1]}" for c, pp, v in de["top"][:6]))


if __name__ == "__main__":
    main()
