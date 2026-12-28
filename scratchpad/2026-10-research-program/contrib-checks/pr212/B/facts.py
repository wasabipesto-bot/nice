# small exact facts for the report (seconds)
import math
def isprime(n): return n > 1 and all(n % q for q in range(2, int(n**0.5) + 1))
bad = []
for p in [q for q in range(7, 2000) if isprime(q)]:
    Q = p**8 + 8 * p**4 + 1
    b = p * Q
    if not (Q % p and b % 10 == 0 and p**8 <= Q <= p**9 and b >= p**9): bad.append(p)
print("example Q=p^8+8p^4+1, primes 7..1999: failures", bad)
n = 1129
print("P§2.1 at A=9: k0, t0, n, h =", 10, 10 * 10 + 11, 10 * 111 + 19, 10 * 111 + 20)
print("ln 3^(2n) =", 2 * n * math.log(3))
print("m0 boxes exponent: b^(2 m0) <= p^(10*2*i/1000) = p^(i/50)")
# section 4 margins with J = 4000m, s >= 10000m (worst cases)
m = 1; s = 10000; worst = []
for j in (4000, s - 1):
    for v in (0, m - 1):
        for r in (0, 999):
            D = 2 * s + m - j - v - 2; n1 = s - m - 1
            worst.append((min(D - 2 * r, n1 - r, 2 * n1 - D) / m))
print("min over cases of min(D-2r, n'-r, 2n'-D)/m at m=1, s=10^4:", min(worst))
# j needed for 2n'-D >= 500m: j + v - 3m >= 500m
print("tested positions need only j >= 503m for the margin 2n'-D>=500m (J=4000m used)")
# count (1) exponent check: (9/20)^s vs 2^-(d+2), section 6
print("F <= 9^i check: p/(m_c - k) with m_c=0.96p, k<=p/2 ->", 1 / (0.96 - 0.5))
