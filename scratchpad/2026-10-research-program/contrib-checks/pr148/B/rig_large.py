#!/usr/bin/env python3
"""PR 148 referee B: rigidity search at bases 64..BMAX (own code, stdlib only).

Part W (windows): in each base, NWIN windows of W consecutive roots of I_b (start, end, random interior); all
records hashed per window at cutoff shifts SHIFTS (r2, r3): square cutoff L-2+r2, cube cutoff 2L-3+r3.
Every collision class found at shift (0,0) is printed in full (expected: none). For other shifts the number of
colliding classes and the largest spread are printed, and for equal shifts (r, r) the spread is compared with b^r.
Part P (partners): for NP random roots n, partners n' = n - D in I_b for D in a structured list (1..3b,
c*b^r, round(3 b^e / 4) +- 0..2, b^e +- 1); the records are compared at shifts (0,0) and (r,r) with D >= b^r
(both must differ by the claims), and at (r+1, r+1).
"""
import random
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


def digs(b, y, c):
    q = y // b ** c
    out = []
    while q:
        q, d = divmod(q, b)
        out.append(d >> 1)
    return out


SHIFTS = [(0, 0), (1, 1), (2, 2), (3, 3), (0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1)]


def main():
    bmin, bmax, W, NWIN, NP, seed = map(int, sys.argv[1:7])
    rng = random.Random(seed)
    tot0 = 0
    for b in range(bmin, bmax + 1):
        if b % 5 in (0, 1):
            continue
        L = (b + 3) // 5
        a = first_ge(b, b, b ** (L + 1))
        z = first_ge(b, b + 1, b ** (L + 1))
        assert z > a
        c2, c3 = L - 2, 2 * L - 3
        # Part W
        starts = [a, z - W] + [rng.randrange(a, z - W) for _ in range(NWIN - 2)]
        res = {s: [0, 0] for s in SHIFTS}  # colliding classes, max spread
        full0 = []
        for s0 in starts:
            recs = []
            for n in range(s0, s0 + W):
                recs.append((n, digs(b, n * n, c2), digs(b, n ** 3, c3)))
            for (r2, r3) in SHIFTS:
                seen = {}
                for n, d2, d3 in recs:
                    seen.setdefault((tuple(d2[r2:]), tuple(d3[r3:])), []).append(n)
                for v in seen.values():
                    if len(v) > 1:
                        res[(r2, r3)][0] += 1
                        res[(r2, r3)][1] = max(res[(r2, r3)][1], v[-1] - v[0])
                        if (r2, r3) == (0, 0):
                            full0.append(v)
        out = [f"b={b} L={L} I_b=[{a},{z}) |I_b|={z - a} windows={len(starts)}x{W}"]
        for (r2, r3) in SHIFTS:
            cnt, sp = res[(r2, r3)]
            extra = f" diam(b^{r2})_ok={sp < b ** r2}" if r2 == r3 else ""
            out.append(f"  W shift({r2},{r3}): coll_classes={cnt} maxspread={sp}{extra}")
        for v in full0:
            out.append(f"  COLLISION0 b={b} roots={v}")
            tot0 += 1
        # Part P
        Ds = set(range(1, 3 * b + 1))
        for r in range(1, L):
            for c in (1, 2, 3, b // 2, (3 * b) // 4, b - 1):
                Ds.add(c * b ** r)
            Ds.add(b ** r - 1)
            Ds.add(b ** r + 1)
            q = (3 * b ** r) // 4
            for e in (-2, -1, 0, 1, 2):
                Ds.add(q + e)
        Ds = sorted(d for d in Ds if 0 < d < z - a)
        pairs = viol = coll_next = 0
        for _ in range(NP):
            n = rng.randrange(a, z)
            n2, n3 = n * n, n ** 3
            d2n, d3n = digs(b, n2, c2), digs(b, n3, c3)
            for D in Ds:
                for m in (n - D, n + D):
                    if not (a <= m < z):
                        continue
                    pairs += 1
                    d2m, d3m = digs(b, m * m, c2), digs(b, m ** 3, c3)
                    rmax = 0
                    while b ** (rmax + 1) <= D:
                        rmax += 1  # largest r with b^r <= D
                    for r in range(0, rmax + 1):
                        if d2n[r:] == d2m[r:] and d3n[r:] == d3m[r:]:
                            viol += 1
                            out.append(f"  VIOLATION b={b} n={n} m={m} D={D} shift=({r},{r})")
                    r = rmax + 1
                    if d2n[r:] == d2m[r:] and d3n[r:] == d3m[r:]:
                        coll_next += 1
        out.append(f"  P pairs={pairs} violations={viol} allowed_collisions_at_shift(rmax+1)={coll_next}")
        print("\n".join(out), flush=True)
    print(f"DONE total_collisions_at_stated_cutoffs={tot0}", flush=True)


if __name__ == "__main__":
    main()
