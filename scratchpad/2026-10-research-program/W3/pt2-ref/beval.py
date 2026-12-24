#!/usr/bin/env python3
# beval.py -- second referee's exact evaluation of Proposition H's bounds B_k, B°_k (W3/P1T-SMALL-PRIMES.md §2.2),
# written from the text's definitions; shares no code with hybrid.py / cert_check.py.  Integers and Fractions only.
# usage: beval.py J file...   (files: output of rref, depth >= J)
#        beval.py --parts J file    (also every part of B_k against the true class sizes at every depth in the file)
import sys
from fractions import Fraction
from functools import lru_cache


def load(fn):
    d = {"T": {}, "U": {}, "X": {}, "E": {}, "F": {}}
    b = None
    for line in open(fn):
        w = line.split()
        if not w:
            continue
        if w[0] == "#":
            for tok in w:
                if tok.startswith("b="):
                    b = int(tok[2:])
            continue
        if w[0] == "T":
            d["T"][int(w[1])] = int(w[2])
        elif w[0] == "U":
            d["U"][int(w[1])] = int(w[2])
        elif w[0] == "X":
            d["X"][(int(w[1]), int(w[2]))] = int(w[3])
        elif w[0] == "E":
            d["E"][(int(w[1]), int(w[2]), int(w[3]))] = int(w[4])
        elif w[0] == "M":
            assert int(w[1]) == 0, "digit mismatch in " + fn
    return b, d


def make_D():
    @lru_cache(maxsize=None)
    def D(n, f0, f1):
        if n == 0:
            return 1
        best = 0
        found = False
        if f0 >= 2:
            best = max(best, 2 * f0 * D(n - 1, f0 - 2, f1)); found = True
        if f1 >= 2:
            best = max(best, 2 * f1 * D(n - 1, f0, f1 - 2)); found = True
        if f0 >= 1 and f1 >= 1:
            best = max(best, 2 * min(f0, f1) * D(n - 1, f0 - 1, f1 - 1)); found = True
        return best if found else 0
    return D


D = make_D()


def Pi(b, i, k):
    r = 1
    for j in range(i, k):
        r *= b - 2 * j
    return r


def bounds(b, d, J, k):
    """returns (B_k, B°_k, parts) with parts = list of (label, part_B, part_Bcirc) ; exact Fractions"""
    q = b // 2
    UJ = d["U"][J]
    XJ = {m: d["X"][(J, m)] for m in range(1, J + 1)}

    def S(m, n):
        tot = 0
        for (kk, mm, e), c in d["E"].items():
            if kk == J and mm == m:
                tot += c * D(n, q - e, q - (2 * J - e))
        return tot

    def Dcirc(n):
        vals = [D(n, q - e, q - (2 * J - e)) for e in range(2, 2 * J + 1) if e <= q and 2 * J - e <= q]
        return max(vals)

    def Sc(m, n):
        return XJ[m] * Dcirc(n)

    parts = []
    parts.append(("unit", Fraction(UJ * Pi(b, J, k)), Fraction(UJ * Pi(b, J, k))))
    for m in range(1, k):
        im = max(J, 2 * m + 3)
        nm = min(k, im) - J
        if m < J:
            parts.append((m, Fraction(S(m, nm) * Pi(b, im, k)), Fraction(Sc(m, nm) * Pi(b, im, k))))
        else:
            f = Fraction(1, 2 ** (m - J + 1))
            parts.append((m, f * S(J, nm) * Pi(b, im, k), f * Sc(J, nm) * Pi(b, im, k)))
    f = Fraction(1, 2 ** (k - J))
    parts.append(("cap", f * S(J, k - J), f * Sc(J, k - J)))
    B = sum(p[1] for p in parts)
    Bc = sum(p[2] for p in parts)
    return B, Bc, parts


def main():
    args = sys.argv[1:]
    partsmode = False
    if args[0] == "--parts":
        partsmode = True
        args = args[1:]
    J = int(args[0])
    for fn in args[1:]:
        b, d = load(fn)
        q = b // 2
        T1 = d["T"][1]
        assert T1 == b - 4
        # consistency: T_J = U_J + sum_m |X_{J,m}|, and the E tallies sum to |X_{J,m}|
        Kmax = max(d["T"])
        for kk in range(1, Kmax + 1):
            assert d["T"][kk] == d["U"][kk] + sum(d["X"][(kk, m)] for m in range(1, kk + 1))
            for m in range(1, kk + 1):
                assert sum(c for (a, mm, e), c in d["E"].items() if a == kk and mm == m) == d["X"][(kk, m)]
        small = all(d["T"][kk] <= T1 * Pi(b, 1, kk) for kk in range(1, J + 1))
        worstc = (Fraction(0), None)
        worst = (Fraction(0), None)
        allpass = True
        for k in range(J + 1, q + 1):
            B, Bc, parts = bounds(b, d, J, k)
            rhs = T1 * Pi(b, 1, k)
            rc = Bc / rhs
            r = B / rhs
            if Bc > rhs:
                allpass = False
            if rc > worstc[0]:
                worstc = (rc, k)
            if r > worst[0]:
                worst = (r, k)
            if partsmode and k in d["T"]:
                tru = {"unit": d["U"][k]}
                for m in range(1, k):
                    tru[m] = d["X"][(k, m)]
                tru["cap"] = d["X"][(k, k)]
                for lab, pB, pBc in parts:
                    t = tru[lab]
                    ok = "ok" if t <= pB else "VIOLATION"
                    print(f"PART b={b} J={J} k={k} class={lab} true={t} partB={float(pB):.6g} ratio={float(Fraction(t) / pB) if pB else 'inf'} {ok}")
                print(f"TOTAL b={b} J={J} k={k} T_k={d['T'][k]} B_k={float(B):.6g} T/B={float(Fraction(d['T'][k]) / B):.6f}")

        def up4(x):
            # decimal rounded up at the 4th place
            return (x.numerator * 10000 + x.denominator - 1) // x.denominator / 10000
        print(f"b={b} q={q} J={J} T1..T{J}={[d['T'][kk] for kk in range(1, J + 1)]} U_J={d['U'][J]} "
              f"X_J={[d['X'][(J, m)] for m in range(1, J + 1)]} small_k_ok={small} "
              f"maxBcirc/(T1Pk)={float(worstc[0]):.10f} (up4 {up4(worstc[0])}) at k={worstc[1]} "
              f"maxB/(T1Pk)={float(worst[0]):.10f} (up4 {up4(worst[0])}) at k={worst[1]} Bcirc_all_pass={allpass}")


if __name__ == "__main__":
    main()
