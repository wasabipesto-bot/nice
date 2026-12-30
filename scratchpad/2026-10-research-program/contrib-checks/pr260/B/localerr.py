"""Room in local_error: sup over |a|,|u| <= 1 of |e^a(e^u-1)-u| / ((4|a|+|u|)|u|), float grid (illustration only)."""
from math import exp
best = (0, None)
N = 400
for i in range(-N, N + 1):
    a = i / N
    for k in range(-N, N + 1):
        u = k / N
        if u == 0:
            continue
        r = abs(exp(a) * (exp(u) - 1) - u) / ((4 * abs(a) + abs(u)) * abs(u))
        if r > best[0]:
            best = (r, (a, u))
print("sup ratio on the grid", round(best[0], 4), "at (a, u) =", best[1])
