#!/usr/bin/env python3
"""PR 155 referee A: my own implementation of the listing method of NOTES.md §1-§2, written from the text
(not from listing.py), compared pair by pair with a brute-force evaluation of the modified JoinPasses.
Also checks on every trajectory: the affine identity (cube), the pigeonhole step (|r|T < m, 1 <= t <= T),
and the run-count bound (runs <= 2 + kQ/T). Python standard library only."""
import sys, random, math
from bisect import bisect_left

def digits(b, x):            # least significant first; Nat.digits (0 -> [])
    out = []
    while x:
        out.append(x % b); x //= b
    return out

def ln(b, x): return len(digits(b, x))
def dig(b, x, i): return x // b**i % b

def common_top(b, u, v, k):  # Dan's commonTop
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
    if len(du) != len(dv): return []
    out = []
    for p, q in zip(du, dv):
        if p != q: break
        out.append(p)
    return out[:k]

def params(b):
    L = (b + 3) // 5; s = L // 2; e = L - 2 * s
    return L, s, e, b**s, b**(s + e)

def in_A(b, n):
    L = (b + 3) // 5
    if not n < b**L: return False
    if ln(b, n * n) + ln(b, n**3) != b: return False
    return (n * n + n**3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)

def brute(b, X, Y, o, w):
    L, s, e, B, U = params(b)
    out = []
    for x in X:
        top = common_top(b, (x * B)**2, (x * B + B - 1)**2, s) + common_top(b, (x * B)**3, (x * B + B - 1)**3, s)
        for y in Y:
            n = x * B + y
            if not in_A(b, n): continue
            f = [dig(b, n * n, i) for i in range(s)] + [dig(b, n**3, i) for i in range(s)] + top
            if len(set(f)) != len(f): continue
            win = [dig(b, n**3, L + o + i) for i in range(w)]
            if any(dd in f for dd in win): continue
            out.append((x, y))
    return sorted(out)

