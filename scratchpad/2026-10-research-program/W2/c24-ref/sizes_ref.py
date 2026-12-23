# Independent check of C24 Lemma 3 (referee). Exact integer arithmetic only.
# For each admissible b in 6..400: find I_b as the set of n with len(n^2)+len(n^3) = b by binary
# search on the monotone function, confirm it is an interval of L-digit numbers, compare its ends
# with ceil(b^x1), ceil(b^x2) for the four cases, count A_b exactly by residues mod b-1,
# and test |I_b| >= b^(L-1), |A_b| >= b^(L-2), and the witness residue r0.

def blen(m, b):
    k = 0
    while m:
        m //= b
        k += 1
    return k

def S(n, b):
    return blen(n * n, b) + blen(n ** 3, b) if n > 0 else 0

def first_ge(b, target, hi):
    lo = 0
    while lo < hi:
        mid = (lo + hi) // 2
        if S(mid, b) >= target:
            hi = mid
        else:
            lo = mid + 1
    return lo

def ceil_root6(b, e6):  # smallest n with n^6 >= b^e6
    t = b ** e6
    lo, hi = 0, b ** ((e6 + 5) // 6) + 1
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** 6 >= t:
            hi = mid
        else:
            lo = mid + 1
    return lo

fails_I, fails_A, bad = [], [], []
for b in range(6, 401):
    if b % 5 == 1 or b % 4 == 3:
        continue
    L = (b + 3) // 5
    M = b - 1
    top = b ** L + 1
    lo = first_ge(b, b, top)
    hi = first_ge(b, b + 1, top)
    # interval checks
    if not (S(lo, b) == b and S(hi - 1, b) == b and S(lo - 1, b) < b and S(hi, b) > b):
        bad.append((b, 'interval'))
    if not (b ** (L - 1) <= lo and hi - 1 < b ** L):
        bad.append((b, 'L digits'))
    if hi > b ** ((b - 2) // 5 + 1):
        bad.append((b, 'lean cut'))
    case = b - (5 * L - 3)  # 0..3
    x1_6, x2_6 = {0: (6*L-6, 6*L-4), 1: (6*L-4, 6*L-3), 2: (6*L-3, 6*L-2), 3: (6*L-2, 6*L)}[case]
    if lo != ceil_root6(b, x1_6) or hi != ceil_root6(b, x2_6):
        bad.append((b, 'x1x2'))
    nI = hi - lo
    target = (b * (b - 1) // 2) % M
    goodr = [r for r in range(M) if (r * r * (r + 1)) % M == target]
    r0 = 0 if b % 2 == 0 else (b - 3) // 2
    if r0 not in goodr:
        bad.append((b, 'r0'))
    def cnt(r):  # n in [lo,hi) with n = r mod M
        return (hi - 1 - r) // M - (lo - 1 - r) // M
    nA = sum(cnt(r) for r in goodr)
    if nI < b ** (L - 1):
        fails_I.append(b)
    if nA < b ** (L - 2):
        fails_A.append(b)
    if cnt(r0) < b ** (L - 2) and b >= 128:
        bad.append((b, 'r0 count'))

print('bad:', bad)
print('|I_b| < b^(L-1) at:', fails_I)
print('|A_b| < b^(L-2) at:', fails_A)
