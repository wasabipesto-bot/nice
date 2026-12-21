#!/usr/bin/env python3
"""PR 148 referee B: exhaustive rigidity test at small bases (own code, stdlib only).

For each base b in [2, BMAX], I_b = {n : len(n^2) + len(n^3) = b} (an interval, found by binary search on the
nondecreasing length sum). For each n in I_b and each shift r in RS, the record is
  (floor(d_i(n^2)/2))_{i >= c2}  and  (floor(d_i(n^3)/2))_{i >= c3},
c2 = max(0, L-2+r), c3 = max(0, 2L-3+r), L = (b+3)//5 (natural subtraction as in the Lean statement).
Records are hashed; every class with two or more roots is a collision. Reports, per (b, r): |I_b|, number of
colliding classes, the largest spread within a class (compared with b^r), and for r <= 0 every collision in full.
Also reports the size lemma: max I_b < b^L / 4 ?
"""
import sys


def ln(b, y):
    k = 0
    while y:
        y //= b
        k += 1
    return k


def f(b, n):
    return ln(b, n * n) + ln(b, n ** 3)


def first_ge(b, target, hi):
    lo = 1
    while lo < hi:
        mid = (lo + hi) // 2
        if f(b, mid) >= target:
            hi = mid
        else:
            lo = mid + 1
    return lo


def interval(b):
    L = (b + 3) // 5
    hi = b ** (L + 1)
    a = first_ge(b, b, hi)
    z = first_ge(b, b + 1, hi)
    return a, z  # I_b = [a, z)


def rec(b, y, c):
    q = y // b ** c
    out = []
    while q:
        q, d = divmod(q, b)
        out.append(d >> 1)
    return tuple(out)


def main():
    bmin, bmax, cap = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    RS = [tuple(int(t) for t in s.split(':')) if ':' in s else (int(s), int(s)) for s in sys.argv[4].split(',')]
    for b in range(bmin, bmax + 1):
        L = (b + 3) // 5
        a, z = interval(b)
        size = z - a
        sizelemma = (z - 1) * 4 < b ** L if size else None
        tag = f"b={b} L={L} b%5={b % 5} |I_b|={size} I_b=[{a},{z}) sizelemma(4*max<b^L)={sizelemma}"
        if size > cap:
            print(tag, "SKIPPED (too large)", flush=True)
            continue
        if size == 0:
            print(tag, "EMPTY", flush=True)
            continue
        line = [tag]
        for r2, r3 in RS:
            r = min(r2, r3)
            c2 = max(0, L - 2 + r2)
            c3 = max(0, 2 * L - 3 + r3)
            seen = {}
            for n in range(a, z):
                key = (rec(b, n * n, c2), rec(b, n ** 3, c3))
                seen.setdefault(key, []).append(n)
            coll = [v for v in seen.values() if len(v) > 1]
            spread = max((v[-1] - v[0] for v in coll), default=0)
            line.append(f"r2={r2},r3={r3}:classes={len(seen)},coll={len(coll)},maxspread={spread},b^r={b ** r if r >= 0 else '-'},"
                        f"diam_ok={spread < b ** r if r >= 0 else '-'}")
            if (r2 <= 0 or r3 <= 0) and coll:
                for v in coll[:50]:
                    line.append(f"  COLLISION b={b} r2={r2} r3={r3} c2={c2} c3={c3} roots={v} "
                                + " | ".join(f"n={n} n2={n*n} n3={n**3}" for n in v))
                if len(coll) > 50:
                    line.append(f"  ... {len(coll) - 50} more collision classes at r2={r2},r3={r3}")
        print("\n".join(line), flush=True)


if __name__ == "__main__":
    main()
