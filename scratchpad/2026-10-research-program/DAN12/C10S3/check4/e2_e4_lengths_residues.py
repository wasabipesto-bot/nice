# E2: (S) in exact integers: [1,m] kappa0=1; sub-intervals with M = ceil(m2/b) (least allowed) kappa0=4.
#     Falsified if any m^3 < b^(w-1), or ceil(m2/b)^3 < b^(w-4).  Also report sharpness (is kappa0=3 enough?).
# E4: residue count: (b-1)nu_I(s) in R(s)[1-eta, 1+eta], eta=(b-1)/M, and eta < b^(1-(w-k0)/3) i.e. eta^3 < b^(3-w+k0)
#     (exact: ((b-1)/M)^3 < b^(3-w+k0)  <=>  (b-1)^3 * b^(w-k0) < M^3 * b^3). Falsified by any violation.
from fractions import Fraction
import random

def icbrt(N):  # floor cube root by Newton
    if N < 2: return N
    x = 1 << ((N.bit_length()+2)//3 + 1)
    while True:
        y = (2*x + N//(x*x))//3
        if y >= x: break
        x = y
    while x**3 > N: x -= 1
    while (x+1)**3 <= N: x += 1
    return x

def ndig(N, b):
    k = 0; p = 1
    while p <= N: p *= b; k += 1
    return k

random.seed(4)
bases = [3,5,7,8,9,16,25,27,49,64,67,81,125,127,128,243,257,343,1021,3**20,65537,2**61-1]
nS = nfail1 = nfail4 = 0; sharp3_fail = 0; minratio1 = minratio4 = None
for b in bases:
    for w in range(2, 61):
        lo = icbrt(b**(w-1));
        if lo**3 < b**(w-1): lo += 1          # least m with m^3 >= b^(w-1)
        hi = icbrt(b**w - 1)                   # greatest m with m^3 < b^w
        if lo > hi: continue
        cand = {lo, lo+1, hi, hi-1, (lo+hi)//2} | {random.randint(lo, hi) for _ in range(3)}
        for m in cand:
            if not (lo <= m <= hi): continue
            assert ndig(m**3, b) == w
            nS += 1
            if m**3 < b**(w-1): nfail1 += 1
            M = -(-m // b)
            if M**3 < b**(w-4): nfail4 += 1
            if M**3 < b**(w-3): sharp3_fail += 1
            r1 = Fraction(m**3, b**(w-1)); r4 = Fraction(M**3, b**(w-4)) if w >= 4 else None
            minratio1 = r1 if minratio1 is None else min(minratio1, r1)
            if r4 is not None: minratio4 = r4 if minratio4 is None else min(minratio4, r4)
print(f"E2: {nS} (b,m) cases; [1,m] kappa0=1 failures {nfail1}; M=ceil(m2/b) kappa0=4 failures {nfail4}; "
      f"kappa0=3 would fail in {sharp3_fail}; min m^3/b^(w-1)={float(minratio1):.6f}; min M^3/b^(w-4)={float(minratio4):.6f}")

# E4
def residue_check(b, m1, m2, k0):
    w = ndig(m2**3, b); M = m2 - m1
    cnt = [0]*(b-1)
    # count n in (m1, m2] per class mod b-1 arithmetically
    for c in range(b-1):
        # number of n in [m1+1, m2] with n = c mod (b-1)
        cnt[c] = (m2 - c)//(b-1) - (m1 - c)//(b-1)
    assert sum(cnt) == M
    bad = 0; worst = Fraction(0)
    eta = Fraction(b-1, M)
    for s in range(b-1):
        cls = [c for c in range(b-1) if pow(c, 3, b-1) == s % (b-1)]
        R = len(cls)
        val = Fraction((b-1)*sum(cnt[c] for c in cls), M)
        if R == 0:
            if val != 0: bad += 1
            continue
        dev = abs(val/R - 1)
        worst = max(worst, dev/eta)
        if not (R*(1-eta) <= val <= R*(1+eta)): bad += 1
    ok_eta = (b-1)**3 * b**(w - k0) < M**3 * b**3 if w - k0 >= 0 else True
    return bad, worst, ok_eta, w

tot = bads = etafail = 0; worst_all = 0
for b in [5,7,8,9,16,27,67,81,125,127,128,343]:
    for w in range(3, 25):
        lo = icbrt(b**(w-1));
        if lo**3 < b**(w-1): lo += 1
        hi = icbrt(b**w-1)
        if lo > hi: continue
        for m in {lo, lo+1, hi, (lo+hi)//2, random.randint(lo, hi)}:
            if m < 1 or m > hi: continue
            ivs = [(0, m, 1)]
            Mmin = -(-m//b)
            ivs.append((m - Mmin, m, 4)); ivs.append((m - max(Mmin, m//2), m, 4))
            for m1, m2, k0 in ivs:
                if m2 - m1 < 1: continue
                bad, worst, ok, ww = residue_check(b, m1, m2, k0)
                tot += 1; bads += bad; etafail += (not ok); worst_all = max(worst_all, worst)
print(f"E4: {tot} intervals; bracket violations {bads}; eta < b^(1-(w-k0)/3) failures {etafail}; "
      f"max |(b-1)nu/R - 1| / eta = {float(worst_all):.4f} (must be < 1)")
