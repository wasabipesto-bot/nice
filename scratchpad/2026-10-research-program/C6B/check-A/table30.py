# Checker A: Part 1 Lemma 3.0 table (coefficients of A^3 mod p^3, A^2 mod p^2), random small instances.
import random
random.seed(7)
def mul(P, Q):
    R = [0] * (len(P) + len(Q) - 1)
    for i, x in enumerate(P):
        for j, y in enumerate(Q): R[i + j] += x * y
    return R
bad = 0; tests = 0
for trial in range(300):
    p = random.randrange(5, 400) | 1; s = random.randrange(2, 9)
    h, z, D = (random.randrange(p) for _ in range(3))
    T = [random.randrange(p) for _ in range(s + 1)]
    H = [h] + [D] * (s - 1) + [z]
    A = [p * H[i] + p * p * T[i] for i in range(s + 1)]; A[0] += 1; A[s] -= 1
    A3 = mul(mul(A, A), A); A2 = mul(A, A)
    M3, M2 = p ** 3, p * p
    T0, Ts = T[0], T[s]
    def row3(nu):
        if nu == 0: return 1 + 3 * p * h + 3 * p * p * (T0 + h * h)
        if nu < s: i = nu; return 3 * p * D + 3 * p * p * (T[i] + 2 * h * D + (i - 1) * D * D)
        if nu == s: return -3 + 3 * p * (z - 2 * h) + 3 * p * p * (Ts - 2 * T0 + 2 * h * z + (s - 1) * D * D - h * h)
        if nu < 2 * s: i = nu - s; return -6 * p * D + 3 * p * p * (-2 * T[i] + 2 * (z - h) * D + (s - 2 * i) * D * D)
        if nu == 2 * s: return 3 + 3 * p * (h - 2 * z) + 3 * p * p * (T0 - 2 * Ts + z * z - 2 * h * z - (s - 1) * D * D)
        if nu < 3 * s: i = nu - 2 * s; return 3 * p * D + 3 * p * p * (T[i] - 2 * z * D - (s - 1 - i) * D * D)
        return None
    def row2(nu):
        if nu == 0: return 1 + 2 * p * h
        if nu < s: return 2 * p * D
        if nu == s: return -2 + 2 * p * (z - h)
        if nu < 2 * s: return -2 * p * D
        if nu == 2 * s: return 1 - 2 * p * z
    for nu in range(3 * s):
        tests += 1
        if (A3[nu] - row3(nu)) % M3: bad += 1; print('A3 row', nu, 's', s)
    for nu in range(2 * s + 1):
        tests += 1
        if (A2[nu] - row2(nu)) % M2: bad += 1; print('A2 row', nu, 's', s)
print('table 3.0:', tests, 'coefficient tests,', bad, 'mismatches')
