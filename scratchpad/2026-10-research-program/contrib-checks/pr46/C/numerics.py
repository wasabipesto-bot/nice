# Referee C, PR 46: own checks of the constants, the e >= 30 inequalities at e = 29, 30, the reflection identities,
# Lemma 7 at r = 2^k, and the d = 8 weight table.  Light: runs in seconds.
from fractions import Fraction as Fr
import math, cmath, random

def W(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2 - t + math.sin(math.pi * t) / math.pi) / 4

print("== binding inequalities")
for e in (29, 30, 31):
    m = 2 ** e; b = m + 1; E = -(-m // 10); T = (E - 5) // 2; P = m // 8
    H, S, R = int(.009 * P), int(.19 * P), int(.065 * P)
    print("e=%d T/m=%.6f (>=.04999: %s)" % (e, T / m, T / m >= .04999))
    print("  reflection 6|tau|qD^2 <= m: 768*256*4200=%d vs m=%d -> %s" % (768 * 256 * 4200, m, 768 * 256 * 4200 <= m))
    # Lemma 9 bound for g = 4 (d = 8, K = 8*2^19) and g = 1 (K = 2^19), exact T
    for g, c, d in ((1, 3, 1), (4, 1, 8)):
        K = d * 2 ** 19; n2 = -(-T // 2)
        M = c * (1 + (T - 1) * g // K) * (b * K / m) / n2 - .5
        print("  Lemma 9 mass g=%d: %.4f (<7.66: %s)" % (g, M, M < 7.66))
    th = Fr(1, 8) - Fr(2 ** 21 * 23, m)
    print("  second pass 1/8 - p|t|/m (p<2^21,|t|<=23) = %.5f >= 1/16: %s" % (float(th), th >= Fr(1, 16)))
    print("  (9^2+11^2)85^3 = %d < P=%d: %s" % (202 * 85 ** 3, P, 202 * 85 ** 3 < P))
    Mlow = R / P - (P / (3.14 * 85 * S)) ** 2 - P ** 2 / (3.14 ** 2 * R * S * 85 ** 2)
    fin = (H / P) * (S / P) * Mlow * math.sqrt(P)
    print("  M >= %.5f ; final (H/P)(S/P)M sqrt(P) = %.4f (>1: %s); 4S+1<=E-3: %s; 85<=.001P: %s" %
          (Mlow, fin, fin > 1, 4 * S + 1 <= E - 3, 85 <= .001 * P))
    print("  4qD + m/16 <= E-6 with 4qD<=16384: %s" % (16384 + m // 16 <= E - 6))
    print("  first pass: m*theta bound 64/(.04999*3.14*.1)=%.1f" % (64 / (.04999 * 3.14 * .1)))
    print("  B_T(512)=%.6f B_T(2^20)=%.6f B_T(2^18)=%.6f" % tuple((1 + r * r / (4 * T * T)) / math.sqrt(r) for r in (512, 2 ** 20, 2 ** 18)))
    print("  second pass |U| <= 64 q^2 r^1.5/T^2 at q=15,r=2^17: %.2e" % (64 * 225 * (2 ** 17) ** 1.5 / T ** 2))
    print("  r=1: |jY|_m bound 1/(T/m*3.14*sqrt(.007)) = %.2f" % (1 / ((T / m) * 3.14 * math.sqrt(.007))))

print("== d=8 weights 2W(j/8*m/b), upper bounds of the text")
txt = [.999, .988, .960, .910, .835, .738, .624, .501, .377, .263, .166, .091, .041, .013, .002]
m = 2 ** 30; b = m + 1
for j in range(1, 16):
    v = max(2 * W(j / 8 * m / b), 2 * W(j / 8))
    print(" j=%2d 2W=%.5f text=%.3f ok=%s" % (j, v, txt[j - 1], v <= txt[j - 1]))
print(" sum i^-2, i<=15: %.5f" % sum(1 / i ** 2 for i in range(1, 16)))
print(" .38+1.65(6.4/24)^2 = %.5f ; d=1 .501(6.4/7)^2=%.5f (+.081=%.5f), (6.4/9)^2*.501=%.4f" %
      (.38 + 1.65 * (6.4 / 24) ** 2, .501 * (6.4 / 7) ** 2, .081 + .501 * (6.4 / 7) ** 2, .501 * (6.4 / 9) ** 2))
print(" G=2,q=1,|t|>=3: %.4f ; G=8 |t|=13: %.4f ; 6.4 vs 1/(3.14*.04999)=%.4f" %
      ((.91 + .501 / 4 + .091 / 9) * (1.6 / 3) ** 2, .081 + 1.65 * (6.4 / 13) ** 2, 1 / (3.14 * .04999)))

print("== Lemma 7 at r = 2^k: |c_t| = r^(-1/2) with eta = 1/2 (and the untwisted sums for contrast)")
for k in range(1, 8):
    r = 2 ** k; worst = 0; zero_untw = 0
    for a in range(1, r, 2):
        for t in range(r):
            c = sum(cmath.exp(2j * math.pi * (a * (u * (u - 1) // 2) / r - (t + .5) * u / r)) for u in range(r)) / r
            worst = max(worst, abs(abs(c) - r ** -.5))
            c0 = sum(cmath.exp(2j * math.pi * (a * (u * (u - 1) // 2) / r - t * u / r)) for u in range(r)) / r
            zero_untw += abs(c0) < 1e-9
    print(" r=%d max||c_t|-r^-1/2| = %.1e ; untwisted coefficients that vanish: %d" % (r, worst, zero_untw))

print("== reflection identities (exact), random small cases m = 2^e")
random.seed(1); bad = 0; n = 0
for _ in range(3000):
    e = random.randint(10, 20); m = 2 ** e; b = m + 1; C = Fr(b, m)
    x = random.randrange(1, m); X = x ** 3; q = random.randint(1, 40)
    zeta, tau = divmod(q * X, m)
    if tau == 0: continue
    Dd = 2 ** random.randint(0, 3)
    # find centres c with tau(2c-1)+2zeta = 0 mod m/D
    MD = m // Dd
    cs = [c for c in range(0, min(MD, 4096)) if (tau * (2 * c - 1) + 2 * zeta) % MD == 0]
    F = lambda k: Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
    for c in cs[:3]:
        n += 1
        for i in (1, 2):
            dif = F(c + i * q * Dd) - F(c - i * q * Dd) - Fr(2 * i * Dd * tau, m)
            if dif % m != 0: bad += 1
        lhs = C * (F(c - q * Dd) - F(c - 2 * q * Dd)) + Fr(Dd * tau, m) * (Fr(3 * q * Dd, 2) - C)
        if lhs % Fr(1, 2) != 0: bad += 1
print(" centres tested %d, identity failures %d" % (n, bad))
