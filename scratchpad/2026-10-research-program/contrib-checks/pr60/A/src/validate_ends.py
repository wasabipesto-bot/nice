"""PR 60 referee A: J, K from the [C12] definitions with Python big integers (b-adic inverse and long division),
compared with the output of ends.c (mode 'all') at small m.  Usage: python3 validate_ends.py m ends_output_file"""
import sys

def ends_bigint(m):
    b = m + 1
    L = (b + 4) // 5
    N = L + 2
    bN = b ** N
    inv2 = pow(m * m, -1, bN)
    inv3 = pow(m ** 3, -1, bN)
    out = {}
    for x in range(1, m):
        # low digits (b-adic) of x^2/m^2 and -x^3/m^3
        s = x * x * inv2 % bN
        c = (-x ** 3) * inv3 % bN
        ds, dc = [], []
        for _ in range(N):
            ds.append(s % b); s //= b
            dc.append(c % b); c //= b
        J = 0
        seen = set()
        while J < L - 1:
            a1, a2 = ds[J], dc[J]
            if a1 == a2 or a1 in seen or a2 in seen:
                break
            seen.add(a1); seen.add(a2); J += 1
        # high: digits after the point
        hs = [(x * x * b ** j // (m * m)) % b for j in range(1, N + 1)]
        hc = [(x ** 3 * b ** j // m ** 3) % b for j in range(1, N + 1)]
        z2 = next(i for i, d in enumerate(hs) if d)
        z3 = next(i for i, d in enumerate(hc) if d)
        K = 0
        for u in range(1, L):
            sq = hs[z2:u - 3] if u - 3 > z2 else []   # positions z2+1..u-3 -> indices z2..u-4
            cu = hc[z3:u - 4] if u - 4 > z3 else []
            vals = sq + cu
            if len(set(vals)) != len(vals):
                break
            K = u
        K = min(max(K, 7), L - 1)
        out[x] = (J, K, z2, z3)
    return out

def main():
    m = int(sys.argv[1])
    ref = ends_bigint(m)
    got = {}
    for line in open(sys.argv[2]):
        p = line.split()
        if p[0] == 'x':
            got[int(p[1])] = (int(p[3]), int(p[5]), int(p[7]), int(p[9]))
    bad = [x for x in ref if ref[x] != got.get(x)]
    print('m', m, 'digits', len(ref), 'mismatches', len(bad), bad[:5], [(ref[x], got.get(x)) for x in bad[:3]])

main()
