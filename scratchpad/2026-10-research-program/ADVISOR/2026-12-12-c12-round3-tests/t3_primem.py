"""T3 (round-3 Section 6.1 and 8.3): bases with m = b - 1 PRIME.  Every digit: E = max(J, K) (C12 definitions).
The theorem (above m >= 5.77e6) says an end >= m/10 forces x^3 = tau (mod m), 0 < |tau| <= 110 (q = 1).
Reports: digits with E >= m/10 and E >= m/30, their centred x^3 mod m, the least q <= 64 with small q*x^3, and
M_prime(m) = max E over digits with |x^3 mod m| > 110, in units of m and of sqrt(m ln m)."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
def isprime(n):
    if n < 2: return False
    d = 2
    while d*d <= n:
        if n % d == 0: return False
        d += 1
    return True
def best_q(X, m):
    best = None
    for q in range(1, 65):
        t = q*X % m; t = t - m if t > m//2 else t
        if t and (best is None or q*abs(t) < best[0]): best = (q*abs(t), q, t)
    return best
for b0 in map(int, sys.argv[1:]):
    b = b0
    while not (isprime(b-1) and b % 5 != 1): b += 1
    m = b-1; L = -(-b//5); Mp = (0, None); hits = []
    for x in range(1, m):
        E = max(J(b, x, L), K(b, x, L)); X = pow(x, 3, m); t = X - m if X > m//2 else X
        if abs(t) > 110 and E > Mp[0]: Mp = (E, x, t, best_q(X, m))
        if E >= m/30: hits.append((round(E/m, 4), x, t, best_q(X, m)))
    hits.sort(reverse=True)
    print(f"m={m} prime: ends >= m/30: {len(hits)}; >= m/10: {sum(1 for h in hits if h[0] >= 0.1)}; top: {hits[:6]}")
    print(f"   M_prime = {Mp[0]} = {Mp[0]/m:.4f} m = {Mp[0]/math.sqrt(m*math.log(m)):.2f} sqrt(m ln m), at x={Mp[1]}, x^3={Mp[2]}, best (q|tau|, q, tau)={Mp[3]}", flush=True)
