#!/usr/bin/env python3
"""C6T design D1: rational frame n0 = (a b^m + r)/d, low block n = n0 + d^2 H, H < b^h chosen bottom-up so that
the five exactly controlled digits per step (positions t, m+t of n^2 and t, m+t, 2m+t of n^3) are new values.
Exact integers throughout; every step is checked against the full powers.

usage: tri.py k d a r [h] [seed] [nsamp] [tail]
"""
import sys, random


def digits(x, k, b):
    """base-b digits of x, least significant first (b = 2^k)"""
    s = bin(x)[2:]
    n = (len(s) + k - 1) // k
    s = s.zfill(n * k)
    return [int(s[i:i + k], 2) for i in range((n - 1) * k, -1, -k)]


def lens_ok(n, k, b):
    l2 = (n * n).bit_length()
    l3 = (n ** 3).bit_length()
    return (l2 + k - 1) // k + (l3 + k - 1) // k == b


def D_of(n, k, b):
    d2 = digits(n * n, k, b)
    d3 = digits(n ** 3, k, b)
    return len(set(d2) | set(d3)), len(d2), len(d3)


def dig(x, pos, k, b):
    return (x >> (k * pos)) & (b - 1)


def run(k, d, a, r, h=None, seed=1, nsamp=0, tail=2, verbose=True):
    b = 1 << k
    m = (b - 2) // 5
    Q = a * b ** m + r
    assert Q % d == 0, "frame not integral"
    n0 = Q // d
    assert lens_ok(n0, k, b), "frame not in I_b"
    if h is None:
        h = (m - 8) // 3
    rng = random.Random(seed)
    N2, N3 = n0 * n0, n0 ** 3
    d2, d3 = digits(N2, k, b), digits(N3, k, b)
    l2, l3 = len(d2), len(d3)
    # position classes
    F2 = list(range(2 * h + 4, m)) + list(range(m + h + 2, l2))
    F3 = list(range(m + 2 * h + 5, 2 * m)) + list(range(2 * m + h + 3, l3))
    used = bytearray(b)
    for q in F2:
        used[d2[q]] = 1
    for q in F3:
        used[d3[q]] = 1
    Fdist = sum(used)
    if verbose:
        print(f"k={k} b={b} m={m} d={d} a={a} r={r} h={h} D(frame)={D_of(n0,k,b)[0]} "
              f"F positions={len(F2)+len(F3)} F distinct={Fdist}", flush=True)
    mask = b - 1
    xs = []
    n = n0
    dd = d * d
    fails = 0
    hist = []  # (n before step, used before step) for the tail resampling
    for t in range(h):
        if t >= h - tail:
            hist.append((n, bytes(used), t))
        N2, N3 = n * n, n ** 3
        pos = [(2, t), (2, m + t), (3, t), (3, m + t), (3, 2 * m + t)]
        if t == 0:
            # exact brute force (the step is not affine at t = 0)
            best = None
            cand = list(range(b))
            rng.shuffle(cand)
            for x in cand:
                nn = n + dd * x
                M2, M3 = nn * nn, nn ** 3
                v = [dig(M2 if e == 2 else M3, q, k, b) for e, q in pos]
                sc = sum(1 for w in set(v) if not used[w])
                if best is None or sc > best[0]:
                    best = (sc, x, v)
                    if sc == 5:
                        break
            sc, x, v = best
        else:
            rp = (Q + d ** 3 * (n - n0) // dd)  # d*n = a b^m + r'
            kap = [(2 * n * dd) & mask, (2 * d * a) & mask, (3 * n * n * dd) & mask,
                   (6 * a * (rp - a * b ** m)) & mask, (3 * a * a) & mask]
            c = [dig(N2 if e == 2 else N3, q, k, b) for e, q in pos]
            c0, c1, c2, c3, c4 = c
            k0, k1, k2, k3, k4 = kap
            best = (-1, 0, None)
            x0 = rng.randrange(b)
            for i in range(b):
                x = (x0 + i * 0x9E3779B1) & mask
                v = ((c0 + k0 * x) & mask, (c1 + k1 * x) & mask, (c2 + k2 * x) & mask,
                     (c3 + k3 * x) & mask, (c4 + k4 * x) & mask)
                sv = set(v)
                sc = len(sv) - used[v[0]] - used[v[1]] - used[v[2]] - used[v[3]] - used[v[4]]
                if len(sv) < 5:
                    sc = sum(1 for w in sv if not used[w])
                if sc > best[0]:
                    best = (sc, x, v)
                    if sc == 5:
                        break
            sc, x, v = best
            v = list(v)
        nn = n + dd * x * b ** t
        M2, M3 = nn * nn, nn ** 3
        vv = [dig(M2 if e == 2 else M3, q, k, b) for e, q in pos]
        if vv != v:
            fails += 1
            if verbose:
                print(f"  step {t}: predicted {v} actual {vv}", flush=True)
            v = vv
        if sc < 5:
            if verbose and (t < 5 or t % 50 == 0):
                print(f"  step {t}: only {sc} new", flush=True)
        for w in v:
            used[w] = 1
        n = nn
        xs.append(x)
    Dn, L2, L3 = D_of(n, k, b)
    assert L2 + L3 == b
    if verbose:
        print(f"greedy done: controlled+F distinct={sum(used)} formula mismatches={fails} "
              f"D={Dn} D/b={Dn/b:.4f} target={3*b//4 + (1 if 3*b%4 else 0)}", flush=True)
    return n, Dn, hist, dict(k=k, b=b, m=m, d=d, a=a, r=r, h=h, Q=Q, n0=n0)


if __name__ == '__main__':
    k, d, a, r = map(int, sys.argv[1:5])
    h = int(sys.argv[5]) if len(sys.argv) > 5 and sys.argv[5] != '-' else None
    seed = int(sys.argv[6]) if len(sys.argv) > 6 else 1
    n, Dn, hist, info = run(k, d, a, r, h, seed)
    print("n =", hex(n)[:60] + "...")
    if len(sys.argv) > 7:
        open(sys.argv[7], "w").write(hex(n)[2:] + "\n")
