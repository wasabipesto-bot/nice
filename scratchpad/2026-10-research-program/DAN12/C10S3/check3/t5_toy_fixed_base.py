# Toy-size sanity check of the fixed-base statement: exact law of s_3 on I_w = {n : b^(w-1) <= n^3 < b^w}
# against (b-1) nu(s) U_w(s), total variation, b fixed, w growing. Integer cube roots by Newton.
import sys, math, random, time

def icbrt(x):  # floor cube root, Newton, exact integers
    if x < 0: raise ValueError
    if x < 2: return x
    y = 1 << ((x.bit_length() + 2) // 3)
    while True:
        z = (2 * y + x // (y * y)) // 3
        if z >= y: break
        y = z
    while y ** 3 > x: y -= 1
    while (y + 1) ** 3 <= x: y += 1
    return y

def interval(b, w):
    lo = b ** (w - 1); hi = b ** w
    N1 = icbrt(lo - 1) + 1          # least n with n^3 >= b^(w-1)
    N2 = icbrt(hi - 1) + 1          # least n with n^3 >= b^w
    assert N1 ** 3 >= lo and (N1 - 1) ** 3 < lo and (N2 - 1) ** 3 < hi and N2 ** 3 >= hi
    return N1, N2

def U(b, w):
    dist = [1.0 / b] * b
    for _ in range(w - 1):
        L = len(dist); pre = [0.0]
        acc = 0.0
        for v in dist:
            acc += v; pre.append(acc)
        dist = [(pre[min(x, L - 1) + 1] - pre[max(0, x - b + 1)]) / b for x in range(L + b - 1)]
    return dist

def model(b, w, N1, N2):
    m = b - 1
    cnt = [0] * m
    M = N2 - N1
    for x in range(m):   # count n in [N1, N2) with n = x mod m
        first = N1 + ((x - N1) % m)
        cnt[x] = 0 if first >= N2 else (N2 - 1 - first) // m + 1
    nu = [0.0] * m
    for x in range(m):
        nu[(x ** 3) % m] += cnt[x] / M
    Uw = U(b, w)
    return [(m * nu[s % m]) * Uw[s] for s in range(len(Uw))], Uw

def digsum_fn(b):
    if b == 8:
        def ds8(x):
            t = oct(x)[2:].encode()
            return sum(t) - 48 * len(t)
        return ds8
    CH = 6; B6 = b ** CH
    tab = [0] * B6
    for i in range(1, B6):
        tab[i] = tab[i // b] + i % b
    def ds(x):
        s = 0
        while x:
            x, r = divmod(x, B6); s += tab[r]
        return s
    return ds

def check_ds(b, ds):
    rng = random.Random(1)
    for _ in range(2000):
        x = rng.randrange(1, b ** 40)
        s = 0; y = x
        while y:
            y, r = divmod(y, b); s += r
        assert ds(x) == s, (b, x)

def tv(P, Q):
    n = max(len(P), len(Q))
    return 0.5 * sum(abs((P[i] if i < len(P) else 0) - (Q[i] if i < len(Q) else 0)) for i in range(n))

def exact(b, wlist):
    ds = digsum_fn(b); check_ds(b, ds)
    print('b=%d exact laws (all n in I_w)' % b)
    for w in wlist:
        t0 = time.time()
        N1, N2 = interval(b, w)
        M = N2 - N1
        cnt = [0] * (w * (b - 1) + 1)
        for n in range(N1, N2):
            cnt[ds(n * n * n)] += 1
        P = [c / M for c in cnt]
        Mod, Uw = model(b, w, N1, N2)
        d = tv(P, Mod); d0 = tv(P, Uw)
        mean = sum(s * p for s, p in enumerate(P)) - w * (b - 1) / 2
        print('  w=%2d M=%9d TV(P, (b-1)nu U_w)=%.4f sqrt(w)*TV=%.3f | TV(P, U_w)=%.4f | mean(s3)-c_w=%+.2f  [%.1fs]' %
              (w, M, d, math.sqrt(w) * d, d0, mean, time.time() - t0))
        sys.stdout.flush()

def sampled(b, wlist, nsamp, seed=11):
    rng = random.Random(seed)
    CH = 3; B3 = b ** CH
    tab = [0] * B3
    for i in range(1, B3):
        tab[i] = tab[i // b] + i % b
    def ds(x):
        s = 0
        while x:
            x, r = divmod(x, B3); s += tab[r]
        return s
    check_ds(b, ds)
    print('b=%d sampled, %d n per w' % (b, nsamp))
    for w in wlist:
        t0 = time.time()
        N1, N2 = interval(b, w)
        cnt = {}
        for _ in range(nsamp):
            n = rng.randrange(N1, N2)
            s = ds(n * n * n); cnt[s] = cnt.get(s, 0) + 1
        Mod, Uw = model(b, w, N1, N2)
        P = [0.0] * len(Mod)
        for s, c in cnt.items():
            P[s] = c / nsamp
        d = tv(P, Mod); d0 = tv(P, Uw)
        # sampling floor: TV between an n-sample of the model itself and the model (model renormalised)
        tot = sum(Mod); cum = []; acc = 0.0
        for v in Mod:
            acc += v / tot; cum.append(acc)
        import bisect
        floors = []
        for rep in range(2):
            c2 = [0] * len(Mod)
            for _ in range(nsamp):
                c2[min(bisect.bisect_left(cum, rng.random()), len(Mod) - 1)] += 1
            floors.append(tv([c / nsamp for c in c2], [v / tot for v in Mod]))
        print('  w=%3d TV(sample, model)=%.4f  floor(model-vs-own-sample)=%.4f,%.4f  TV(sample, U_w)=%.4f  [%.1fs]' %
              (w, d, floors[0], floors[1], d0, time.time() - t0))
        sys.stdout.flush()

if __name__ == '__main__':
    part = sys.argv[1]
    if part == '7':
        exact(7, list(range(9, 25)))
    elif part == '8':
        exact(8, list(range(9, 25)))
    elif part == '7x':
        exact(7, [25, 26, 27])
    elif part == '8x':
        exact(8, [25, 26])
    elif part == '127':
        sampled(127, [30, 120, 480], int(sys.argv[2]))
    elif part == '127big':
        sampled(127, [120, 480], int(sys.argv[2]), seed=29)
