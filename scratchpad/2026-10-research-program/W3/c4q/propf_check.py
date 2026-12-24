"""C4Q check of Proposition F and Lemma S (W3/C4-Q.md section 3).

For every b in [7, 400] and every coprime factorisation b = P*Q (P, Q >= 2): build Mx = P^(2s+e) Q^g, My = Q^gamma as in
Proposition F; check the family conditions prime by prime; compare the size bounds with the exact counts; check
n^3 = y^3 (mod b^(L+s)) and the pinned joinWindow equality (check_q.window) on 30 random pairs (x, y) of the family
(x in [U/b, U) a multiple of Mx when one exists).
"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, window
from family import factor

rnd = random.Random(7)
nb = nfail = npairs = nsize = 0
for b in range(7, 401):
    L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; U = b ** (s + e)
    f = factor(b)
    primes = list(f)
    for mask in range(1, 2 ** len(primes) - 1):
        P = 1
        for i, p in enumerate(primes):
            if mask >> i & 1:
                P *= p ** f[p]
        Q = b // P
        g = (s + e) // 2; h = s + e - g; gam = -(-(2 * s + e - g) // 2)
        Mx, My = P ** (2 * s + e) * Q ** g, Q ** gam
        nb += 1
        for p, a in f.items():
            al = 0; ga = 0
            m = Mx
            while m % p == 0:
                m //= p; al += 1
            m = My
            while m % p == 0:
                m //= p; ga += 1
            if not (3 * al >= a * e and 2 * al + ga >= a * (s + e) and al + 2 * ga >= a * (2 * s + e)):
                nfail += 1; print("condition fails", b, P, Q, p)
        nx = (U - 1) // Mx - (U // b - 1) // Mx
        ny = (B - 1) // My + 1
        if not (nx * b * P ** s >= (b - 1) * Q ** h - b * P ** s and ny == P ** s * Q ** (s - gam) and gam <= s
                and 4 * (s - gam) >= s - e - 3):
            nsize += 1; print("size bound fails", b, P, Q, nx, ny)
        if nx >= 1:
            for _ in range(30):
                j = rnd.randint(-(-(U // b) // Mx), (U - 1) // Mx)
                x = Mx * j; y = My * rnd.randrange(0, ny)
                n = x * B + y
                npairs += 1
                if (n ** 3 - y ** 3) % b ** (L + s) or window(b, x, y) != window(b, 0, y):
                    nfail += 1; print("Lemma S fails", b, P, Q, x, y)
print(f"factorisations checked: {nb}; condition or Lemma S failures: {nfail}; size-bound failures: {nsize}; "
      f"random family pairs checked: {npairs}")
