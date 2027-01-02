# Referee A, PR 344: own exact checks of discrepancy / proportions / start and the controls.
# Standard library only. Cuts are compared through t^6 (rational); lengths are enclosed by integer
# sixth roots at scale 10^-40. Grid counts use exact Fractions and the Lean letter definition
# letter(b,k,x) = floor(b^(k+1) x) - b floor(b^k x).
import sys, random, resource
from fractions import Fraction as F
from math import ceil, floor

resource.setrlimit(resource.RLIMIT_DATA, (2_000_000_000, 2_000_000_000)) if sys.platform != 'darwin' else None

A, B = F(1, 2), F(199, 200)
P = 40
S = 10**P


def iroot(n, k):
    # floor(n^(1/k)) for integer n >= 0
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x**(k - 1)) // k
        if y >= x:
            break
        x = y
    while x**k > n:
        x -= 1
    while (x + 1)**k <= n:
        x += 1
    return x


def enc(q):
    # integers lo, hi with lo/S <= q^(1/6) <= hi/S, hi - lo <= 1
    lo = iroot(q.numerator * S**6 // q.denominator, 6)
    hi = lo if F(lo, S)**6 == q else lo + 1
    assert F(lo, S)**6 <= q <= F(hi, S)**6
    return lo, hi


def letter(b, k, x):
    return floor(b**(k + 1) * x) - b * floor(b**k * x)


def event(b, T, Z, t):
    w = [letter(b, T - 1 - j // 2, t**2 if j % 2 == 0 else t**3) for j in range(2 * T)]
    return len(set(w)) == len(w) and all(a in Z for a in w)


def cells(b, T):
    """Cells of I cut by the jumps of floor(D t^2), floor(D t^3); returns list of
    (lo_len, hi_len, u, v) with lengths in units 1/S, plus (ncuts, nsimul)."""
    D = b**T
    sq = set()
    a = 0
    while True:
        a += 1
        q = F(a, D)**3          # t^6 where t^2 = a/D
        if q >= B**6:
            break
        if q > A**6:
            sq.add(q)
    cu = set()
    c = 0
    while True:
        c += 1
        q = F(c, D)**2          # t^6 where t^3 = c/D
        if q >= B**6:
            break
        if q > A**6:
            cu.add(q)
    simul = len(sq & cu)
    cuts = [(A.numerator * S // A.denominator,) * 2]
    cuts += [enc(q) for q in sorted(sq | cu)]
    cuts += [(B.numerator * S // B.denominator,) * 2]
    out = []
    for (l0, h0), (l1, h1) in zip(cuts, cuts[1:]):
        assert h0 < l1
        t = F(h0 + l1, 2 * S)
        u, v = floor(D * t**2), floor(D * t**3)
        out.append((l1 - h0, h1 - l0, u, v))
    return out, len(sq | cu), simul


def digs(x, b, T):
    r = []
    for _ in range(T):
        r.append(x % b)
        x //= b
    return r[::-1]


def cellgood(b, T, u, v, Z):
    w = digs(u, b, T) + digs(v, b, T)
    return len(set(w)) == len(w) and all(a in Z for a in w)


def measure(b, T, cl, Z):
    lo = hi = 0
    runs = 0
    prev = False
    for (l, h, u, v) in cl:
        g = cellgood(b, T, u, v, Z)
        if g:
            lo += l
            hi += h
            if not prev:
                runs += 1
        prev = g
    return F(lo, S), F(hi, S), runs


def grid(N, xi):
    return range(ceil(N * A - xi), ceil(N * B - xi))


def main():
    rnd = random.Random(344)
    totcells = totsim = 0
    ncount = nfrac = nstart = 0
    worst = {}
    worst_frac = 0
    worst4 = 0
    for b in [1, 2, 3, 4, 6, 8, 10, 27]:
        for T in range(3):
            D = b**T
            cl, ncut, sim = cells(b, T)
            totcells += len(cl)
            totsim += sim
            assert len(cl) == ncut + 1
            # sharper: number of cells <= 2D-1-floor(D/4)-floor(D/8)
            assert len(cl) <= 2 * D - 1 - D // 4 - D // 8, (b, T, len(cl))
            Zs = [set(range(b)), set(range(0, b, 2)), {0}, set(), set(range(1, b)),
                  set(range(b + 3)), {b, b + 1}]
            for _ in range(6):
                Zs.append({x for x in range(b + 2) if rnd.random() < 0.6})
            Ns = [F(1), F(5), F(27), F(200), F(45, 7), F(3, 10), F(99, 7), F(1000, 3), F(4), F(41, 10)]
            Ns += [F(rnd.randrange(1, 4000), rnd.randrange(1, 9)) for _ in range(4)]
            xis = [F(0), F(1, 2), F(5, 7), F(-7, 6), F(3), F(-1000, 3), F(rnd.randrange(-99, 99), 17)]
            for Z in Zs:
                lo, hi, runs = measure(b, T, cl, Z)
                for N in Ns:
                    for xi in xis:
                        pts = [F(j) + xi for j in grid(N, xi)]
                        pts = [x / N for x in pts]
                        assert all(A <= t < B for t in pts)
                        # completeness of the grid window
                        j0 = ceil(N * A - xi)
                        assert (F(j0 - 1) + xi) / N < A
                        j1 = ceil(N * B - xi)
                        assert (F(j1) + xi) / N >= B
                        W = len(pts)
                        H = sum(event(b, T, Z, t) for t in pts)
                        for vol in (lo, hi):
                            e = abs(H - N * vol)
                            assert e <= 2 * D - 1
                            key = (b, T)
                            worst[key] = max(worst.get(key, 0), e / D)
                        # sharper (own): error < runs (strict), up to the enclosure width
                        assert min(abs(H - N * lo), abs(H - N * hi)) < runs + F(1, 10**30) or runs == 0 and H == 0
                        assert abs(W - N * F(99, 200)) <= 1
                        ncount += 1
                        fr_lo, fr_hi = lo / F(99, 200), hi / F(99, 200)
                        share = F(H, W) if W else F(0)
                        d = max(abs(share - fr_lo), abs(share - fr_hi))
                        # proportions holds for every N > 0 (own claim): check always
                        assert d <= 8 * D / N, (b, T, N, xi)
                        if N >= 5:
                            nfrac += 1
                            worst_frac = max(worst_frac, d * N / D)
                        # mutant constant 4 (for every N > 0)
                        worst4 = max(worst4, d * N / (4 * D))
                        # start: with alpha = fr_lo/2 when 8D <= alpha N, Z in range b, 2T <= #Z
                        if Z <= set(range(b)) and 2 * T <= len(Z) and N >= 5 and fr_lo > 0:
                            alpha = fr_lo / 2
                            if 8 * D <= alpha * N:
                                num = 1
                                for i in range(2 * T):
                                    num *= len(Z) - i
                                p = F(num, b**(2 * T))
                                assert alpha <= share / p
                                nstart += 1
    print('cells', totcells, 'interior simultaneous cuts', totsim)
    print('count comparisons', ncount, 'fraction comparisons (N>=5)', nfrac, 'start instances with content', nstart)
    print('largest |H - N vol| / D per (b,T):', {k: float(v) for k, v in sorted(worst.items())})
    print('largest |H/W - fraction| * N / D over N >= 5:', float(worst_frac), '(bound 8)')
    print('largest ratio to the mutant bound 4D/N (all N):', float(worst4))
    # endpoint controls at N = 200, xi = 0, T = 0 (every point good)
    ho = sum(1 for j in range(0, 201) if A <= F(j, 200) < B)
    op = sum(1 for j in range(0, 201) if A < F(j, 200) < B)
    cl = sum(1 for j in range(0, 201) if A <= F(j, 200) <= B)
    print('N=200 xi=0: half-open', ho, 'open', op, 'closed', cl, 'grid window', len(grid(F(200), F(0))))
    # simultaneous jump at t = 2/3, b = 27, T = 1
    t = F(2, 3)
    print('t=2/3 b=27 letters', letter(27, 0, t**2), letter(27, 0, t**3),
          'event{8,12}', event(27, 1, {8, 12}, t),
          'left of it', event(27, 1, {8, 12}, t - F(1, 10**6)),
          'left letters', letter(27, 0, (t - F(1, 10**6))**2), letter(27, 0, (t - F(1, 10**6))**3))
    # mutant 2D-2 at T = 0: N = 1, xi = 0 gives W = 0 against 99/200
    W = len(grid(F(1), F(0)))
    print('mutant 2D-2 at T=0, N=1, xi=0: |H - N vol| =', abs(W - F(99, 200)), '> 0 = 2D-2')


if __name__ == '__main__':
    main()
