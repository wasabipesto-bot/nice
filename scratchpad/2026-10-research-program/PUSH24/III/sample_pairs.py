"""PUSH24/III: sampled stage calibration for conjecture 3 (n uniform in A_b, fixed seed).

For each sampled n: exterior word X (Dan's cubeExterior), middle word M (cubeMiddle).
Reports, against the independent-uniform-letter model:
  pairs   : mean number of equal letter pairs in X, split by position class
            (edge = the low s0 and the top s0 digits of n^2 and of n^3 that are exterior, s0 = floor(L/2);
             mid  = every other exterior position)                     model: (#position pairs)/b
  hits    : mean number of middle letters lying in the letter set of X   model: L*E|set X|/b, using the
            sampled |set X| (so it tests the middle against the actual exterior set)
  hitsDE  : the same restricted to samples whose exterior pairs count is <= 2 (closer to the E1 condition)
Run: nice -n 19 timeout 300 python3 -I sample_pairs.py b N seed
"""
import sys, random, math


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


def isqrt_k(x, k):
    # floor of k-th root
    lo, hi = 0, 1
    while hi ** k <= x:
        hi *= 2
    while lo < hi - 1:
        m = (lo + hi) // 2
        if m ** k <= x:
            lo = m
        else:
            hi = m
    return lo


def I_range(b):
    L = (b + 3) // 5
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    def first(pred, a, c):
        while a < c:
            m = (a + c) // 2
            if pred(m):
                c = m
            else:
                a = m + 1
        return a
    lo, hi = b ** (L - 1), b ** L
    return L, first(lambda n: f(n) >= b, lo, hi + 1), first(lambda n: f(n) > b, lo, hi + 1)


def main():
    b, N, seed = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    rng = random.Random(seed)
    L, n0, n1 = I_range(b)
    target = b * (b - 1) // 2
    s0 = L // 2
    tot = dict(ee=0, em=0, mm=0, hits=0, hitexp=0.0, setX=0, cntDE=0, hitsDE=0, hitexpDE=0.0)
    npos = None
    k = 0
    while k < N:
        n = rng.randrange(n0, n1)
        if (n * n + n ** 3 - target) % (b - 1):
            continue
        k += 1
        sq = digits(n * n, b); cu = digits(n ** 3, b)
        w2, w3 = len(sq), len(cu)
        # exterior positions with class
        cls = []
        letters = []
        for i, d in enumerate(sq):
            cls.append(1 if (i < s0 or i >= w2 - s0) else 0); letters.append(d)
        for i, d in enumerate(cu):
            if i < L or i >= 2 * L:
                cls.append(1 if (i < s0 or i >= w3 - s0) else 0); letters.append(d)
        mid = cu[L:2 * L] + [0] * max(0, 2 * L - max(w3, L))
        mid = mid[:L]
        if npos is None:
            ne = sum(cls); nm = len(cls) - ne
            npos = (ne, nm, len(cls))
        ce = [0] * b; cm = [0] * b
        for c, d in zip(cls, letters):
            if c: ce[d] += 1
            else: cm[d] += 1
        ee = sum(x * (x - 1) // 2 for x in ce)
        mm = sum(x * (x - 1) // 2 for x in cm)
        em = sum(ce[v] * cm[v] for v in range(b))
        tot['ee'] += ee; tot['mm'] += mm; tot['em'] += em
        S = set(letters)
        h = sum(1 for d in mid if d in S)
        tot['hits'] += h; tot['hitexp'] += L * len(S) / b; tot['setX'] += len(S)
        if ee + mm + em <= 2:
            tot['cntDE'] += 1; tot['hitsDE'] += h; tot['hitexpDE'] += L * len(S) / b
    ne, nm, nx = npos
    mod = dict(ee=ne * (ne - 1) / 2 / b, mm=nm * (nm - 1) / 2 / b, em=ne * nm / b)
    print("b=%d L=%d N=%d seed=%d |X|=%d (edge %d, mid-regime %d), w2+w3=%d" % (b, L, N, seed, nx, ne, nm, nx + L))
    for key in ('ee', 'em', 'mm'):
        m = tot[key] / N
        print("  pairs %s: mean %.4f  model %.4f  ratio %.4f" % (key, m, mod[key], m / mod[key] if mod[key] else float('nan')))
    allm = (tot['ee'] + tot['em'] + tot['mm']) / N; allmod = sum(mod.values())
    print("  pairs all: mean %.4f  model %.4f  ratio %.4f  (sd of ratio ~ %.4f)" % (allm, allmod, allm / allmod, 1 / math.sqrt(allmod * N)))
    print("  hits (middle letters in exterior set): mean %.4f  model(given |set X|) %.4f  ratio %.4f;  mean |set X| %.3f  model %.3f" % (
        tot['hits'] / N, tot['hitexp'] / N, tot['hits'] / tot['hitexp'], tot['setX'] / N, b * (1 - (1 - 1 / b) ** nx)))
    if tot['cntDE']:
        print("  hits on samples with <=2 exterior pairs (%d): mean %.4f model %.4f ratio %.4f" % (
            tot['cntDE'], tot['hitsDE'] / tot['cntDE'], tot['hitexpDE'] / tot['cntDE'], tot['hitsDE'] / tot['hitexpDE']))


main()
