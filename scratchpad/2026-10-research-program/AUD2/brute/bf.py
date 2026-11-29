#!/usr/bin/env python3
"""Independent definitions for AUD2/BRUTE, in Python integers (no code shared with the nice repository).

  python3 bf.py range <b>                      the base's range, from the definition (len(n^2) + len(n^3) == b)
  python3 bf.py blocks <b> <lo> <hi> <table>   per block of b^4 n (n div b^4) meeting [lo, hi): the exact number of
                                               top digits of n^2 and n^3 (positions >= 10) constant over the block
                                               clipped to the range; writes "j2 j3" lines; prints the maxima
  python3 bf.py window <b> <lo> <hi> <table> <prefix> <table_lo>   every n of [lo, hi) from the definitions (table:
                                               bf.py blocks output starting at the block of table_lo); prints the sets
                                               sizes and writes them to stdout-adjacent files <lo>.py.{B10,B12,Bs,Ps}
"""
import sys

K = 10  # lowest position a top certifies (positions >= K), the bottom's digit count


def digits(x, b):
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def icbrt_ceil(x):
    lo, hi = 0, 1
    while hi ** 3 < x:
        hi *= 2
    while lo < hi:
        m = (lo + hi) // 2
        if m ** 3 >= x:
            hi = m
        else:
            lo = m + 1
    return lo


def brange(b):
    """[start, end): the n with len(n^2) + len(n^3) == b, by search from the definition."""
    # total digit count is non-decreasing in n; find first n with total >= b and first with total > b
    def tot(n):
        return len(digits(n * n, b)) + len(digits(n ** 3, b))

    def first(pred):
        hi = 1
        while not pred(hi):
            hi *= 2
        lo = hi // 2
        while lo < hi:
            m = (lo + hi) // 2
            if pred(m):
                hi = m
            else:
                lo = m + 1
        return lo

    return first(lambda n: tot(n) >= b), first(lambda n: tot(n) > b)


def cert_len(a, c, e, b):
    """Number of digits of n^e at positions >= K, from the top down, equal at both ends of [a, c] (so constant over
    it, n^e being monotone); 0 when the length of n^e changes over [a, c]."""
    da, dc = digits(a ** e, b), digits(c ** e, b)
    if len(da) != len(dc):
        return 0
    j = 0
    p = len(da) - 1
    while p >= K and da[p] == dc[p]:
        j += 1
        p -= 1
    return j


def blocks(b, lo, hi):
    start, end = brange(b)
    w = b ** 4
    rows = []
    for blk in range(lo // w, (hi - 1) // w + 1):
        a, c = max(blk * w, start), min(blk * w + w - 1, end - 1)
        rows.append((cert_len(a, c, 2, b), cert_len(a, c, 3, b), a, c))
    return rows


def cert_valid(b, j2, j3, a):
    """The block's certified digits (read off its first n) are distinct."""
    s, c = digits(a * a, b), digits(a ** 3, b)
    ds = (s[len(s) - j2:] if j2 else []) + (c[len(c) - j3:] if j3 else [])
    return distinct(ds)


def ok_res(n, b):
    m = b - 1
    return (n * n * (n + 1)) % m == (b * (b - 1) // 2) % m


def distinct(ds):
    return len(set(ds)) == len(ds)


def classify(n, b, j2, j3):
    """(B10, B12, Bstar, Pstar) for n in A: B_{L,10} with fixed J = 10, and the exact-certificate versions."""
    s, c = digits(n * n, b), digits(n ** 3, b)
    low10 = s[:10] + c[:10]
    low12 = s[:12] + c[:12]
    hi10 = s[-10:] + c[-10:]
    cert = (s[len(s) - j2:] if j2 else []) + (c[len(c) - j3:] if j3 else [])
    return (distinct(low10 + hi10), distinct(low12 + hi10), distinct(low10 + cert), distinct(low12 + cert))


def main():
    cmd = sys.argv[1]
    if cmd == "range":
        b = int(sys.argv[2])
        print(*brange(b))
    elif cmd == "blocks":
        b, lo, hi, out = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
        rows = blocks(b, lo, hi)
        with open(out, "w") as f:
            for j2, j3, _, _ in rows:
                f.write(f"{j2} {j3}\n")
        clipped = sum(1 for _, _, a, c in rows if c - a + 1 != b ** 4)
        print(f"blocks {len(rows)} clipped {clipped} max j2 {max(r[0] for r in rows)} max j3 "
              f"{max(r[1] for r in rows)} max total {max(r[0] + r[1] for r in rows)} min total "
              f"{min(r[0] + r[1] for r in rows)}")
    elif cmd == "select":
        # select <b> <seed> <want> <span>: draw interval indices from random.Random(seed) over the base's aligned
        # intervals of <span> n; keep the first <want> at least half of whose blocks have distinct certificates (else the
        # interval holds almost no survivors: a block with a repeated certificate has none); prints every draw with its count of valid blocks
        import random
        b, seed, want, span = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
        start, end = brange(b)
        i0, i1 = -(-start // span), end // span
        R = random.Random(seed)
        kept = 0
        draws = 0
        while kept < want:
            k = R.randrange(i0, i1)
            draws += 1
            rows = blocks(b, k * span, (k + 1) * span)
            nv = sum(cert_valid(b, j2, j3, a) for j2, j3, a, _ in rows)
            ok = 2 * nv >= len(rows)
            print(f"draw {draws} k {k} lo {k * span} hi {(k + 1) * span} valid blocks {nv}/{len(rows)}"
                  + (" KEPT" if ok else ""))
            kept += ok
    elif cmd == "window":
        b, lo, hi, tab, pref = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5], sys.argv[6]
        js = [tuple(map(int, l.split())) for l in open(tab)]
        w = b ** 4
        sets = {k: [] for k in ("B10", "B12", "Bs", "Ps")}
        na = nlow = 0
        for n in range(lo, hi):
            if not ok_res(n, b):
                continue
            na += 1
            nlow += distinct(digits(n * n, b)[:10] + digits(n ** 3, b)[:10])
            j2, j3 = js[n // w - int(sys.argv[7]) // w]
            r = classify(n, b, j2, j3)
            for k, v in zip(("B10", "B12", "Bs", "Ps"), r):
                if v:
                    sets[k].append(n)
        for k, v in sets.items():
            with open(f"{pref}.{k}", "w") as f:
                f.writelines(f"{n}\n" for n in v)
        print(f"A {na} lowL1 {nlow} " + " ".join(f"{k} {len(v)}" for k, v in sets.items()))


if __name__ == "__main__":
    main()
