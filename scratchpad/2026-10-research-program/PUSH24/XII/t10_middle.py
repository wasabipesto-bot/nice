"""T10: Lemma M (middle digits).  m*n = a b^L + (c-a) b^v - c, so n^2 = sum X_i b^{e_i} / m^2 and
n^3 = sum Y_i b^{f_i} / m^3.  Claim: for k >= 4 + (largest exponent <= k) [square], 5 + ... [cube], digit_k is
floor(b * R / m^j) with R = sum_{e_i > k} X_i * b^{e_i-k-1} mod m^j computed from b^t = 1 + t m + C(t,2) m^2 (mod m^3),
unless that residue R is 0 (then the digit is 0 or m)."""
import sys, os, random; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import digits
from math import comb
from collections import defaultdict
random.seed(7)
def terms(a, c, u, v, p, b):
    L = u + v
    # (a x^L + (c-a) x^v - c)^p expanded over monomials b^e
    poly = defaultdict(int); poly[0] = 1
    base = {L: a, v: c - a, 0: -c}
    for _ in range(p):
        new = defaultdict(int)
        for e1, x1 in poly.items():
            for e2, x2 in base.items():
                new[e1 + e2] += x1 * x2
        poly = new
    return {e: x for e, x in poly.items() if x}
def bpow_mod(t, m, j):
    return (1 + t * m + comb(t, 2) * m * m) % m ** j
fails = 0; checked = 0; zero = 0
for trial in range(300):
    b = random.randrange(20, 2000); m = b - 1; a = random.randrange(1, m); c = random.randrange(0, m)
    if c == a: continue
    L = random.randrange(10, 60); u = random.randrange(1, L); v = L - u
    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
    for p, gap in ((2, 4), (3, 5)):
        T = terms(a, c, u, v, p, b); Mj = m ** p
        D = digits(n ** p, b)
        exps = sorted(T)
        for k in range(len(D)):
            low = [e for e in exps if e <= k]
            if low and k - max(low) < gap: continue
            R = sum(x * bpow_mod(e - k - 1, m, p) for e, x in T.items() if e > k) % Mj
            if R == 0:
                zero += 1; continue
            checked += 1
            if b * R // Mj != D[k]:
                fails += 1
                if fails < 5: print('FAIL', b, a, c, u, v, p, k)
print('digits checked', checked, 'zero-residue skipped', zero, 'failures', fails)
