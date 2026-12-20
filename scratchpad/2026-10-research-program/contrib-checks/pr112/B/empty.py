# Referee B, PR 112: exact empty cases of I_b, its classes mod b-1, and the sieve A_b, for 2 <= b <= BMAX.
# Own code. I_b = {n >= 1 : len_b(n^2) + len_b(n^3) = b}; total(n) is nondecreasing in n, so I_b = [lo, hi)
# with lo = min{n : total(n) >= b}, hi = min{n : total(n) >= b+1} (I_b empty iff total(lo) != b).
import sys

def blen(m, b):
    # number of base-b digits of m >= 1, exact
    # exact: grow powers
    p, l = 1, 0
    while p <= m:
        p *= b
        l += 1
    return l

def total(n, b):
    return blen(n * n, b) + blen(n * n * n, b)

def first_at_least(b, target):
    # smallest n >= 1 with total(n) >= target (total is nondecreasing, unbounded)
    lo, hi = 1, 2
    while total(hi, b) < target:
        hi *= 2
    if total(lo, b) >= target:
        return lo
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if total(mid, b) >= target:
            hi = mid
        else:
            lo = mid
    return hi

BMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 400
anom = []
rows = 0
for b in range(2, BMAX + 1):
    lo = first_at_least(b, b)
    hi = first_at_least(b, b + 1)
    size = hi - lo if total(lo, b) == b else 0
    Q = b - 1
    tgt = (b * (b - 1) // 2) % Q if Q > 1 else 0
    R = [r for r in range(Q)] if Q == 1 else [r for r in range(Q) if (r * r * (r + 1)) % Q == tgt]
    if size == 0:
        hit = set()
    elif size >= Q:
        hit = set(range(Q))
    else:
        hit = set(n % Q for n in range(lo, hi))
    sieve_nonempty = any(r in hit for r in R)
    pred_I_empty = (b % 5 == 1)
    pred_sieve_empty = pred_I_empty or (b % 4 == 3)
    rows += 1
    if (size == 0) != pred_I_empty:
        anom.append((b, "I_b empty" if size == 0 else "I_b nonempty", "pred", pred_I_empty, "size", size))
    if (not sieve_nonempty) != pred_sieve_empty:
        anom.append((b, "sieve empty=" + str(not sieve_nonempty), "pred", pred_sieve_empty, "size", size,
                     "classes hit", len(hit), "of", Q, "R", R))
    if size > 0 and len(hit) < Q:
        anom.append((b, "not all classes hit", len(hit), "of", Q, "size", size,
                     "sieve classes hit", sorted(set(R) & hit), "R", R))
    if b <= 40:
        print("b", b, "I_b=[%d,%d)" % (lo, hi) if size else "I_b empty", "size", size, "|R|", len(R),
              "classes hit", len(hit), "sieve nonempty", sieve_nonempty)
print("rows", rows)
for a in anom:
    print("ANOMALY", *a)
print("anomalies", len(anom))
