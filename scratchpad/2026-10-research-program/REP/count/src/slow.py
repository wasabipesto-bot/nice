#!/usr/bin/env python3
"""Independent slow reference: K(n) = number of distinct base-b digits of n^2 || n^3, with Python integers.

  slow.py ranges                      -> ranges for T in {b-1, b, b+1}, b = 10..36 (merged, boundary-checked), CSV
  slow.py check <b> <T> <lo> <hi> <dumpfile>
                                      -> compare the counter's dump (one byte K per n) with this implementation
  slow.py hist <b> <T> <lo> <hi>      -> histogram from this implementation
"""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
import contextlib, io  # noqa: E402
with contextlib.redirect_stdout(io.StringIO()):  # exposure.py prints its sizing table on import
    from exposure import length_range  # noqa: E402

def digits(x, b):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    return out

def KT(n, b):
    d = digits(n * n, b) + digits(n ** 3, b)
    return len(set(d)), len(d)

def tlen(n, b):
    return len(digits(n * n, b)) + len(digits(n ** 3, b))

def first_ge(b, T):
    # smallest n >= 1 with tlen(n) >= T, by bisection (tlen is nondecreasing in n)
    lo, hi = 1, 2
    while tlen(hi, b) < T: hi *= 2
    while lo < hi:
        m = (lo + hi) // 2
        if tlen(m, b) >= T: hi = m
        else: lo = m + 1
    return lo

def merged_range(b, T):
    iv = length_range(b, T)
    # independent: bisection on the monotone length function
    a, c = first_ge(b, T), first_ge(b, T + 1)
    if not iv:
        assert a == c, (b, T, a, c)
        return None
    assert (a, c) == (iv[0][0], iv[-1][1]), (b, T, a, c, iv)
    lo, hi = iv[0]
    for a, c in iv[1:]:
        assert a == hi, (b, T, iv)  # pieces must be contiguous (T is monotone in n)
        hi = c
    # independent boundary check by direct digit lengths
    assert tlen(lo, b) == T and tlen(hi - 1, b) == T, (b, T)
    assert tlen(lo - 1, b) != T and tlen(hi, b) != T, (b, T)
    assert (hi ** 3) < 2 ** 128
    return lo, hi

if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "ranges":
        print("base,T,n_lo,n_hi_exclusive,N")
        for b in range(10, 37):
            for T in (b - 1, b, b + 1):
                r = merged_range(b, T)
                if r is None:
                    print(f"{b},{T},0,0,0")
                else:
                    print(f"{b},{T},{r[0]},{r[1]},{r[1]-r[0]}")
    elif cmd == "check":
        b, T, lo, hi = map(int, sys.argv[2:6])
        data = open(sys.argv[6], "rb").read()
        assert len(data) == hi - lo, (len(data), hi - lo)
        for i, n in enumerate(range(lo, hi)):
            K, t = KT(n, b)
            if t != T or data[i] != K:
                print(f"MISMATCH b={b} T={T} n={n} slow K={K} t={t} counter K={data[i]}")
                sys.exit(1)
        print(f"OK b={b} T={T} n=[{lo},{hi}) count={hi-lo}")
    elif cmd == "hist":
        b, T, lo, hi = map(int, sys.argv[2:6])
        h = {}
        for n in range(lo, hi):
            K, t = KT(n, b)
            assert t == T
            h[K] = h.get(K, 0) + 1
        for K in sorted(h):
            print(f"H,{b},{T},{K},{h[K]}")
