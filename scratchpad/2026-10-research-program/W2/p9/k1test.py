# K1 (prefix residues of A^3 mod p^3, A^2 mod p^2 against the formulas) and, for small k, the full test
# (K2: formula digit = true digit at every used position; lengths; exact D) for many even-k members, including
# slopes other than (-2, 1, 1), gam = 3 and 6, J = 1 and 2, the three choices of h and z, large |V|.
import sys, random
from bre import *

def member(k, j, s, e0_target, a_t, c_t, gam=3, J=1, ell0=-2, kh=0, kz=0):
    b = 1 << k; p = b - 1
    e0 = e0_target + ((-p - e0_target) % 9)
    m = 15 << j
    Gam = -gam
    lam2 = ell0 - Gam
    a = a_t - ((a_t - kh) % 3)
    c = c_t - ((c_t + (1 + kz) + lam2 * (s - 1)) % 3)
    return setup(k, j, s, e0, a, c, gam=gam, J=J, ell0=ell0, kh=kh, kz=kz)

def main():
    random.seed(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
    kmax_full = int(sys.argv[1]) if len(sys.argv) > 1 else 14
    cases = []
    for k in (10, 14, 18):
        b = 1 << k; p = b - 1; L = (b + 3) // 5
        for gam in (3, 6):
            for j in valid_js(k, gam):
                m = 15 << j
                F = (p - gam * (1 << (k - j))) // 5
                smax = (L - 3) // m
                if smax < 2: continue
                for J, ell0 in ((1, -2), (1, 1), (2, -1), (2, 2), (1, 4)):
                    for _ in range(2):
                        s = random.randint(2, smax)
                        V = F - s * m
                        e0t = random.choice([s + 3 * max(V, 0) + 20, -2 * s - 30, 2 * s + 30, random.randint(-p // 4, p // 4)])
                        kh, kz = random.randrange(3), random.randrange(3)
                        cases.append((k, j, s, e0t, random.randrange(p), random.randrange(p), gam, J, ell0, kh, kz))
    nk1 = 0; bad = 0; nfull = 0
    for cs in cases:
        k = cs[0]
        try:
            P = member(*cs)
        except AssertionError as ex:
            print("skip", cs, ex); continue
        A = A_coeffs(P)
        p, s, b = P['p'], P['s'], P['b']
        B3 = pow(b, P['m'], p ** 3); B2 = pow(b, P['m'], p ** 2)
        C3 = kron_pow(A, 3, p ** 3); C2 = kron_pow(A, 2, p ** 2)
        Wc = prefixes(C3, B3, p ** 3, 3 * s + 1); Wq = prefixes(C2, B2, p ** 2, 2 * s + 1)
        k1c = sum(1 for t in range(3 * s) if Wc[t] != predicted_W3(P, t)) + (Wc[3 * s] != 0)
        k1q = sum(1 for t in range(2 * s) if Wq[t] != predicted_W2(P, t)) + (Wq[2 * s] != 0)
        nk1 += 1
        line = "k=%d j=%d gam=%d J=%d lam=%s s=%d V=%d e0=%d e2=%d kh=%d kz=%d o=%d  K1cube=%d K1sq=%d" % (
            k, P['j'], P['gam'], P['J'], P['lam'], s, P['V'], P['e0'], P['e2'], cs[9], cs[10], P['o'], k1c, k1q)
        if k1c or k1q: bad += 1
        if k <= kmax_full and P['o'] >= 0 and all(x > 0 for x in A):
            r = test(P)
            nfull += 1
            line += "  inI=%s K2cube=%d/%d K2sq=%d/%d D/b=%.4f" % (r['in_I'], r['K2_cube_bad'], r['K2_cube_used'],
                                                             r['K2_square_bad'], r['K2_square_used'], r['D'] / b)
            if r['K2_cube_bad'] or r['K2_square_bad']: bad += 1
        print(line, flush=True)
    print("members K1-tested: %d, full tests: %d, members with any mismatch: %d" % (nk1, nfull, bad))

main()
