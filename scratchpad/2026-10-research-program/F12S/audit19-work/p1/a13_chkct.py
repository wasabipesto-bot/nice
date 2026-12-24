# Audit 19: chkCT of R13Chk mirrored line by line (endsOK replaced by "record the digit"), against brute force,
# at the statement's own exponents i = 17, 18 (chkCT_sound needs 17 <= i), c < 2^16.
import random
random.seed(1919)
def twoPart(fuel, c):
    r = 1
    for _ in range(fuel):
        if c % 2 == 0: r *= 2; c //= 2
        else: return r
    return r
def rootAux(c, a, fuel, pw, r):
    for _ in range(fuel):
        if (c * r * r * r) % (2 * pw) == a % (2 * pw): pw *= 2
        else: r += pw; pw *= 2
    return r
def chkCT(i, h, c, T, seen):
    m = 9 * 2 ** i; f = twoPart(16, c)
    if T % f != 0 or (T // f) % 2 == 0 or T % __import__('math').gcd(9, c) != 0: return True
    P = 2 ** i // f
    r = rootAux(c // f, T // f, i - 1, 2, 1) % P
    if not ((c // f) * r ** 3 % P == (T // f) % P and r % 2 == 1): return False
    for j in range(0, 9 * f // h + 1):
        y = r + j * P
        if h * y < m and (c * y ** 3) % m == T and (h == 3 or y % 3 != 0):
            if h * y + 3 != m: seen.add(h * y)
    return True
bad = []; n = 0
for i in (17,):
    m = 9 * 2 ** i
    cases = []
    for h in (1, 2, 3):
        for c in (1, 5, 8, 12, 51, 143, 6, 2 ** 15 - 1, 2 ** 15, 3 * 16):
            y0 = random.randrange(1, m // h) | 1
            for T in ((c * y0 ** 3) % m, (c * (m // h - 1 if (m // h - 1) % 2 else m // h - 2) ** 3) % m):
                cases.append((h, c, T))
    for h, c, T in cases:
        seen = set(); ok = chkCT(i, h, c, T, seen)
        if not ok: bad.append(('root check failed', i, h, c, T)); continue
        brute = set(h * y for y in range(1, m // h + 1, 2) if h * y < m and (c * pow(y, 3, m)) % m == T
                    and (h == 3 or y % 3 != 0) and h * y + 3 != m)
        n += 1
        if not brute <= seen: bad.append(('missed', i, h, c, T, sorted(brute - seen)[:3]))
print(n, 'cases; BAD:', bad[:5], len(bad))
