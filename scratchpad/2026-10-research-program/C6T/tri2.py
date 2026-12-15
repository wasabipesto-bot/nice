#!/usr/bin/env python3
"""C6T design D1, second version: frame scan, triangular greedy on a low block, tail resampling of the volatile
digits. Pure Python integers. See NOTES.md section 2.

  tri2.py scan k nframes seed [dlo dhi]         -> best frames by F-distinct count
  tri2.py run  k d a r seed nsamp tail outfile  -> greedy + nsamp resamplings of the last `tail` steps (time-boxed)
"""
import sys, random, time, math


def digits(x, k):
    s = bin(x)[2:]
    n = (len(s) + k - 1) // k
    s = s.zfill(n * k)
    return [int(s[i:i + k], 2) for i in range((n - 1) * k, -1, -k)]


def D_of(n, k):
    d2 = digits(n * n, k)
    d3 = digits(n ** 3, k)
    return len(set(d2) | set(d3)), len(d2), len(d3)


def dig(x, pos, k, mask):
    return (x >> (k * pos)) & mask


def frame(k, d, a, r):
    b = 1 << k
    m = (b - 2) // 5
    Q = a * b ** m + r
    if Q % d:
        return None
    n0 = Q // d
    d2, d3 = digits(n0 * n0, k), digits(n0 ** 3, k)
    if len(d2) + len(d3) != b:
        return None
    return b, m, Q, n0, d2, d3


def fsets(m, h, l2, l3):
    F2 = list(range(2 * h + 4, m)) + list(range(m + h + 2, l2))
    F3 = list(range(m + 2 * h + 5, 2 * m)) + list(range(2 * m + h + 3, l3))
    return F2, F3


def scan(k, nframes, seed, dlo=None, dhi=None):
    b = 1 << k
    m = (b - 2) // 5
    h = (m - 8) // 3
    rng = random.Random(seed)
    if dhi is None:
        dhi = math.isqrt(b)
    if dlo is None:
        dlo = int(math.sqrt(0.5 * b))
    res = []
    t0 = time.time()
    tried = 0
    bm = None
    while tried < nframes:
        d = rng.randrange(dlo | 1, dhi + 1, 2)
        # a/d must put n0 in I_b: try a random a in a wide range, frame() rejects wrong lengths
        lo = {1: 1.0, 2: 0.5, 3: 1 / 3}[k % 4]
        hi = {1: 1 / 3, 2: 2 / 3, 3: 0.5}[k % 4]
        if k % 4 == 1:
            alo, ahi = d, int(d * b ** (1 / 3))
        else:
            alo, ahi = int(d * b ** lo) + 1, int(d * b ** hi)
        a = rng.randrange(alo, ahi) | 1
        if math.gcd(a, d) != 1:
            continue
        r0 = (-a * pow(b, m, d)) % d
        r = r0 + d * rng.randrange(-d, d)
        fr = frame(k, d, a, r)
        tried += 1
        if fr is None:
            continue
        b, m, Q, n0, d2, d3 = fr
        F2, F3 = fsets(m, h, len(d2), len(d3))
        s = set(d2[q] for q in F2)
        s2 = len(s)
        s.update(d3[q] for q in F3)
        res.append((len(s), s2, d, a, r))
    res.sort(reverse=True)
    print(f"scan k={k} frames={len(res)} of {tried} tried, h={h}, F positions={len(F2)+len(F3)}, {time.time()-t0:.1f}s")
    for x in res[:12]:
        print("  Fdist=%d (square part %d) d=%d a=%d r=%d" % x)
    import statistics
    v = [x[0] for x in res]
    print(f"  mean Fdist={statistics.mean(v):.1f} sd={statistics.pstdev(v):.1f}")
    return res


