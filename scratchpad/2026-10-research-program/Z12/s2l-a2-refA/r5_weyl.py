"""r5_weyl.py -- the algebra and the elementary inequalities of Lemma W (S2L-A2, W0-W6), exact rationals.
  (1) W0: P(m) = t2 n^2 + t3 n^3 with n = X0 + (b-1) m has gamma3 = (b-1)^3 t3, gamma2 = (b-1)^2 (t2 + 3 X0 t3).
  (2) W2: P(s + Q3 m'') = a s^3/Q3 + psi(m'') + P2(m'')  (mod 1) for all m'', with psi = (eps3/Q3)(s+Q3 m'')^3 and
      P2 = gamma2 (s+Q3m'')^2 + gamma1 (s+Q3m'') + gamma0, a = nearest integer to Q3 gamma3, eps3 = Q3 gamma3 - a.
  (3) W3: Abel summation |S_s| <= (1 + sum |g(m+1) - g(m)|) max_k |Z_k|, g = e(psi), and the variation of psi
      is <= |eps3| M^3/Q3.
  (4) W5: (b-1) Q2 Q3^2 gamma2 = q t2 + 3 X0 Q2 Q3 (a + eps3), q t3 = Q2 Q3 (a + eps3), q = Q2 Q3^2 (b-1)^3, and
      ||q t2|| <= (b-1) ||Q2 Q3^2 gamma2|| + 3 X0 Q2 Q3 |eps3|,  ||q t3|| <= Q2 Q3 |eps3|.
  (5) W4: the monotonicity step 2^16 delta'^(-6) k^(-2) = 2^16 k^4 |Z_k|^(-6) and its value at (K_s, Y).
  (6) the recursion of Theorem A at d = 2, 3 (numbers used by the report).
Random instances; exact Fractions for (1), (2), (4); floating point for the sums in (3).
"""
import random, math, cmath
from fractions import Fraction as Fr
random.seed(99)
def frac(x): return x - (x.numerator // x.denominator)
def dist(x):  # ||x|| for a Fraction
    f = frac(x); return min(f, 1 - f)
def nearest(x): return (2 * x.numerator + x.denominator) // (2 * x.denominator)
fails = 0
def rep(name, ok, info=""):
    global fails
    if not ok: fails += 1
    print(("PASS " if ok else "FAIL ") + name + ("  " + info if info else ""))
# (1), (2), (4)
ok1 = ok2 = ok4 = ok4b = True; n_inst = 0
for _ in range(300):
    b = random.choice([10, 14, 22, 34, 38, 58, 734])
    X0 = random.randrange(1, 10 ** 12); M = random.randrange(2, 60)
    t2 = Fr(random.randrange(10 ** 9), random.randrange(1, 10 ** 9)); t3 = Fr(random.randrange(10 ** 9), random.randrange(1, 10 ** 9))
    g3 = (b - 1) ** 3 * t3; g2 = (b - 1) ** 2 * (t2 + 3 * X0 * t3)
    g1 = 2 * X0 * (b - 1) * t2 + 3 * X0 ** 2 * (b - 1) * t3; g0 = t2 * X0 ** 2 + t3 * X0 ** 3
    for m in range(0, 6):
        n = X0 + (b - 1) * m
        if t2 * n * n + t3 * n ** 3 != g3 * m ** 3 + g2 * m * m + g1 * m + g0: ok1 = False
    Q3 = random.randrange(1, 40); Q2 = random.randrange(1, 40)
    a = nearest(Q3 * g3); e3 = Q3 * g3 - a
    s = random.randrange(Q3)
    for mm in range(0, 8):
        mfull = s + Q3 * mm
        lhs = g3 * mfull ** 3 + g2 * mfull ** 2 + g1 * mfull + g0
        rhs = Fr(a * s ** 3, Q3) + (e3 / Q3) * mfull ** 3 + g2 * mfull ** 2 + g1 * mfull + g0
        if frac(lhs - rhs) != 0: ok2 = False
    q = Q2 * Q3 ** 2 * (b - 1) ** 3
    if (b - 1) * Q2 * Q3 ** 2 * g2 != q * t2 + 3 * X0 * Q2 * Q3 * (a + e3): ok4 = False
    if q * t3 != Q2 * Q3 * (a + e3): ok4 = False
    if dist(q * t2) > (b - 1) * dist(Q2 * Q3 ** 2 * g2) + 3 * X0 * Q2 * Q3 * abs(e3): ok4b = False
    if dist(q * t3) > Q2 * Q3 * abs(e3): ok4b = False
    n_inst += 1
rep("W0: gamma3 = (b-1)^3 t3, gamma2 = (b-1)^2 (t2 + 3 X0 t3) (exact polynomial identity)", ok1, f"{n_inst} instances")
rep("W2: P(s+Q3m'') = a s^3/Q3 + psi + P2 (mod 1), exact", ok2)
rep("W5: the two identities, exact", ok4)
rep("W5: ||q t2|| <= (b-1)||Q2Q3^2 gamma2|| + 3X0Q2Q3|eps3|, ||q t3|| <= Q2Q3|eps3|", ok4b)
# (3) Abel summation and variation of psi
def e(x): return cmath.exp(2j * math.pi * x)
worst = 0; okv = True
for _ in range(200):
    M = random.randrange(20, 400); Q3 = random.randrange(1, 8); s = random.randrange(Q3)
    e3 = random.uniform(-1, 1) * random.choice([1e-6, 1e-4, 1e-2]) * 10 / M ** 2
    g2 = random.random(); g1 = random.random(); g0 = random.random()
    K = (M - s + Q3 - 1) // Q3
    psi = [(e3 / Q3) * (s + Q3 * mm) ** 3 for mm in range(K)]
    P2 = [g2 * (s + Q3 * mm) ** 2 + g1 * (s + Q3 * mm) + g0 for mm in range(K)]
    var = sum(abs(psi[i + 1] - psi[i]) for i in range(K - 1))
    if var > abs(e3) * M ** 3 / Q3 * (1 + 1e-12): okv = False
    S = abs(sum(e(P2[i] + psi[i]) for i in range(K)))
    Z = 0; zmax = 0
    for i in range(K):
        Z += e(P2[i]); zmax = max(zmax, abs(Z))
    tv = sum(abs(e(psi[i + 1]) - e(psi[i])) for i in range(K - 1))
    worst = max(worst, S / ((1 + tv) * zmax))
    if K > 2 * M / Q3: okv = False
rep("W3: variation of psi <= |eps3| M^3/Q3 and K_s <= 2M/Q3 (Q3 <= M)", okv)
rep("W3: |S_s| <= (1 + TV(e(psi))) max_k |Z_k|", worst <= 1 + 1e-12, f"max ratio {worst:.4f}")
# (5) monotonicity of k^4 |Z|^-6 and the arithmetic of W4 at the extreme values
ok5 = True
for _ in range(1000):
    K = random.randrange(1, 10 ** 6); k = random.randrange(1, K + 1)
    Y = random.uniform(0.5, k); Z = random.uniform(Y, k)
    if k ** 4 * Z ** -6 > K ** 4 * Y ** -6 * (1 + 1e-12): ok5 = False
rep("W4: k^4|Z_k|^-6 <= K_s^4 Y^-6 whenever k <= K_s and |Z_k| >= Y", ok5)
# exponent arithmetic of W4-W6 with exact powers of 2 (log2) and delta >= 1/(4 tau)
def l2(x): return math.log2(x)
# W4: 2^16 K^4 Y^-6 with K = 2M/Q3, Y = 2^-78 delta^27 M/Q3: = 2^(16+4+468) Q3^2 delta^-162 M^-2
c_W4 = 16 + 4 + 6 * 78; print(f"INFO W4 constant: 2^{c_W4} Q3^2 delta^-162 M^-2 (report 2^488); with Q3^2 <= 2^62 delta^-20: 2^{c_W4 + 62} delta^-182 (report 2^550)")
# W3: 1 + 2 pi 2^74 x <= 2^78 x for x >= 1
rep("W3: 1 + 2pi 2^74 x <= 2^78 x for x >= 1", 1 + 2 * math.pi * 2 ** 74 <= 2 ** 78)
# W5: (b-1) 2^550 d^-182 + 12 (b-1) 2^269 d^-90 <= 2^551 (b-1) d^-182 for d <= 1
rep("W5: 2^550 + 12*2^269 <= 2^551", 2 ** 550 + 12 * 2 ** 269 <= 2 ** 551)
print(f"INFO W6: q <= 2^(164+62) delta^-74 b^3 = 2^{164+62} (4 tau)^74 b^3 = 2^{226+148} tau^74 b^3 (report 2^374)")
print(f"INFO W6: D2 offset <= 16 b^3 * 2^551 b * (4tau)^182 = 2^{4+551+364} b^4 tau^182 (report 2^919); D3 offset 2^{6+269+180} b^4 tau^90 (report 2^455)")
print("INFO mutant (no economy in W4): keeping delta'^-6 with k >= Y only gives delta^-236; then B >= tau^236 is needed, but")
print(f"     ln B / ln tau = (G/1000)/(G/(2e5)) = {2e5/1000:.0f} < 236, so (b9) would fail for every b; with the economy 182 < 200.")
# (6) Theorem A recursion
import math as _m
def rec(dmax):
    vals = {1: (0, 0, 0, 1)}
    for d in range(2, dmax + 1):
        a, e_, c, f = vals[d - 1]
        ed = 4 * e_ + 2
        ad = 2 * a + 6 * e_ + 5 + _m.ceil(_m.log2(d))
        fd = max(2 * f + 4 * e_ + 4, d * (4 * e_ + 4) - ed, -(-d * (2 * f + 2 * e_ + 2) // (d - 1)) - ed)
        cd = max(2 * a + 6 * e_ + 3 * f + c + 11, d * (2 * a + 6 * e_ + 11) - ad, -(-d * (a + 3 * e_ + c + 3 * f + 6) // (d - 1)) - ad)
        vals[d] = (ad, ed, cd, fd)
    return vals
v = rec(3)
rep("Theorem A recursion: (a,e,c,f) = (6,2,16,6) at d=2 and (31,10,74,26) at d=3", v[2] == (6, 2, 16, 6) and v[3] == (31, 10, 74, 26), str(v))
print(f"TOTAL FAILS: {fails}")
