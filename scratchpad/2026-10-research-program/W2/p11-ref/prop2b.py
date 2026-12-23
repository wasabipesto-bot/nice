# Proposition 2(b) of W2/P11-CEILING.md: build the covering configuration at sigma = (3/2, 3/2, 3)
# on Z/P (P = 3000, so the normalised lengths 3/10, 3/10, 2/5 are integers) and check its data:
# counts, hull (least arc containing the set), and the maximal density over all arcs of each length >= w.
P = 3000
A0 = range(0, 900); A2 = range(900, 1800); S = set(range(1800, 3000))
T0 = {x for x in A0 if x % 3 != 2}
T2 = {x for x in A2 if (x - 900) % 3 != 2}
T1 = {x for x in list(A0) + list(A2) if x % 3 == 2}

def hull(T):
    # least arc length containing T on Z/P = P - (largest gap of the complement between consecutive points)
    xs = sorted(T); gaps = [(xs[(i + 1) % len(xs)] - xs[i]) % P for i in range(len(xs))]
    return P - max(gaps) + 1

def maxdens(T, w):
    ind = [1 if x in T else 0 for x in range(P)] * 2
    best = 0.0
    for ln in range(w, P + 1, 7):
        cur = sum(ind[:ln]); mx = cur
        for st in range(1, P):
            cur += ind[st + ln - 1] - ind[st - 1]
            if cur > mx: mx = cur
        best = max(best, mx / ln)
    return best

for name, T, c_exp, h_exp in (("S", S, 2 / 5, 2 / 5), ("T0", T0, 1 / 5, 3 / 10), ("T2", T2, 1 / 5, 3 / 10), ("T1", T1, 1 / 5, 3 / 5)):
    print(name, "count/P", len(T) / P, "(expected", c_exp, ") hull/P", hull(T) / P, "(expected <=", h_exp, ")",
          "max density over arcs of length >= 30:", round(maxdens(T, 30), 4))
print("union/P", len(S | T0 | T1 | T2) / P)
