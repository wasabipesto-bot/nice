"""t2: advisor turn-1 claims (1) orbit multiset, (18) lattice identity, (8) for A_* and A' (section 4)."""
from fractions import Fraction as F
import itertools

def orbit_test(b):
    p = b - 1; P2 = p * p; bad = 0
    for r in range(P2):
        if r % p == 0: continue
        x = r; ds = []
        for _ in range(p):
            ds.append(b * x // P2); x = b * x % P2
        want = sorted(set(range(p + 1)) - {p - (r % p)})
        if sorted(ds) != want: bad += 1
        # period check
        if x != r: bad += 1000
    return bad

for b in (4, 6, 8, 12, 14, 18, 20, 24, 102, 104):
    print("orbit b", b, "mismatches", orbit_test(b))

def lattice_index(b):
    """index of <d_1..d_p> in {sum=0}: compute via determinant of coords (drop e_0)"""
    p = b - 1
    vecs = []
    for c in range(1, p):
        v = [0] * b; v[c + 1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1; vecs.append(v)
    j = (b - 6) % b  # second digit of p^6 claimed b-6
    X = p ** 6
    assert X % b == 1 and (X // b) % b == j, (b, X % b, (X // b) % b, j)
    v = [0] * b; v[0] += 1; v[p] -= 1; v[j + 1] += 1; v[j] -= 1; v[1] -= 1; v[0] += 1; vecs.append(v)
    # restrict to coordinates 1..p (sum=0 determines e_0)
    M = [[F(x) for x in v[1:]] for v in vecs]
    n = len(M); det = F(1)
    for i in range(n):
        piv = next((r for r in range(i, n) if M[r][i] != 0), None)
        if piv is None: return 0
        if piv != i: M[i], M[piv] = M[piv], M[i]; det = -det
        det *= M[i][i]
        for r in range(i + 1, n):
            f = M[r][i] / M[i][i]
            M[r] = [a - f * c for a, c in zip(M[r], M[i])]
    return abs(det)

for b in (8, 12, 14, 18, 20, 24, 30, 102):
    try:
        print("lattice b", b, "index of span in {sum=0}:", lattice_index(b), "(claim: b-1 =", b - 1, ")")
    except AssertionError as e:
        print("lattice b", b, "digit claim fails", e)

def sec4(p, t1=F(15, 100), z=F(27, 100)):
    Q = F(5, p + 1) - F(3, p)
    Abar_c = (F(5, p + 1) - F(3 * (p - 2), p * (p - 1))) / 2
    tot = Q + (p - 1) * Abar_c
    As0 = Q / (2 * (1 - t1))
    As_c = (1 - As0) / (p - 1)
    Ap0 = (Q - (t1 + 1 - z) * As0) / (z - t1)
    Ap_c = (Abar_c - (t1 + 1 - z) * As_c) / (z - t1)
    thr = F(1, 2 * (p - 1))
    ok = min(As0, As_c, Ap0, Ap_c) > thr
    return tot, float(As0 * p), float(Ap0 * p), float(Ap_c * p), float(thr * p), ok

for p in (7, 13, 31, 53, 101, 103, 211, 1009, 10007):
    print("sec4 p", p, "sum Abar, p*As0, p*A'0, p*A'c, p*threshold, (8) holds:", sec4(p))
