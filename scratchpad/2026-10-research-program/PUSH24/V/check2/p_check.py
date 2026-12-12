# L* of PROOF.md section 0.3: least L with (L + c)^447 <= 2^L, c = 5 + R0 + 15*ceil(sqrt j); exact integers.
# Also: monotonicity from L*, and the claimed R0 values at b = 2^6000, 2^10000.
import math
def Lstar(c):
    L = 645
    while (L + c) ** 447 > 2 ** L:
        L += 1
    # verify monotone for the next 2000 values (Lemma 4.1 (g) proves it in general)
    assert all((M + c) ** 447 <= 2 ** M for M in range(L, L + 2000))
    return L
for R0, j in [(1, 0), (1, 1), (12, 0), (12, 1), (100, 0), (1, 100)]:
    c = 5 + R0 + 15 * math.isqrt(j - 1) + 15 if j > 0 else 5 + R0
    print("R0=%d j=%d c=%d L*=%d" % (R0, j, c, Lstar(c)))
for e in (6000, 10000):
    # largest R0 with (e + 5 + R0)^447 <= 2^e
    lo = 0
    r = int(2 ** (e / 447)) - e - 5 + 2
    while (e + 5 + r) ** 447 > 2 ** e:
        r -= 1
    print("b=2^%d: max R0 (j=0) = %d" % (e, r))
