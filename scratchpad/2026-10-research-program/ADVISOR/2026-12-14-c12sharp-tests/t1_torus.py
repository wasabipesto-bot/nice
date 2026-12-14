"""T1: the advisor's exact collision criterion (2)-(3) on the torus, tested on real digits.
Q(k) = (X/3)C(k,2) + (P/3)k, h(k) = 9tk/m + X/m^2 - theta_S, y(p) = frac(eta + r p/M), eta = (b/m) theta_S, r = s/3.
Claim: cube digit D(k) equals square digit with raw index p iff exists n: Q(k) = r p - n (mod M) and
0 <= y(p) + (b/m)(h(k) - 3n) < 1.  Low end: k = -j-1 (cube pos j), p = j'+1 (square pos j'); high: k = n-1, p = j-1.
Tested: (a) every recorded square-cube first collision of K3.out with m < 3e6 satisfies the criterion with exact
rationals; (b) random pairs (k, p) at small M: criterion <=> digit equality, both ends."""
import random
from fractions import Fraction as Fr
def digits_setup(b, x, side):
    m = b - 1; M = m // 3; X = x ** 3
    t = 1 if (3 * (x // 3) ** 3 - 1) % M == 0 else -1
    P = (X - 9 * t) // m; s = x * x % m; r = s // 3
    if side == 'J': a0, beta = divmod(m * m - x * x, m); thS = Fr(a0) + Fr(beta, m)
    else: q, ss = divmod(x * x, m); thS = Fr(q) + Fr(ss, m)
    return m, M, X, t, P, r, thS
def cube_digit(b, X, k):
    m = b - 1
    F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
    return int(b * ((F / m) % 1))
def square_digit(b, thS, r, p):
    m = b - 1
    return int(Fr(b, m) * (thS + 3 * r * p)) % b
def criterion(b, M, X, t, P, r, thS, k, p):
    m = b - 1
    Q = (X // 3) * k * (k - 1) // 2 + (P // 3) * k
    h = Fr(9 * t * k, m) + Fr(X, m * m) - thS
    eta = Fr(b, m) * thS
    y = (eta + Fr(r * p, M)) % 1
    n0 = (r * p - Q) % M      # n = n0 + M*z
    # need 0 <= y + (b/m)(h - 3n) < 1 for some n = n0 + Mz
    for z in range(-10, 11):
        n = n0 + M * z
        v = y + Fr(b, m) * (h - 3 * n)
        if 0 <= v < 1: return True
    return False
ok = bad = 0
for line in open('K3.out'):
    f = line.split()
    if f[0] != 'R' or f[8] not in ('CS', 'SC') or int(f[2]) > 3_000_000: continue
    side, b, x = f[1], int(f[2]), int(f[4]); pn, po = int(f[9]), int(f[10])
    m, M, X, t, P, r, thS = digits_setup(b, x, side)
    if side == 'J':
        cj, sj = (pn, po) if f[8] == 'CS' else (po, pn)
        k, p = -cj - 1, sj + 1
    else:
        cn, sn = (-pn, po) if f[8] == 'CS' else (-po, pn)
        k, p = cn - 1, sn - 1
    c1 = cube_digit(b, X, k) == square_digit(b, thS, r, p)
    c2 = criterion(b, M, X, t, P, r, thS, k, p)
    if c1 and c2: ok += 1
    else: bad += 1; print("FAIL", line.strip(), c1, c2)
print(f"(a) recorded collisions: criterion and digit equality both hold: {ok}; failures: {bad}")
rnd = random.Random(5)
agree = dis = eq = 0
for M in (1013, 2003, 4001, 7019):
    m = 3 * M; b = m + 1
    xs = [3 * xp for xp in range(1, M) if (3 * xp ** 3 - 1) % M == 0 or (3 * xp ** 3 + 1) % M == 0]
    for x in xs:
        for side in 'JK':
            m_, M_, X, t, P, r, thS = digits_setup(b, x, side)
            for _ in range(300):
                k = rnd.randrange(-m, m); p = rnd.randrange(0, m)
                # bias towards equal digits: pick p from the progression hitting the cube's value class sometimes
                c1 = cube_digit(b, X, k) == square_digit(b, thS, r, p)
                c2 = criterion(b, M, X, t, P, r, thS, k, p)
                eq += c1
                if c1 == c2: agree += 1
                else: dis += 1
            # targeted: for each k in a stretch, the p with r p = Q(k) + n residue -- find equal digits by search
            vals = {}
            for p in range(0, m):
                vals.setdefault(square_digit(b, thS, r, p), []).append(p)
            for k in range(-400, 400):
                d = cube_digit(b, X, k)
                for p in vals.get(d, [])[:3]:
                    eq += 1
                    if criterion(b, M, X, t, P, r, thS, k, p): agree += 1
                    else: dis += 1
print(f"(b) random and targeted pairs: agree {agree}, disagree {dis} (equal-digit pairs among them: {eq})")
