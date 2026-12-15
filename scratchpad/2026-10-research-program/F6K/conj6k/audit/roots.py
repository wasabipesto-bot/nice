"""F6K audit: independent exact computation of the three roots (and the regression root n13, the k = 15 non-witness).
Written by the auditor; does not import the package's gen/ code. Plain Python integers.
Sources: C6M/c6m_lib.py `params` (read as the SOURCE definition of n_17, n_19: n = H b^E + (b^E - 1)/p + tau) --
re-implemented below from C6M/PROOF.md section 1 as transcribed in c6m_lib.py, not imported;
k = 18: the contributed row (contrib-checks/pr6/rows.txt line 1; NOTES.md display of the contribution).
Usage: python3 -I roots.py <rows.txt>"""
import sys, hashlib

PRIMES = [1000000007, 1000000009, 998244353, 2**61 - 1, 2**89 - 1, 2**127 - 1]


def iroot5(x):
    lo, hi = 0, 1
    while hi ** 5 <= x:
        hi *= 2
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** 5 <= x:
            lo = m
        else:
            hi = m
    return lo


def c6m_root(k):
    b = 1 << k; p = b - 1; L = (b + 3) // 5; E = L - 3
    h = (7 * p + 29) // 30 + 4
    d = p // 10 - 4
    inv = lambda x: pow(x, -1, p)
    A = (-3 * h * h * inv(2) + 3 * h * inv(2) - inv(8)) % p
    B = (-3 * d * d * inv(2) - 3 * d * inv(2) - inv(8)) % p
    M = E - 3 * h + 3 * d
    C = (6 * h * d + 3 * h * E + E * (E - 1) // 2 + (M + 1) ** 2 * inv(4)) % p
    J = ((C + B - 2 * A - 2) * inv(9)) % p
    T = ((B - A - 1) * inv(3) - J) % p
    U = iroot5(b) if k % 4 == 1 else iroot5(b * b)
    H = h + p * J + p * p * U
    tau = d + p * T
    bE = b ** E
    return H * bE + (bE - 1) // p + tau, dict(H=H, tau=tau, E=E)


def row_root(row):
    k, m, s, f, A, B, Dl, Mo, C = row[:9]
    b = 1 << k; p = b - 1; L = (b + 3) // 5; E = s * m
    n = f * p * p * b ** (L - 3) + (b ** E - 1) // p + A * b ** E + C
    for i in range(1, s):
        n += ((B + (i - 1) * Dl) % Mo) * b ** (E - i * m)
    return n


def digits(x, k):
    # plain repeated splitting via binary string: base 2^k digits, lowest first
    s = bin(x)[2:]
    out = []
    end = len(s)
    while end > 0:
        out.append(int(s[max(0, end - k):end], 2))
        end -= k
    return out


def report(tag, k, n):
    b = 1 << k
    bound = b ** ((b - 2) // 5 + 1)
    d2, d3 = digits(n * n, k), digits(n ** 3, k)
    S = set(d2) | set(d3)
    D = len(S)
    inI = n < bound and len(d2) + len(d3) == b
    # sorted-changes count (what ok2's changes2 computes on the sorted fields, prefixed by 0)
    srt = sorted(d2 + d3)
    changes = sum(1 for i, v in enumerate(srt) if v != (srt[i - 1] if i else 0))
    hx = hashlib.sha256(format(n, 'x').encode()).hexdigest()
    print(f"{tag} k={k} b={b} bits(n)={n.bit_length()} n<bound={n < bound} len2={len(d2)} len3={len(d3)} "
          f"sum={len(d2)+len(d3)} inI={inI} D={D} D-3b/4={D - 3*b//4} zero_is_digit={0 in S} "
          f"changes={changes} 4*changes>=3b={4*changes >= 3*b} mods={[n % q for q in PRIMES]} sha256hex={hx}")
    return dict(D=D, inI=inI, changes=changes)


def main():
    rows = [list(map(int, l.split())) for l in open(sys.argv[1]) if l.strip()]
    row18 = rows[0]
    assert row18[0] == 18
    n17, p17 = c6m_root(17); print("params17", p17)
    n19, p19 = c6m_root(19); print("params19", p19)
    n13, p13 = c6m_root(13); print("params13", p13)
    n15, p15 = c6m_root(15); print("params15 (composite 2^15-1: a NON-witness)", p15)
    n18 = row_root(row18)
    r = {}
    r[17] = report("n17", 17, n17)
    r[18] = report("n18", 18, n18)
    r[19] = report("n19", 19, n19)
    report("n13(regression)", 13, n13)
    report("c6m-family-k15(non-witness)", 15, n15)
    b13 = 1 << 13; L13 = (b13 - 2) // 5 + 1
    report("b13^(L-1)(non-witness, D=2)", 13, b13 ** (L13 - 1))
    print("claimed row18 D", row18[9])
    for k, exp in ((17, 366), (18, 1091), (19, 1431)):
        b = 1 << k
        print(k, "D-3b/4", r[k]['D'] - 3 * b // 4, "expected", exp, "OK" if r[k]['D'] - 3 * b // 4 == exp else "MISMATCH")


main()
