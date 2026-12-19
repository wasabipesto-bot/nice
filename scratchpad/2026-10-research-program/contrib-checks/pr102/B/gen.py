# Referee B, PR 102: build real digits (m, x) with Q*x^3/g = m*A + u, gcd(Q,A)=1, |u|=t, gcd(m,x^2)=g,
# 16e6 <= m < 1e9, 5 !| m, m != 2 mod 4.  Own code, standard library only.
# usage: python3 gen.py MODE SEED   (MODE = resid | excl | smoothresid)
# output lines: m x g d Q t sgn shape intable kind
import sys, random, math
from math import gcd

ROWS = {(3,3):(3,[24,15,9]), (4,4):(2,[28,22,16,10]), (4,8):(2,[30,24,18,10]), (7,7):(7,[28,21,21,14,14,7,7,7]),
        (8,8):(8,[24,24,16,16,16,8,8,8]), (9,9):(3,[27,24,21,18,18,15,12,9,9,6]),
        (9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
TABLE = set()
for (g,d),(st,bs) in ROWS.items():
    for i,bd in enumerate(bs):
        for t in range(st, bd+1, st): TABLE.add((g,d,i+1,t))
TABLE.add((4,4,6,12)); TABLE.add((4,8,6,12))
CLASSES = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
RESID = [(3,1,6),(4,1,6),(9,4,3)]
TRIPLES = sorted({(g,Q,t) for (g,d,Q,t) in TABLE})
EXCL = [tr for tr in TRIPLES if tr not in CLASSES and tr not in RESID]
LO, HI = 16_000_000, 10**9

def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def cube_roots_prime(c, p):
    c %= p
    if c == 0: return [0]
    if p % 3 == 2: return [pow(c, (2*p-1)//3, p)]
    if pow(c, (p-1)//3, p) != 1: return []
    s, t = 0, p-1
    while t % 3 == 0: t //= 3; s += 1
    z = 2
    while pow(z, (p-1)//3, p) == 1: z += 1
    w = pow(z, t, p)                       # order 3^s
    k = pow(3, -1, t) if t > 1 else 0
    r0 = pow(c, k, p) if t > 1 else 1
    if t == 1: r0 = 1
    e = pow(r0, 3, p) * pow(c, -1, p) % p  # in 3-Sylow
    w3 = pow(w, 3, p)
    if 3**(s-1) > 2_000_000: return None
    cur, i = 1, 0
    while cur != e:
        cur = cur * w3 % p; i += 1
        if i > 3**(s-1): return None
    r = r0 * pow(w, -i, p) % p
    om = pow(w, 3**(s-1), p)
    roots = sorted({r, r*om % p, r*om*om % p})
    assert all(pow(y,3,p) == c for y in roots)
    return roots

def vp(n, p):
    if n == 0: return 99
    v = 0
    while n % p == 0: n //= p; v += 1
    return v

def ok_val(x, p, k, j):
    # min(v_p(x^2), k) == j
    return min(2*vp(x, p), k) == j

def sols_pk(p, k, j, Q, c):
    """x mod p^k with Q x^3 = c mod p^(k+j) and min(v_p(x^2),k)=j"""
    pk = p**k; mod = p**(k+j)
    if pk <= 300_000:
        return [x for x in range(pk) if ok_val(x, p, k, j) and (Q*pow(x,3,mod) - c) % mod == 0]
    if j == 0 and k == 1:
        if c % p == 0: return []
        rs = cube_roots_prime(c * pow(Q, -1, p), p)
        return rs
    # small p, large k: lift
    i = 1
    while p**(i+1) <= 300_000 and i+1 < k: i += 1
    cur = [x for x in range(p**i) if (Q*pow(x,3,p**(i+j)) - c) % p**(i+j) == 0 and 2*vp(x,p) >= min(j, 2*i)]
    while i < k:
        nxt = []
        for x in cur:
            for dlt in range(p):
                y = x + dlt * p**i
                if (Q*pow(y,3,p**(i+1+j)) - c) % p**(i+1+j) == 0: nxt.append(y)
        cur = nxt; i += 1
        if len(cur) > 5000: cur = cur[:5000]
    return [x for x in cur if ok_val(x, p, k, j)]

def digits(fac, g, Q, u, cap=40):
    """fac: dict p->k of m. Returns list of x."""
    m = 1
    for p,k in fac.items(): m *= p**k
    if any(vp(g,p) > 0 and p not in fac for p in (2,3,7)): return m, []
    parts = []
    for p,k in fac.items():
        j = vp(g, p)
        if j > k: return m, []
        c = g*u
        s = sols_pk(p, k, j, Q, c % p**(k+j))
        if s is None or not s: return m, []
        parts.append((p**k, s))
    xs = [(0,1)]
    for mod, s in parts:
        new = []
        for (x0, M0) in xs:
            for y in s:
                # CRT
                tt = ((y - x0) * pow(M0, -1, mod)) % mod
                new.append((x0 + M0*tt, M0*mod))
        xs = new
        if len(xs) > cap*4: xs = xs[:cap*4]
    out = []
    for x,_ in xs:
        if x == 0: continue
        if gcd(m, x*x) != g: continue
        X = x**3
        if (Q*X - g*u) % (g*m): continue
        A = (Q*X - g*u) // (g*m)
        if gcd(Q, A) != 1: continue
        out.append(x)
    return m, out[:cap]

def mok(m):
    return LO <= m < HI and m % 5 and m % 4 != 2

def shape_name(fac):
    big = [p for p in fac if p > 100]
    small = 1
    for p,k in fac.items():
        if p <= 100: small *= p**k
    if not big: return "smooth:" + "*".join(f"{p}^{k}" if k > 1 else str(p) for p,k in sorted(fac.items()))
    if len(big) == 1 and fac[big[0]] == 1: return f"{small}P"
    return f"{small}" + "".join("P" for _ in big)

def factor_small(n):
    f = {}
    for p in (2,3,7,11,13,17,19,23,29,31,37,41,43):
        while n % p == 0: f[p] = f.get(p,0)+1; n //= p
    return f, n

def rand_prime(lo, hi, rng, avoid=()):
    while True:
        P = rng.randrange(lo, hi)
        if P > 100 and P not in avoid and is_prime(P): return P

def emit(fac, g, Q, t, kind, cap=40):
    shape = shape_name(fac)
    n = 0
    for sgn in (1, -1):
        m, xs = digits(fac, g, Q, sgn*t, cap)
        if not mok(m): return 0
        for x in xs:
            d = gcd(m, x**3)
            print(m, x, g, d, Q, t, sgn, shape, int((g,d,Q,t) in TABLE), kind)
            n += 1
    return n

def cofactors(g):
    # small cofactors G with the g-part right; m = G * (big primes)
    out = []
    for G in range(1, 2000):
        if G % 5 == 0: continue
        f, r = factor_small(G)
        if r != 1: continue
        out.append(G)
    return out

def prime_shapes(g, rng, perG, Gmax=400):
    res = []
    for G in cofactors(g):
        if G > Gmax or G % g: continue
        lo, hi = -(-LO // G), (HI - 1) // G
        if lo >= hi: continue
        for i in range(perG):
            # spread: near the bottom, near the top, random
            if i == 0: a, b2 = lo, min(hi, lo + 200000)
            elif i == 1: a, b2 = max(lo, hi - 200000), hi
            else: a, b2 = lo, hi
            P = rand_prime(max(a, 101), b2, rng)
            f, _ = factor_small(G); f = dict(f); f[P] = 1
            res.append(f)
    return res

def two_prime_shapes(g, rng, count):
    res = []
    for _ in range(count):
        G = rng.choice([c for c in cofactors(g) if c % g == 0 and c <= 72])
        lo = -(-LO // G); hi = (HI-1)//G
        P1 = rand_prime(101, 30000, rng)
        P2 = rand_prime(max(101, lo // P1 + 1), max(102, hi // P1), rng)
        f, _ = factor_small(G); f = dict(f); f[P1] = f.get(P1,0)+1; f[P2] = f.get(P2,0)+1
        res.append(f)
    return res

def smooth_shapes(g, primes=(2,3,7,11,13)):
    res = []
    def rec(i, n, f):
        if i == len(primes):
            if mok(n) and n % g == 0: res.append(dict(f))
            return
        p = primes[i]; k = 0; nn = n
        while nn < HI:
            if k: f[p] = k
            rec(i+1, nn, f)
            nn *= p; k += 1
        f.pop(p, None)
    rec(0, 1, {})
    return res

if __name__ == "__main__":
    mode, seed = sys.argv[1], int(sys.argv[2])
    rng = random.Random(seed)
    if mode == "count":
        print(len(TABLE), len(TRIPLES), len(EXCL), [tr for tr in CLASSES if tr not in TRIPLES])
        sys.exit()
    if mode == "resid":
        perG = int(sys.argv[3])
        for (g,Q,t) in RESID:
            for f in prime_shapes(g, rng, perG): emit(f, g, Q, t, "resid")
            for f in two_prime_shapes(g, rng, 60): emit(f, g, Q, t, "resid")
    elif mode == "dense":
        cnt, mhi = int(sys.argv[3]), int(sys.argv[4])
        for (g,Q,t), Gs in (((3,1,6),(3,)), ((4,1,6),(4,8,16)), ((9,4,3),(9,))):
            for G in Gs:
                lo, hi = -(-LO // G), mhi // G
                seen = set()
                for _ in range(cnt):
                    P = rand_prime(lo, hi, rng, seen); seen.add(P)
                    f, _ = factor_small(G); f = dict(f); f[P] = 1
                    emit(f, g, Q, t, "dense")
    elif mode == "excl2":
        perG = int(sys.argv[3]); trs = [tuple(map(int, w.split(','))) for w in sys.argv[4].split(';')]
        for (g,Q,t) in trs:
            for f in prime_shapes(g, rng, perG, Gmax=800): emit(f, g, Q, t, "excl2", cap=6)
            for f in two_prime_shapes(g, rng, 10): emit(f, g, Q, t, "excl2", cap=6)
            for f in smooth_shapes(g): emit(f, g, Q, t, "excl2-smooth", cap=4)
    elif mode == "smoothresid":
        for (g,Q,t) in RESID:
            for f in smooth_shapes(g): emit(f, g, Q, t, "resid-smooth")
    elif mode == "excl":
        perG = int(sys.argv[3])
        for (g,Q,t) in EXCL:
            for f in prime_shapes(g, rng, perG, Gmax=80): emit(f, g, Q, t, "excl", cap=6)
            for f in two_prime_shapes(g, rng, 3): emit(f, g, Q, t, "excl", cap=6)
            for f in rng.sample(smooth_shapes(g), 6): emit(f, g, Q, t, "excl-smooth", cap=6)
