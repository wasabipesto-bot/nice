#!/usr/bin/env python3
# Referee B, PR 70: attack on the three-divisor ("block") lemma, own code.
# Lemma: for integers c, m >= 1 and G(l) = gcd(m, l + c), among any L consecutive l at most two have G(l) > L m^(1/3).
# Stronger form: G1 G2 G3 | m (B-A)(C-A)(C-B) for A = l1 + c etc.  G > L m^(1/3) is tested exactly as G^3 > L^3 m.
import math, random, sys, time
random.seed(7001)
out = []
def pr(*a):
    s = ' '.join(str(x) for x in a); print(s); out.append(s); sys.stdout.flush()

def big(G, L, m): return G**3 > L**3 * m

# 1. exhaustive divisibility for small m, all triples of residues t1<t2<t3 in [0, 2m] (shift absorbed in t)
t0 = time.time(); ntrip = 0; bad = 0
for m in range(1, 41):
    rng = range(0, 2 * m + 1)
    G = [math.gcd(m, t) for t in rng]
    for i in rng:
        for j in range(i + 1, 2 * m + 1):
            for k in range(j + 1, 2 * m + 1):
                ntrip += 1
                if (m * (j - i) * (k - i) * (k - j)) % (G[i] * G[j] * G[k]): bad += 1
pr('E1 exhaustive divisibility, m<=40, triples in [0,2m]: %d triples, %d failures (%.1fs)' % (ntrip, bad, time.time() - t0))

# 2. exhaustive window counts, m <= 6000, every cyclic window of L consecutive t, L in a list
t0 = time.time(); worst = 0.0; worst_at = None; viol = 0; nwin = 0
Ls = [1, 2, 3, 4, 5, 8, 16, 32, 64, 256]
for m in range(1, 2001):
    G = [math.gcd(m, t) for t in range(m)]
    for L in Ls:
        if L > m: continue
        thr3 = L**3 * m
        flags = [1 if g**3 > thr3 else 0 for g in G]
        s = sum(flags[:L])
        for st in range(m):
            nwin += 1
            if s > 2: viol += 1
            s += flags[(st + L) % m] - flags[st]
        # third-largest ratio (closeness), only for L <= 16 to keep it cheap
        if L <= 8 and m <= 1500:
            for st in range(m):
                win = sorted((G[(st + q) % m] for q in range(L)), reverse=True)
                if len(win) >= 3:
                    r = win[2] / (L * m ** (1 / 3))
                    if r > worst: worst, worst_at = r, (m, L, st, win[:3])
pr('E2 exhaustive windows m<=2000, L in %s: %d windows, %d with >2 large gcds; max third-largest/(L m^(1/3)) = %.4f at %s (%.1fs)'
   % (Ls, nwin, viol, worst, worst_at, time.time() - t0))

# 3. adversarial large m: CRT constructions aimed at three large gcds inside one block
def divisors(fac):
    ds = [1]
    for p, e in fac:
        ds = [d * p**k for d in ds for k in range(e + 1)]
    return sorted(ds)

def primes_upto(n):
    s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
    for i in range(2, int(n**.5) + 1):
        if s[i]: s[i*i::i] = bytearray(len(s[i*i::i]))
    return [i for i in range(n + 1) if s[i]]
PR = primes_upto(2000)

def crt(a1, n1, a2, n2):
    g = math.gcd(n1, n2)
    if (a2 - a1) % g: return None
    l = n1 // g * n2
    k = ((a2 - a1) // g * pow(n1 // g, -1, n2 // g)) % (n2 // g)
    return (a1 + n1 * k) % l, l

def nextprime(n):
    n += 1
    while True:
        if all(n % p for p in PR if p * p <= n) and (n < 2000**2 or True):
            # Miller-Rabin for safety
            d, s = n - 1, 0
            while d % 2 == 0: d //= 2; s += 1
            ok = True
            for a in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]:
                if a % n == 0: continue
                x = pow(a, d, n)
                if x in (1, n - 1): continue
                for _ in range(s - 1):
                    x = x * x % n
                    if x == n - 1: break
                else: ok = False; break
            if ok: return n
        n += 1

families = []
# primorial-type and highly composite near 1e16
fac = []; mm = 1
for p in PR:
    if mm * p > 10**17: break
    fac.append((p, 1)); mm *= p
families.append(('primorial', mm, fac))
families.append(('2^10*3^6*5^3*7^2*11*13*17*19*23*29', 2**10*3**6*5**3*7**2*11*13*17*19*23*29,
                 [(2,10),(3,6),(5,3),(7,2),(11,1),(13,1),(17,1),(19,1),(23,1),(29,1)]))
