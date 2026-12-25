# Auditor's exact tests of the arithmetic of a frequency: A1c sub_r14, A5 freq14 (N with h d r = N m, N prime to r),
# A6 inv_odd14 and A7 inv_even14 (everything except the analytic bound, which a14_chain.py checks).
import random, math
from fractions import Fraction as Fr
rnd = random.Random(1415)
Kg = {1: 3, 8: 24, 3: 3}; Rev = {1: 384, 8: 384, 3: 128}; kfst = {1: 9, 8: 9, 3: 8}
def Ng(d, j): return j if d == 3 else j // math.gcd(j, 3)
def rnd_Z(d):
    while True:
        Z = rnd.choice([1, -1]) * (2 * rnd.randrange(1, 10 ** 30) + 1)
        if d == 3 or Z % 3 != 0: return Z
def reduce(h, X, m):          # (r, a): h X / m = a / r in lowest terms, r >= 1 (red_exists)
    g = math.gcd(h * X, m); return m // g, (h * X) // g
fails = {}
def bad(k): fails[k] = fails.get(k, 0) + 1
cnt = {}
def c(k): cnt[k] = cnt.get(k, 0) + 1

for i in (23, 24, 30, 57):
    m = 3 * 2 ** i
    for d in (1, 8, 3):
        K = Kg[d]
        Zs = [rnd_Z(d) for _ in range(4)] + ([1, -1, 9, 27 * 5] if d == 3 else [1, -1, 5, -7])
        # A1c: random h of every 2-adic valuation, and k = 0..16
        for Z in Zs:
            for e in range(0, i + 3):
                for _ in range(3):
                    h = (2 * rnd.randrange(0, 2 * m // 2 ** (e + 1) + 1) + 1) * 2 ** e
                    if not (1 <= h <= 2 * m - 1): continue
                    for mul3 in (1, 3):
                        hh = h * mul3
                        if hh > 2 * m - 1: continue
                        r, a = reduce(hh, d * Z, m)
                        assert hh * d * Z * r == a * m and math.gcd(a, r) == 1
                        for k in range(0, 17):
                            if hh % (m // (K * 2 ** k)) != 0:
                                c("A1c cases outside the subgroup")
                                if not 2 ** (k + 1) <= r: bad("A1c")
        # A5/A6/A7: every frequency with r < 2^k0 (exhaustive over (r, N)), several Z
        for r in range(1, 2 ** kfst[d]):
            if m % r: continue
            for N in range(0, 2 * d * r + 1):
                if (N * m) % (d * r): continue
                h = N * m // (d * r)
                if not (1 <= h <= 2 * m - 1): continue
                for Z in Zs:
                    X = d * Z
                    r2, a = reduce(h, X, m)
                    if r2 != r: continue          # this h has another reduced denominator
                    c("freq cases")
                    # A5: N natural with h d r = N m and N prime to r; a = N Z
                    if not (h * d * r == N * m and math.gcd(N, r) == 1 and a == N * Z): bad("A5")
                    if r % 2 == 1:
                        c("odd r")
                        ok = (r in ((1, 3) if d != 3 else (1,)))
                        js = [j for j in range(1, 2 * K) if Ng(d, j) == N and j * m == K * h]
                        if not (ok and js): bad("A6 j"); print("A6 j", i, d, r, N, h)
                        # t: nearest representative of N Z, |t| = m theta with theta = |A/m - round(A/m)|
                        n = round(Fr(a, m)); t = a - m * n
                        theta = abs(Fr(a, m) - n)
                        if not (m * theta == abs(t) and (Ng(d, js[0]) * Z - t) % m == 0): bad("A6 t")
                    else:
                        c("even r")
                        if not ((m // d) % r == 0 and r <= Rev[d] and N % 2 == 1): bad("A7 r")
                        q = 2 * N
                        if not q < 4 * d * Rev[d]: bad("A7 q")
                        n = round(Fr(a, m) + Fr(1, 2)); H = 2 * n - 1; t = q * Z - m * H
                        theta = abs(Fr(a, m) + Fr(1, 2) - n)
                        if not (H % 2 == 1 and t % 4 == 2 and abs(t) == 2 * m * theta and theta > 0): bad("A7 t")
print("cases:", cnt)
print("FAILS:", fails if fails else "none")
