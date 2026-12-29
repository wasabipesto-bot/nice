# Referee B, PR 234: the numbers quoted in the notes' §4 (full words, empty (C,s), naive offset errors),
# recomputed from the definitions with my own code (not from check.py). Exact integers, standard library.
CASES = [(2, 1, 0), (2, 5, 1), (3, 4, 2), (5, 6, 2), (4, 3, 3), (2, 3, 5), (5, 2, 4), (7, 2, 4), (3, 2, 7)]
tot_full = tot_empty = tot_naive = 0
for p, R, n in CASES:
    b = p * R; T = b**n; M0 = R**n; M1 = R**(n + 1)
    assert R * T <= 2_000_000
    full = b**(n + 1)
    empty = naive = 0
    for C in range(M1):
        seen = [0] * R
        for w in range(C % M0, T, M0):
            s = next(s for s in range(R) if (w + T * s - C) % M1 == 0)
            seen[s] += 1
            if (C // M0) % R != s:
                naive += 1
        empty += sum(1 for c in seen if c == 0)
    print((p, R, n), "full", full, "empty (C,s)", empty, "naive offset errors per (C,w)", naive)
    tot_full += full; tot_empty += empty; tot_naive += naive
print("totals", tot_full, tot_empty, tot_naive, "| notes: 2,413,662 / 75 / 351,890")
