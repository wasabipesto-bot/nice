import math
PI = math.pi
def f(z):
    if abs(z) < 1e-12:
        return 1.0
    if abs(abs(z) - 0.5) < 1e-12:
        return 0.0
    s = math.sin(2 * PI * z) / (2 * PI * z)
    return s * s / (1 - 4 * z * z)
def Fh(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2 - t + math.sin(PI * t) / PI) / 4
# numerical transform: F(t) = 2 * int_0^Z f(z) cos(2 pi t z) dz (+ tail ~ <= 2*int_Z^inf 1/(4 pi^2 z^2 * 4 z^2) )
Z, N = 400.0, 800000
hh = Z / N
errs = []
for t in (0.0, 0.3, 0.5, 1.0, 1.4, 1.9, 2.0, 2.5):
    acc = 0.0
    for i in range(N + 1):
        z = i * hh
        w = 1 if i in (0, N) else (4 if i % 2 else 2)
        acc += w * f(z) * math.cos(2 * PI * t * z)
    val = 2 * acc * hh / 3
    errs.append((t, val, Fh(t), abs(val - Fh(t))))
for e in errs:
    print("t=%.2f numeric %.9f formula %.9f err %.2e" % e)
# sign / bound checks on a grid
mx = max(f(k / 1000) for k in range(-5000, 5001))
pos_out = max(f(0.5 + k / 997) for k in range(1, 20000))
print("max f on grid", mx, " max f for |z| > 1/2 on grid", pos_out)
# eps_b < 8/b^3
print("eps_b * b^3 max over b in [3,10^5]:", max((2 * Fh(2 - 2 / b) + 2 * Fh(2 - 1 / b)) * b ** 3 for b in range(3, 100001)))
# d bound for general alpha: d | g * prod p^floor(v_p(g)/2)
def dmax(G):
    best = 0
    for g in range(1, G + 1):
        dd = g; n = g; p = 2
        while p * p <= n:
            v = 0
            while n % p == 0:
                n //= p; v += 1
            dd *= p ** (v // 2); p += 1
        best = max(best, dd)
    return best
for alpha, B1, R, H in ((1/8, 1016260, 3978, 40.506), (1/10, 2496644, 6250, 56.657), (3/40, 7940196, 11174, 87.317),
                        (1/14, 9660004, 12330, 93.962), (1/20, 40450084, 25290, 160.6), (1/30, 205636324, 57130, 295.3)):
    G = int(B1 / (alpha * B1 - 7))
    dm = dmax(G)
    print(f"alpha={alpha:.4f} gmax={G} dmax={dm} 8d^2={8*dm*dm} < B1? {8*dm*dm < B1}  2*H*d*(R-1)^.75={2*H*dm*(R-1)**0.75:.4g} < B1? {2*H*dm*(R-1)**0.75 < B1}")
