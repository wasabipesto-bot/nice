"""conj6k2 audit, extra check 1: build each root from the contributed row by the block formula as the contribution
states it (contrib/lumen/c6-witnesses/NOTES.md lines 24-28), and compute exactly: membership in I_b, the lengths,
D = number of distinct base-b digit values among the digits of n^2 and of n^3, and residues of n for comparison with
the Lean definitions. Own code; Python integers for the construction, GMP (via ctypes, libgmp.so.10) only for the
two multiplications n*n and n*n*n. Run on eventeo: nice -n 19 python3 -I roots.py <rows.txt> <k> [<k> ...]

n = f p^2 b^(L-3) + (b^E - 1)/p + A b^E + sum_{i=1}^{s-1} ((B + (i-1) Delta) mod M) b^(E - i m) + C,
b = 2^k, p = b - 1, L = floor((b+3)/5), E = s m.
"""
import ctypes, sys, time, hashlib

gmp = ctypes.CDLL('libgmp.so.10')


class MPZ(ctypes.Structure):
    _fields_ = [('alloc', ctypes.c_int), ('size', ctypes.c_int), ('d', ctypes.c_void_p)]


P = ctypes.POINTER(MPZ)
gmp.__gmpz_init.argtypes = [P]
gmp.__gmpz_clear.argtypes = [P]
gmp.__gmpz_mul.argtypes = [P, P, P]
gmp.__gmpz_import.argtypes = [P, ctypes.c_size_t, ctypes.c_int, ctypes.c_size_t, ctypes.c_int, ctypes.c_size_t,
                              ctypes.c_void_p]
gmp.__gmpz_export.argtypes = [ctypes.c_void_p, ctypes.POINTER(ctypes.c_size_t), ctypes.c_int, ctypes.c_size_t,
                              ctypes.c_int, ctypes.c_size_t, P]
gmp.__gmpz_export.restype = ctypes.c_void_p
gmp.__gmpz_sizeinbase.argtypes = [P, ctypes.c_int]
gmp.__gmpz_sizeinbase.restype = ctypes.c_size_t


def to_mpz(x):
    z = MPZ(); gmp.__gmpz_init(ctypes.byref(z))
    bs = x.to_bytes((x.bit_length() + 7) // 8 or 1, 'little')
    buf = ctypes.create_string_buffer(bs, len(bs))
    gmp.__gmpz_import(ctypes.byref(z), len(bs), -1, 1, 0, 0, buf)
    return z


def from_mpz(z):
    nbytes = (gmp.__gmpz_sizeinbase(ctypes.byref(z), 2) + 7) // 8
    buf = ctypes.create_string_buffer(nbytes + 8)
    cnt = ctypes.c_size_t(0)
    gmp.__gmpz_export(buf, ctypes.byref(cnt), -1, 1, 0, 0, ctypes.byref(z))
    return int.from_bytes(buf.raw[:cnt.value], 'little')


def mul(a, b):
    za, zb = to_mpz(a), to_mpz(b)
    zr = MPZ(); gmp.__gmpz_init(ctypes.byref(zr))
    gmp.__gmpz_mul(ctypes.byref(zr), ctypes.byref(za), ctypes.byref(zb))
    r = from_mpz(zr)
    for z in (za, zb, zr):
        gmp.__gmpz_clear(ctypes.byref(z))
    return r


def root(k, m, s, f, A, B, Dl, M, C):
    b = 1 << k; p = b - 1; L = (b + 3) // 5; E = s * m
    rep, r = divmod((1 << (k * E)) - 1, p)
    assert r == 0
    # interior sum: terms i = 1..s-1 at digit position E - i m; coefficients < M < b^m, so the terms do not overlap
    assert M < 1 << (k * m)
    # (value, digit position), lowest position first; adjacent pairs are merged with relative shifts
    terms = [((B + (i - 1) * Dl) % M, E - i * m) for i in range(s - 1, 0, -1)]
    while len(terms) > 1:
        nxt = []
        for j in range(0, len(terms), 2):
            if j + 1 < len(terms):
                (v0, q0), (v1, q1) = terms[j], terms[j + 1]
                nxt.append((v0 + (v1 << (k * (q1 - q0))), q0))
            else:
                nxt.append(terms[j])
        terms = nxt
    interior = (terms[0][0] << (k * terms[0][1])) if terms else 0
    return ((f * p * p) << (k * (L - 3))) + rep + (A << (k * E)) + interior + C


def digits_seen(x, k, seen):
    """Mark the base-2^k digits of x (x > 0) in `seen`; return their number (the length of Nat.digits)."""
    l = (x.bit_length() + k - 1) // k
    bs = x.to_bytes((l * k + 7) // 8 + 4, 'little')
    mask = (1 << k) - 1
    fb = int.from_bytes
    for i in range(l):
        pos = i * k
        o = pos >> 3
        seen[(fb(bs[o:o + 4], 'little') >> (pos & 7)) & mask] = 1
    return l


PRIMES = [10**9 + 7, 10**9 + 9, 998244353, 2**61 - 1, 2**89 - 1, 2**127 - 1]


def main():
    rows = {}
    for line in open(sys.argv[1]):
        v = list(map(int, line.split()))
        if v:
            rows[v[0]] = v
    for k in map(int, sys.argv[2:]):
        t0 = time.time()
        row = rows[k]
        n = root(*row[:9])
        b = 1 << k
        n2 = mul(n, n); n3 = mul(n2, n)
        rb = (b - 2) // 5 + 1
        in_bound = n.bit_length() <= k * rb          # n < b^rb  <=>  bitlen(n) <= k rb
        seen = bytearray(b)
        l2 = digits_seen(n2, k, seen); l3 = digits_seen(n3, k, seen)
        D = sum(seen)
        print('k=%d b=%d bits(n)=%d n<b^rb=%s l2=%d l3=%d l2+l3==b=%s D=%d D-3b/4=%+d 4D>=3b=%s zero_digit=%d '
              'claimed_D=%d D==claimed=%s time=%.1fs'
              % (k, b, n.bit_length(), in_bound, l2, l3, l2 + l3 == b, D, D - 3 * b // 4, 4 * D >= 3 * b, seen[0],
                 row[9], D == row[9], time.time() - t0), flush=True)
        print('k=%d residues %s' % (k, ' '.join('%d:%d' % (q, n % q) for q in PRIMES)), flush=True)
        print('k=%d sha256(n little-endian bytes)=%s n%%1e9+7=%d'
              % (k, hashlib.sha256(n.to_bytes((n.bit_length() + 7) // 8, 'little')).hexdigest(), n % (10**9 + 7)),
              flush=True)


main()
