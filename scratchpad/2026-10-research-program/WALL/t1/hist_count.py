# Exact joint histogram of 2-4 digit tests on n^2, n^3 over an interval J, by the route of Theorem 1
# (tangent on blocks, collinearity correction found by floor sums, digits as floors of affine forms,
# counting by run enumeration of the outer tests and floor sums for the innermost test), compared with
# brute force. Standard library only.
# Usage: python3 hist_count.py CONFIG_NAME   (see CONFIGS at the bottom)
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from collections import Counter
from common import root_interval, forms, extreme_points, floor_sum, digit


def tmax(e, P, b, H):
    M = b ** P
    lo, hi = 0, 1
    while hi * forms(e, 0, hi, P, b, H)[2] < M:
        lo, hi = hi, hi * 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid * forms(e, 0, mid, P, b, H)[2] < M:
            lo = mid
        else:
            hi = mid
    return lo


def lower_region(e, a, t, P, b, H, correct=True):
    """Return (N0, S, EM, M, lo, hi): on u in [lo, hi) the floor of n^e/M is floor((N0+S*u)/M),
    elsewhere in [0,t) it is floor((N0+S*u+EM)/M). Uses floor sums and binary search only."""
    N0, S, EM, M = forms(e, a, t, P, b, H)
    assert t * EM < M, 'hypothesis T*E < 1 fails'
    if not correct:
        return N0, S, EM, M, 0, t
    ext = extreme_points(t, N0, S, EM, M)
    if ext is None:
        return N0, S, EM, M, 0, t
    (u1, z1), (u2, z2) = ext
    if u1 == u2:
        g = lambda u: (a + u) ** e - M * z1
    else:
        g = lambda u: (a + u) ** e * (u2 - u1) - M * (z1 * (u2 - u1) + (z2 - z1) * (u - u1))
    # g is convex on u >= 0 (a + u >= 0); lower region = {g < 0}, an interval.
    lo, hi = 0, t - 1
    while lo < hi:  # argmin: first u with g(u+1) - g(u) >= 0
        mid = (lo + hi) // 2
        if g(mid + 1) - g(mid) >= 0:
            hi = mid
        else:
            lo = mid + 1
    m = lo
    if g(m) >= 0:
        return N0, S, EM, M, 0, 0
    lo, hi = 0, m  # first u in [0, m] with g(u) < 0 (g nonincreasing there)
    while lo < hi:
        mid = (lo + hi) // 2
        if g(mid) < 0:
            hi = mid
        else:
            lo = mid + 1
    left = lo
    lo, hi = m, t  # first u in [m, t) with g(u) >= 0, else t
    while lo < hi:
        mid = (lo + hi) // 2
        if g(mid) >= 0:
            hi = mid
        else:
            lo = mid + 1
    return N0, S, EM, M, left, lo


