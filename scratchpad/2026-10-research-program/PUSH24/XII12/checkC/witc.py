# Reading C: independent class enumeration (Cantor-Zassenhaus) + witness search for both ends.
# usage: python3 witc.py range LO HI | rand LO HI COUNT SEED | list M1 M2 ...
import sys, random, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exends import isprime

def pmod(a, M):
    while a and a[-1] % M == 0: a = a[:-1]
    return [c % M for c in a]
def pdivmod(a, b, M):
    a = pmod(a, M); b = pmod(b, M)
    inv = pow(b[-1], -1, M); qd = [0] * max(0, len(a) - len(b) + 1)
    while len(a) >= len(b):
        c = a[-1] * inv % M; sh = len(a) - len(b); qd[sh] = c
        for i, bc in enumerate(b): a[i + sh] = (a[i + sh] - c * bc) % M
        a = pmod(a, M)
    return qd, a
def pmulmod(a, b, f, M):
    prod = [0] * (len(a) + len(b) - 1 if a and b else 0)
    for i, x in enumerate(a):
        for j, y in enumerate(b): prod[i + j] = (prod[i + j] + x * y) % M
    return pdivmod(prod, f, M)[1]
def ppow(base, e, f, M):
    res = [1]; base = pdivmod(base, f, M)[1]
    while e:
        if e & 1: res = pmulmod(res, base, f, M)
        base = pmulmod(base, base, f, M); e >>= 1
    return res
def pgcd(a, b, M):
    a = pmod(a, M); b = pmod(b, M)
    while b: a, b = b, pdivmod(a, b, M)[1]
    if a: inv = pow(a[-1], -1, M); a = [c * inv % M for c in a]
    return a
