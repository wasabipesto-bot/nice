# Referee's shared routines for the Part A / Part B verifiers (own code; nothing from W2/p6b/).
import os

def digits(x, b):
    if x < b:
        return [x]
    pw = [b]
    while pw[-1] * pw[-1] <= x:
        pw.append(pw[-1] * pw[-1])
    def rec(y, k):
        if k < 0:
            return [y]
        q, r = divmod(y, pw[k])
        return rec(r, k - 1) + rec(q, k - 1)
    d = rec(x, len(pw) - 1)
    while len(d) > 1 and d[-1] == 0:
        d.pop()
    return d

def digits_plain(x, b):
    d = []
    while x:
        x, r = divmod(x, b); d.append(r)
    return d or [0]

def selftest(rnd):
    for _ in range(300):
        bb = rnd.randrange(2, 9000); x = rnd.randrange(0, bb ** rnd.randrange(1, 300))
        assert digits(x, bb) == digits_plain(x, bb)

def ndig(x, b):
    """number of base-b digits of x >= 1"""
    import math
    d = max(1, int((x.bit_length() - 1) * math.log(2) / math.log(b)))  # start within +-1; adjusted exactly
    while b ** d <= x:
        d += 1
    while d > 1 and b ** (d - 1) > x:
        d -= 1
    return d

def total_digits(n, b):
    return ndig(n * n, b) + ndig(n * n * n, b)

def hist(n, b):
    d2, d3 = digits(n * n, b), digits(n * n * n, b)
    h = {}
    for d in d2 + d3:
        h[d] = h.get(d, 0) + 1
    return len(d2) + len(d3), h

def interval(b):
    """I_b = [lo, hi) by bisection on the (nondecreasing) total digit count; no closed form used"""
    K = (b - 2) // 5
    a, c = b ** K, b ** (K + 1)            # I_b lies inside [b^K, b^(K+1)) (checked below)
    assert total_digits(a, b) <= b and total_digits(c, b) > b
    x, y = a, c                            # least n with total >= b
    while x < y:
        z = (x + y) // 2
        if total_digits(z, b) >= b: y = z
        else: x = z + 1
    lo = x
    x, y = lo, c                           # least n with total > b
    while x < y:
        z = (x + y) // 2
        if total_digits(z, b) > b: y = z
        else: x = z + 1
    hi = x
    assert total_digits(lo, b) == b and total_digits(hi - 1, b) == b and lo < hi
    return K, lo, hi

def roots_of(b):
    m = b - 1; c = (b * (b - 1) // 2) % m
    return [r for r in range(m) if (r * r % m * (r + 1) - c) % m == 0]

def admissible(b):
    return b % 5 != 1 and b % 4 != 3

def index5(rows):
    rows = [list(r) for r in rows]
    diag = []
    for col in range(5):
        piv = [r for r in rows if r[col] != 0]
        rest = [r for r in rows if r[col] == 0]
        while len(piv) > 1:
            piv.sort(key=lambda r: abs(r[col]))
            p = piv[0]; nxt = [p]
            for r in piv[1:]:
                q = r[col] // p[col]
                r2 = [x - q * y for x, y in zip(r, p)]
                (nxt if r2[col] != 0 else rest).append(r2)
            piv = nxt
        if not piv:
            return 0
        diag.append(abs(piv[0][col]))
        rows = rest
    out = 1
    for d in diag:
        out *= d
    return out

def phi_check(b, r, K, mem, lo, hi):
    """method-1 check on members (A, Y): returns None or a failure string"""
    m = b - 1; bK = b ** K
    if len(mem) < 2:
        return "phi: fewer than 2 members"
    h0 = None; imgs = []
    for A, Y in mem:
        n = A * bK + Y
        if A < 0 or Y < 0 or not (lo <= n < hi):
            return "phi: member not in I_b"
        L, h = hist(n, b)
        if L != b:
            return "phi: member digit count"
        if n % m != r:
            return "phi: member wrong class"
        if h0 is None:
            h0 = h; continue
        v = {d: h.get(d, 0) - h0.get(d, 0) for d in set(h) | set(h0)}
        sd = sum(d * x for d, x in v.items())
        if sum(v.values()) != 0 or sd % m:
            return "phi: difference not in Lambda_triv"
        img = [v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
               sum(x for d, x in v.items() if d % 3 == 2), sd // m]
        if (img[2] + 2 * img[3] - img[4] * m) % 3:
            return "phi: image not in M"
        imgs.append(img)
    i5 = index5(imgs)
    if i5 != 3:
        return f"phi: index {i5}"
    return None
