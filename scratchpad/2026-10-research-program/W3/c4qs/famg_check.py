"""C4QS check of Proposition G and Lemma Z (W3/C4-QS.md section 2).

For every b in [7, 300] and every coprime factorisation b = P*Q with P >= 3: Mx = P^(2s+e) Q^e, My = Q^s.
Checks: the family valuation conditions prime by prime; |F_y| = P^s; |F_x| >= (1 - 1/b)(Q/P)^s - 1 (exact integers);
on 20 random pairs (x in F_x, y in F_y) n^3 = y^3 mod b^(L+s) and the pinned joinWindow equals that of (0, y);
for every y in F_y with y^3 < b^L (at most 200 per base), the pinned window is s zeros, for one random x in F_x.
"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, window


def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


rnd = random.Random(11)
nf = bad = pairs = zeros = 0
for b in range(7, 301):
    L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; U = b ** (s + e)
    f = factor(b); pr = list(f)
    for mask in range(1, 2 ** len(pr) - 1):
        P = 1
        for i, p in enumerate(pr):
            if mask >> i & 1:
                P *= p ** f[p]
        Q = b // P
        if P < 3:
            continue
        Mx, My = P ** (2 * s + e) * Q ** e, Q ** s
        nf += 1
        for p, a in f.items():
            al = ga = 0; m = Mx
            while m % p == 0:
                m //= p; al += 1
            m = My
            while m % p == 0:
                m //= p; ga += 1
            if not (3 * al >= a * e and 2 * al + ga >= a * (s + e) and al + 2 * ga >= a * (2 * s + e)):
                bad += 1; print("condition", b, P, Q, p)
        nx = (U - 1) // Mx - (U // b - 1) // Mx
        ny = (B - 1) // My + 1
        if ny != P ** s or nx * b * P ** s < (b - 1) * Q ** s - b * P ** s:
            bad += 1; print("size", b, P, Q, nx, ny)
        if nx < 1:
            continue
        jlo, jhi = -(-(U // b) // Mx), (U - 1) // Mx
        for _ in range(20):
            x = Mx * rnd.randint(jlo, jhi); y = My * rnd.randrange(ny)
            pairs += 1
            n = x * B + y
            if (n ** 3 - y ** 3) % b ** (L + s) or window(b, x, y) != window(b, 0, y):
                bad += 1; print("LemmaS", b, P, Q, x, y)
        x = Mx * rnd.randint(jlo, jhi)
        eta = 0
        while eta < 200 and (My * eta) ** 3 < b ** L:
            y = My * eta
            zeros += 1
            if window(b, x, y) != [0] * s:
                bad += 1; print("LemmaZ", b, P, Q, x, y)
            eta += 1
print(f"factorisations with P >= 3: {nf}; failures: {bad}; random pairs (Lemma S): {pairs}; small suffixes (Lemma Z): {zeros}")
