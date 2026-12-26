# PR 186 referee B: the size bookkeeping of the guide ("Ensuring the three triples exist") on exact integers,
# random and boundary (b, B, m, n), with mutants that must fail.  Hypotheses: b >= 2, B >= b (any integer),
# n <= B, m^6 <= 100^6 b B^3, (m n)^3 > 1000^3 b B^3.  q = bB.  Standard library only.
import random, sys

def iroot(v, k):  # floor of v^(1/k)
    lo, hi = 0, 1
    while hi ** k <= v: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** k <= v: lo = mid
        else: hi = mid
    return lo

def claims(b, B, m, n, c4400=4400, c450=450000, c54=54, c2187=2187):
    q = b * B
    t = c4400 * q // (n * n) + 1
    p = (n - 1) // c54
    out = {}
    out['m>1100'] = m > 1100
    out['n>108'] = n > 108
    out['m<=10n'] = m <= 10 * n
    out['m^2<=10000q'] = m * m <= 10000 * q
    out['mn^2>=10000q'] = m * n * n >= 10000 * q
    out['1<=t<m'] = 1 <= t < m
    out['p>=2'] = p >= 2
    out['54p<n<=81p'] = c54 * p < n <= 81 * p
    out['tm^2<=450000q'] = t * m * m <= c450 * q
    out['3tp^2>2q'] = 3 * t * p * p > 2 * q          # A >= 3t, so A p^2 > 2q
    out['2187tB^2<=mn^3'] = c2187 * t * B * B <= m * n ** 3
    # A <= 6tq/m (A = 3d, d <= 2tq/m), delta <= 9B/n: A delta^3 <= 2qB   (checked as rationals, cleared)
    out['Adelta^3<=2qB'] = 6 * t * q * (9 * B) ** 3 * 1 <= 2 * q * B * m * n ** 3
    return out

def sample(rng):
    while True:
        b = int(round(2 ** rng.uniform(1, 40)))
        B = b * int(round(2 ** rng.uniform(0, 60)))
        if rng.random() < 0.2: B = b ** rng.randint(1, 8)
        R = b * B ** 3
        mmax = iroot(100 ** 6 * R, 6)
        mmax = min(mmax, b * B)
        if mmax < 2: continue
        mode = rng.random()
        if mode < 0.3: m = mmax
        elif mode < 0.4: m = max(1, mmax - rng.randint(0, 5))
        else: m = rng.randint(1, mmax)
        # least n with (mn)^3 > 1000^3 R
        T = 1000 ** 3 * R
        lo, hi = 0, B + 1
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if (m * mid) ** 3 > T: hi = mid
            else: lo = mid
        nmin = hi
        if nmin > B: continue
        r = rng.random()
        n = nmin if r < 0.3 else (B if r < 0.4 else rng.randint(nmin, B))
        return b, B, m, n

def main():
    rng = random.Random(186)
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
    fails = {}; tested = 0
    mut = {'4400->1000': dict(c4400=1000), '450000->300000': dict(c450=300000), '54->40': dict(c54=40),
           '2187->4000': dict(c2187=4000)}
    mfails = {k: 0 for k in mut}
    for _ in range(N):
        b, B, m, n = sample(rng)
        tested += 1
        for k, v in claims(b, B, m, n).items():
            if not v: fails.setdefault(k, []).append((b, B, m, n))
        for k, kw in mut.items():
            if not all(claims(b, B, m, n, **kw).values()): mfails[k] += 1
    print(f"scales: {tested} violating-size samples (b up to 2^40, any B >= b, m <= 100H, (mn)^3 > 1000^3 bB^3)")
    keys = list(claims(2, 2 ** 30, 2000, 2 ** 29).keys())
    for k in keys:
        f = fails.get(k, [])
        print(f"   {k:18s} failures {len(f)}" + (f"  first {f[0]}" if f else ""))
    for k in mut: print(f"   mutant {k:16s} samples where some claim fails: {mfails[k]}")

main()
