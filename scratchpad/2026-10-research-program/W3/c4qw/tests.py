# Tests of Lemma A, Lemma B, Corollary P* (C4-QW.md), each with a mutant that must fail.
import sys
from math import gcd

def P(b, s, e):
    L = 2 * s + e
    return L, b ** (s + e), b ** s, b ** (2 * s + e)

def win(b, s, e, x, y):
    L, U, B, N = P(b, s, e)
    return ((x * B + y) ** 3 // b ** L) % B

def T(b, s, e, x, y):
    L, U, B, N = P(b, s, e)
    return b ** (2 * s) * x ** 3 + 3 * b ** s * x * x * y + 3 * x * y * y

def factor(n):
    f = set(); d = 2
    while d * d <= n:
        while n % d == 0: f.add(d); n //= d
        d += 1
    if n > 1: f.add(n)
    return f

def vp(n, p):
    if n == 0: return 99
    k = 0
    while n % p == 0: n //= p; k += 1
    return k

def lemmaA(params):
    tot = bad = mut = 0
    for (b, s, e) in params:
        L, U, B, N = P(b, s, e)
        xs = range(U // b, U)
        for y in range(B):
            byw = {}
            for x in xs:
                byw.setdefault(win(b, s, e, x, y), []).append(x)
            for cls in byw.values():
                x0 = cls[0]
                for x in cls[1:]:
                    d = (T(b, s, e, x, y) - T(b, s, e, x0, y)) % N
                    if d == 0: continue
                    delta = d if d <= N // 2 else d - N
                    tot += 1
                    g = gcd(d, N)
                    ok = abs(delta) < U and g < U
                    if gcd(3 * y, b) == 1:
                        ok = ok and gcd(x - x0, N) == g and gcd(x - x0, N) < U
                    bad += not ok
                    mut += not (abs(delta) < U // b)
    print('Lemma A: %d carry pairs (x0 = least of its class), failures %d; mutant |delta| < U/b: failures %d' % (tot, bad, mut))

def lemmaB(params):
    perm = bad = mutfails = cnt = 0
    for (b, s, e) in params:
        L, U, B, N = P(b, s, e)
        if N > 2 * 10 ** 5: continue
        for y in range(B):
            vals = set(T(b, s, e, x, y) % N for x in range(N))
            isperm = len(vals) == N
            if gcd(3 * y, b) == 1:
                cnt += 1
                bad += not isperm
                for p in factor(b):
                    for x in range(0, min(N, 40)):
                        for x2 in range(x + 1, min(N, 40)):
                            if vp(T(b, s, e, x, y) - T(b, s, e, x2, y), p) != vp(x - x2, p):
                                bad += 1
            else:
                mutfails += isperm   # mutant: "permutation for every y" fails where isperm is False
                perm += 1
    print('Lemma B: %d suffixes prime to 3b, failures %d; mutant (all y): %d other suffixes, of which permutations %d (mutant fails on the rest)' % (cnt, bad, perm, mutfails))

def digits(b, n):
    out = []
    while n: out.append(n % b); n //= b
    return out

def common_top(b, u, v, k):
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv): return []
    out = []
    for p_, q in zip(reversed(du), reversed(dv)):
        if p_ != q: break
        out.append(p_)
    return out[:k]

def forced(b, s, e, x, y):
    L, U, B, N = P(b, s, e)
    n = x * B + y
    low = lambda m: [(m // b ** i) % b for i in range(s)]
    return low(n * n) + low(n ** 3) + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s) + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)

def wdig(b, s, e, x, y):
    L, U, B, N = P(b, s, e)
    n = x * B + y
    return [(n ** 3 // b ** (L + i)) % b for i in range(s)]

def corP(params):
    tot = bad = mut = 0
    for (b, s, e) in params:
        L, U, B, N = P(b, s, e)
        xs = list(range(U // b, U))
        for y in range(B):
            for x in xs[:60]:
                for x2 in xs[:60]:
                    f = forced(b, s, e, x, y)
                    dp = len(set(f)) == len(f) and not (set(f) & set(wdig(b, s, e, x, y)))
                    dq = len(set(f)) == len(f) and not (set(f) & set(wdig(b, s, e, x2, y)))
                    if win(b, s, e, x, y) == win(b, s, e, x2, y):
                        tot += 1; bad += dp != dq
                    else:
                        mut += dp != dq
    print('Corollary P*: %d pairs (x, x2; y) with equal windows: digit part of JoinPasses with the own window vs the common one: mismatches %d; mutant (unequal windows): %d mismatches' % (tot, bad, mut))

if __name__ == '__main__':
    small = [(b, 1, 0) for b in range(7, 40)] + [(b, 1, 1) for b in range(5, 25)] + [(b, 2, 0) for b in range(5, 13)] + [(b, 2, 1) for b in range(5, 9)]
    lemmaA(small)
    lemmaB([(b, 1, 0) for b in range(5, 60)] + [(b, 1, 1) for b in range(5, 40)] + [(b, 2, 0) for b in range(5, 14)])
    corP([(b, 1, 0) for b in range(7, 14)] + [(b, 1, 1) for b in range(7, 11)] + [(b, 2, 1) for b in (7, 8)])
