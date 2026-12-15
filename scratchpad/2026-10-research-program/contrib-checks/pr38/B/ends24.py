# Referee B, PR 38: exact ends J, K of [C12] for digits of base b = m + 1.
# J(c): largest v <= L-1 with low v b-adic digits of c^2/m^2 and -c^3/m^3 2v distinct values.
# K(a): largest u <= L-1 with forced digits (z2+1..u-3 of (a/m)^2, z3+1..u-4 of (a/m)^3) distinct; K >= 7.
# Standard library only.
import sys, math


def low_digits(A, B, b):
    """generator of b-adic digits of A/B (gcd(B,b)=1)."""
    Binv = pow(B, -1, b)
    while True:
        d = (A * Binv) % b
        yield d
        A = (A - d * B) // b


def J_end(c, m):
    b = m + 1
    L = -(-b // 5)
    gs = low_digits(c * c, m * m, b)
    gc = low_digits(-c ** 3, m ** 3, b)
    seen = set()
    v = 0
    while v < L - 1:
        s = next(gs); k = next(gc)
        if s == k or s in seen or k in seen:
            return v
        seen.add(s); seen.add(k)
        v += 1
    return L - 1


def high_digits(A, B, b):
    """digits 1,2,... after the point of A/B, 0 <= A < B."""
    r = A
    while True:
        r *= b
        d, r = divmod(r, B)
        yield d


def K_end(a, m):
    b = m + 1
    L = -(-b // 5)
    M2, M3 = m * m, m ** 3
    sq = high_digits(a * a, M2, b)
    cu = high_digits(a ** 3, M3, b)
    # leading zeros
    sqd = []; cud = []
    # we need digit lists lazily; compute z2, z3
    def take(gen, lst, n):
        while len(lst) < n:
            lst.append(next(gen))
    take(sq, sqd, 1); take(cu, cud, 1)
    z2 = 0
    while True:
        take(sq, sqd, z2 + 1)
        if sqd[z2] != 0:
            break
        z2 += 1
    z3 = 0
    while True:
        take(cu, cud, z3 + 1)
        if cud[z3] != 0:
            break
        z3 += 1
    seen = set()
    u = 0  # largest u so far for which forced digits distinct
    # u grows from small; at u the square set is indices z2+1..u-3, cube z3+1..u-4 (1-based)
    uu = 1
    while uu <= L - 1:
        i2 = uu - 3  # new square index added at uu
        i3 = uu - 4
        new = []
        if i2 >= z2 + 1:
            take(sq, sqd, i2); new.append(sqd[i2 - 1])
        if i3 >= z3 + 1:
            take(cu, cud, i3); new.append(cud[i3 - 1])
        bad = False
        if len(new) == 2 and new[0] == new[1]:
            bad = True
        for t in new:
            if t in seen:
                bad = True
        if bad:
            break
        for t in new:
            seen.add(t)
        u = uu
        uu += 1
        # free memory of digit lists is not needed at these sizes
    return max(u, 7) if u < L - 1 else L - 1


def class24(P):
    m = 8 * P
    out = []
    for x in range(2, m, 2):
        pass
    return out


def cube_roots_mod_p(t, P):
    t %= P
    return [r for r in range(P) if (r * r * r - t) % P == 0]


def class24_digits(P):
    """digits 1<=x<m, gcd(x^2,m)=4, x^3 = +-24 mod 4m; via x = 2x', x'^3 = +-3 mod 4P."""
    m = 8 * P
    res = []
    for t in (3, -3):
        for r in cube_roots_mod_p(t, P):
            # x' = r mod P, x' = t mod 4 (x'^3 = x' mod 4 for odd x')
            for xp in range(r, 4 * P, P):
                if xp % 4 == t % 4:
                    x = 2 * xp
                    assert math.gcd(x * x, m) == 4 and (x ** 3 - 8 * t) % (4 * m) == 0
                    res.append((x, 8 * t))
    return sorted(res)


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "digit":
        b, x = int(sys.argv[2]), int(sys.argv[3])
        m = b - 1
        print("b", b, "x", x, "J", J_end(x, m), "K", K_end(x, m))
    elif mode == "class":
        for P in map(int, sys.argv[2:]):
            m = 8 * P
            b = m + 1
            L = -(-b // 5)
            bound = min(13 * m / 100, m / 12 + 12 * P ** 0.75)
            ds = class24_digits(P)
            print("P", P, "m", m, "L", L, "m/12", round(m / 12, 2), "P^(3/4)", round(P ** 0.75, 2),
                  "claimed", round(bound, 2), "ndigits", len(ds), flush=True)
            for x, tau in ds:
                J = J_end(x, m); K = K_end(x, m)
                for nm, e in (("J", J), ("K", K)):
                    print("  x", x, "tau", tau, nm, e, "e/m %.5f" % (e / m),
                          "(e-m/12)/P^.75 %.4f" % ((e - m / 12) / P ** 0.75),
                          "(e-m/12)/sqrtP %.3f" % ((e - m / 12) / P ** 0.5),
                          "OK" if e < bound else "VIOLATION", flush=True)


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        y = pow(a, d, n)
        if y in (1, n - 1):
            continue
        for _ in range(s - 1):
            y = y * y % n
            if y == n - 1:
                break
        else:
            return False
    return True


def next_primes(n, k):
    out = []
    while len(out) < k:
        if is_prime(n):
            out.append(n)
        n += 1
    return out
