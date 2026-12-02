"""Independent check of the middle-out field cover for bases 64 and 65.

For each base: the n range [start, end) from the definition (digits of n^2 plus
digits of n^3 equal b), then, for coordinate (k0, k1, q0) = (4, 8, 5), the count
of n of the range whose digits [5, 8) equal t, for every t < b^3, computed
without the coordinate formula. Prints a JSON summary and writes per-t counts to
a file so they can be compared with the database rows.
"""
import json
import random
import sys


def nd(x, b):
    d = 0
    while x:
        x //= b
        d += 1
    return d


def niceness_digits(n, b):
    return nd(n * n, b) + nd(n * n * n, b)


def base_range(b):
    # digits(n^2)+digits(n^3) is non-decreasing in n; binary search both ends
    lo, hi = 1, 1
    while niceness_digits(hi, b) < b:
        hi *= 2
    # first n with count >= b
    a, c = 1, hi
    while a < c:
        m = (a + c) // 2
        if niceness_digits(m, b) >= b:
            c = m
        else:
            a = m + 1
    start = a
    assert niceness_digits(start, b) == b, (b, start)
    a, c = start, hi * 4
    while niceness_digits(c, b) <= b:
        c *= 2
    while a < c:
        m = (a + c) // 2
        if niceness_digits(m, b) > b:
            c = m
        else:
            a = m + 1
    end = a
    assert niceness_digits(end - 1, b) == b and niceness_digits(end, b) > b
    return start, end


def count_t(b, start, end, t, k1=8, q0=5):
    """n in [start, end) with digits [q0, k1) == t: n = A*b^k1 + t*b^q0 + x."""
    bk1, bq0 = b**k1, b**q0
    a_lo, a_hi = start // bk1, (end - 1) // bk1
    total = 0
    for A in (a_lo, a_hi) if a_hi > a_lo else (a_lo,):
        lo = A * bk1 + t * bq0
        total += max(0, min(lo + bq0, end) - max(lo, start))
    if a_hi - a_lo > 1:
        total += (a_hi - a_lo - 1) * bq0
    return total


def v_of_n(b, start, end, n, k0=4, k1=8):
    """The module documentation's formula, written out again."""
    bk0, bk1 = b**k0, b**k1
    h0 = start // bk1
    H = (end - 1) // bk1 - h0 + 1
    h, key, low = n // bk1, (n % bk1) // bk0, n % bk0
    return start + key * (H * bk0) + (h - h0) * bk0 + low, H


def main(out_prefix):
    summary = {}
    rnd = random.Random(20261202)
    for b in (64, 65):
        start, end = base_range(b)
        nt = b**3
        counts = [count_t(b, start, end, t) for t in range(nt)]
        assert sum(counts) == end - start, (b, sum(counts), end - start)
        _, H = v_of_n(b, start, end, start)
        q = H * b**5
        # every n's v lies in the quantum of its own digits 5-7 (random n, both ends, the clipped edges)
        bk1 = b**8
        probes = [start, end - 1, start + 1, end - 2]
        probes += [((start // bk1) + 1) * bk1 - 1, ((end - 1) // bk1) * bk1]
        probes += [rnd.randrange(start, end) for _ in range(200_000)]
        seen = set()
        for n in probes:
            v, _ = v_of_n(b, start, end, n)
            t = (n // b**5) % nt
            assert start + t * q <= v < start + (t + 1) * q, (b, n, t, v)
            seen.add(v)
        assert len(seen) == len(set(probes))  # injective on the probes
        zero = [t for t, c in enumerate(counts) if c == 0]
        padded = sum(1 for t, c in enumerate(counts) if c < q)
        summary[b] = {
            "start": str(start), "end": str(end), "n": str(end - start),
            "H": str(H), "quantum": str(q), "fields": nt,
            "v_end": str(start + nt * q),
            "fields_with_no_n": len(zero), "padded_fields": padded,
            "min_count": str(min(counts)), "max_count": str(max(counts)),
            "probes": len(probes),
        }
        with open(f"{out_prefix}_{b}.tsv", "w") as f:
            for t, c in enumerate(counts):
                f.write(f"{t}\t{start + t * q}\t{q}\t{c}\n")
    print(json.dumps(summary, indent=1))


if __name__ == "__main__":
    main(sys.argv[1])
