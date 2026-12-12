# Independent re-implementation of Niceness.KFeasible (pinned commit 7eb2feab):
#   KFeasible b k  <=>  exists n: len(n^2)+len(n^3) = k*b  and  n^2+n^3 ≡ k*(b*(b-1)//2)  (mod b-1)
# len(x) = number of base-b digits (len 0 = 0); Nat.ModEq m a c  <=>  a % m == c % m (m = 0: equality).
# The n with len(n^2) = a and len(n^3) = c form the interval [max(r2(b^(a-1)), r3(b^(c-1))), min(r2(b^a), r3(b^c)))
# with r_e(X) = least n with n^e >= X. For n >= 1 these are all n; n = 0 has total length 0.
import math, sys

def iroot_ceil(X, e):          # least n with n^e >= X
    if X <= 0: return 0
    n = int(round(X ** (1.0 / e))) if X < 2 ** 60 else 1 << ((X.bit_length() + e - 1) // e)
    # Newton downward for floor root, then adjust
    if X >= 2 ** 60:
        while True:
            m = ((e - 1) * n + X // n ** (e - 1)) // e
            if m >= n: break
            n = m
    while n > 0 and (n - 1) ** e >= X: n -= 1
    while n ** e < X: n += 1
    return n

def ln(b, x):                  # slow but exact, used only to verify intervals
    c = 0
    while x: x //= b; c += 1
    return c

def modeq(a, c, m):
    return a % m == c % m if m else a == c

def feasible(b, k, verify=False):
    w = k * b
    m, r = b - 1, k * (b * (b - 1) // 2)
    if w == 0:
        return modeq(0, r, m)   # n = 0 is the only root of total length 0
    for a in range(max(1, (2 * w - 2) // 5 - 1), min(w - 1, (2 * w + 3) // 5 + 1) + 1):
        c = w - a
        lo = max(iroot_ceil(b ** (a - 1), 2), iroot_ceil(b ** (c - 1), 3), 1)
        hi = min(iroot_ceil(b ** a, 2), iroot_ceil(b ** c, 3))
        if lo >= hi: continue
        if verify:
            for n in (lo, hi - 1):
                assert ln(b, n * n) == a and ln(b, n ** 3) == c, (b, k, n)
            for n in (lo - 1, hi):
                assert not (ln(b, n * n) == a and ln(b, n ** 3) == c)
        if m >= 1 and hi - lo >= m:
            if any(modeq(x * x + x ** 3, r, m) for x in range(m)): return True
        elif any(modeq(n * n + n ** 3, r, m) for n in range(lo, hi)): return True
    return False

def crit(b, k):
    return (k * b) % 5 != 1 and not (b % 4 == 3 and k % 2 == 1)

# brute-force cross-check of the interval method on small (b, k)
nbf = 0
for b in range(2, 41):
    for k in range(0, 31):
        w = k * b
        bound = iroot_ceil(b ** w, 5) + 2      # n^5 = n^2 n^3 < b^w for every root of total length w
        if bound > 20000: continue
        nbf += 1
        brute = any(ln(b, n*n) + ln(b, n**3) == w and modeq(n*n + n**3, k*(b*(b-1)//2), b-1)
                    for n in range(0, bound))
        assert brute == feasible(b, k, verify=True), (b, k)
print("interval method agrees with brute force on", nbf, "pairs (b <= 40, roots below 2*10^4)")

bad = []
for b in range(2, 201):
    for k in range(0, 31):
        f = feasible(b, k, verify=(b <= 40 and k <= 10))
        if f != crit(b, k):
            bad.append((b, k, f, crit(b, k)))
print("pairs checked:", 199 * 31, "(b = 2..200, k = 0..30)")
print("mismatches (b, k, KFeasible, criterion):", bad)
