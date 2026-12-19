# Check that the pair predicted by §2 / §3 (as I re-derived them) is found where the notes say.
# input: run output lines "  tag m=.. x=.. ..." ; uses exact integers.
import sys, random
from math import gcd
def Z(m, X, k): return ((m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2) // (2 * m ** 3)) % (m + 1)
def lpf(n):
    p = 2
    while p * p <= n:
        if n % p == 0: return p
        p += 1
    return n
random.seed(104)
tot = ok = 0; stats = {}
for line in sys.stdin:
    if "m=" not in line or "EXC" in line or line.startswith("BASE"): continue
    f = dict(t.split("=", 1) for t in line.split() if "=" in t and t.split("=")[0] in ("m", "x"))
    m, x = int(f["m"]), int(f["x"]); X = x ** 3; b = m + 1; g = gcd(m, x * x)
    if g == 3: G, q, hh, U = 3, 1, 6, m // 3
    elif g == 9: G, q, hh, U = 9, 4, 3, m // 9
    elif g == 4:
        U = m // 4; j = 0
        while U % 2 == 0: U //= 2; j += 1
        G, q, hh = (4, 1, 6) if j == 0 else (8, 1, 3)
    else: continue
    r_ = (q * X) % (g * m)
    tau = r_ if r_ < g * m // 2 else r_ - g * m
    A = (q * X - tau) // (g * m); assert q * X == g * m * A + tau
    e = 1 if tau > 0 else -1
    if g == 4 and j >= 2:
        D, H = 2 ** (j - 1), U
    else:
        D = lpf(U); H = U // D
    small = (g == 4 and j >= 2 and H <= 449)
    for _ in range(60):
        a = random.randrange(-10 ** 15, 10 ** 15)
        tot += 1
        if not small:
            h = hh * e; B = (q * X - G * h) // m; assert q * X == m * B + G * h and (2 * B) % G == 0 and m == G * D * H
            c = 4 * abs(h) + 1
            # k in [a+3cqD, a+3cqD+H) with h(2k-1) + 2B/G = 0 mod H
            k0 = a + 3 * c * q * D
            inv = pow(2 * h, -1, H); k = ((h - 2 * B // G) * inv) % H
            k = k0 + ((k - k0) % H)
            assert (h * (2 * k - 1) + 2 * B // G) % H == 0
            w = 4 * h * q * D
            if w % H:
                u = w % H; u = min(u, H - u)
                r = 1
                while r * u < c: r += 2
                pairs = [(k - r * q * D, k + r * q * D), (k - 3 * r * q * D, k + 3 * r * q * D)]
                hit = any(Z(m, X, i) == Z(m, X, jj) for i, jj in pairs); kind = "nonzero"
            else:
                p = [k - q * D, k + q * D, k + 3 * q * D]
                hit = Z(m, X, p[0]) == Z(m, X, p[1]) or Z(m, X, p[1]) == Z(m, X, p[2]); kind = "zero"
                pairs = [(p[0], p[2])]
            inside = all(a <= i and 500 * (jj - a) < 49 * m for i, jj in pairs)
        else:
            R = D; kind = "short" if H <= 60 else "translate"
            k = None
            for kk in range(a, a + H):
                if (3 * e * (2 * kk + 2 * R - 1) + A) % H == 0: k = kk; break
            hit = False; inside = False
            for i in range(0, 4 * R):
                l = k + H * i
                if Z(m, X, l) == Z(m, X, l + 2 * R):
                    hit = True; inside = 12 * (l + 2 * R - a) < m; break
        key = (G, kind); s = stats.setdefault(key, [0, 0])
        s[0] += 1
        if hit and inside: s[1] += 1; ok += 1
        else: print("MISS", m, x, a, kind, hit, inside, flush=True)
print("windows", tot, "found as predicted", ok)
for k, v in sorted(stats.items()): print(k, v)
