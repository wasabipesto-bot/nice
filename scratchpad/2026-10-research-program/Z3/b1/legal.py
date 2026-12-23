"""Z-B1 checks of the paper's Section 1 (legal interval) and Section 3 (fixed-depth collision rule).
Exact integer arithmetic; runs in well under a second."""
import sys


def ln(b, x):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def tot(b, n):
    return ln(b, n * n) + ln(b, n ** 3)


def first_ge(b, target, hi):
    lo = 1
    while lo < hi:
        mid = (lo + hi) // 2
        if tot(b, mid) >= target:
            hi = mid
        else:
            lo = mid + 1
    return lo


def iroot(x, k):  # floor of k-th root
    lo, hi = 0, 1
    while hi ** k <= x:
        hi *= 2
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid ** k <= x:
            lo = mid
        else:
            hi = mid - 1
    return lo


def ceil_root(x, k):
    r = iroot(x, k)
    return r if r ** k == x else r + 1


bad = 0
for b in range(6, 201):
    L = -(-b // 5)  # ceil(b/5); equals (b+3)//5 unless b = 1 mod 5
    j = 5 * L - b
    hi = b ** (L + 1)
    lo_n = first_ge(b, b, hi)
    up_n = first_ge(b, b + 1, hi)  # first n with total > b
    nonempty = up_n > lo_n and tot(b, lo_n) == b
    # predicted band [b^(L - a), b^(L - c)) in n, via exact powers:
    # j=0: [b^(L-1/3), b^L); j=1: [b^(L-1/2), b^(L-1/3)); j=2: [b^(L-2/3), b^(L-1/2)); j=3: [b^(L-1), b^(L-2/3))
    pred = {0: ((3 * L - 1, 3), (L, 1)), 1: ((2 * L - 1, 2), (3 * L - 1, 3)),
            2: ((3 * L - 2, 3), (2 * L - 1, 2)), 3: ((L - 1, 1), (3 * L - 2, 3))}
    if j == 4:
        ok = not nonempty
    else:
        (e1, k1), (e2, k2) = pred[j]
        plo = ceil_root(b ** e1, k1)
        phi = ceil_root(b ** e2, k2)
        ok = nonempty and plo == lo_n and phi == up_n
    # digit-sum class: exists residue n mod b-1 with n^2(n+1) = b(b-1)/2 mod b-1
    m = b - 1
    t = (b * (b - 1) // 2) % m
    cls = [r for r in range(m) if (r * r * (r + 1) - t) % m == 0]
    adm = (b % 5 != 1) and (b % 4 != 3)
    # existence of a legal band root in the class (needs band length >= b-1, true here)
    ok2 = (len(cls) > 0) == (b % 4 != 3)
    if not ok or not ok2:
        bad += 1
        print("MISMATCH", b, j, ok, ok2, len(cls))
print("legal-interval table and digit-sum classes, b = 6..200:", "all agree" if bad == 0 else f"{bad} mismatches")

# Section 3, collisions at fixed depth: u^2 = u^3 (mod b) iff u = 1 or p^ceil(e/2) | u, for prime powers b = p^e
bad = 0
cnt = 0
for p in (2, 3, 5, 7, 11, 13):
    e = 1
    while p ** e <= 5000:
        b = p ** e
        q = p ** ((e + 1) // 2)
        for u in range(b):
            lhs = (u * u - u ** 3) % b == 0
            rhs = (u == 1) or (u % q == 0)
            cnt += 1
            if lhs != rhs:
                bad += 1
        e += 1
print("units-digit coincidence rule on", cnt, "pairs (b, u):", "all agree" if bad == 0 else f"{bad} failures")
