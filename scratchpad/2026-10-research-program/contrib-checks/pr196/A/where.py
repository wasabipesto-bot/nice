"""PR 196, referee A: where does (1) say anything?  Exact integers.
R(b,s,e) = b^(e+2) * tau(B) * (122 b^5)^q, q = 1 + ceil(log2 s).
  (1) beats the trivial mn <= b^e B^2   iff  R < b^e * B      (i.e. b^2 tau(B) A^q < B)
  the bound on min(m,n) (sqrt of (1)) beats the trivial min(m,n) <= B  iff  R < B
Prime powers: 122 b^9 B beats b^e B^2 iff 122 b^(9-e) < B.
Pinned: L = floor((b+3)/5), s = floor(L/2), e = L - 2s; scan b = 2..20000.  Also the least s for some b."""


def factor(b):
    f, p = {}, 2
    while p * p <= b:
        while b % p == 0:
            f[p] = f.get(p, 0) + 1
            b //= p
        p += 1
    if b > 1:
        f[b] = f.get(b, 0) + 1
    return f


def R(b, s, e, fb):
    tau = 1
    for a in fb.values():
        tau *= a * s + 1
    q = 1 + (s - 1).bit_length()
    return b ** (e + 2) * tau * (122 * b ** 5) ** q


def scan(test):
    first = last_fail = None
    for b in range(7, 20001):
        L = (b + 3) // 5
        s, e = L // 2, L - 2 * (L // 2)
        if s < 2:
            continue
        ok = test(b, s, e)
        if ok and first is None:
            first = b
        if not ok:
            last_fail = b
    return first, last_fail


fbs = {b: factor(b) for b in range(2, 20001)}
r1 = scan(lambda b, s, e: R(b, s, e, fbs[b]) < b ** e * b ** s)
r2 = scan(lambda b, s, e: R(b, s, e, fbs[b]) < b ** s)
r3 = scan(lambda b, s, e: 122 * b ** (9 - e) < b ** s)
print(f"pinned, (1) below the trivial b^e B^2: first b = {r1[0]}, last failing b <= 20000: {r1[1]}")
print(f"pinned, sqrt(1) below the trivial min(m,n) <= B: first b = {r2[0]}, last failing b: {r2[1]}")
print(f"pinned, prime-power bound 122 b^9 B below trivial (formula only, any b): first b = {r3[0]}, last failing: {r3[1]}")
for b in (2, 3, 10, 30, 100, 210, 1000):
    for e in (0, 1):
        s = 2
        while not R(b, s, e, fbs[b]) < b ** e * b ** s:
            s += 1
        s2 = 2
        while not R(b, s2, e, fbs[b]) < b ** s2:
            s2 += 1
        print(f"b={b} e={e}: least s with (1) nontrivial = {s}; least s with the min(m,n) bound nontrivial = {s2}")
# the pinned exponent: log_B of the factor R at some bases
import math
for b in (500, 1000, 2000, 5000, 20000):
    L = (b + 3) // 5
    s, e = L // 2, L - 2 * (L // 2)
    lr = math.log(R(b, s, e, fbs[b])) / (s * math.log(b))
    print(f"pinned b={b}: s={s}, log_B of b^(e+2) tau A^q = {lr:.4f}  (min(m,n) <= B^{(1 + lr) / 2:.4f})")
