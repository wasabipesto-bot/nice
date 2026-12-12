"""PUSH24/III (exact_hist.py, a copy of exact_small.py that also histograms, over the E1 roots in I_b,
the number of middle letters lying in the leftover set, against Binomial(L, L/b)): exact counts for conjecture 3 at small admissible bases.

For each base b given on the command line: I_b, A_b (exact), and the number of n with
  E1: exterior letters pairwise distinct   (Dan's cubeExterior: all digits of n^2, cube digits at i<L or i>=2L)
  E : E1 and every middle letter (cube positions L..2L-1) absent from the exterior (Dan's MiddleUsesLeftover)
counted over I_b and over A_b.  Enumeration: depth-first over the digits of n from the bottom; the low k digits of
n^2 and n^3 depend only on n mod b^k and are exterior letters (k <= L <= 2L-1, L <= len(n^3)), so pruning on their
distinctness is exact.  The top digit of n is restricted to the I_b range.  Model: P(E1) = b!/(L! b^(b-L)),
P(E) = b! L^L/(L! b^b) (independent uniform letters).
Run: nice -n 19 timeout 300 python3 -I exact_small.py b1 b2 ...
"""
import sys, math, time


def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def digits(x, b):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    return out


def I_range(b):
    L = (b + 3) // 5
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    lo, hi = b ** (L - 1), b ** L
    # smallest n with f(n) >= b, smallest n with f(n) > b (f nondecreasing)
    def first(pred, a, c):
        while a < c:
            m = (a + c) // 2
            if pred(m):
                c = m
            else:
                a = m + 1
        return a
    n0 = first(lambda n: f(n) >= b, max(1, lo // b), hi * b)
    n1 = first(lambda n: f(n) > b, max(1, lo // b), hi * b)
    return L, n0, n1  # I_b = [n0, n1)


def count(b, part=0, parts=1):
    L, n0, n1 = I_range(b)
    target = b * (b - 1) // 2
    m = b - 1
    nA = sum(1 for n in range(n0, min(n1, n0 + m)) if (n * n + n ** 3 - target) % m == 0)
    # exact |A_b| by residue classes
    A = 0
    for r in range(m):
        if (r * r + r ** 3 - target) % m == 0:
            # count n in [n0,n1) with n = r mod m
            first = n0 + ((r - n0) % m)
            if first < n1:
                A += (n1 - 1 - first) // m + 1
    I = n1 - n0
    res = dict(b=b, L=L, I=I, A=A, E1_I=0, E_I=0, E1_A=0, E_A=0)
    BL1 = b ** (L - 1)

    def full(n):
        sq = digits(n * n, b)
        cu = digits(n ** 3, b)
        ext = sq + cu[:L] + cu[2 * L:]
        if len(set(ext)) != len(ext):
            return 0
        s = set(ext)
        mid = [(n ** 3 // b ** (L + i)) % b for i in range(L)]
        HIST[sum(1 for d in mid if d not in s)] += 1
        return 2 if all(d not in s for d in mid) else 1

    def rec(k, r, used):
        # r = n mod b^k with 2k distinct low digits in 'used'
        bk = b ** k
        if k == L - 1:
            dlo = max(1, -(-(n0 - r) // BL1))
            dhi = min(b - 1, (n1 - 1 - r) // BL1)
            for d in range(dlo, dhi + 1):
                n = r + d * BL1
                if not (n0 <= n < n1):
                    continue
                v = full(n)
                if v:
                    inA = (n * n + n ** 3 - target) % m == 0
                    res['E1_I'] += 1
                    if inA:
                        res['E1_A'] += 1
                    if v == 2:
                        res['E_I'] += 1
                        if inA:
                            res['E_A'] += 1
            return
        for d in range(b):
            if k == 0 and d % parts != part:
                continue
            x = r + d * bk
            u = (x * x // bk) % b
            if u in used:
                continue
            w = (x * x * x // bk) % b
            if w in used or w == u:
                continue
            used.add(u); used.add(w)
            rec(k + 1, x, used)
            used.discard(u); used.discard(w)

    if L == 1:
        for n in range(n0, n1):
            v = full(n)
            inA = (n * n + n ** 3 - target) % m == 0
            if v:
                res['E1_I'] += 1; res['E1_A'] += inA
                if v == 2:
                    res['E_I'] += 1; res['E_A'] += inA
    else:
        rec(0, 0, set())
    lpE1 = math.lgamma(b + 1) - math.lgamma(L + 1) - (b - L) * math.log(b)
    lpE = lpE1 + L * math.log(L / b)
    res['pE1'] = math.exp(lpE1)
    res['pE'] = math.exp(lpE)
    res['bound085'] = math.exp(-0.85 * b) * A
    return res


if __name__ == '__main__':
    for a in sys.argv[1:]:
        f = [int(x) for x in a.split(':')]
        b = f[0]
        part, parts = (f[1], f[2]) if len(f) == 3 else (0, 1)
        t = time.time()
        HIST = [0] * (b // 5 + 2)
        r = count(b, part, parts)
        L = r['L']; N = sum(HIST)
        for c in range(L + 1):
            print('   E1 roots with %d of %d middle letters in the leftover set: %d   binomial %.2f' % (c, L, HIST[c], N * math.comb(L, c) * (L / b) ** c * (1 - L / b) ** (L - c)))
        if parts > 1:
            print('part %d of %d (units digit of n = part mod parts); |I|,|A| and models are for the whole base' % (part, parts))
        print("b=%d L=%d |I|=%d |A|=%d  E1: I %d (model %.2f) A %d (model %.2f)  E: I %d (model %.3f) A %d (model %.4f)  e^-0.85b|A|=%.3g  [%.1fs]" % (
            b, r['L'], r['I'], r['A'], r['E1_I'], r['I'] * r['pE1'], r['E1_A'], r['A'] * r['pE1'],
            r['E_I'], r['I'] * r['pE'], r['E_A'], r['A'] * r['pE'], r['bound085'], time.time() - t), flush=True)
