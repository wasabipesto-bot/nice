"""roots.py -- check2: the class K3(3M) for sampled primes by Cantor-Zassenhaus (no Euler criterion, no AMM, no
cube-root formula), compared with the x' lists my verifier extracted from the author's witness files.
Usage: python3 -I roots.py out/s_*.txt   -> prints counts and every disagreement."""
import sys, random

def pmul(a, b, p, c):
    """product of polynomials of degree <= 2 modulo X^3 - c over F_p (lists low -> high, length 3)"""
    r = [0] * 5
    for i in range(3):
        if a[i]:
            for j in range(3): r[i + j] += a[i] * b[j]
    return [(r[0] + c * r[3]) % p, (r[1] + c * r[4]) % p, r[2] % p]

def ppow(a, e, p, c):
    r = [1, 0, 0]
    while e:
        if e & 1: r = pmul(r, a, p, c)
        a = pmul(a, a, p, c); e >>= 1
    return r

def trim(a):
    while a and a[-1] == 0: a = a[:-1]
    return a

def pmod(a, b, p):
    a = trim(a[:]); b = trim(b); inv = pow(b[-1], -1, p)
    while len(a) >= len(b):
        q = a[-1] * inv % p; s = len(a) - len(b)
        for i in range(len(b)): a[s + i] = (a[s + i] - q * b[i]) % p
        a = trim(a)
    return a

def pgcd(a, b, p):
    a, b = trim(a), trim(b)
    while b: a, b = b, pmod(a, b, p)
    inv = pow(a[-1], -1, p)
    return [v * inv % p for v in a]

def split(g, p, rnd):
    """roots of a monic squarefree polynomial g that splits into linear factors"""
    if len(g) == 1: return []
    if len(g) == 2: return [(-g[0]) % p]
    while True:
        d = rnd.randrange(p)
        # (X + d)^((p-1)/2) mod g, generic polynomial powering mod g
        def mulg(a, b):
            r = [0] * (len(a) + len(b) - 1) if a and b else []
            for i, ai in enumerate(a):
                for j, bj in enumerate(b): r[i + j] = (r[i + j] + ai * bj) % p
            return pmod(r, g, p) if r else []
        e = (p - 1) // 2; base = [d % p, 1]; r = [1]
        while e:
            if e & 1: r = mulg(r, base)
            base = mulg(base, base); e >>= 1
        r = r + [0] * (1 - len(r)) if r else [0]
        r = r[:]; r[0] = (r[0] - 1) % p
        h = pgcd(g, r, p) if trim(r) else g
        if 1 < len(h) < len(g):
            q = g[:]; # g / h by long division
            hq = []; a = trim(q[:]); inv = pow(h[-1], -1, p); quot = [0] * (len(a) - len(h) + 1)
            while len(a) >= len(h):
                co = a[-1] * inv % p; s = len(a) - len(h); quot[s] = co
                for i in range(len(h)): a[s + i] = (a[s + i] - co * h[i]) % p
                a = trim(a)
            return split(h, p, rnd) + split(quot, p, rnd)

def class_set(M, rnd):
    out = set()
    i3 = pow(3, -1, M)
    for t in (1, -1):
        c = t * i3 % M                     # x'^3 = c
        xp = ppow([0, 1, 0], M, M, c)      # X^M mod X^3 - c
        g = pgcd([(-c) % M, 0, 0, 1], [xp[0], (xp[1] - 1) % M, xp[2]], M)
        for x in split(g, M, rnd):
            assert (3 * pow(x, 3, M) - t) % M == 0
            out.add((x, t))
    return out

rnd = random.Random(2026); nprimes = nd = bad = 0; lo = hi = None; nM1 = 0
for fn in sys.argv[1:]:
    for line in open(fn):
        f = line.split()
        if not f or f[0] != 'S': continue
        M, n = int(f[1]), int(f[2])
        got = {(int(f[3 + 2 * i]), int(f[4 + 2 * i])) for i in range(n)}
        if M < 5077 or M >= 654_400_000: continue
        want = class_set(M, rnd)
        nprimes += 1; nd += len(want); nM1 += M % 3 == 1
        lo = M if lo is None or M < lo else lo; hi = M if hi is None or M > hi else hi
        if want != got or len(got) != n:
            bad += 1; print('DISAGREE', M, sorted(want), sorted(got))
print(f'primes {nprimes} (M = 1 mod 3: {nM1}) in [{lo}, {hi}], class digits {nd}, disagreements {bad}')
