"""Reading B of PROOF2 (Theorem M2): own code from the definitions, standard library only."""
import math, sys, random

def is_prime(n):
    if n < 2: return False
    for q in (2, 3, 5, 7, 11, 13):
        if n % q == 0: return n == q
    d = 17
    while d * d <= n:
        if n % d == 0: return False
        d += 2
    return True

def family(M):
    """x = 2r in F(m), t = +-1 only: list of (x, r, t, p)."""
    out = []
    for r in range(1, 2 * M, 2):
        c = pow(r, 3, 2 * M)
        for t in (1, -1):
            if c == t % (2 * M):
                out.append((2 * r, r, t, (r ** 3 - t) // (2 * M)))
    return out

def cube_digits(b, x, kmin, kmax):
    """D(k) for kmin <= k < kmax from the definitions: k >= 0 is digit k+1 after the point of (x/m)^3 (long division),
    k <= -1 is digit -k-1 of the b-adic -x^3/m^3 (exact b-adic division)."""
    m = b - 1; Q = m ** 3; X = x ** 3; out = {}
    if kmax > 0:
        rem = X  # digit j after point: rem_j = b^(j-1) X mod Q, digit = floor(b rem / Q)
        for k in range(0, kmax):
            rem *= b; d, rem = divmod(rem, Q)
            if k >= kmin: out[k] = d
    if kmin < 0:
        inv = pow(Q, -1, b); N = -X
        for j in range(0, -kmin):
            d = (N * inv) % b; N = (N - d * Q) // b
            if -j - 1 < kmax: out[-j - 1] = d
    return out

def longest_distinct(seq):
    last = {}; start = 0; best = 0
    for i, v in enumerate(seq):
        if v in last and last[v] >= start: start = last[v] + 1
        last[v] = i; best = max(best, i - start + 1)
    return best

def base_digits(n, b):
    """all base-b digits of n >= 0, low first (divide and conquer)."""
    if n < b: return [n]
    pows = [b]
    while pows[-1] ** 2 <= n: pows.append(pows[-1] ** 2)
    def rec(y, i, pad):
        if i < 0:
            return [y] if pad or y else []
        hi, lo = divmod(y, pows[i]); size = 1 << i
        lo_d = rec(lo, i - 1, True); lo_d += [0] * (size - len(lo_d))
        if hi == 0 and not pad: return lo_d if pad else _strip(lo_d)
        hi_d = rec(hi, i - 1, pad)
        if pad: hi_d += [0] * (size - len(hi_d))
        return lo_d + hi_d
    return _strip(rec(n, len(pows) - 1, False))

def _strip(d):
    while len(d) > 1 and d[-1] == 0: d.pop()
    return d
