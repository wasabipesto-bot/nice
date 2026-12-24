# Part 2 checks. (W): pinned window of (x, y) equals that of (0, y).
# 1. Proposition W1: for every valid x, (W)(x, 0) <=> (C)(x, 0) <=> b^e | x^3 (exhaustive, b in [7, 40]).
# 2. Lemma W0: (W) <=> T mod b^(2s+e) lies in [-rho/b^s, (b^L - rho)/b^s) (mod b^(2s+e)), T = D/b^s,
#    D = n^3 - y^3, rho = y^3 mod b^L (random pairs, many bases).
# 3. Proposition W2: X_W = {x in [U/b, U) : 3x < b^(s+e) - ..., b^e | x^3, b^(s+e) | 3x^2} (exact range below),
#    Y = {0, 1}: (W) on all pairs, (C) fails on every (x, 1); |X_W| per base; all pairs checked directly.
import sys, random
from common import params

def win(b, n):
    L, s, e = params(b)
    return (n ** 3 // b ** L) % (b ** s)

def W(b, x, y):
    L, s, e = params(b)
    return win(b, x * b ** s + y) == win(b, y)

def C(b, x, y):
    L, s, e = params(b)
    return ((x * b ** s + y) ** 3 - y ** 3) % b ** (L + s) == 0

def part1(b0, b1):
    for b in range(b0, b1 + 1):
        L, s, e = params(b)
        U = b ** (s + e)
        bad = 0
        for x in range(U // b, U):
            w, c, d = W(b, x, 0), C(b, x, 0), (x ** 3) % (b ** e) == 0
            if not (w == c == d):
                bad += 1
        print('W1 b=%d: valid x %d, failures %d' % (b, U - U // b, bad), flush=True)

def part2(seed, n):
    rng = random.Random(seed)
    bad = tot = 0
    for b in range(7, 400):
        L, s, e = params(b)
        U, B = b ** (s + e), b ** s
        M = b ** (2 * s + e)
        for _ in range(n):
            x = rng.randrange(U // b, U)
            y = rng.choice([0, 1, rng.randrange(B), rng.randrange(B), rng.randrange(min(B, 50))])
            if rng.random() < 0.3:
                x = (x // b) * b or b ** (s + e - 1)
            D = (x * B + y) ** 3 - y ** 3
            T = D // B
            rho = (y ** 3) % b ** L
            t = T % M
            # t in [-rho/B, (b^L - rho)/B) + M Z, i.e. B t in [-rho, b^L - rho) + b^(L+s) Z
            ok = (B * t + rho) % (b ** (L + s)) < b ** L
            tot += 1
            if ok != W(b, x, y):
                bad += 1
    print('W0 random pairs at b in [7, 400): %d, failures %d' % (tot, bad), flush=True)

def xw(b):
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    # (x, 1): D/b^s = b^(2s) x^3 + 3 b^s x^2 + 3x; with b^e | x^3 and b^(s+e) | 3x^2 it is = 3x mod b^(2s+e),
    # and 3x < 3U <= b^(2s+e); rho = 1; (W) <=> b^s * 3x + 1 < b^L <=> 3x b^s <= b^L - 2.
    return [x for x in range(U // b, U) if (x ** 3) % (b ** e) == 0 and (3 * x * x) % (b ** (s + e)) == 0
            and 3 * x * B <= b ** L - 2]

def part3(b0, b1, full_until):
    for b in range(b0, b1 + 1):
        L, s, e = params(b)
        if b ** (s + e) > 3 * 10 ** 6:
            break
        X = xw(b)
        bad = 0
        chk = X if b <= full_until else X[:50] + X[-50:]
        for x in chk:
            if not (W(b, x, 0) and W(b, x, 1) and C(b, x, 0) and not C(b, x, 1)):
                bad += 1
        print('W2 b=%d s=%d e=%d: |X_W| = %d (x 2 suffixes), checked %d prefixes, failures %d, ratio to b^(s+e/3) %.5f'
              % (b, s, e, len(X), len(chk), bad, 2 * len(X) / b ** (s + e / 3)), flush=True)

def part4(b0, b1):
    """Proposition W3: (W) and not (C) => gcd(T, b^(2s+e)) < U; mutant: < U/b. Exhaustive over all pairs."""
    from math import gcd
    for b in range(b0, b1 + 1):
        L, s, e = params(b)
        U, B = b ** (s + e), b ** s
        N = b ** (2 * s + e)
        w0 = {y: win(b, y) for y in range(B)}
        cnt = bad = mut = 0
        Kmax = 0
        for x in range(U // b, U):
            for y in range(B):
                n = x * B + y
                if (n ** 3 // b ** L) % B != w0[y]:
                    continue
                D = n ** 3 - y ** 3
                if D % (b ** (L + s)) == 0:
                    continue
                cnt += 1
                K = gcd(D // B, N)
                Kmax = max(Kmax, K)
                if K >= U:
                    bad += 1
                if K >= U // b:
                    mut += 1
        print('W3 b=%d: pairs with (W) and not (C): %d; largest K %d vs U = %d; failures %d; mutant (K < U/b) failures %d'
              % (b, cnt, Kmax, U, bad, mut), flush=True)

if __name__ == '__main__':
    part4(7, 24)
    part1(7, 40)
    part2(11, 40)
    part3(7, 60, 46)
