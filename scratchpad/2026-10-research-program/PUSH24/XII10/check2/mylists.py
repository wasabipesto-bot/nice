#!/usr/bin/env python3
"""check2: own digit lists.
  python3 -I mylists.py c41 MLO MHI            -> lines "b n x1 .. xn" for the class (4; +-1), every prime M in [MLO, MHI)
  python3 -I mylists.py cmpS SFILES...         -> recompute the (4;+-1) list of every base in the S lines and compare n, chk;
                                                  also check that the bases are exactly the primes of the range given
                                                  by env RANGE=lo,hi (own sieve)
  python3 -I mylists.py exc MFILE              -> for each prime M (one per line), all digits of the 16 classes of
                                                  Theorem B with |nu_M(r)| < N_r for some r <= 12: "b n x1 .. xn"
Cube roots modulo a prime: own Cantor-Zassenhaus on x^3 - c."""
import sys, random

def is_prime(n):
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

def sieve(lo, hi):
    s = bytearray([1]) * hi; s[0] = s[1] = 0
    for i in range(2, int(hi ** 0.5) + 1):
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, hi, i)))
    return [i for i in range(lo, hi) if s[i]]

# polynomials over F_p as lists, low degree first
def pmod(a, f, p):
    a = a[:]
    while len(a) >= len(f):
        c = a[-1] * pow(f[-1], -1, p) % p
        if c:
            sh = len(a) - len(f)
            for i in range(len(f)): a[sh + i] = (a[sh + i] - c * f[i]) % p
        a.pop()
    while a and a[-1] == 0: a.pop()
    return a
def pmul(a, b, f, p):
    r = [0] * (len(a) + len(b) - 1) if a and b else []
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i + j] = (r[i + j] + x * y) % p
    return pmod(r, f, p)
def ppow(a, e, f, p):
    r = [1]; a = pmod(a, f, p)
    while e:
        if e & 1: r = pmul(r, a, f, p)
        a = pmul(a, a, f, p); e >>= 1
    return r
def pgcd(a, b, p):
    while b:
        a, b = b, pmod(a, b, p)
    if a:
        inv = pow(a[-1], -1, p); a = [x * inv % p for x in a]
    return a