def extend(st, n, used, t0, t1, rng):
    """choose digits t0..t1-1 of H bottom-up; returns new n, number of steps with < 5 new"""
    k, b, m, d, a, Q, n0 = st
    mask = b - 1
    dd = d * d
    short = 0
    for t in range(t0, t1):
        N2, N3 = n * n, n ** 3
        pos = ((2, t), (2, m + t), (3, t), (3, m + t), (3, 2 * m + t))
        if t == 0:
            best = (-1, 0, None)
            x0 = rng.randrange(b)
            for i in range(b):
                x = (x0 + i * 0x9E3779B1) & mask
                nn = n + dd * x
                M2, M3 = nn * nn, nn ** 3
                v = [dig(M2 if e == 2 else M3, q, k, mask) for e, q in pos]
                sc = sum(1 for w in set(v) if not used[w])
                if sc > best[0]:
                    best = (sc, x, v)
                    if sc == 5:
                        break
            sc, x, v = best
        else:
            rp = Q + d ** 3 * ((n - n0) // dd) - a * b ** m      # d*n = a b^m + r'
            k0, k1, k2, k3, k4 = ((2 * n * dd) & mask, (2 * d * a) & mask, (3 * n * n * dd) & mask,
                                  (6 * a * rp) & mask, (3 * a * a) & mask)
            c0, c1, c2, c3, c4 = [dig(N2 if e == 2 else N3, q, k, mask) for e, q in pos]
            best = (-1, 0, None)
            x0 = rng.randrange(b)
            for i in range(b):
                x = (x0 + i * 0x9E3779B1) & mask
                v0 = (c0 + k0 * x) & mask
                if used[v0]:
                    if best[0] >= 4:
                        continue
                v = (v0, (c1 + k1 * x) & mask, (c2 + k2 * x) & mask, (c3 + k3 * x) & mask, (c4 + k4 * x) & mask)
                sv = set(v)
                sc = sum(1 for w in sv if not used[w])
                if sc > best[0]:
                    best = (sc, x, v)
                    if sc == 5:
                        break
            sc, x, v = best
        nn = n + dd * x * b ** t
        M2, M3 = nn * nn, nn ** 3
        vv = [dig(M2 if e == 2 else M3, q, k, mask) for e, q in pos]
        if list(vv) != list(v):
            print(f"  step {t}: formula {list(v)} exact {vv}", flush=True)
        if sc < 5:
            short += 1
        for w in vv:
            used[w] = 1
        n = nn
    return n, short


def run(k, d, a, r, seed, nsamp, tail, outfile, tbox=480):
    T0 = time.time()
    fr = frame(k, d, a, r)
    assert fr is not None, "bad frame"
    b, m, Q, n0, d2, d3 = fr
    h = (m - 8) // 3
    F2, F3 = fsets(m, h, len(d2), len(d3))
    used = bytearray(b)
    for q in F2:
        used[d2[q]] = 1
    for q in F3:
        used[d3[q]] = 1
    need = (3 * b + 3) // 4
    print(f"k={k} b={b} m={m} d={d} a={a} r={r} h={h} D(frame)={len(set(d2)|set(d3))} F positions={len(F2)+len(F3)} "
          f"F distinct={sum(used)} need={need}", flush=True)
    st = (k, b, m, d, a, Q, n0)
    rng = random.Random(seed)
    n1, short = extend(st, n0, used, 0, h - tail, rng)
    print(f"body done t={time.time()-T0:.1f}s steps short of 5 new: {short} F+C distinct={sum(used)}", flush=True)
    best = (0, None)
    hist = {}
    i = 0
    while i < nsamp and time.time() - T0 < tbox:
        u = bytearray(used)
        n, sh = extend(st, n1, u, h - tail, h, rng)
        Dn, L2, L3 = D_of(n, k)
        assert L2 + L3 == b
        hist[Dn] = hist.get(Dn, 0) + 1
        if Dn > best[0]:
            best = (Dn, n)
            open(outfile, "w").write(hex(n)[2:] + "\n")
            print(f"  sample {i}: D={Dn} ({Dn/b:.4f}) F+C={sum(u)} t={time.time()-T0:.1f}s", flush=True)
        i += 1
    ks = sorted(hist)
    tot = sum(hist.values())
    mean = sum(x * c for x, c in hist.items()) / tot
    sd = (sum((x - mean) ** 2 * c for x, c in hist.items()) / tot) ** 0.5
    print(f"samples={tot} D mean={mean:.1f} sd={sd:.1f} min={ks[0]} max={ks[-1]} need={need} "
          f"{'WITNESS' if best[0] >= need else 'below'} file={outfile} t={time.time()-T0:.1f}s", flush=True)


if __name__ == '__main__':
    if sys.argv[1] == 'scan':
        k, nf, seed = map(int, sys.argv[2:5])
        dl = int(sys.argv[5]) if len(sys.argv) > 5 else None
        dh = int(sys.argv[6]) if len(sys.argv) > 6 else None
        scan(k, nf, seed, dl, dh)
    else:
        k, d, a, r, seed, nsamp, tail = map(int, sys.argv[2:9])
        run(k, d, a, r, seed, nsamp, tail, sys.argv[9], float(sys.argv[10]) if len(sys.argv) > 10 else 480)
