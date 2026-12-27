# Referee A, PR 194: own recomputation of (10) and side constants, from the NOTES' definitions only.
from fractions import Fraction as Fr
from math import gcd, isqrt
import random

def primes(N):
    s = bytearray([1])*(N+1); s[0]=s[1]=0
    for i in range(2, isqrt(N)+1):
        if s[i]: s[i*i::i] = bytearray(len(s[i*i::i]))
    return [i for i in range(N+1) if s[i]]

def rho(p): return 4 if p == 2 else 2
def geo(p, e): return sum(Fr(1, p**i) for i in range(e//2 + 1))

def F6(p, k, j):
    # F^6 with the discount 2^(1/2) at j = k written as division of the sixth power by 8
    base = (1 + j*gcd(6, p)) * rho(p) * geo(p, k + j)
    return base**6 / (8 if j == k else 1)

def sup_product(Pmax, Kmax):
    prod = Fr(8); arg = {}
    for p in primes(Pmax):
        best = Fr(1); bk = None
        for k in range(1, Kmax+1):
            for j in range(k+1):
                v = F6(p, k, j) / Fr(p)**(2*k)
                if v > best: best, bk = v, (k, j)
        prod *= best
        if bk: arg[p] = bk
    return prod, arg

P1, arg = sup_product(63, 40)
print("8*prod (p<64,k<=40): 1764^6 <", P1 > 1764**6, "; < 1765^6:", P1 < 1765**6, "; sixth root ~", float(P1)**(1/6))
print("maximisers (p: k,j):", arg)
P2, _ = sup_product(400, 90)
print("p<=400, k<=90 same product:", P2 == P1)
# tails
print("8(1+3k)<2^(k/3) for 40<=k<=3000:", all((8*(1+3*k))**3 < 2**k for k in range(40, 3001)))
ok = all(F6(p, k, j) <= Fr(8*(1+3*k))**6 for p in primes(200) for k in range(1, 120) for j in range(k+1))
print("F <= 8(1+3k) all p<200,k<120:", ok)
ok = all(F6(p, 1, j) <= Fr(4)**6 for p in primes(5000) if p >= 64 for j in (0, 1))
print("p>=64,k=1: F<=4 (and 4^3=64<67):", ok)
ok = all(F6(p, k, j) <= (Fr(2*64, 63)*(1+k))**6 and 2*Fr(64,63)*(1+k) < 4**k for p in primes(5000) if p >= 64 for k in range(2, 50) for j in range(k+1))
print("p>=64,k>=2: F<=2(64/63)(1+k)<4^k:", ok)

# brute check of C(D)A(Q) <= sqrt2 * prod F, and <= 1800 T^(1/3), on random (T, Q, h, G-choice) built from factorizations
def fac(n):
    out = {}; d = 2
    while d*d <= n:
        while n % d == 0: out[d] = out.get(d, 0)+1; n //= d
        d += 1
    if n > 1: out[n] = out.get(n, 0)+1
    return out
random.seed(194)
bad = 0; worst = 0.0; tests = 0
for _ in range(20000):
    ps = random.sample([2,3,5,7,11,13,17,19,23,29,31,37,41,43,47], random.randint(1, 8))
    Tf = {p: random.randint(1, 6) for p in ps}
    T = 1
    for p, k in Tf.items(): T *= p**k
    Qf = {p: random.randint(0, k) for p, k in Tf.items()}
    Q = 1
    for p, j in Qf.items(): Q *= p**j
    h = random.choice([1, 2, 3, 5, 9, 27, 7, 11])
    if gcd(h, Q) != 1: continue
    G = gcd(3*h, T*Q); assert G == gcd(3*h, T)
    S = T//G; N = S*Q
    full = sorted((p**k, p) for p, k in Tf.items() if Qf[p] == k)
    D = N
    for _, p in full[:len(full)//2]:
        while D % p == 0: D //= p
    assert D >= S and N % D == 0
    C = Fr(1)
    for p, e in fac(D).items(): C *= rho(p)*geo(p, e)
    A = 1
    for p, j in Qf.items(): A *= 1 + j*gcd(6, p)
    rhs6 = Fr(8)
    for p, k in Tf.items(): rhs6 *= F6(p, k, Qf[p])
    tests += 1
    if (C*A)**6 > rhs6: bad += 1
    worst = max(worst, float(C*A)/T**(1/3))
print("random C(D)A(Q) <= sqrt2*prod F violations:", bad, "of", tests, "; worst C*A/T^(1/3):", worst)
print("tau sup checked in pr192 run: 3.527 < 4")
print("§2: 21/81+(45/4)(2/89) =", float(Fr(21,81)+Fr(45,4)*Fr(2,89)), "; 112^4*3 < 28^6:", 112**4*3 < 28**6, "; 1/(1-0.2-0.52) =", 1/0.28)
print("§7:", 10+1152+480+7200)
print("DONE")
