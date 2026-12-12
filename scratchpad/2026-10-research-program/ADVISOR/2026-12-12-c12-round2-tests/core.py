"""Core-case helpers (M = 2P): family digits, t, p, admissible (p odd) digits, end-passing pairs, digit-sum-pinned u."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
def isprime(n):
    if n < 2: return False
    d = 2
    while d*d <= n:
        if n % d == 0: return False
        d += 1
    return True
def family(b):
    m = b-1; M = m//4; out = []
    for r in range(1, 2*M):
        c3 = pow(r, 3, 2*M)
        for t in (1, -1):
            if c3 == t % (2*M):
                p = (r**3 - t)//(2*M); out.append((2*r, r, t, p))
    return out
def core_bases(lo, hi):
    for b in range(lo, hi+1):
        m = b-1
        if m % 8 or b % 5 == 1: continue
        M = m//4; P = M//2
        if M % 4 == 2 and isprime(P) and P % 3 == 1: yield b
def admissible(b):
    return [f for f in family(b) if f[3] % 2 == 1]
def digitsum_ok(b, a, c, u, v):
    m = b-1; n = (a*u + c*v) % m
    return (n*n*(n+1)) % m == (m*(m+1)//2) % m