def roots(f, M, rng):
    # all roots in F_M of f (squarefree part via gcd with X^M - X)
    xm = ppow([0, 1], M, f, M)
    g = pgcd(f, pmod([(xm[i] if i < len(xm) else 0) - (1 if i == 1 else 0) for i in range(max(len(xm), 2))], M), M)
    out = []; stack = [g] if len(g) > 1 else []
    while stack:
        h = stack.pop()
        if len(h) == 2: out.append((-h[0]) % M); continue
        while True:
            dl = rng.randrange(M)
            t = ppow([dl, 1], (M - 1) // 2, h, M)
            t = pmod([(t[0] if t else 0) - 1] + t[1:], M) if t else [M - 1]
            d = pgcd(h, t, M)
            if 1 < len(d) < len(h):
                stack.append(d); stack.append(pdivmod(h, d, M)[0]); break
    return sorted(out)

def class_digits(M, rng):
    i3 = pow(3, -1, M); res = []
    for t in (1, -1):
        rts = roots([(-t * i3) % M, 0, 0, 1], M, rng)
        for xp in rts:
            assert (3 * xp**3 - t) % M == 0 and 0 < xp < M
            res.append((xp, t))
    return res


from fractions import Fraction as Fr
def start_arg(M, t, h0, klo, khi):
    # argument k in [klo, khi] whose drift phase h(k) = h0 + 3tk/M is nearest 0 mod 3 (cyclic in k with period M)
    c = (t * (-h0) * Fr(M, 3)) % M
    def cd(k):
        d = (k - c) % M
        return min(d, M - d)
    cands = [klo, khi] + [round(c + i * M) for i in range(-3, 4) if klo <= round(c + i * M) <= khi]
    return min(cands, key=cd)
def outward(lo, hi, st, cap):
    yield st
    for i in range(1, cap + 1):
        a, b_ = st + i, st - i
        if a > hi and b_ < lo: return
        if a <= hi: yield a
        if b_ >= lo: yield b_

def high_witness(M, xp, cap, t):
    m = 3 * M; b = m + 1; U = -(-39 * M // 100); x = 3 * xp; X = x**3; m2, m3 = m * m, m**3
    q, s = divmod(x * x, m); r = s // 3; rinv = pow(r, -1, M)
    Sd = lambda i: b * (x * x * pow(b, i, m2) % m2) // m2
    Cd = lambda i: b * (X * pow(b, i, m3) % m3) // m3
    z2 = 0
    while Sd(z2) == 0: z2 += 1
    z3 = 0
    while Cd(z3) == 0: z3 += 1
    h0 = Fr(X, m2) - (q + Fr(s, m))
    st = start_arg(M, t, h0, z3, U - 5); cnt = 0
    for k in outward(z3, U - 5, st, cap):
        cnt += 1; d = Cd(k)
        ylo = max(0, -(-(d * m2 - b * s) // (b * m))); yhi = min(m - 1, -(-((d + 1) * m2 - b * s) // (b * m)) - 1)
        for y in range(ylo, yhi + 1):
            if (y - q) % 3: continue
            res = (y - q) // 3 * rinv % M
            p = z2 + (res - z2) % M
            if p <= U - 4 and Sd(p) == d: return (k, p, cnt, z2, z3)
    return None

def low_witness(M, xp, cap, t):
    m = 3 * M; b = m + 1; U = -(-39 * M // 100); x = 3 * xp; X = x**3; m2, m3 = m * m, m**3
    a0, be = divmod(m2 - x * x, m); s = (x * x) % m; r = s // 3; rinv = pow(r, -1, M)
    sd = lambda j: b * ((-x * x * pow(b, -(j + 1), m2)) % m2) // m2          # Lemma 1(b), R = x^2 > 0, j >= 2
    def qd(j):                                                                # Lemma 1(b), R = -X < 0, j >= 3
        c = X * pow(b, -(j + 1), m3) % m3
        return (b * (c + (m3 if c == 0 else 0)) - 1) // m3
    h0 = Fr(X, m2) - (a0 + Fr(be, m))
    st = start_arg(M, t, h0, -U, -4); cnt = 0
    for k in outward(-U, -4, st, cap):
        j = -k - 1; cnt += 1; d = qd(j)
        ylo = max(0, -(-(d * m2 - b * be) // (b * m))); yhi = min(m - 1, -(-((d + 1) * m2 - b * be) // (b * m)) - 1)
        for y in range(ylo, yhi + 1):
            if (y - a0) % 3: continue
            res = (y - a0) // 3 * rinv % M
            n = 3 + (res - 3) % M
            if n <= U and sd(n - 1) == d: return (j, n - 1, cnt)
    return None

def do_prime(M, rng, cap, stats):
    cls = class_digits(M, rng)
    # expected class size, by an independent criterion (Euler: 3 is a cube iff 3^((M-1)/3) = 1 when M = 1 mod 3)
    exp = 2 if M % 3 == 2 else (6 if pow(3, (M - 1) // 3, M) == 1 else 0)
    assert len(cls) == exp and len(set(cls)) == exp, (M, cls)
    stats["primes"] += 1; stats["digits"] += len(cls)
    for xp, t in cls:
        hw = high_witness(M, xp, cap, t); lw = low_witness(M, xp, cap, t)
        for end, w in (("K", hw), ("J", lw)):
            stats["ends"] += 1
            if w is None: stats["fail"].append((M, xp, t, end))
            else: stats["maxscan"] = max(stats["maxscan"], w[2])

if __name__ == "__main__":
    mode = sys.argv[1]; rng = random.Random(12345); cap = 200000
    stats = {"primes": 0, "digits": 0, "ends": 0, "fail": [], "maxscan": 0}
    if mode == "range":
        lo, hi = int(sys.argv[2]), int(sys.argv[3]); Ms = (M for M in range(lo, hi) if M >= 23 and isprime(M))
    elif mode == "rand":
        lo, hi, cnt, seed = map(int, sys.argv[2:6]); sr = random.Random(seed); Ms = []
        while len(Ms) < cnt:
            M = sr.randrange(lo, hi)
            if isprime(M): Ms.append(M)
    else:
        Ms = [int(a) for a in sys.argv[2:] if isprime(int(a))]
    for M in Ms:
        do_prime(M, rng, cap, stats)
    print("SUMMARY", mode, sys.argv[2:], "primes", stats["primes"], "digits", stats["digits"], "ends", stats["ends"],
          "fails", len(stats["fail"]), "maxscan", stats["maxscan"])
    for f in stats["fail"]: print("FAIL", *f)
