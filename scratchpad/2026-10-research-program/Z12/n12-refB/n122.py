# Referee B, N12: test Lemma N12.2 (low start at b = p*q) at small b, k = 1 and k = 2.
# W_k(n) = digits 0..k-1 of n^2 and n^3 (base b); good iff the 2k entries are pairwise distinct and none in F.
# Claimed: b*f_k <= b^k*(3(p+q) + 2*startCost(k,m)), f_k = #{n<b^k: n mod b irregular or W_k(n) not good}.
# Repaired (referee): 3*startCost in place of 2*startCost. F chosen greedily to maximise the k=1 count.
def digits(x, b, k): return [(x // b**i) % b for i in range(k)]
def W(n, b, k): return digits(n*n, b, k) + digits(n**3, b, k)
def sc(k, m): return 2*k*k + k + (2*k + 3)*m
def irregular(x, p, q):
    return any(x % r == 0 or (x - 1) % r == 0 or (3*x - 2) % r == 0 for r in (p, q))
def fk(b, p, q, k, F):
    Fs = set(F); c = 0
    for n in range(b**k):
        if irregular(n % b, p, q): c += 1; continue
        w = W(n, b, k)
        if len(set(w)) < len(w) or any(v in Fs for v in w): c += 1
    return c
def greedy_F(b, p, q, m):
    # values ranked by number of regular x0 whose square or cube equals them
    cnt = {}
    for x in range(b):
        if irregular(x, p, q): continue
        for v in {x*x % b, x**3 % b}: cnt[v] = cnt.get(v, 0) + (x*x % b == v) + (x**3 % b == v)
    return [v for v, _ in sorted(cnt.items(), key=lambda t: -t[1])][:m]
out = []
for p, q in [(5, 7), (7, 13), (5, 13), (7, 11), (13, 19)]:
    b = p*q
    for k in (1, 2):
        if b**k > 70000: continue
        for m in (0, 3, 6, 10):
            F = greedy_F(b, p, q, m)
            f = fk(b, p, q, k, F)
            lhs = b*f; claim = b**k*(3*(p+q) + 2*sc(k, m)); rep = b**k*(3*(p+q) + 3*sc(k, m))
            out.append(f"b={b} k={k} m={m} f_k={f} b*f_k={lhs} claimed_bound={claim} {'ok' if lhs<=claim else 'VIOLATED'} repaired_bound={rep} {'ok' if lhs<=rep else 'VIOLATED'}")
# the per-step ingredient: max over regular x0 of fibre sizes (claimed 4 and 9)
for p, q in [(7, 13), (13, 19)]:
    b = p*q
    sq = max(sum(1 for x in range(b) if not irregular(x,p,q) and x*x % b == d) for d in range(b))
    cu = max(sum(1 for x in range(b) if not irregular(x,p,q) and x**3 % b == d) for d in range(b))
    out.append(f"b={b} max regular square fibre={sq} (claim<=4) cube fibre={cu} (claim<=9)")
print("\n".join(out))
