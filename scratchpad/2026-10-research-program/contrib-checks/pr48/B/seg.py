# Referee B, PR 48: XII8 Lemmas 1-3 at m = 3^e (no prime factor), on real two-run words with a = 3A, c = 3C.
# (a) cube segment X7 = [2L, 2L+v) (u >= v) and X1 = [v, 2v) / [v, L): digit = floor(b*rho_k/m^3), and
#     rho_{k+m/27} - rho_k == eta*Z*m^2 (mod m^3) with eta = -1, Z = X/27  (the shift identity of §2, second test);
#     also the full form (2): rho_k/m^2 == 27 Z C(k,2) + 27 W k - Z k/m + const (mod m), checked via second differences.
# (b) square segments [v, min(2v,L)) and [max(2v,L), L+v): when sigma has v3 = 3, digits repeat with period m/27.
import random
random.seed(48)

def digs(N, b):
    o = []
    while N:
        N, r = divmod(N, b); o.append(r)
    return o

def rho(coeffs, k, b, mp):
    s = 0
    for ex, Y in coeffs.items():
        if ex > k:
            s += Y * pow(b, ex - k - 1, mp)
    return s % mp

tot = {"cube_digit": [0, 0], "shift": [0, 0], "second_diff": [0, 0], "sq_period": [0, 0]}
for e in (7, 8, 9):
    m = 3 ** e; b = m + 1; L = -(-b // 5); M3 = m ** 3; dlt = m // 27
    for trial in range(12):
        while True:
            A = random.randrange(1, m // 3); C = random.randrange(0, m // 3 + 1)
            if A % 3 and C % 3 and A != C: break
        a, c = 3 * A, 3 * C
        v = random.randrange(L // 3, L - L // 3); u = L - v
        n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
        D3 = digs(n ** 3, b); D2 = digs(n * n, b)
        Y = {}
        def add(ex, val): Y[ex] = Y.get(ex, 0) + val
        for ex, val in ((0, -c**3), (v, 3*c*c*(c-a)), (2*v, -3*c*(c-a)**2), (3*v, (c-a)**3), (L, 3*a*c*c),
                        (L+v, -6*a*c*(c-a)), (L+2*v, 3*a*(c-a)**2), (2*L, -3*a*a*c), (2*L+v, 3*a*a*(c-a)), (3*L, a**3)):
            add(ex, val)
        segs = []
        if u >= v:
            segs.append(((2*L + 4, 2*L + v), (3*C - 2*A) * A * A))
            segs.append(((v + 4, 2*v), (3*A - 2*C) * C * C))
        else:
            segs.append(((L + 2*v + 4, 2*L + v), (3*C - 2*A) * A * A))
            segs.append(((v + 4, L), (3*A - 2*C) * C * C))
        for (lo, hi), Z in segs:
            ks = range(lo, hi)
            R = {k: rho(Y, k, b, M3) for k in ks}
            for k in ks:
                tot["cube_digit"][0] += 1
                if D3[k] != b * R[k] // M3: tot["cube_digit"][1] += 1
                if k + dlt < hi:
                    tot["shift"][0] += 1
                    if (R[k + dlt] - R[k] + Z * m * m) % M3: tot["shift"][1] += 1
                if k + 2 < hi:
                    # second difference of rho/m^2 must be == 27 Z (mod m)  (from 27Z C(k,2)); rho/m^2 has denominator m^2,
                    # so test m^2*(27Z) == R[k+2]-2R[k+1]+R[k] (mod m^3)
                    tot["second_diff"][0] += 1
                    if (R[k+2] - 2*R[k+1] + R[k] - 27 * Z * m * m) % M3: tot["second_diff"][1] += 1
        # square segments
        for (lo, hi), sig in (((v, min(2*v, L)), c*(c-2*a)), ((max(2*v, L), L + v), a*(2*c-a))):
            t3 = 0; s_ = sig
            while s_ % 3 == 0 and s_: s_ //= 3; t3 += 1
            if t3 != 3: continue
            P = m // 27
            for k in range(lo + 3, hi - P):
                tot["sq_period"][0] += 1
                if D2[k] != D2[k + P]: tot["sq_period"][1] += 1
print("e in 7,8,9; 12 random words each (a=3A, c=3C, 3 ∤ AC):")
for key, (nn, bad) in tot.items():
    print(f"  {key}: tested {nn}, failures {bad}")
