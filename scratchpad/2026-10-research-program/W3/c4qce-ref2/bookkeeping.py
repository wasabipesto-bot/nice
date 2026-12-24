# Tests of the bookkeeping of C4-QC section 1 (my own program).
# (1) (b-6)/10 <= s <= (b+3)/10, e in {0,1}, for b in [7, 10^5].
# (2) Family G (b = P Q, gcd 1, P >= 3, Q >= 2; Mx = P^(2s+e) Q^e), M' = Mx (b-1),
#     r = s + e - ceil(log_b(3(M'+2))) (integer computation).  Check
#     s - r <= (2s+e) log_b P + e log_b Q + log_b(3b) + 1 - e  for every split, b <= 3000.
# (3) Design at depth r, for b <= Bdesign, every split with r >= 1, every residue r1 in [0, b-1) (or 3 of them
#     when b^r is large) and every string R of r digits with leading digit >= 1 (or 400 random ones):
#     square: x = least x >= ceil(sqrt(R b^m)) with Mx | x, x = r1 mod (b-1), m = 2(s+e) - r: the pinned square
#       list begins with R (Lemma R2 of C4-QS);
#     cube (the statement for the cube list): x = least x >= ceil((R b^m3)^(1/3)) on the same grid, m3 = 3(s+e) - r:
#       U/b <= x < U and the pinned cube list begins with R.
#     A mutant: the same with r + 1 digits must fail somewhere.
# (4) Lemma Z threshold: splits of family G with P < b^(1/3) that still have a nonzero y = Q^s eta with y^3 < b^L;
#     their pinned windows are checked to be all zero.
import os, sys, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd, isqrt, log
from pinned import params, common_top, digits, join_window

def icbrt(n):
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + 2) // 3)   # x^3 >= n
    while True:                            # Newton from above, integer
        y = (2 * x + n // (x * x)) // 3
        if y >= x:
            break
        x = y
    while x ** 3 > n:
        x -= 1
    while (x + 1) ** 3 <= n:
        x += 1
    return x

def ceil_root(n, k):
    if k == 2:
        r = isqrt(n)
        return r if r * r == n else r + 1
    r = icbrt(n)
    return r if r ** 3 == n else r + 1

def ceil_logb(b, n):
    k = 0
    while b ** k < n:
        k += 1
    return k

def splits(b):
    out = []
    for P in range(3, b):
        if b % P == 0:
            Q = b // P
            if Q >= 2 and gcd(P, Q) == 1:
                out.append((P, Q))
    return out

def grid_x(start, Mx, r1, b):
    # least x >= start with Mx | x and x = r1 mod (b-1); gcd(Mx, b-1) = 1
    M = Mx * (b - 1)
    inv = pow(Mx, -1, b - 1) if b - 1 > 1 else 0
    j0 = (r1 * inv) % (b - 1) if b - 1 > 1 else 0
    base = Mx * j0              # base = 0 mod Mx, = r1 mod (b-1)
    k = -(-(start - base) // M)
    return base + k * M

def design_test(Bdesign, rng):
    tot = {2: 0, 3: 0}; bad = {2: 0, 3: 0}; mut = {2: 0, 3: 0}; mut_first = {2: None, 3: None}; nb = 0
    for b in range(7, Bdesign + 1):
        L, s, e = params(b)
        U, B = b ** (s + e), b ** s
        for P, Q in splits(b):
            Mx = P ** (2 * s + e) * Q ** e
            Mp = Mx * (b - 1)
            r = s + e - ceil_logb(b, 3 * (Mp + 2))
            if r < 1:
                continue
            nb += 1
            for depth, is_mut in ((r, False), (r + 1, True)):
                if depth > s:
                    continue
                nR = (b - 1) * b ** (depth - 1)
                Rs = range(b ** (depth - 1), b ** depth) if nR * (b - 1) <= 60000 else [rng.randrange(b ** (depth - 1), b ** depth) for _ in range(400)]
                res = range(b - 1) if nR * (b - 1) <= 60000 else rng.sample(range(b - 1), min(3, b - 1))
                for R in Rs:
                    want = digits(b, R)[::-1]
                    for r1 in res:
                        for k in (2, 3):
                            m = k * (s + e) - depth
                            x = grid_x(ceil_root(R * b ** m, k), Mx, r1, b)
                            ok = (U // b <= x < U) and common_top(b, (x * B) ** k, (x * B + B - 1) ** k, s)[:depth] == want
                            if is_mut:
                                if not ok:
                                    mut[k] += 1
                                    if mut_first[k] is None:
                                        mut_first[k] = (b, P, Q, depth, R, r1, x)
                            else:
                                tot[k] += 1
                                if not ok:
                                    bad[k] += 1
                                    print('FAIL k=%d b=%d P=%d Q=%d r=%d R=%d r1=%d x=%d' % (k, b, P, Q, depth, R, r1, x))
        if b % 25 == 0:
            print('design: b=%d done' % b, flush=True)
    print('design: splits with r>=1: %d; square cases %d fail %d; cube cases %d fail %d' % (nb, tot[2], bad[2], tot[3], bad[3]))
    print('design mutant (depth r+1): square fails %d first %s; cube fails %d first %s' % (mut[2], mut_first[2], mut[3], mut_first[3]))

def main():
    Bdesign = int(sys.argv[1])
    rng = random.Random(20261224)
    badS = 0
    for b in range(7, 100001):
        L, s, e = params(b)
        if not ((b - 6) <= 10 * s <= b + 3 and e in (0, 1)):
            badS += 1
    print('(1) s-bounds failures over b in [7, 1e5]: %d' % badS)
    badC = 0; maxslack = None; n = 0
    for b in range(7, 3001):
        L, s, e = params(b)
        for P, Q in splits(b):
            Mx = P ** (2 * s + e) * Q ** e
            r = s + e - ceil_logb(b, 3 * (Mx * (b - 1) + 2))
            rhs = (2 * s + e) * log(P) / log(b) + e * log(Q) / log(b) + log(3 * b) / log(b) + 1 - e
            n += 1
            if s - r > rhs + 1e-9:
                badC += 1
            sl = rhs - (s - r)
            if maxslack is None or sl < maxslack[0]:
                maxslack = (sl, b, P, Q)
    print('(2) undesigned-level bound: splits %d, failures %d, smallest slack %s' % (n, badC, maxslack))
    design_test(Bdesign, rng)
    cnt = 0
    for b in range(7, 400):
        L, s, e = params(b)
        for P, Q in splits(b):
            if P ** 3 < b:
                ys = []
                eta = 1
                while (Q ** s * eta) ** 3 < b ** L and Q ** s * eta < b ** s:
                    ys.append(Q ** s * eta); eta += 1
                if ys:
                    cnt += 1
                    allz = all(join_window(b, 0, y) == [0] * s for y in ys)
                    if cnt <= 12:
                        print('(4) P < b^(1/3) yet nonzero zero-window suffixes: b=%d P=%d Q=%d s=%d e=%d y=%s windows all zero: %s' % (b, P, Q, s, e, ys[:4], allz))
    print('(4) number of such splits, b < 400: %d' % cnt)

main()