def ceil_div(p, q): return -((-p) // q)

STATS = {"traj": 0, "runs": 0, "runbound_viol": 0, "step_viol": 0, "affine_checks": 0, "affine_viol": 0}

def find_step(c, m, T):
    # pigeonhole: residues c*i mod m, i = 0..T, into T half-open buckets of length m/T
    seen = {}
    for i in range(T + 1):
        z = c * i % m
        k = (T * z) // m
        if k in seen:
            i0, z0 = seen[k]
            t, r = i - i0, z - z0
            return t, r
        seen[k] = (i, z)
    raise AssertionError("pigeonhole failed")

def algo(b, X, Y, o, w, rng=None):
    L, s, e, B, U = params(b)
    C, Q = b**(L + o), b**w
    m = C * Q
    d = b**((e + o + w + 1) // 2)
    assert U % d == 0 and (B * d)**2 % m == 0
    N = U // d
    T = math.isqrt(N * Q)
    if T * T < N * Q: T += 1
    T = max(T, 1)
    bm1 = b - 1
    target = (b * (b - 1) // 2) % bm1
    # length interval of n (total length exactly b), by direct monotone search over [0, U*B)
    def tot(n): return ln(b, n * n) + ln(b, n**3)
    def first_at_least(v):
        lo, hi = 0, U * B          # sentinel U*B
        while lo < hi:
            mid = (lo + hi) // 2
            if tot(mid) >= v: hi = mid
            else: lo = mid + 1
        return lo
    nlo, nhi = first_at_least(b), first_at_least(b + 1)
    # index
    index = {}
    triples = set()
    for x in X:
        H = common_top(b, (x * B)**2, (x * B + B - 1)**2, s) + common_top(b, (x * B)**3, (x * B + B - 1)**3, s)
        if len(set(H)) != len(H): continue
        mask = 0
        for h in H: mask |= 1 << h
        v, a = x % bm1, x % d
        triples.add((mask, v, a))
        for t in range(1, T + 1):
            index.setdefault((mask, v, a, t, (x // d) % t), []).append(x)
    for k in index: index[k].sort()
    out = []
    for y in Y:
        bot = [dig(b, y * y, i) for i in range(s)] + [dig(b, y**3, i) for i in range(s)]
        if len(set(bot)) != len(bot): continue
        bmask = 0
        for h in bot: bmask |= 1 << h
        xlo, xhi = ceil_div(nlo - y, B), ceil_div(nhi - y, B)     # x with nlo <= xB+y < nhi
        if xlo >= xhi: continue
        steps = {}
        for (mask, v, a) in sorted(triples):
            if mask & bmask: continue
            nn = (v + y) % bm1
            if (nn * nn + nn**3) % bm1 != target: continue
            forb = mask | bmask
            n0 = a * B + y
            c = 3 * n0 * n0 * B * d
            if a not in steps:
                t, r = find_step(c % m, m, T)
                if not (1 <= t <= T and abs(r) * T < m and (c * t - r) % m == 0): STATS["step_viol"] += 1
                steps[a] = (t, r)
            t, r = steps[a]
            for j in range(min(t, N)):
                A = n0**3 + c * j
                k = (N - j + t - 1) // t          # number of terms i = 0..k-1 with j + t i < N
                STATS["traj"] += 1
                if rng is not None and rng.random() < 0.02:   # affine/read identity at a random term
                    i = rng.randrange(k); h = j + t * i
                    STATS["affine_checks"] += 1
                    if ((a + d * h) * B + y)**3 // C % Q != (A + r * i) // C % Q: STATS["affine_viol"] += 1
                i0, runs = 0, 0
                while i0 < k:
                    f0 = (A + r * i0) // C
                    if r > 0: i1 = ceil_div(C * (f0 + 1) - A, r)
                    elif r < 0: i1 = (A - C * f0) // (-r) + 1
                    else: i1 = k
                    i1 = min(max(i1, i0 + 1), k)
                    runs += 1
                    blk = f0 % Q
                    bdig = 0
                    for _ in range(w):
                        bdig |= 1 << (blk % b); blk //= b
                    if not (bdig & forb):
                        lst = index.get((mask, v, a, t, j))
                        if lst:
                            lo = max(a + d * (j + t * i0), xlo); hi = min(a + d * (j + t * i1), xhi)
                            if lo < hi:
                                p = bisect_left(lst, lo)
                                while p < len(lst) and lst[p] < hi:
                                    out.append((lst[p], y)); p += 1
                    i0 = i1
                STATS["runs"] += runs
                if runs * T > 2 * T + k * Q: STATS["runbound_viol"] += 1
    return sorted(out)

def main():
    rng = random.Random(155)
    maxb = int(sys.argv[1]) if len(sys.argv) > 1 else 22
    minb = int(sys.argv[2]) if len(sys.argv) > 2 else 3
    sampled = len(sys.argv) > 3
    inst = pairs = answers = mism = 0
    for b in range(minb, maxb + 1):
        L, s, e, B, U = params(b)
        Xall = list(range(b**(L - s - 1), b**(L - s))) if L - s >= 1 else []
        Yall = list(range(B))
        lists = [("full", Xall, Yall)]
        if sampled:
            lists = [("sampleXY", rng.sample(Xall, 400), rng.sample(Yall, 1500)),
                     ("blockX", Xall[rng.randrange(len(Xall) - 3000):][:3000], rng.sample(Yall, 300))]
        elif Xall and len(Yall) > 1:
            lists.append(("holes", [x for x in Xall if rng.random() < 0.3], [y for y in Yall if rng.random() < 0.5]))
            lists.append(("shortY", Xall, rng.sample(Yall, 1)))
        lists.append(("emptyX", [], Yall))
        for o in range(s + 1):
            for w in range(s - o + 1):
                for name, X, Y in lists:
                    got = algo(b, X, Y, o, w, rng)
                    ref = brute(b, X, Y, o, w)
                    inst += 1; pairs += len(X) * len(Y); answers += len(ref)
                    ok = got == ref
                    if not ok: mism += 1
                    print(f"b={b} L={L} s={s} e={e} o={o} w={w} {name}: |X|={len(X)} |Y|={len(Y)} Z={len(ref)} "
                          f"{'OK' if ok else 'MISMATCH got=%d' % len(got)}", flush=True)
    print(f"TOTAL instances={inst} pairs={pairs} answers={answers} mismatches={mism} stats={STATS}")

if __name__ == "__main__":
    main()
