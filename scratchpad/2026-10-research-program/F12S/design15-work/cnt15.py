"""Round 15 design, tests T4, T7, T8 (exact integers except the mass, which is an exact integer sum too).

T4 (R2 `refl_half41`): d = 8, D = 9, end phase (c1 = 0, eta = 1, c0 = X/m^2), q, t odd, q Z = m H + t, m = 3*2^i
    scaled (i = 14..20), M = m/24, z with t z + H = 0 mod M (one class modulo M), pairs (k_j, k_j + j q D),
    k_j = z + (1 - j q D)/2, j = 1, 3, under the size condition of the contributed Half.lean,
    2 D tau (q D m - m - 1) <= m^2, tau = 8|t|.  Claim tested: one of the two pairs has equal digits, for every
    such z.  Also the hypothesis of `half` as the leg will use it: 9 (8 t z + 8 H) = m L with L = 3 (t z + H)/M.
T8 (K4 `sep_noncube41`): i = 58, 59, 61: for every pair of NonCube41 d, both signs of t and every y with
    q rho0 y^3 = t (mod m), y odd (and prime to 3 for d = 1, 8): the least |centred residue of v1 w y^2 mod P|
    over 1 <= |v1| <= 3000 (claimed > 3000).
T7 (K3 `mass41`): P = 2^24 (the least k where the separation hypothesis can hold), S = floor(.04 P),
    R = floor(.004 P), odd s with |v1 s mod P| > 3000 for 1 <= |v1| <= 3000, several (u0, z0, h0):
    the least Mm/(S^2 R) (claimed >= .003).  Control: s = 1.
"""
import random
random.seed(15)
def digit(m, N): return ((m + 1) * (N % m ** 3)) // m ** 3
def Fm2(m, X, c1, eta, c0n, k): return X * (k * (k - 1) // 2) * m * m + c1 * k * m * m + eta * X * k * m + c0n
tot4 = bad4 = ctrl = 0
for i in range(14, 21):
    m = 3 * 2 ** i; D = 9; M = m // 24
    for _ in range(200):
        q = random.choice([1, 3, 5, 7, 9, 11, 13, 15, 21, 35, 45, 47])
        t = random.choice([1, 3, 5, 7, 9, 11, 25, 49, 77, 175, 199]) * random.choice([1, -1])
        if 2 * D * 8 * abs(t) * (q * D * m - m - 1) > m * m: continue
        H = None
        for _try in range(400):
            Hc = random.randrange(-10 ** 6, 10 ** 6)
            if (m * Hc + t) % q == 0: H = Hc; break
        if H is None: continue
        Z = (m * H + t) // q; X = 8 * Z
        zs = [z for z in range(M) if (t * z + H) % M == 0]
        assert len(zs) == 1
        z = zs[0] + M * random.randrange(-3, 4)
        L = 3 * (t * z + H) // M
        assert 9 * (8 * t * z + 8 * H) == m * L
        tot4 += 1
        def dg(k): return digit(m, Fm2(m, X, 0, 1, X, k))
        ok = False
        for j in (1, 3):
            kj = z + (1 - j * q * D) // 2
            ok |= dg(kj) == dg(kj + j * q * D)
        bad4 += not ok
        zz = z + 1
        ctrl += any(dg(zz + (1 - j * q * D) // 2) == dg(zz + (1 - j * q * D) // 2 + j * q * D) for j in (1, 3))
print('T4 refl_half41: centres tested', tot4, 'without a repeat', bad4, '| control (z + 1): repeats', ctrl, 'of', tot4)

NonCube = {1: [(1, t) for t in (5, 7, 11, 13, 17, 19, 23, 25, 29)], 8: [(4, 20), (4, 28)], 3: [(1, 3), (3, 3)]}
rho0 = {1: 1, 8: 1, 3: 9}; w_ = {1: 1, 8: 1, 3: 3}
def cuberoot(c, i):          # the odd y with y^3 = c (mod 2^i), c odd
    y = pow(c, pow(3, -1, 2 ** (i - 2)), 2 ** i)
    assert (y ** 3 - c) % 2 ** i == 0
    return y
least = None; ncase = 0
for i in (58, 59, 61):
    m = 3 * 2 ** i
    for d in (1, 8, 3):
        P = 2 ** (i - 3 if d == 8 else i)
        for (q, ta) in NonCube[d]:
            for t in (ta, -ta):
                # q rho0 y^3 = t (mod 3*2^i)
                c = q * rho0[d]; f = c & -c; co = c // f           # 2-part and odd part of the coefficient
                assert t % f == 0
                mod2 = 2 ** i // f
                rhs = (t // f) * pow(co, -1, mod2) % mod2
                e2 = mod2.bit_length() - 1
                y0 = cuberoot(rhs, e2)
                for lift in range(f):
                    y2 = y0 + lift * mod2                           # y modulo 2^i
                    for r3 in (0, 1, 2):
                        y = next(yy for yy in (y2 + s * 2 ** i for s in range(3)) if yy % 3 == r3)
                        if (c * y ** 3 - t) % m: continue
                        if d != 3 and y % 3 == 0: continue
                        ncase += 1
                        sstep = w_[d] * y * y
                        mn = min(min((v * sstep) % P, (-v * sstep) % P) for v in range(1, 3001))
                        least = mn if least is None else min(least, mn)
print('T8 sep_noncube41: cases (i, pair, sign, y)', ncase, '| least centred residue', least, '(claimed > 3000)')

P = 2 ** 24; S = 4 * P // 100; R = 4 * P // 1000
def sep_ok(s): return all(min((v * s) % P, (-v * s) % P) > 3000 for v in range(1, 3001))
def mass(s, u0, z0, h0):
    tot = 0
    for h in range(h0 - S + 1, h0 + S):
        dz = (u0 + h * s - z0) % P
        dz = min(dz, P - dz)
        if dz < R: tot += (S - abs(h - h0)) * (R - dz)
    return tot / (S * S * R)
found = []
while len(found) < 2:
    s = 2 * random.randrange(P // 2) + 1
    if sep_ok(s): found.append(s)
vals = []
for s in found:
    for (u0, z0, h0) in ((0, 0, 0), (12345, P // 2, S + 1)):
        vals.append(mass(s, u0, z0, h0))
print('T7 mass41: P = 2^24, steps', found, 'values of Mm/(S^2 R):', ['%.6f' % v for v in vals], '(claimed >= .003; R/P = %.6f)' % (R / P))
print('T7 control s = 1 (no separation):', '%.6f' % mass(1, 0, 0, 0), '%.6f' % mass(1, P // 2, 0, 0))
