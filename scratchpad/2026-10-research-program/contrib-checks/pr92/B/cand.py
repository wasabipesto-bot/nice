"""Referee B, PR 92: candidate units at a modulus m, for the exact end program.
Writes one line per unit x: x tags, where tags record the list membership of PR 92.
Families: S (x^2 = +-N, N <= 5), C (x^3 = tau, |tau| <= 20), R (x = Z + a m/h, h | m, h <= 300 for |Z| = 1,
h <= 200 for |Z| = 2, i.e. beyond the caps), and random units.
Usage: python3 -I cand.py m nrandom seed > cand_m.txt ; summary on stderr."""
import sys, random
from math import gcd

def factor(n):
    f = {}; d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1; n //= d
        d += 1 if d == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

# polynomials mod p as lists, low degree first
def pmod(a, f, p):
    a = [c % p for c in a]
    while len(a) >= len(f):
        if a[-1] == 0: a.pop(); continue
        c = a[-1] * pow(f[-1], -1, p) % p; s = len(a) - len(f)
        for i in range(len(f)): a[s + i] = (a[s + i] - c * f[i]) % p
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
    return a
def roots_prime(f, p, rng):
    """roots of f mod p (f squarefree-ish, small degree), f low-first."""
    f = [c % p for c in f]
    while f and f[-1] == 0: f.pop()
    if not f: return list(range(p))
    if p < 5000: return [x for x in range(p) if sum(c * pow(x, i, p) for i, c in enumerate(f)) % p == 0]
    # g = gcd(f, x^p - x)
    xp = ppow([0, 1], p, f, p)
    t = xp + [0] * max(0, 2 - len(xp)); t[1] = (t[1] - 1) % p
    while t and t[-1] == 0: t.pop()
    g = pgcd(f, t, p) if t else f
    out = []
    def split(g):
        g = [c * pow(g[-1], -1, p) % p for c in g]
        if len(g) == 1: return
        if len(g) == 2: out.append((-g[0]) % p); return
        while True:
            r = rng.randrange(p)
            h = ppow([r, 1], (p - 1) // 2, g, p)
            h = h + [0] * max(0, 1 - len(h)); h[0] = (h[0] - 1) % p
            while h and h[-1] == 0: h.pop()
            if not h: continue
            d = pgcd(g, h, p)
            if 1 < len(d) < len(g):
                split(d)
                q = pdiv(g, d, p); split(q); return
    split(g)
    return sorted(set(out))
def pdiv(a, b, p):
    a = [c % p for c in a]; q = [0] * (len(a) - len(b) + 1)
    inv = pow(b[-1], -1, p)
    for s in range(len(a) - len(b), -1, -1):
        c = a[s + len(b) - 1] * inv % p; q[s] = c
        for i in range(len(b)): a[s + i] = (a[s + i] - c * b[i]) % p
    return q

def roots_pp(fc, p, e, rng):
    """roots of polynomial with integer coeffs fc (low-first) modulo p^e, by lifting with all candidates."""
    ev = lambda x, mod: sum(c * pow(x, i, mod) for i, c in enumerate(fc)) % mod
    R = roots_prime(fc, p, rng)
    pk = p
    for k in range(1, e):
        pk1 = pk * p; new = set()
        for r in R:
            if p < 5000:
                for t in range(p):
                    y = r + t * pk
                    if ev(y, pk1) == 0: new.add(y)
            else:
                # Hensel, derivative invertible (p does not divide 2N or 3tau since unit roots, p large)
                df = sum(i * c * pow(r, i - 1, p) for i, c in enumerate(fc) if i) % p
                if df == 0:
                    for t in range(p):  # never reached for large p in our uses
                        y = r + t * pk
                        if ev(y, pk1) == 0: new.add(y)
                else:
                    y = (r - ev(r, pk1) * pow(df, -1, p)) % pk1
                    new.add(y)
        R = sorted(new); pk = pk1
    return R

def crt_all(lists, mods):
    res = [(0, 1)]
    for L, q in zip(lists, mods):
        nr = []
        for (r, M) in res:
            for a in L:
                # x = r mod M, x = a mod q
                t = ((a - r) * pow(M, -1, q)) % q
                nr.append((r + M * t, M * q))
        res = nr
    return [r for r, _ in res]

def roots_mod(fc, m, F, rng):
    lists = []; mods = []
    for p, e in sorted(F.items()):
        L = roots_pp(fc, p, e, rng)
        if not L: return []
        lists.append(L); mods.append(p ** e)
    return crt_all(lists, mods)

def divisors(F):
    ds = [1]
    for p, e in F.items():
        ds = [d * p ** i for d in ds for i in range(e + 1)]
    return sorted(ds)

def tags(m, x):
    X = pow(x, 3, m); t0 = min(X, m - X); sq = pow(x, 2, m)
    Ns = [N for N in range(1, 6) if sq in (N % m, (-N) % m)]
    H = {Z: m // gcd(m, (x - Z) % m) for Z in (1, -1, 2, -2)}
    hi = {1: 231, -1: 231, 2: 159, -2: 159}; lo = {1: 100, -1: 100, 2: 64, -2: 64}
    head = bool(Ns) or any(H[Z] <= hi[Z] for Z in H)
    if t0 <= 20:
        ref = any(X == (Z ** 3) % m and H[Z] <= hi[Z] for Z in H)
    else:
        ref = bool(Ns) or any(H[Z] <= lo[Z] for Z in H)
    hmin = min(H[Z] for Z in H)
    return head, ref, t0, Ns, H

def main():
    m = int(sys.argv[1]); nrand = int(sys.argv[2]); rng = random.Random(int(sys.argv[3]))
    F = factor(m)
    fam = {}
    def addx(x, t):
        x %= m
        if 1 <= x < m and gcd(x, m) == 1: fam.setdefault(x, set()).add(t)
    for N in range(1, 6):
        for s in (N, -N):
            for x in roots_mod([-s, 0, 1], m, F, rng): addx(x, 'S%+d' % s)
    for tau in range(-20, 21):
        if tau == 0: continue
        for x in roots_mod([-tau, 0, 0, 1], m, F, rng): addx(x, 'C%+d' % tau)
    for h in divisors(F):
        if h > 300: break
        for Z in (1, -1, 2, -2):
            if abs(Z) == 2 and h > 200: continue
            for a in range(h):
                addx(Z + a * (m // h), 'R')
    for _ in range(nrand):
        while True:
            x = rng.randrange(1, m)
            if gcd(x, m) == 1: break
        addx(x, 'rand')
    nhead = nref = 0
    for x in sorted(fam):
        head, ref, t0, Ns, H = tags(m, x)
        nhead += head; nref += ref
        print(x, ','.join(sorted(fam[x])), 'head' if head else '-', 'ref' if ref else '-', t0,
              ':'.join(str(H[Z]) for Z in (1, -1, 2, -2)))
    sys.stderr.write('m=%d F=%s candidates=%d in_headline_list=%d in_refined_list=%d\n' % (m, F, len(fam), nhead, nref))

main()
