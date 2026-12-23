# table.py: recomputes every family bound of Step 4 and every class sum of Step 5 (report, b = 2q) and of the
# referee's extension (b = 2p^2, Q = p^2, p-special collision term p), and the smallest prime from which all are >= 0.
def bounds(Q, cterm, special, w1, x, y):
    A = (Q + 1) // 2
    ev = 4 - w1; cx = ev if x == 0 else w1; cy = ev if y == 0 else w1
    o = w1 + x + y
    E = cx + cy + ((cterm if special else 1) if x == y else 0)
    if o == 0: a, bb = (6, 12) if special else (6, 10)
    elif o == 1: a, bb = (4, 6) if special else (4, 8)
    elif o in (2, 4): return max(2 * (Q - E) - 2 * A, 0)
    else: return 0
    v = a * (Q - E) - bb * A
    if special and x == y: v = min(v, 0)          # alternative N = 0 (all tau collide)
    return v
def classsum(Q, cterm, special, w1):
    # n00 = n10 =: u, n01 = n11 =: v (theta); the sum is linear: coefficient of u and of v
    cu = bounds(Q, cterm, special, w1, 0, 0) + bounds(Q, cterm, special, w1, 1, 0)
    cv = bounds(Q, cterm, special, w1, 0, 1) + bounds(Q, cterm, special, w1, 1, 1)
    return cu, cv
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n**.5) + 1))
for fam, Qf, cf in (("2q", lambda p: p, lambda p: 0), ("2p^2", lambda p: p*p, lambda p: p)):
    ok_from = None
    for p in [p for p in range(5, 400) if isprime(p)]:
        good = all(min(classsum(Qf(p), cf(p), sp, w)) >= 0 for sp in (0, 1) for w in (0, 1, 2))
        if good and ok_from is None: ok_from = p
        if not good: ok_from = None
    print(fam, "all class sums >= 0 for every prime p >=", ok_from)
    for p in (79, 13):
        print(" ", fam, "p =", p, {(sp, w): classsum(Qf(p), cf(p), sp, w) for sp in (0, 1) for w in (0, 1, 2)})
