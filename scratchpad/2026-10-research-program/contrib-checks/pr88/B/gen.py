"""Referee B, PR 88: candidate unit digits for exact ends.  Usage: python3 gen.py JOB SEED NRAND  > cand.txt
Prints '# m shape' header lines and 'm x' lines (units only, deduplicated, structured first, random last)."""
import sys, random, math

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

def next_prime(n):
    while not is_prime(n): n += 1
    return n

def factor(n):
    f = {}; p = 2
    while p * p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1 if p == 2 else 2
        if p > 2_000_000: break
    if n > 1:
        assert is_prime(n), n
        f[n] = f.get(n, 0) + 1
    return f

# polynomial arithmetic mod p (lists, low degree first) for Cantor-Zassenhaus on x^e - c
def pmod(a, f, p):
    a = a[:]
    while len(a) >= len(f):
        if a[-1] == 0: a.pop(); continue
        c = a[-1] * pow(f[-1], -1, p) % p; sh = len(a) - len(f)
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
def roots_modp(f, p, rnd):
    """distinct roots of squarefree-part of f (monic poly) mod p"""
    f = [x % p for x in f]
    while f and f[-1] == 0: f.pop()
    if len(f) <= 1: return []
    if p < 50000:
        return [x for x in range(p) if sum(c * pow(x, i, p) for i, c in enumerate(f)) % p == 0]
    g = ppow([0, 1], p, f, p); g = g + [0] * (2 - len(g)) if len(g) < 2 else g
    g = g[:]; g[1] = (g[1] - 1) % p
    while g and g[-1] == 0: g.pop()
    h = pgcd(f, g, p) if g else f
    out = []
    def split(h):
        if len(h) <= 1: return
        if len(h) == 2: out.append((-h[0]) * pow(h[1], -1, p) % p); return
        while True:
            a = rnd.randrange(p)
            t = ppow([a, 1], (p - 1) // 2, h, p)
            t = t[:] if t else [0]
            t[0] = (t[0] - 1) % p
            while t and t[-1] == 0: t.pop()
            d = pgcd(h, t, p) if t else h
            if 1 < len(d) < len(h):
                split(d)
                q = h[:]; # h / d
                # polynomial division
                quo = [0] * (len(h) - len(d) + 1); r = h[:]
                for i in range(len(quo) - 1, -1, -1):
                    c = r[i + len(d) - 1] * pow(d[-1], -1, p) % p; quo[i] = c
                    for j in range(len(d)): r[i + j] = (r[i + j] - c * d[j]) % p
                split(quo); return
    split(h)
    return sorted(set(out))

def roots_pk(e, c, p, k, rnd, cap=50):
    """roots of x^e = c mod p^k (units only, gcd(c,p)=1 required else [])"""
    pk = p ** k
    if c % p == 0: return []
    if pk <= 200000:
        return [x for x in range(pk) if x % p and pow(x, e, pk) == c % pk]
    if p <= 50:  # generic lifting digit by digit (handles p | e)
        rs = [x for x in range(1, p) if (pow(x, e) - c) % p == 0]
        for j in range(1, k):
            q = p ** j; mod = q * p
            rs = sorted({(r + t * q) % mod for r in rs for t in range(p) if (pow(r + t * q, e, mod) - c) % mod == 0})
            rs = rs[:200]
        return rs[:cap]
    rs = roots_modp([(-c) % p] + [0] * (e - 1) + [1], p, rnd)
    if e % p == 0: return None  # not handled
    for j in range(1, k):
        mod = p ** (j + 1); new = []
        for r in rs:
            fr = (pow(r, e) - c) % mod; dfr = e * pow(r, e - 1, mod) % mod
            new.append((r - fr * pow(dfr, -1, mod)) % mod)
        rs = new
    return rs[:cap]

def crt_all(lists, mods, cap):
    res = [(0, 1)]
    for L, q in zip(lists, mods):
        new = []
        for (r, M) in res:
            for a in L:
                t = (a - r) * pow(M, -1, q) % q
                new.append((r + M * t, M * q))
                if len(new) >= cap: break
            if len(new) >= cap: break
        res = new
    return [r for r, _ in res]

def power_roots(e, c, m, fac, rnd, cap=400):
    lists = []; mods = []
    for p, k in fac.items():
        L = roots_pk(e, c, p, k, rnd)
        if L is None or not L: return []
        lists.append(L); mods.append(p ** k)
    return crt_all(lists, mods, cap)

def candidates(m, rnd, nrand):
    fac = factor(m)
    seen = set(); out = []
    def add(x):
        x %= m
        if 1 <= x < m and x not in seen and math.gcd(x, m) == 1:
            seen.add(x); out.append(x)
    divs = [h for h in range(1, 65) if m % h == 0]
    # x near Z + a m/h, Z in +-1, +-2, +-3, h | m small (the contribution's hard directions), offsets
    for h in divs:
        for a in range(h):
            for Z in (1, -1, 2, -2, 3, -3, 4, -4):
                for dlt in (0, 1, -1, 2, -2):
                    add(Z + a * (m // h) + dlt)
    # x near m/h rounded for h not dividing m
    for h in range(2, 13):
        for a in range(1, h):
            base = (a * m) // h
            for dlt in range(-3, 4): add(base + dlt)
    # Q x^3 = tau (mod m), Q <= 4, |tau| <= 64; cube roots of +-1, +-8 included
    for Q in (1, 2, 3, 4):
        if math.gcd(Q, m) != 1: continue
        Qi = pow(Q, -1, m)
        for tau in list(range(1, 65)) + list(range(-64, 0)):
            for r in power_roots(3, tau * Qi % m, m, fac, rnd):
                add(r)
                for dlt in (1, -1): add(r + dlt)
    # Q x^3 = tau with gcd(Q,m) > 1: x^3 = tau/g * (Q/g)^-1 mod m/g, lifted
    for Q in (2, 3, 4):
        g = math.gcd(Q, m)
        if g == 1: continue
        mm = m // g; facm = factor(mm)
        for tau in list(range(-64, 65)):
            if tau == 0 or tau % g: continue
            for r in power_roots(3, (tau // g) * pow(Q // g, -1, mm) % mm, mm, facm, rnd, cap=100):
                for i in range(g): add(r + i * mm)
    # square roots of small c (x^2 = c), and x^2 = c with x^3 near
    for c in list(range(1, 17)) + list(range(-16, 0)):
        for r in power_roots(2, c % m, m, fac, rnd, cap=200): add(r)
    # the ten directions: L x^2 = c (mod m/h), c in +-1..9, L in {1,2}, h | m, h <= 24, lifted to m
    if EXTRA:
        for h in [h for h in divs if h <= 24]:
            mh = m // h; fh = factor(mh) if h > 1 else fac
            for L in (1, 2):
                if math.gcd(L, mh) != 1: continue
                for c in list(range(1, 10)) + list(range(-9, 0)):
                    for r in power_roots(2, c * pow(L, -1, mh) % mh, mh, fh, rnd, cap=60):
                        for i in range(h): add(r + i * mh)
    nstruct = len(out)
    while len(out) < nstruct + nrand:
        add(rnd.randrange(1, m))
    return out, nstruct, fac

def moduli(job, rnd):
    L = []
    if job == 1:
        L += [(next_prime(10**9), "prime"), (2**30, "2^30"), (1102701600, "HCN"), (9 * 2**27, "9*2^27"),
              (next_prime(31623)**2, "P^2"), (2**10 * next_prime(976563), "2^10*P"), (24 * next_prime(41666667), "24P"),
              (3**19, "3^19"), (2 * next_prime(5 * 10**8 + 7), "2P"), (4 * next_prime(2 * 10**9), "4P"),
              (9 * 2**26 * 7, "9*2^26*7"), (next_prime(5 * 10**9), "prime"), (2205403200, "HCN"),
              (6983776800, "HCN"), (2**33, "2^33"), (9999999967, "prime"), (next_prime(99991)**2, "P^2"),
              (720720 * 13 * 1001, "smooth"), (3 * next_prime(3 * 10**9), "3P"), (8 * next_prime(10**9), "8P"),
              (9 * 2**30, "9*2^30"), (5 * next_prime(2 * 10**8), "5P"), (10**10, "10^10"),
              (2**20 * next_prime(9000), "2^20*P"), (12 * next_prime(8 * 10**8), "12P"),
              (36 * next_prime(2 * 10**8), "36P"), (48 * next_prime(10**8), "48P"), (16 * next_prime(5 * 10**8), "16P")]
    elif job == 5:
        L += [(10**9, "10^9"), (10**9 + 1, "10^9+1"), (10**9 + 2, "10^9+2"), (10**9 + 3, "10^9+3"),
              (2**12 * 3**5 * 1009, "2^12*3^5*1009"), (7 * next_prime(142857143), "7P"), (9 * next_prime(111111112), "9P"),
              (6 * next_prime(166666667), "6P"), (2**7 * 3**3 * 5**2 * 7 * 11 * 13 * 17, "smooth"),
              (next_prime(1000003)**1 * 1009, "P*q"), (next_prime(1001), "small-prime-check")][:10]
    else:
        L += [(next_prime(10**7), "prime"), (2**24, "2^24"), (9 * 2**20, "9*2^20"), (3 * next_prime(5 * 10**6), "3P"),
              (24 * next_prime(10**6), "24P"), (next_prime(4000)**2, "P^2"), (720720 * 14, "smooth"),
              (next_prime(10**8), "prime"), (2**27, "2^27"), (9 * 2**24, "9*2^24"), (735134400, "HCN"),
              (4 * next_prime(10**8), "4P"), (8 * next_prime(3 * 10**7), "8P"), (next_prime(20011)**2, "P^2"),
              (3**17, "3^17"), (5 * next_prime(10**7), "5P"), (10**8, "10^8"), (2 * next_prime(2 * 10**8), "2P"),
              (next_prime(5 * 10**8), "prime"), (2**29, "2^29"), (9 * 2**25 * 3, "27*2^25"), (12 * next_prime(5 * 10**7), "12P"),
              (36 * next_prime(10**7), "36P"), (16 * next_prime(4 * 10**7), "16P"), (48 * next_prime(10**7), "48P")]
    return L

if __name__ == "__main__":
    job, seed, nrand = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    EXTRA = len(sys.argv) > 4 and sys.argv[4] == "extra"
    rnd = random.Random(seed)
    for m, shape in moduli(job, rnd):
        xs, ns, fac = candidates(m, rnd, nrand)
        print("# m=%d shape=%s fac=%s structured=%d random=%d" % (m, shape, fac, ns, len(xs) - ns), flush=True)
        for i, x in enumerate(xs):
            print(m, x)
            if i == ns - 1: print("# m=%d random-begin" % m)
