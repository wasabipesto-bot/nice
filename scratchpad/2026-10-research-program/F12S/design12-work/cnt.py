"""Round 12 design, tests T5, T6, T7: the three counting statements as frozen (K1 `count2`, K2 `quad2`,
K3 `mass2`), floating point (double; sums of at most 2*10^4 terms of size <= 10^4, error below 1e-6 relative).

T6 (K2): P = 2^24, H0 = 10000 (1600 H0 <= P and H0 > sqrt(P): the bound H0 sqrt(P) is below the trivial H0^2).
  Zf(j) = U C(j,2) + V j + c; classes: U odd; V odd and v2(U) = e for e = 2, 4, 10.  Frequencies a0 = a1 P/b1 for
  every b1 = 2, 4, ..., 2^24 and a1 in {1, 3, a random odd}.  Reported: the largest |sum|/(H0 sqrt(P)).
  Controls outside the hypothesis (V odd with e = 1; V even with e = 4): the largest ratio (expected above 1).
T5 (K1): random moduli P (powers of two and others), random integer-valued Zf, s prime to P; Bq = the exact
  maximum over a0 != 0 mod P of |sum_j tri(j) e(a0 Zf(j)/P)|; checked: |cnt - H0^2 Mm/P| <= Bq S R.
T7 (K3): P = 2^20, S = floor(.04 P), R = floor(.06 P), random odd s with |v1 s mod P| > 200 for 1 <= |v1| <= 200;
  reported: the least Mm/(S^2 R) (claimed >= .05).  Control: s = 1 (no separation).
"""
import cmath, math, random
random.seed(12)
TWO_PI_I = 2j * math.pi

def tri(S, p0, p): return max(0, S - abs(p - p0))

# ---- T6
P = 2 ** 24; H0 = 10000
assert 1600 * H0 <= P and H0 * H0 > P
def qsum(U, V, c, a0):
    s = 0j
    for j in range(-H0 + 1, H0):
        z = (a0 * (U * (j * (j - 1) // 2) + V * j + c)) % P
        s += (H0 - abs(j)) * cmath.exp(TWO_PI_I * z / P)
    return abs(s)
def worst(U, V):
    w = 0.0
    for kb in range(1, 25, 2 if (U, V) in SLOW else 1):
        for a1 in (1, 2 * random.randrange(1, 1000) + 1):
            w = max(w, qsum(U, V, 7, a1 * (P >> kb)) / (H0 * math.sqrt(P)))
    return w
SLOW = set()
cases = [('U odd, V even', 3 * 5 * 7 + 2, 10), ('U odd, V odd', 1234567, 9), ('V odd, e = 2', 4 * 77, 5),
         ('V odd, e = 4', 16 * 9 * 13, 77), ('V odd, e = 10', 1024 * 3, 1)]
for name, U, V in cases:
    print('T6 quad2  %-16s largest |sum|/(H0 sqrt P) = %.4f' % (name, worst(U, V)))
for name, U, V in [('control: V odd, e = 1', 2 * 77, 5), ('control: V even, e = 4', 16 * 9, 6)]:
    print('T6 %-24s largest ratio = %.4f (outside the hypothesis)' % (name, worst(U, V)))

# ---- T5
bad = 0; n5 = 0; tight = 0.0
for _ in range(120):
    Pm = random.choice([16, 32, 64, 48, 45, 35, 81, 100])
    H = random.randrange(1, 7); S = random.randrange(1, min(Pm, 12) + 1); R = random.randrange(1, min(Pm, 12) + 1)
    s = random.choice([v for v in range(1, Pm) if math.gcd(v, Pm) == 1])
    zf = {j: random.randrange(-1000, 1000) for j in range(-H + 1, H)}
    u0, z0, h0 = random.randrange(-50, 50), random.randrange(-50, 50), random.randrange(-50, 50)
    Bq = max(abs(sum(tri(H, 0, j) * cmath.exp(TWO_PI_I * ((a0 * zf[j]) % Pm) / Pm) for j in zf)) for a0 in range(1, Pm))
    def triP(z): return sum(tri(R, z0, zz) for zz in range(z0 - R, z0 + R + 1) if (zz - z) % Pm == 0)
    Mm = sum(tri(S, h0, h) * triP(u0 + h * s) for h in range(h0 - S + 1, h0 + S))
    cnt = sum(tri(H, 0, j) * tri(S, h0, h) * triP(u0 + h * s) for j in zf for h in range(h0 - S + 1, h0 + S)
              if (zf[j] - (u0 + h * s)) % Pm == 0)
    n5 += 1
    lhs = abs(cnt - H * H * Mm / Pm); rhs = Bq * S * R
    bad += lhs > rhs + 1e-9
    if rhs > 0: tight = max(tight, lhs / rhs)
print('T5 count2: instances', n5, 'violations', bad, 'largest lhs/rhs %.4f' % tight)

# ---- T7
P = 2 ** 20; S = 4 * P // 100; R = 6 * P // 100
def cen(v): return ((v + P // 2) % P) - P // 2
def mass(s, u0, z0, h0):
    tot = 0
    for h in range(h0 - S + 1, h0 + S):
        dz = cen(u0 + h * s - z0)
        if abs(dz) < R:
            tot += (S - abs(h - h0)) * (R - abs(dz))
    return tot / (S * S * R)
least = 1.0; n7 = 0
while n7 < 12:
    s = 2 * random.randrange(1, P // 2) + 1
    if any(abs(cen(v * s)) <= 200 for v in range(1, 201)):
        continue
    n7 += 1
    least = min(least, mass(s, random.randrange(P), random.randrange(P), random.randrange(P)))
print('T7 mass2: instances', n7, 'least Mm/(S^2 R) = %.5f (claimed >= .05; main term R/P = %.5f)' % (least, R / P))
print('T7 control s = 1 (no separation), far centre: Mm/(S^2 R) = %.5f' % mass(1, 0, P // 2, 0))
