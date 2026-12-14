# exploratory: coefficient tables and prefix residues (abstract statements of the Prefix module) on real members
import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/F6A')
from f6a_lib import *

def polypow(A, e, M):
    """coefficients of A(X)^e mod M by Kronecker substitution (A nonnegative)."""
    n = len(A)
    sh = e * max(A).bit_length() + e * n.bit_length() + 8
    X = 0
    for i, ci in enumerate(A):
        X += ci << (sh * i)
    Y = X ** e
    mask = (1 << sh) - 1
    return [((Y >> (sh * i)) & mask) % M for i in range(e * (n - 1) + 1)]

ks = [int(x) for x in sys.argv[1:]] or [14, 15, 18, 19]
for k in ks:
    P = Par(k); p, m, s, b = P.p, P.m, P.s, P.b
    A = [P.A(i) for i in range(s + 1)]
    assert all(x >= 0 for x in A) and all(x < p ** 3 for x in A)
    M3 = p ** 3; M2 = p * p
    c3 = polypow(A, 3, M3); c2 = polypow(A, 2, M2)
    H = [P.H(i) for i in range(s + 1)]
    Hh = [P.H(i) + p * P.T(i) for i in range(s + 1)]
    h, z, D = P.h, P.z, P.D
    def H2(nu):
        if nu == 0: return h * h
        if nu < s: return 2 * h * D + (nu - 1) * D * D
        if nu == s: return 2 * h * z + (s - 1) * D * D
        if nu < 2 * s: return 2 * z * D + (2 * s - 1 - nu) * D * D
        if nu == 2 * s: return z * z
        return 0
    H2true = polypow(H, 2, p ** 4)
    badH2 = sum(1 for nu in range(2 * s + 1) if H2true[nu] != H2(nu))
    def Hc(i): return Hh[i] if 0 <= i <= s else 0
    def u3(nu): return {0: 1, s: -3, 2 * s: 3, 3 * s: -1}.get(nu, 0)
    def u2(nu): return {0: 1, s: -2, 2 * s: 1}.get(nu, 0)
    badA3 = 0
    for nu in range(3 * s + 1):
        pred = u3(nu) + 3 * p * (Hc(nu) - 2 * Hc(nu - s) + Hc(nu - 2 * s)) + 3 * p * p * (H2(nu) - (H2(nu - s) if nu >= s else 0))
        badA3 += ((c3[nu] - pred) % M3 != 0)
    badA2 = 0
    for nu in range(2 * s + 1):
        pred = u2(nu) + 2 * p * (Hc(nu) - Hc(nu - s))
        badA2 += ((c2[nu] - pred) % M2 != 0)
    Bm = pow(b, m)
    assert (Bm - (1 + m * p + P.bet * p * p)) % M3 == 0
    # prefixes
    badW = 0; w = 0
    for t in range(3 * s):
        w = (w * Bm + c3[t]) % M3
        a_, i = divmod(t, s)
        if a_ == 0: pred = 1 + p * P.v0 + p * p * (P.a - 2 * i)
        elif a_ == 1: pred = -2 - p * (P.v0 + P.v2) + p * p * (P.d + 1 + i)
        else: pred = 1 + p * P.v2 + p * p * (P.c + i)
        badW += ((w - pred) % M3 != 0)
    w = (w * Bm + c3[3 * s]) % M3
    endW = w
    st = m + 2 * D; y10 = 2 * z + (s - 1) * st + m - 1
    badW2 = 0; w = 0
    for t in range(2 * s):
        w = (w * Bm + c2[t]) % M2
        a_, i = divmod(t, s)
        pred = 1 + p * (2 * h + i * st) if a_ == 0 else -1 + p * (y10 + 1 - i * st)
        badW2 += ((w - pred) % M2 != 0)
    # relations of the abstract package
    rel = []
    rel.append(3 * h == P.v0 + P.kap0 * p)
    rel.append(3 * z == P.kap2 * p - P.v2 - m)
    rel.append(3 * D == P.J * p - m)
    rel.append((3 * P.T(0) - (P.a - P.kap0 - 3 * h * h)) % p == 0)
    rel.append((3 * P.T(s) - (1 - s - P.kap2 - m * P.v2 - P.bet - P.c + 3 * z * z)) % p == 0)
    rel.append(all((3 * P.T(i) - (-2 - m * P.v0 - P.bet - P.J - 6 * h * D - 3 * (i - 1) * D * D)) % p == 0 for i in range(1, s)))
    rel.append((m * P.V + D * (2 * P.V - P.E) + 3) % p == 0)
    rel.append(P.V == P.v0 - P.v2)
    rel.append((3 * P.d - (-3 * P.a - 3 * P.c + P.V ** 2 - 9 * s - 3)) % p == 0)
    print(k, "s", s, "H2 bad", badH2, "A3 table bad", badA3, "A2 table bad", badA2, "W bad", badW, "W_3s", endW, "W' bad", badW2, "relations", all(rel), rel if not all(rel) else "")