def roots(f, p, rnd):
    f = pgcd(f, [x % p for x in f], p)
    if len(f) <= 1: return []
    if len(f) == 2: return [(-f[0]) % p]
    while True:
        a = rnd.randrange(p)
        g = ppow([a, 1], (p - 1) // 2, f, p)
        g = (g + [0] * 1)[:] if g else [0]
        g[0] = (g[0] - 1) % p
        while g and g[-1] == 0: g.pop()
        h = pgcd(f, g, p)
        if 1 < len(h) < len(f):
            q = pdiv(f, h, p)
            return roots(h, p, rnd) + roots(q, p, rnd)
def pdiv(a, b, p):
    a = a[:]; q = [0] * (len(a) - len(b) + 1)
    inv = pow(b[-1], -1, p)
    for i in range(len(a) - len(b), -1, -1):
        c = a[i + len(b) - 1] * inv % p; q[i] = c
        for j in range(len(b)): a[i + j] = (a[i + j] - c * b[j]) % p
    return q

def cube_roots(c, p, rnd):
    c %= p
    if p % 3 == 2: return [pow(c, (2 * p - 1) // 3, p)]
    if pow(c, (p - 1) // 3, p) != 1: return []
    f = [(-c) % p, 0, 0, 1]
    xp = ppow([0, 1], p, f, p)                      # x^p mod f
    g = xp + [0] * (2 - len(xp) + 1) if len(xp) < 2 else xp[:]
    while len(g) < 2: g.append(0)
    g[1] = (g[1] - 1) % p
    while g and g[-1] == 0: g.pop()
    h = pgcd(f, g, p)                               # product of (x - r)
    rs = roots(h, p, rnd) if len(h) > 2 else ([(-h[0]) % p] if len(h) == 2 else [])
    rs = sorted(set(rs))
    for r in rs: assert pow(r, 3, p) == c
    return rs

def c41_digits(M, rnd):
    ds = []
    inv4 = pow(4, -1, M)
    for t in (1, -1):
        for r in cube_roots(t * inv4, M, rnd):
            # x' = r mod M, x' = t mod 3
            for xp in (r, r + M, r + 2 * M):
                if xp % 3 == t % 3 and xp % M: break
            assert (4 * pow(xp, 3, 3 * M) - t) % (3 * M) == 0
            a = (4 * pow(xp, 3, 3 * M) - t) // (3 * M)
            assert a % 2 == 1
            ds.append(3 * xp)
    return sorted(ds)

def fnv(ds):
    h = 1469598103934665603
    for x in ds:
        for ch in ('%d ' % x).encode():
            h ^= ch; h = (h * 1099511628211) & 0xFFFFFFFFFFFFFFFF
    return '%016x' % h

NV = [1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46]
CL = [(2, t) for t in (7, 11, 25, 29, 43, 47, 61, 65)] + [(4, t) for t in (5, 13, 23, 31, 41, 49, 59, 67)]

def classB_digits(M, rnd):
    """all digits 3 !| x of the 16 classes (q0; +-tau) of base 9M+1 (from cube roots mod M, lifted to mod 9M)."""
    m = 9 * M; out = []
    for q0, tau in CL:
        for sg in (1, -1):
            t = sg * tau
            for r in cube_roots(t * pow(q0, -1, M), M, rnd):
                for k in range(9):
                    x = r + k * M
                    if x % 3 == 0 or x % M == 0: continue
                    X0 = pow(x, 3, m)
                    if (q0 * X0 - t) % m: continue
                    a = (q0 * X0 - t) // m
                    if a % 2 == 0: continue
                    out.append((x, q0, t))
    return out

def exceptional(M, rnd):
    res = []
    for x, q0, t in classB_digits(M, rnd):
        s = x * x % M
        for r in range(1, 13):
            v = r * s % M
            if v > M // 2: v -= M
            if abs(v) < NV[r - 1]:
                res.append(x); break
    return sorted(set(res))

def main():
    rnd = random.Random(12345)
    if sys.argv[1] == 'c41':
        lo, hi = int(sys.argv[2]), int(sys.argv[3])
        for M in sieve(lo, hi):
            ds = c41_digits(M, rnd)
            print(9 * M + 1, len(ds), ' '.join(map(str, ds)))
    elif sys.argv[1] == 'cmpS':
        import os
        lo, hi = map(int, os.environ['RANGE'].split(','))
        want = set(sieve(lo, hi))
        seen = {}; bad = 0
        for fn in sys.argv[2:]:
            for ln in open(fn):
                f = ln.split()
                if not f or f[0] != 'S': continue
                b = int(f[1]); kv = dict(v.split('=') for v in f[2:])
                M = (b - 1) // 9
                if b in seen: bad += 1; print('dup', b)
                seen[b] = 1
                if M not in want: bad += 1; print('extra', b)
                ds = c41_digits(M, rnd)
                if int(kv['n']) != len(ds) or kv['chk'] != fnv(ds) or int(kv['und']) != 0 or int(kv['C']) != -(-177 * (b - 1) // 2000):
                    bad += 1; print('mismatch', ln.strip(), len(ds), fnv(ds))
        missing = [M for M in want if 9 * M + 1 not in seen]
        print('primes %d, bases seen %d, missing %d, problems %d' % (len(want), len(seen), len(missing), bad))
    elif sys.argv[1] == 'exc':
        for ln in open(sys.argv[2]):
            M = int(ln.split()[0])
            assert is_prime(M)
            ds = exceptional(M, rnd)
            print(9 * M + 1, len(ds), ' '.join(map(str, ds)))

if __name__ == '__main__': main()
