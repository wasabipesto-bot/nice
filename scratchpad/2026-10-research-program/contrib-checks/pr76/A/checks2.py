"""Referee A, PR 76: rank-lemma attack and the exact arithmetic of section 5. Own code, stdlib only."""
from math import gcd, isqrt, prod
from fractions import Fraction as F
import random
random.seed(76)
M = 9 * 10**12
L = 80

# ---------- rank lemma: 4 G1G2G3 <= Z L^3, 27 G1G2G3G4 <= Z L^6 over windows of diameter <= L ----------
def window_check(Z, s, width=81):
    gs = sorted((gcd(Z, a) for a in range(s, s + width)), reverse=True)  # diameter width-1 = 80
    r3 = F(4 * gs[0] * gs[1] * gs[2], Z * L**3)
    r4 = F(27 * gs[0] * gs[1] * gs[2] * gs[3], Z * L**6)
    return r3, r4

worst3 = (F(0), None); worst4 = (F(0), None); n = 0
def upd(Z, s):
    global worst3, worst4, n
    r3, r4 = window_check(Z, s)
    n += 1
    assert r3 <= 1 and r4 <= 1, (Z, s, r3, r4)
    if r3 > worst3[0]: worst3 = (r3, (Z, s))
    if r4 > worst4[0]: worst4 = (r4, (Z, s))

# exhaustive starts for small Z
for Z in list(range(1, 400)) + [720720, 2**12, 3**8, 2**6 * 3**4 * 5 * 7, 7 * 2**10]:
    for s in range(-Z - 100, Z + 100) if Z < 400 else range(-200, 200):
        upd(Z, s)
# highly composite / smooth Z, random starts
smooth = [2**a * 3**b * 5**c * 7**d * 11**e * 13**f for a in range(0, 20, 3) for b in range(0, 10, 2)
          for c in range(3) for d in range(3) for e in range(2) for f in range(2)]
for Z in smooth:
    for _ in range(20):
        upd(Z, random.randrange(-Z, Z + 1))
# CRT: force large gcds at chosen positions
primes = [p for p in range(1000, 30000) if all(p % q for q in range(2, isqrt(p) + 1))][:400]
for trial in range(3000):
    k = random.choice([2, 3, 4])
    pos = sorted(random.sample(range(81), 4))
    mods = []
    for i in range(4):
        # each modulus: product of a large prime and small primes/powers of 2,3
        mods.append(random.choice(primes) * random.choice([1, 2, 4, 8, 3, 9, 6, 12, 5, 7]))
    # make pairwise coprime by gcd removal
    ok = all(gcd(mods[i], mods[j]) == 1 for i in range(4) for j in range(i))
    if not ok:
        continue
    Z = prod(mods) * random.choice([1, 2, 6, 30, 210, 2310])
    # CRT: s + pos[i] == 0 mod mods[i]
    s, mod = 0, 1
    for i in range(4):
        target = (-pos[i]) % mods[i]
        while s % mods[i] != target:
            s += mod
            if s > 10**30: raise SystemExit("crt loop")
        mod *= mods[i]
    upd(Z, s)
    upd(Z, s - mod)  # negative letters too
# windows containing 0 and letters with prime-power Z
for e in range(1, 40):
    for p in (2, 3, 5, 7):
        Z = p**e
        for s in range(-80, 1):
            upd(Z, s)
print("rank lemma: windows tested", n)
print("  max 4G1G2G3/(Z L^3) =", float(worst3[0]), worst3[1])
print("  max 27G1..G4/(Z L^6) =", float(worst4[0]), worst4[1])

# a construction close to the k=3 bound, to see the lemma is not vacuous at small L
def best_small(Lw):
    b3 = F(0)
    for Z in range(1, 600):
        for s in range(0, Z):
            gs = sorted((gcd(Z, a) for a in range(s, s + Lw + 1)), reverse=True)
            r = F(4 * gs[0] * gs[1] * gs[2], Z * Lw**3)
            if r > b3: b3 = r; arg = (Z, s)
    return b3, arg
print("  small-L tightness (L=4):", [(float(r), a) for r, a in [best_small(4)]])

# ---------- 5.1 nines ----------
Hmax = 10560
worst = min((F(-(-M // (9 * H)), 7000 * H), H) for H in range(7, Hmax + 1) if gcd(H, 6) == 1 and H % 5)
print("5.1: min over H<=10560 (gcd(H,30)=1) of ceil(M/(9H))/(7000H) =", float(worst[0]), "at H =", worst[1])
print("5.1: 63000*10560^2 =", 63000 * Hmax**2, "< M:", 63000 * Hmax**2 < M, "; largest H with 63000H^2<=M:", isqrt(M // 63000))
print("5.1: 9*7000*10560^2 =", 9 * 7000 * Hmax**2)
print("5.1: 512*216 =", 512 * 216, "<= 2*63000 :", 512 * 216 <= 2 * 63000)
# span: l + 2R - a <= H + 2H*i + 2R with 6Hi <= R  ->  <= H + R/3 + 2R ; need < m/20 with m = 9RH
ok_span = all(F(H) + F(7, 3) * F(M, 9 * H) < F(M, 20) for H in range(7, Hmax + 1))
print("5.1: span H + 7R/3 < m/20 at m = M for all 7<=H<=10560:", ok_span)

# ---------- 5.2 fours ----------
N0 = isqrt(M)
print("5.2: isqrt(M) =", N0, "(3e6 exactly:", N0 * N0 == M, ")")
Smax = 2 * 21**2
print("5.2: S=2R^2<=", Smax, "; S/N<1/380:", Smax * 380 < N0, "; 24S+12+8/M<N:", 24 * Smax + 13 < N0,
      "; 9S/N<.024:", F(9 * Smax, N0) < F(24, 1000), "; 9*98/N<.0003:", F(9 * 98, N0) < F(3, 10000),
      F(9 * 98, N0), "; 400/N<.01:", F(400, N0) < F(1, 100),
      "; 2N+m/18<m/16-5:", 2 * N0 + F(M, 18) < F(M, 16) - 5,
      "; 4(N-S)(N-2S)>m:", 4 * (N0 - Smax) * (N0 - 2 * Smax) > M,
      "; 3S+N<100N-5:", 3 * Smax + N0 < 100 * N0 - 5)
# R <= 21: odd R | 8r with r <= 21
print("5.2: (.5294/mu)^2 cap from ledger must be < 22 (see ledger.out)")

# ---------- 5.3 sevens ----------
i0 = min(i for i in range(1, 80) if 7 * 2**i >= M)
print("5.3: least i with 7*2^i >= M:", i0, 7 * 2**i0, "; 7*2^(i0-1) =", 7 * 2**(i0 - 1))
print("5.3: 49(.098-23/M) =", float(49 * (F(98, 1000) - F(23, M))), "> 4:", 49 * (F(98, 1000) - F(23, M)) > 4)
print("5.3: 245(.083-7/M) =", float(245 * (F(83, 1000) - F(7, M))), "> 7")
print("5.3: alpha+beta=.2:", F('0.115') + F('0.085') == F(1, 5), "; 1/16+4/M<beta:", F(1, 16) + F(4, M) < F('0.085'),
      "; 2*.0424+7/M<beta:", 2 * F('0.0424') + F(7, M) < F('0.085'))
# parity: 2X = 7 m A0 +- 49 impossible (m even -> RHS odd)
print("5.3: 5a^3 mod 7m with a^3 = +-49: 5*49 =", 5 * 49)
print("synthesis: M/9 =", M // 9, "> 44,184,955:", M // 9 > 44184955, "; M >= 1.02e10:", M >= 102 * 10**8)
