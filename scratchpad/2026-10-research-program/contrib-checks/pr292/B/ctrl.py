"""Referee B, PR 292: recount of the notes' control figures (528 comparisons, 176 uneven, 164 changed by
equal weights) from the parameter list the notes and check.py describe (read, not run): R = 13/2, L = 0..3,
M in {1,3,5}, N in {8M, 10M+1/3}, shifts {0, -7/5, 1/2, 64/3}, the test family of each L rotated over the M
intervals by every offset. Only counts and constant coefficients enter; exact rationals except 1/sqrt 8,
whose sign pattern is all that matters (constant coefficient i/sqrt 8 is nonzero)."""
from fractions import Fraction as Fr
from math import ceil

S8 = "i/sqrt8"
def consts(L):           # constant coefficients of the notes' family, in order
    c = [0, Fr(3, 5) - 1j * Fr(4, 5)]
    if L: c += [0, 0, 0, (1 + 1j) / 8]
    if L >= 2: c += [1j / 8 ** 0.5]
    return c

cases = uneven = sens = 0
for L in range(4):
    fam = consts(L)
    for M in (1, 3, 5):
        for N in (Fr(8 * M), 10 * M + Fr(1, 3)):
            for xi in (Fr(0), Fr(-7, 5), Fr(1, 2), Fr(64, 3)):
                w = Fr(1, 4 * M)
                cnt = [ceil(N * (Fr(1, 2) + (i + 1) * w) - xi) - ceil(N * (Fr(1, 2) + i * w) - xi) for i in range(M)]
                n = sum(cnt)
                for off in range(len(fam)):
                    a = [fam[(i + off) % len(fam)] for i in range(M)]
                    tw = sum(complex(Fr(cnt[i], n)) * a[i] for i in range(M))
                    te = sum(a) / M
                    cases += 1
                    uneven += len(set(cnt)) > 1
                    sens += abs(tw - te) > 1e-10
print("comparisons", cases, "uneven", uneven, "changed by equal weights", sens)
