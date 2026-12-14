"""s3: base lists for the eventeo runs. smooth13 = largest prime factor of m < m^(1/3); b mod 5 != 1.
Writes: L1 (every smooth13 base 100,001..199,999), L2 (control: 600 bases, P(m) >= m^(1/3), same range, every k-th),
L3 (scaling sample: smooth13 bases, 12 per range, 10^4..10^6, plus every 2^a3^b base 10^4..10^6), L4 (G*prime, G in 10..30, sample)."""
import random
def lpf(n):
    P, d = 1, 2
    while d * d <= n:
        while n % d == 0: P = max(P, d); n //= d
        d += 1
    return max(P, n) if n > 1 else P
def ok(b): return b % 5 != 1
def sm(b): m = b - 1; return lpf(m) ** 3 < m
L1 = [b for b in range(100001, 200000) if ok(b) and sm(b)]
non = [b for b in range(100001, 200000) if ok(b) and not sm(b)]
L2 = non[::len(non) // 600][:600]
random.seed(1214)
L3 = []
for lo, hi in [(10**4, 2*10**4), (2*10**4, 5*10**4), (5*10**4, 10**5), (10**5, 2*10**5), (2*10**5, 5*10**5), (5*10**5, 10**6)]:
    c = [b for b in range(lo, hi) if ok(b) and sm(b)]
    L3 += sorted(random.sample(c, 12))
for a in range(0, 21):
    for e in range(0, 14):
        b = 2**a * 3**e + 1
        if 10**4 <= b <= 10**6 and ok(b) and b not in L3: L3.append(b)
L3.sort()
L4 = []
for G in [7, 10, 11, 12, 14, 15, 16, 18, 20, 24, 27, 32]:
    c = [b for b in range(200001, 400000) if ok(b) and (b - 1) % G == 0 and lpf((b - 1) // G) == (b - 1) // G]
    L4 += c[::max(1, len(c) // 15)][:15]
for n, L in [('L1', L1), ('L2', L2), ('L3', L3), ('L4', sorted(L4))]:
    open(n + '.txt', 'w').write('\n'.join(map(str, L)) + '\n'); print(n, len(L))
