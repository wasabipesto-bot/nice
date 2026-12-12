#!/usr/bin/env python3
"""Law of D(n) (distinct digit values of n^2 and n^3 in base b, all digits) for n uniform in
I_b = {n : len(n^2) + len(n^3) = b}, b = 20..80, against the (b, b) occupancy model (exact law)
and against the normal law with mu_b, sigma_b.  Seeded uniform samples.  Standard library only."""
import math, random, sys

def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return c

def interval(b):
    # I_b is an interval (len(n^2)+len(n^3) nondecreasing in n); find [lo, hi]
    def tot(n):
        return ndig(n * n, b) + ndig(n * n * n, b)
    hi = 1
    while tot(hi) <= b:
        hi *= 2
    # smallest n with tot >= b
    a, z = 1, hi
    while a < z:
        m = (a + z) // 2
        if tot(m) >= b: z = m
        else: a = m + 1
    lo = a
    a, z = lo, hi
    while a < z:  # smallest n with tot > b
        m = (a + z) // 2
        if tot(m) > b: z = m
        else: a = m + 1
    hi = a - 1
    if lo > hi or tot(lo) != b:
        return None
    return lo, hi

def D(n, b):
    s = set()
    for x in (n * n, n * n * n):
        while x:
            x, r = divmod(x, b)
            s.add(r)
    return len(s)

def model_law(b):
    p = [0.0] * (b + 1)
    p[1] = 1.0
    for t in range(1, b):
        q = [0.0] * (b + 1)
        for m in range(1, b + 1):
            v = p[m]
            if v:
                q[m] += v * m / b
                if m < b: q[m + 1] += v * (b - m) / b
        p = q
    return p

def Phi(x):
    return 0.5 * math.erfc(-x / math.sqrt(2))

rng = random.Random(20261212)
NS = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
print(f"{'b':>3} {'#I_b':>9} {'mean':>8} {'mu_b':>8} {'z':>6} {'var':>7} {'sig_b^2':>7} {'KS(emp,model)':>13} "
      f"{'KS(model,N)':>11} {'KS(emp,N)':>9} {'2.5/sqrtNS':>9}")
for b in range(20, 81):
    for bb in (b,):
        if bb % 5 == 1:
            continue
        iv = interval(bb)
        if iv is None:
            print(f"{bb:>3} I_b empty"); continue
        lo, hi = iv
        cnt = [0] * (bb + 1)
        for _ in range(NS):
            n = rng.randint(lo, hi)
            cnt[D(n, bb)] += 1
        ml = model_law(bb)
        x = (1 - 1 / bb) ** bb; y = (1 - 2 / bb) ** bb
        mu = bb * (1 - x); s2 = bb * (bb - 1) * y + bb * x - bb * bb * x * x; s = math.sqrt(s2)
        mean = sum(k * c for k, c in enumerate(cnt)) / NS
        var = sum((k - mean) ** 2 * c for k, c in enumerate(cnt)) / NS
        Fe = Fm = 0.0
        ks_em = ks_mn = ks_en = 0.0
        for k in range(bb + 1):
            z = (k - mu) / s
            ks_mn = max(ks_mn, abs(Fm - Phi(z))); ks_en = max(ks_en, abs(Fe - Phi(z)))
            Fe += cnt[k] / NS; Fm += ml[k]
            ks_em = max(ks_em, abs(Fe - Fm))
            ks_mn = max(ks_mn, abs(Fm - Phi(z))); ks_en = max(ks_en, abs(Fe - Phi(z)))
        zsc = (mean - mu) / math.sqrt(var / NS)
        print(f"{bb:>3} {math.log10(hi-lo+1):>9.2f} {mean:>8.3f} {mu:>8.3f} {zsc:>6.1f} {var:>7.3f} {s2:>7.3f} "
              f"{ks_em:>13.4f} {ks_mn:>11.4f} {ks_en:>9.4f} {1.36/math.sqrt(NS):>9.4f}", flush=True)
# I_b empty for b = 1 mod 5 check
print("I_b empty for b = 21, 26, 31, 36, 41:", [interval(b) is None for b in (21, 26, 31, 36, 41)])
