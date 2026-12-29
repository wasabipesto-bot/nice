"""Referee B: is 2(i+1) <= b implied by the coarse hypotheses? (every bin at most floor(p/2) of the 2j frozen
letters, so 2j <= R*floor(p/2); 3(floor(p/2) + 2(n+1)) <= 2p). Exhaustive over p <= 400, R <= 40."""
bad = 0
cases = 0
for p in range(1, 401):
    for R in range(1, 41):
        for n in range(0, p):
            if 3 * (p // 2 + 2 * (n + 1)) > 2 * p:
                break
            jmax = (R * (p // 2)) // 2
            cases += 1
            if 2 * (jmax + n + 1) > p * R:
                bad += 1
print("cases", cases, "violations", bad)