families.append(('2^54', 2**54, [(2, 54)]))
families.append(('3^34', 3**34, [(3, 34)]))
families.append(('2^27*3^17', 2**27 * 3**17, [(2, 27), (3, 17)]))
families.append(('7^19', 7**19, [(7, 19)]))
families.append(('2^20*3^10*5^5*7^3', 2**20*3**10*5**5*7**3, [(2,20),(3,10),(5,5),(7,3)]))
# CRT products of three coprime blocks near m^(1/3) * small
for trial in range(4):
    A = nextprime(random.randrange(2 * 10**5, 3 * 10**5))
    B = nextprime(random.randrange(2 * 10**5, 3 * 10**5))
    C = nextprime(random.randrange(2 * 10**5, 3 * 10**5))
    families.append(('PQR %d*%d*%d' % (A, B, C), A * B * C, [(A, 1), (B, 1), (C, 1)]))
    # with small-prime padding so that gcds can share factors
    pad = 2**6 * 3**4 * 5**2 * 7 * 11 * 13
    f = [(2, 6), (3, 4), (5, 2), (7, 1), (11, 1), (13, 1), (A, 1), (B, 1), (C, 1)]
    families.append(('pad*PQR', pad * A * B * C, f))

L = 256
t0 = time.time()
for name, m, fac in families:
    thr_ok = lambda Gv: Gv**3 > L**3 * m
    ds = divisors(fac)
    bigd = [d for d in ds if thr_ok(d) and d < m]
    best_ratio = 0.0; max_count = 0; tested = 0; best = None
    pairs = []
    if len(bigd) * len(bigd) <= 1000:
        pairs = [(d1, d2) for d1 in bigd for d2 in bigd]
    else:
        pairs = [(random.choice(bigd), random.choice(bigd)) for _ in range(1000)]
    for (d1, d2) in pairs:
        # offsets: those with gcd(d1,d2) | delta, delta in 1..L-1, a few
        g12 = math.gcd(d1, d2)
        deltas = [dl for dl in range(g12, L, g12)][:3]
        for dl in deltas:
            r = crt(0, d1, (-dl) % d2, d2)
            if r is None: continue
            t, l12 = r
            for shift in range(min(3, m // l12 if l12 <= m else 1)):
                tt = t + shift * l12
                # window around tt: l from tt-L+1 .. tt+L-1; G values
                Gs = {q: math.gcd(m, tt + q) for q in range(-L + 1, L)}
                tested += 1
                fl = [1 if thr_ok(Gs[q]) else 0 for q in range(-L + 1, L)]
                cnt = sum(fl[:L])
                for st in range(0, L):
                    if cnt > max_count: max_count = cnt
                    if st + L < len(fl): cnt += fl[st + L] - fl[st]
                # closeness: best third member for the pair (0, dl)
                G1, G2 = Gs[0], Gs[dl]
                for q in range(dl - L + 1, L):
                    if q in (0, dl) or q not in Gs: continue
                    if max(q, dl, 0) - min(q, 0) >= L: continue
                    G3 = Gs[q]
                    V = abs(dl * q * (q - dl))
                    rr = G1 * G2 * G3 / (m * V)
                    if rr > best_ratio: best_ratio, best = rr, (dl, q, G1, G2, G3)
                    mr = min(G1, G2, G3) / (L * m ** (1 / 3))
    pr('E3 %-40s m=%.4e: %d big divisors, %d windows probed; max #large gcds in a block of %d = %d; max G1G2G3/(m*V) = %.4f %s'
       % (name[:40], m, len(bigd), tested, L, max_count, best_ratio, best))
pr('E3 time %.1fs' % (time.time() - t0))

# 4. random big m with a random shift: direct windows
t0 = time.time(); viol = 0; nw = 0
for trial in range(3000):
    f = []
    m = 1
    while m < 10**15:
        p = random.choice(PR[:30]); m *= p
    c = random.randrange(m)
    for Lr in (4, 16, 256):
        st = random.randrange(m)
        cnt = sum(1 for q in range(Lr) if big(math.gcd(m, st + q + c), Lr, m))
        nw += 1
        if cnt > 2: viol += 1
pr('E4 random smooth m ~1e15-1e17, random windows: %d windows, %d violations (%.1fs)' % (nw, viol, time.time() - t0))
open(sys.argv[1] if len(sys.argv) > 1 else 'block.out', 'w').write('\n'.join(out) + '\n')
