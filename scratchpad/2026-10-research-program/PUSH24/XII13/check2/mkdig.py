#!/usr/bin/env python3
"""Independent digit lists for the check (XII-13 check2).  Own cube roots modulo a prime, own class test.

  mkdig.py classes M [M ...]     lines 'M x tag' for the digits of the classes tested in the counterexample search
  mkdig.py exc PSTAR_FILE M ...  for each M: the digits of the 32 classes listed at M3 violating P* (r <= 60),
                                 other than 1, 2, m-1, m-2  -> lines 'M x q0 tau r nu'
"""
import sys, random

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def cbrts(a, p):
    a %= p
    if a == 0: return [0]
    if p % 3 == 2: return [pow(a, (2 * p - 1) // 3, p)]
    if pow(a, (p - 1) // 3, p) != 1: return []
    t = p - 1; s = 0
    while t % 3 == 0: t //= 3; s += 1
    z = 2
    while pow(z, (p - 1) // 3, p) == 1: z += 1
    c = pow(z, t, p)                      # order 3^s
    e = pow(3, -1, t) if t > 1 else 0
    x = pow(a, e, p)
    h = a * pow(x, -3, p) % p             # in the 3-Sylow group, a cube there
    g = pow(c, 3, p); n = 3 ** (s - 1)    # g generates the cubes of the Sylow group (order n)
    # BSGS: find i with g^i = h
    k = int(n ** 0.5) + 1
    tab = {}; cur = 1
    for j in range(k):
        tab.setdefault(cur, j); cur = cur * g % p
    giant = pow(g, -k, p); cur = h; i = None
    for q in range(k + 1):
        if cur in tab: i = q * k + tab[cur]; break
        cur = cur * giant % p
    assert i is not None
    y = x * pow(c, i, p) % p
    assert pow(y, 3, p) == a
    w = pow(c, 3 ** (s - 1), p)
    return sorted({y, y * w % p, y * w * w % p})

def cres(a, n):
    a %= n
    return a - n if a > n // 2 else a

def class3_digits(M, q0, t):
    """x = 3x', q0 * (3x'^3 mod M) = M a + t, gcd(a, q0) = 1."""
    out = []
    for xp in cbrts(t * pow(3 * q0, -1, M), M):
        if xp == 0: continue
        y = 3 * xp ** 3 % M
        num = q0 * y - t
        assert num % M == 0
        a = num // M
        from math import gcd
        if gcd(a, q0) == 1: out.append(3 * xp)
    return out

def class1_digits(M, q0, tau):
    """3 !| x, q0 * (x^3 mod m) = a m + tau, gcd(a, q0) = 1."""
    from math import gcd
    m = 3 * M; out = []
    for r in cbrts(tau * pow(q0, -1, M), M):
        if r == 0: continue
        for x in (r, r + M, r + 2 * M):
            if x % 3 == 0 or x >= m: continue
            X0 = pow(x, 3, m); num = q0 * X0 - tau
            if num % m == 0 and gcd(num // m, q0) == 1: out.append(x)
    return out

CL3 = [(1, t) for t in range(1, 7)] + [(2, 1), (2, 3), (2, 5), (3, 1), (3, 2), (3, 4)]
CL1 = [(1, t) for t in range(1, 51) if t % 3] + [(2, t) for t in range(1, 44, 2) if t % 3] + \
      [(4, t) for t in range(1, 26, 2) if t % 3] + [(5, t) for t in (1, 2, 4, 7, 8, 11)]
L32 = [(1, t) for t in range(1, 35) if t % 3] + [(2, t) for t in (1, 5, 7, 11, 13, 17, 19, 23, 25)]

def main():
    if sys.argv[1] == 'classes':
        for M in map(int, sys.argv[2:]):
            assert isprime(M)
            m = 3 * M; seen = set()
            for q0, t in CL3:
                for sg in (1, -1):
                    for x in class3_digits(M, q0, sg * t):
                        if x in seen: continue
                        seen.add(x)
                        tag = '3|(%d;%+d)%s' % (q0, sg * t, 'K' if (q0, t) == (1, 1) else ('S' if q0 == 1 else 'O'))
                        print(M, x, tag)
            for q0, t in CL1:
                for sg in (1, -1):
                    for x in class1_digits(M, q0, sg * t):
                        if x in seen: continue
                        seen.add(x)
                        print(M, x, '1(%d;%+d)O' % (q0, sg * t))
            rng = random.Random(M)
            for _ in range(10):
                x = rng.randrange(1, m)
                if x % M and x not in seen: seen.add(x); print(M, x, 'randO')
    elif sys.argv[1] == 'primes':
        print(' '.join(map(str, primes_sample(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])))))
    elif sys.argv[1] == 'exc':
        pstar = [int(v) for v in open(sys.argv[2]).read().split()]
        assert len(pstar) == 60
        for M in map(int, sys.argv[3:]):
            assert isprime(M)
            m = 3 * M
            for q0, t in L32:
                for sg in (1, -1):
                    for x in class1_digits(M, q0, sg * t):
                        if x in (1, 2, m - 1, m - 2): continue
                        x2 = x * x % M
                        for r in range(1, 61):
                            nu = cres(r * x2, M)
                            if abs(nu) < pstar[r - 1]:
                                print(M, x, q0, sg * t, r, nu)
    else:
        raise SystemExit('usage')


def primes_sample(n, lo, hi, seed):
    rng = random.Random(seed); out = set()
    while len(out) < n:
        M = rng.randrange(lo, hi)
        while not isprime(M): M += 1
        out.add(M)
    return sorted(out)

if __name__ == '__main__':
    main()
