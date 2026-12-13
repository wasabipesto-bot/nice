import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/check2')
from ends import *

# Lemma 1 (a),(b) as stated in PROOF.md vs exact digits, every x for every m <= 400, plus the carry example
mis = 0; n = 0; carry = []; maxcz = 0
for m in range(3, 401):
    b = m + 1
    B = Base(m)
    for x in range(1, m):
        x2 = x * x; q2, s = divmod(x2, m)
        ex = badic_digits(x2, m * m, b, 12)
        maxcz = max(maxcz, B.low_square_setup(x)[2])
        if ex[0] != x2 % b:
            mis += 1
        for k in range(1, 12):
            N = ((k + 1) * s - q2 - 1) % m
            y = N + (1 if N >= s else 0)
            if k == 1 and x2 % b == 0:
                y = (y + 1) % b
                carry.append((b, x))
            n += 1
            if y != ex[k]:
                mis += 1
            l = (k * s - q2 - 1) % m
            if (k >= 2 or x2 % b) and (ex[k] - (s + 1) - l) % b:
                mis += 1
        hx = frac_digits(x2, m * m, b, 12)
        for j in range(1, 13):
            N = (q2 + (j - 1) * s) % m
            y = N + (1 if N + s >= m else 0)
            if s == 0:
                y = N
            n += 1
            if y != hx[j - 1]:
                mis += 1
            if (hx[j - 1] - (-s) - (q2 + j * s) % m) % b:
                mis += 1
print("Lemma 1(a,b) exact, m <= 400:", n, "digits, mismatches", mis, "carry cases", len(carry), "max carry zone", maxcz)
# carry example
b, m, x = 9, 8, 3
print("example b=9 x=3: x^2/m^2 digits", badic_digits(9, 64, 9, 6), " -rho digits", badic_digits(9 - 64, 64, 9, 6))
x2 = 9; q2, s = divmod(x2, m)
N1 = (2 * s - q2 - 1) % m
print(" s, q2 =", s, q2, " uncorrected y1 =", N1 + (N1 >= s), " l_1 =", (s - q2 - 1) % m, " A + l_1 mod b =", (s + 1 + (s - q2 - 1) % m) % b)
