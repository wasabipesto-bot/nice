"""Round 12 design, tests T3 and T4: the two reflections of nine-dyadic section 2 as frozen (R1 `refl_int`,
R2 `refl_half`), on scaled instances m = 9*2^i (i = 14..20) with exact integers.

T3 (R1): d in {1, 8, 9}, D = Dint d, q even, H odd, t = 2 mod 4, q Z = m H + t, 71 d |t| q D^2 <= 10 m,
m/(4 d D) + 4 q D + 6 <= E, phase F(k) = X C(k,2) + c1 k + eta X k/m + c0 with X = d Z, d | c1, eta = +-1,
c0 = (integer)/m^2.  Claim tested: for EVERY centre z with t(2z-1) + 2(eta H + q W) = 0 mod M (M = m/(dD),
c1 = d W), the digit D(k) = floor(b {F(k)/m}) repeats at z +- qD or at z +- 2qD.  Also: the centres form one
class modulo M/4 (so every window of E - 6 positions contains one with z +- 2qD inside, by the room condition).
Z is NOT assumed odd or prime to three (the frozen statement does not assume it).

T4 (R2): d = 8, D = 9, end phase (c1 = 0, eta = 1, c0 = X/m^2), q, t odd, q Z = m H + t, M = m/72,
z with t z + H = 0 mod M; pairs (k_j, k_j + j q D), k_j = z + (1 - j q D)/2, j = 1, 3; the scaled size condition
of Half.lean: 2 D tau (q D m - m - 1) <= m^2 with tau = 8|t| (it holds for q <= 143, |t| <= 700 at i >= 58).
Claim tested: one of the two pairs has equal digits, for every such z.
Control: at non-centres the same pairs collide with frequency about 1/b.
"""
import random, sys
random.seed(12)

def E39(m): return (111 * m + 1249) // 1250

def digit(m, N):            # N = F(k) * m^2 (an integer); digit = floor(b * frac(F/m))
    return ((m + 1) * (N % m ** 3)) // m ** 3

def Fm2(m, X, c1, eta, c0n, k):
    return X * (k * (k - 1) // 2) * m * m + c1 * k * m * m + eta * X * k * m + c0n

tot3 = bad3 = ctrl3 = ctrl3hit = 0
classes_ok = True
for i in range(14, 21):
    m = 9 * 2 ** i
    E = E39(m)
    for d in (1, 8, 9):
        D = 2 if d == 9 else 9
        M = m // (d * D)
        for _ in range(40):
            q = random.choice([2, 4, 6, 8, 10, 12, 14, 20, 26, 34])
            t = random.choice([2, 6, 10, 14, 18, 22, 26, 30, 38, 50, 70]) * random.choice([1, -1])
            if 71 * d * abs(t) * q * D * D > 10 * m or m // (4 * d * D) + 4 * q * D + 6 > E:
                continue
            H = None
            for _try in range(200):
                Hc = 2 * random.randrange(-10 ** 6, 10 ** 6) + 1
                if (m * Hc + t) % q == 0:
                    H = Hc
                    break
            if H is None:
                continue
            Z = (m * H + t) // q
            X = d * Z
            W = random.randrange(-10 ** 6, 10 ** 6)
            c1 = d * W
            eta = random.choice([1, -1])
            c0n = random.randrange(0, m ** 3)
            cen = [z for z in range(M) if (t * (2 * z - 1) + 2 * (eta * H + q * W)) % M == 0]
            if not cen or len(set(z % (M // 4) for z in cen)) != 1 or len(cen) != 4:
                classes_ok = False
            for z0 in cen:
                z = z0 + M * random.randrange(-3, 4)
                tot3 += 1
                ok = any(digit(m, Fm2(m, X, c1, eta, c0n, z + j * q * D)) == digit(m, Fm2(m, X, c1, eta, c0n, z - j * q * D))
                         for j in (1, 2))
                bad3 += not ok
                zc = z + 1
                ctrl3 += 1
                ctrl3hit += any(digit(m, Fm2(m, X, c1, eta, c0n, zc + j * q * D)) == digit(m, Fm2(m, X, c1, eta, c0n, zc - j * q * D))
                                for j in (1, 2))
print('T3 refl_int: centres tested', tot3, 'without a repeat', bad3, '| centres are one class mod M/4:', classes_ok,
      '| control (centre + 1): repeats', ctrl3hit, 'of', ctrl3)

tot4 = bad4 = ctrl4hit = 0
for i in range(14, 21):
    m = 9 * 2 ** i
    D = 9
    M = m // 72
    for _ in range(150):
        q = random.choice([1, 3, 5, 7, 9, 11, 13, 15, 21, 35, 143])
        t = random.choice([1, 3, 5, 7, 9, 11, 25, 49, 77, 175, 699]) * random.choice([1, -1])
        if 2 * D * 8 * abs(t) * (q * D * m - m - 1) > m * m:
            continue
        H = None
        for _try in range(400):
            Hc = random.randrange(-10 ** 6, 10 ** 6)
            if (m * Hc + t) % q == 0:
                H = Hc
                break
        if H is None:
            continue
        Z = (m * H + t) // q
        X = 8 * Z
        zs = [z for z in range(M) if (t * z + H) % M == 0]
        assert len(zs) == 1
        z = zs[0] + M * random.randrange(-3, 4)
        tot4 += 1
        def dg(k): return digit(m, Fm2(m, X, 0, 1, X, k))
        ok = False
        for j in (1, 3):
            kj = z + (1 - j * q * D) // 2
            assert (1 - j * q * D) % 2 == 0
            ok |= dg(kj) == dg(kj + j * q * D)
        bad4 += not ok
        zz = z + 1
        ctrl4hit += any(dg(zz + (1 - j * q * D) // 2) == dg(zz + (1 - j * q * D) // 2 + j * q * D) for j in (1, 3))
print('T4 refl_half: centres tested', tot4, 'without a repeat', bad4, '| control (z + 1): repeats', ctrl4hit, 'of', tot4)