def hist_lin(tests_aff, V, b, out, prefix=()):
    """tests_aff: list of (c, s, D) with digit = floor((c + s*v)/D) mod b, s >= 0, v in [0, V).
    Adds counts of the digit words to Counter out (key = prefix + digits in the given order)."""
    if V <= 0:
        return
    if len(tests_aff) == 1:
        c, s, D = tests_aff[0]
        bD = b * D
        for d in range(b):
            k = floor_sum(V, bD, s, c - d * D) - floor_sum(V, bD, s, c - (d + 1) * D)
            if k:
                out[prefix + (d,)] += k
        return
    # outer test = the first one (caller orders slowest first); enumerate runs of its quotient
    (c, s, D), rest = tests_aff[0], tests_aff[1:]
    v = 0
    while v < V:
        q = (c + s * v) // D
        if s == 0:
            v_end = V
        else:
            v_end = min(V, -((-((q + 1) * D - c)) // s))  # first v with c + s v >= (q+1) D
        shifted = [(cc + ss * v, ss, DD) for (cc, ss, DD) in rest]
        hist_lin(shifted, v_end - v, b, out, prefix + (q % b,))
        v = v_end


def fast_hist(b, J, tests, Tblk, residues=None, correct=True):
    L = (b + 3) // 5
    H = b ** L
    lo, hi = J
    P = {}
    for e, pos in tests:
        P[e] = min(P.get(e, 10 ** 9), pos)
    # order tests slowest first (fewest quotient runs per unit of u); remember the permutation
    def rate(t):
        e, pos = t
        return e * H ** (e - 1) / b ** pos
    order = sorted(range(len(tests)), key=lambda i: rate(tests[i]))
    out = Counter()
    nblocks = npieces = 0
    a = lo
    while a < hi:
        t = min(Tblk, hi - a)
        reg = {e: lower_region(e, a, t, P[e], b, H, correct) for e in P}
        cuts = {0, t}
        for e, r in reg.items():
            cuts.update((r[4], r[5]))
        cuts = sorted(x for x in cuts if 0 <= x <= t)
        for x0, x1 in zip(cuts, cuts[1:]):
            if x1 <= x0:
                continue
            npieces += 1
            aff = []
            for i in order:
                e, pos = tests[i]
                N0, S, EM, M, l, h = reg[e]
                up = not (l <= x0 < h)
                c = N0 + (EM if up else 0)
                aff.append((c, S, M * b ** (pos - P[e])))
            if residues is None:
                hist_lin([(c + s * x0, s, D) for (c, s, D) in aff], x1 - x0, b, out)
            else:
                m = b - 1
                for r in residues:
                    u0 = x0 + ((r - (a + x0)) % m)
                    if u0 >= x1:
                        continue
                    V = (x1 - 1 - u0) // m + 1
                    hist_lin([(c + s * u0, s * m, D) for (c, s, D) in aff], V, b, out)
        nblocks += 1
        a += t
    # restore the caller's order of tests in the keys
    inv = [order.index(i) for i in range(len(tests))]
    res = Counter()
    for k, v in out.items():
        res[tuple(k[j] for j in inv)] += v
    return res, nblocks, npieces


def brute_hist(b, J, tests, residues=None):
    out = Counter()
    rs = None if residues is None else set(residues)
    for n in range(*J):
        if rs is not None and n % (b - 1) not in rs:
            continue
        sq, cu = n * n, n * n * n
        out[tuple(digit(sq if e == 2 else cu, pos, b) for e, pos in tests)] += 1
    return out


def ab_residues(b):
    return [r for r in range(b - 1) if (r * r + r ** 3 - b * (b - 1) // 2) % (b - 1) == 0]


def run(name, b, tests, Jlen=None, use_ab=False, seed=1, Tmode='max'):
    L = (b + 3) // 5
    H = b ** L
    s, e_ = root_interval(b)
    if Jlen is None or Jlen >= e_ - s:
        J = (s, e_)
    else:
        rnd = random.Random(seed)
        st = rnd.randrange(s, e_ - Jlen)
        J = (st, st + Jlen)
    P = {}
    for e, pos in tests:
        P[e] = min(P.get(e, 10 ** 9), pos)
    T = min(tmax(e, P[e], b, H) for e in P)
    res = ab_residues(b) if use_ab else None
    t0 = time.time()
    fh, nb, npc = fast_hist(b, J, tests, T, res)
    t1 = time.time()
    bh = brute_hist(b, J, tests, res)
    t2 = time.time()
    unc, _, _ = fast_hist(b, J, tests, T, res, correct=False)
    diff = sum(abs(fh[k] - bh[k]) for k in set(fh) | set(bh))
    diffu = sum(abs(unc[k] - bh[k]) for k in set(unc) | set(bh))
    eq = ''
    if len(tests) == 2 and tests[0][0] != tests[1][0]:
        eq = f' equal-digit count fast={sum(v for k, v in fh.items() if k[0] == k[1])} brute={sum(v for k, v in bh.items() if k[0] == k[1])}'
    print(f'{name}: b={b} L={L} J=[{J[0]},{J[1]}) |J|={J[1]-J[0]} A_b={use_ab} tests={tests} T={T} blocks={nb} pieces={npc} '
          f'cells={len(bh)} total={sum(bh.values())} | fast vs brute L1 diff={diff} | uncorrected-tangent L1 diff={diffu}{eq} '
          f'| time fast {t1-t0:.1f}s brute {t2-t1:.1f}s', flush=True)
    return diff


CONFIGS = {
    'b25full': [('b25-pair-eq-full', 25, [(2, 5), (3, 10)], None, False)],
    'b25': [('b25-pair-eq', 25, [(2, 5), (3, 10)], 30000, False),
            ('b25-three-full', 25, [(2, 5), (3, 12), (2, 8)], None, False),
            ('b25-four-Ab', 25, [(2, 5), (2, 7), (3, 12), (3, 13)], 2000000, True)],
    'b32_40': [('b32-three', 32, [(3, 10), (2, 12), (3, 16)], 1500000, False),
               ('b32-three-Ab', 32, [(2, 4), (2, 9), (3, 15)], 500000, True),
               ('b37-four-Ab', 37, [(3, 12), (2, 10), (2, 13), (3, 18)], 600000, True),
               ('b40-pair-eq', 40, [(2, 8), (3, 16)], 30000, False),
               ('b40-three', 40, [(3, 9), (2, 14), (3, 20)], 200000, False)],
}

def random_configs(seed, count=40):
    rnd = random.Random(seed)
    bases = [b for b in range(25, 41) if b % 5 != 1]
    bad = 0
    for i in range(count):
        b = rnd.choice(bases)
        L = (b + 3) // 5
        H = b ** L
        while True:
            k = rnd.randrange(2, 5)
            tests = []
            for _ in range(k):
                e = rnd.choice((2, 3))
                pos = rnd.randrange(1, 2 * L + 1) if e == 2 else rnd.randrange(L + 1, 3 * L + 1)
                if (e, pos) not in tests:
                    tests.append((e, pos))
            if len(tests) < 2:
                continue
            P = {}
            for e, pos in tests:
                P[e] = min(P.get(e, 10 ** 9), pos)
            T = min(tmax(e, P[e], b, H) for e in P)
            if T < 1:
                continue
            rates = sorted(e * H ** (e - 1) / b ** pos * T for e, pos in tests)
            work = 1.0
            for r in rates[:-1]:
                work *= 1 + r
            if work <= 60:
                break
        bad += run(f'rand{i}', b, tests, 200000, rnd.random() < 0.3, seed=i) != 0
    print(f'random configs: {count}, with any difference: {bad}')


if __name__ == '__main__':
    if sys.argv[1] == 'random':
        random_configs(int(sys.argv[2]))
    else:
        for cfg in CONFIGS[sys.argv[1]]:
            run(*cfg)
