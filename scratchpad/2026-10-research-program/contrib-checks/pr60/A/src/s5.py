"""PR 60 referee A: section 3 residual table and section 5 checks.
(a) residual table: enumerate (g, Q, U) in the box left by section 2 under the section 3 congruences (as I derive
    them, see CHECK-A.md), compare with the five survivors;
(b) mixed square period: at small even m, n = [a]^u [c]^v with u + v = L, the square digits at positions
    v+3 <= k < min(2v, L) satisfy digit(k) = digit(k + P), P = m / gcd(m, c(c - 2a)), whenever c(c-2a) is not 0 mod m
    (exact big-integer digits); also the count of failures when m | c(c-2a) (control);
(c) the final congruences: cube roots of +-1 mod 32 and 243, and (3 s k)^2 (3 s k + 5) mod D;
(d) k = 5L - m in {1,..,4} and the both-runs inequality alpha + 1/9 + 4/M < 1/5."""
import random, math
from fractions import Fraction as Fr

# (a)
def box(g, Q, U):
    if g == 1:
        if Q <= 5: return U <= 11
        if Q <= 11: return U <= 5
        return False
    if g in (4, 9):
        if Q <= 2: return U <= 11
        if Q <= 5: return U <= 5
        if Q <= 11: return U <= 2
        return False
    if g == 8:
        if Q <= 5: return U <= 11
        if Q <= 11: return U <= 2
        return False
surv = []
for g, e in ((1, 1), (4, 2), (8, None), (9, 3)):
    for Q in range(1, 16):
        for U in range(1, 12):
            if not box(g, Q, U): continue
            if g == 8:
                # 8 Q y^3 = m A + t, 8 | t; reflection forces 3 | Q, then 24 | t
                if Q % 3 or U % 24: continue
                surv.append((g, Q, U)); continue
            q = e * Q
            # gcd(U, 216) = gcd(q, 216) since t = q y^3 (mod 216) with y a unit
            if math.gcd(U, 216) != math.gcd(q, 216): continue
            if e in (1, 2) and not (q % 3 == 0 or q % 4 == 0): continue
            if e == 3 and not ((U - 3 * Q) % 27 == 0 or (U + 3 * Q) % 27 == 0): continue
            surv.append((g, Q, U))
print('(a) survivors', surv, 'match' if surv == [(1, 3, 3), (1, 4, 4), (4, 2, 4), (9, 1, 3), (9, 2, 6)] else 'DIFFER')
# also check: y^3 mod 27 for units y with 3 | ... : units cube to +-1 mod 9
print('    unit cubes mod 9:', sorted({pow(y, 3, 9) for y in range(1, 9) if y % 3}))

# (b)
def digits(n, b):
    out = []
    while n: out.append(n % b); n //= b
    return out
rng = random.Random(5)
tests = rep_ok = rep_bad = ctrl = 0
for _ in range(3000):
    m = 2 * rng.randrange(30, 400)
    b = m + 1; L = (b + 4) // 5
    a = rng.randrange(1, b); c = rng.randrange(0, b)
    if a == c: continue
    v = rng.randrange(4, L - 3); u = L - v
    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
    d = digits(n * n, b)
    S = c * (c - 2 * a)
    P = m // math.gcd(m, S) if S % m else None
    lo, hi = v + 3, min(2 * v, L)
    if P is None:
        ctrl += 1; continue
    for k in range(lo, hi - P):
        tests += 1
        if d[k] == d[k + P]: rep_ok += 1
        else: rep_bad += 1
print(f'(b) mixed period: {tests} position pairs (k, k+P) inside [v+3, min(2v,L)), equal {rep_ok}, unequal {rep_bad}; '
      f'cases with m | c(c-2a) skipped {ctrl}')
# odd S with m even: never 0 mod m.  Check S = c(c-2a) odd when c = 3C, a = 3A, A, C units (odd)
print('    S odd for odd a, c:', all((c * (c - 2 * a)) % 2 for a in range(1, 50, 2) for c in range(1, 50, 2)))

# (c)
for D in (32, 243):
    for s in (1, -1):
        roots = [A for A in range(D) if (A ** 3 - s) % D == 0]
        ok = all((3 * A - 3 * s) % D == 0 for A in roots)
        vals = [((3 * s * k) ** 2 * (3 * s * k + 5)) % D for k in (1, 2, 3, 4)]
        print(f'(c) D {D} sign {s}: {len(roots)} cube roots, 3A = 3s for all: {ok}; (3sk)^2(3sk+5) mod D for k=1..4: {vals}')

# (d)
ks = set()
for i in range(3, 60):
    for j in range(3, 40):
        m = 2 ** i * 3 ** j; b = m + 1; L = (b + 4) // 5
        ks.add(5 * L - m)
print('(d) 5L - m over the family:', sorted(ks))
alpha = Fr(888, 10000)
print('    alpha + 1/9 + 4/M < 1/5:', alpha + Fr(1, 9) + Fr(4, 10 ** 16) < Fr(1, 5), ' 1/5 - 1/9 - alpha =', float(Fr(1, 5) - Fr(1, 9) - alpha))
print('    m/12 + 4*1280*27 + 6 < alpha m at M:', Fr(1, 12) + Fr(4 * 1280 * 27 + 6, 10 ** 16) < alpha)
print('    6*27*900*1280*27^2 <= M:', 6 * 27 * 900 * 1280 * 27 ** 2 <= 10 ** 16)
# D = 32 if i >= 6 else 243 needs j >= 6 when i <= 5 and m >= 1e16
print('    i <= 5, m >= 1e16 => j >= 6:', all(j >= 6 for i in range(3, 6) for j in range(3, 60) if 2 ** i * 3 ** j >= 10 ** 16))
