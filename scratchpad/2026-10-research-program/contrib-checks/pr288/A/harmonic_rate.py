# Referee A, PR 288: harmonic bound, the middle-term room, and the record's exponents. Exact rationals
# except where marked (floats, relative error < 1e-12, used only for the reported room ratios).
from fractions import Fraction as F

def depth(n):
    return n.bit_length()          # 0 at 0, 1 + floor(log2 n) otherwise (checked against doubling in partition.py)

# (1) H_m <= depth m for m = 0..1200, exactly; equality cases; and H_(2^j - 1) <= j for j <= 10, block by block.
H = F(0)
eqs, minroom = [], None
for m in range(0, 1201):
    if m > 0:
        H += F(1, m)
    assert H <= depth(m)
    if H == depth(m):
        eqs.append(m)
    if m >= 2:
        r = depth(m) - H
        if minroom is None or r < minroom[0]:
            minroom = (r, m)
print("H_m <= depth m for m=0..1200 exact; equality at m in", eqs,
      "; smallest room for m>=2:", float(minroom[0]), "at m =", minroom[1])
Hs = [F(0)]
for n in range(1, 2 ** 10):
    Hs.append(Hs[-1] + F(1, n))
for j in range(0, 11):
    assert Hs[2 ** j - 1] <= j
    if j >= 1:
        n = 2 ** (j - 1)
        block = Hs[2 * n - 1] - Hs[n - 1]          # 1/n + ... + 1/(2n-1)
        assert block <= 1 and block == sum(F(1, k) for k in range(n, 2 * n))
print("H_(2^j-1) <= j and each block 1/n..1/(2n-1) <= 1 for j = 0..10 exact")
print("H_(2^j-1) values j=1..6:", [str(Hs[2 ** j - 1]) for j in range(1, 7)])

# (2) middle term: exact per-shell sum sum_j 2^j (2^j)^(5/3) against (2^depth - 1) L^(5/3) and 2L * L^(5/3).
worst = 0.0
for L in list(range(1, 4097)):
    d = depth(L)
    exact = sum(2.0 ** j * (2.0 ** j) ** (5 / 3) for j in range(d))
    stated = (2 ** d - 1) * L ** (5 / 3)
    upper = 2 * L * L ** (5 / 3)
    assert exact <= stated <= upper
    worst = max(worst, stated / exact)
print("middle term, L=1..4096: (2^d-1)L^(5/3) / sum_j 2^(8j/3) at most %.4f; vs 2L^(8/3) the loss is at most %.4f"
      % (worst, max((2 * L * L ** (5 / 3)) / sum(2.0 ** j * (2.0 ** j) ** (5 / 3) for j in range(depth(L)))
                    for L in range(1, 4097))))
# first and third terms: sum_j 2^j = 2^d - 1 exactly (no loss); stated bound 2L: loss (2L)/(2^d-1) <= 2L/L = 2 (L>0)
print("first/third terms: loss 2L/(2^d-1) at most", max(F(2 * L, 2 ** depth(L) - 1) for L in range(1, 4097)))

# (3) the record's exponents of b over i with K = 2D, D = b^(m+g i), w = b^(-m-3g i), R = b^(i-m), m = c i
def exps(c, g):
    e1 = (c + g) + 2 * (c + 3 * g) - (1 - c)                       # K / (w^2 R)
    e2 = F(8, 3) * (c + g) + (c + 3 * g) - 2 * (1 - c)             # K^(8/3) / (w R^2)
    e3 = (c + g) + (c + 3 * g) - F(2, 3) * (1 - c)                 # K / (w R^(2/3))
    return e1, e2, e3
c, g = F(1, 5), F(1, 10000)
e = exps(c, g)
assert e == (4 * c - 1 + 7 * g, (17 * c - 6) / 3 + 17 * g / 3, (8 * c - 2) / 3 + 4 * g)
bad = tot = 0
for cn in range(1, 250):
    for gn in range(1, 200):
        c = F(cn, 1000); g = F(gn, 100000)
        if 100 * g < min(c, 1 - 4 * c):
            tot += 1
            if not all(x < -20 * g for x in exps(c, g)):
                bad += 1
print("record exponents reproduce 4c-1+7g, (17c-6)/3+17g/3, (8c-2)/3+4g; all < -20g on the rational grid"
      " c=k/1000 (k<250), g=n/100000 (n<200) with 100g<min(c,1-4c): points =", tot, "failures =", bad)
