"""C4QS check of Lemma R2 (W3/C4-QS.md section 3) with the pinned commonTop of check_q.py, family G.
For bases b = P*Q (P >= 3 coprime to Q) in [40, 400] and 30 random strings R of the maximal length r allowed by the
lemma (leading digit >= 1, all digits distinct), build x by the lemma's rule and check: Mx | x, x = r1 mod (b-1),
U/b <= x < U, and the squares part of D(x) begins with R. Also report the share of these x whose whole D(x) has no
repeat (for information).
"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, common_top


def isqrt_ceil(n):
    r = math.isqrt(n)
    return r if r * r == n else r + 1


rnd = random.Random(5)
tot = bad = alive = 0
for b in range(40, 401):
    L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; U = b ** (s + e)
    for P in range(3, b):
        if b % P or math.gcd(P, b // P) != 1:
            continue
        Q = b // P
        Mx = P ** (2 * s + e) * Q ** e
        Mp = Mx * (b - 1)
        # largest r with 3 (Mp + 2) U <= b^m, m = 2(s+e) - r
        r = 0
        while r + 1 <= s and 3 * (Mp + 2) * U <= b ** (2 * (s + e) - (r + 1)):
            r += 1
        if r < 1:
            continue
        m = 2 * (s + e) - r
        for _ in range(30):
            digs = rnd.sample(range(1, b), 1) + rnd.sample(range(b), r - 1)
            if len(set(digs)) < r:
                continue
            R = 0
            for d_ in digs:
                R = R * b + d_
            r1 = rnd.randrange(b - 1)
            x0 = isqrt_ceil(R * b ** m)
            # least x >= x0 with Mx | x and x = r1 mod (b-1)  (Mx coprime to b-1: CRT)
            k0 = -(-x0 // Mx)
            inv = pow(Mx, -1, b - 1)
            k = k0 + ((r1 * inv - k0) % (b - 1))
            x = Mx * k
            tot += 1
            sq = common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            cu = common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)
            ok = (x % Mx == 0 and x % (b - 1) == r1 and U // b <= x < U and sq[:r] == digs)
            if not ok:
                bad += 1; print("FAIL", b, P, r, x)
            D = sq + cu
            alive += len(set(D)) == len(D)
        break  # one factorisation per base
print(f"Lemma R2 instances: {tot}; failures: {bad}; whole D(x) without repeat: {alive}")
