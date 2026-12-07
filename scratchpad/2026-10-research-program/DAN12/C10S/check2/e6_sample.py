# Experiment 6: sample n uniformly from A_b (b = 64, 128, 512), check Sigma(n) = 0 mod (b-1) for every sample,
# and compare freq(Sigma = c_b) with (b-1) U_b(c_b). Far below the theorem's range: a sanity check only.
# Falsified (as a sanity check) if any Sigma is not = 0 mod b-1, or the ratio is wildly off 1 (beyond O(E^2/b)-type
# edge effects, which at these b are not small).
import math, random
from math import comb
random.seed(20261207)

def total_len(n, k, b):
    return -(-(n * n).bit_length() // k) + -(-(n ** 3).bit_length() // k)

def first_with_total_ge(T, k, b):
    lo, hi = 1, 1
    while total_len(hi, k, b) < T: hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if total_len(mid, k, b) >= T: hi = mid
        else: lo = mid + 1
    return lo

def masks(k, nbits):
    out = []
    w = k
    while w < nbits:
        cnt = nbits // (2 * w) + 2
        out.append((w, ((1 << w) - 1) * (((1 << (2 * w * cnt)) - 1) // ((1 << (2 * w)) - 1))))
        w *= 2
    return out

def dsum(x, ms):
    for w, m in ms:
        x = (x & m) + ((x >> w) & m)
    return x

for k, nsamp in ((6, 200000), (7, 200000), (9, 200000)):
    b = 1 << k
    lo = first_with_total_ge(b, k, b); hi = first_with_total_ge(b + 1, k, b)
    assert total_len(lo, k, b) == b and total_len(hi - 1, k, b) == b and total_len(lo - 1, k, b) < b
    q = b - 1
    R = [r for r in range(q) if (r * r * (r + 1)) % q == 0]
    cnt = []
    for r in R:
        n1 = lo + ((r - lo) % q)
        M = 0 if n1 >= hi else (hi - 1 - n1) // q + 1
        cnt.append((r, n1, M))
    tot = sum(M for _, _, M in cnt)
    cum = []; c = 0
    for r, n1, M in cnt:
        cum.append((c, n1, M)); c += M
    ms = masks(k, (hi ** 3).bit_length() + 2 * k)
    # sanity of dsum
    for _ in range(50):
        x = random.randrange(hi ** 3)
        y, s = x, 0
        while y: s += y % b; y //= b
        assert dsum(x, ms) == s
    cb = b * (b - 1) // 2
    hits = 0; badlat = 0; sh = 0.0
    import bisect
    starts = [c0 for c0, _, _ in cum]
    for _ in range(nsamp):
        u = random.randrange(tot)
        j = bisect.bisect_right(starts, u) - 1
        c0, n1, M = cum[j]
        n = n1 + q * (u - c0)
        S = dsum(n * n, ms) + dsum(n * n * n, ms)
        if S % q: badlat += 1
        if S == cb: hits += 1
        sh += S - cb
    s = cb
    Ub = sum((-1) ** j * comb(b, j) * comb(s - j * b + b - 1, b - 1) for j in range(b + 1) if s - j * b >= 0) / b ** b
    pred = (b - 1) * Ub
    p = hits / nsamp; se = math.sqrt(p * (1 - p) / nsamp)
    print(f"b={b}: |I_b|={hi-lo}, #R={len(R)}, |A_b|={tot}, samples={nsamp}, lattice violations={badlat}, "
          f"freq={p:.5f}+-{se:.5f}, (b-1)U_b(c_b)={pred:.5f}, ratio={p/pred:.4f}+-{se/pred:.4f}, "
          f"mean(Sigma-c_b)/(b-1)={sh/nsamp/(b-1):+.3f}")
