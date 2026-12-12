"""PUSH24/III: model numbers for conjecture 3 on the family B = {2^k : 4 not| k} (exact |I_b|, |A_b|).
P_model = b! L^L / (L! b^b); split of ln P_model into the exterior (E1) part and the middle part, and of the E1 part
into the 2L letters the two prescription trees can reach (low s and top L-s digits of n -> 2L letters) and the rest.
Run: nice -n 19 timeout 300 python3 -I model_numbers.py
"""
import math


def ndig(x, b):
    c = 0
    while x:
        x //= b; c += 1
    return c


def I_range(b):
    L = (b + 3) // 5
    # lengths via exact comparisons: len(x) = number of digits
    def f(n):
        return ndig(n * n, b) + ndig(n ** 3, b)
    def first(pred, a, c):
        while a < c:
            m = (a + c) // 2
            if pred(m): c = m
            else: a = m + 1
        return a
    lo, hi = b ** (L - 1), b ** L
    return L, first(lambda n: f(n) >= b, lo, hi + 1), first(lambda n: f(n) > b, lo, hi + 1)


def A_count(b, n0, n1):
    m = b - 1; target = b * (b - 1) // 2; A = 0; R = 0
    for r in range(m):
        if (r * r + r ** 3 - target) % m == 0:
            R += 1
            first = n0 + ((r - n0) % m)
            if first < n1:
                A += (n1 - 1 - first) // m + 1
    return A, R


print("   b    L   ln|A_b|   |R|  lnP_model  lnP+0.8b  ln E[count]  ln(e^-0.85b|A|)  margin=ln(E[count]/bound)")
for k in (3, 5, 6, 7, 9, 10, 11):
    b = 2 ** k
    L, n0, n1 = I_range(b)
    A, R = A_count(b, n0, n1)
    lp = math.lgamma(b + 1) + L * math.log(L) - math.lgamma(L + 1) - b * math.log(b)
    lA = math.log(A)
    print("%5d %4d %9.2f %5d %10.3f %8.3f %11.3f %14.3f %10.3f" % (b, L, lA, R, lp, lp + 0.8 * b, lA + lp, lA - 0.85 * b, lp + 0.85 * b))

print()
print("leading-order exponents (per b): integral_0^c ln(1-x) dx = -(1-c)ln(1-c) - c")
F = lambda c: -(1 - c) * math.log(1 - c) - c
print("  E1 (4L = 0.8b exterior letters distinct):      %.4f" % F(0.8))
print("    letters the two trees can reach (2L = 0.4b): %.4f" % F(0.4))
print("    the other 2L exterior letters:              %.4f" % (F(0.8) - F(0.4)))
print("  middle in leftover (L letters, density 1/5):  %.4f" % (0.2 * math.log(0.2)))
print("  total:                                          %.4f" % (F(0.8) + 0.2 * math.log(0.2)))
print("  low tree alone, s = L/2 (2s = 0.2b letters):   %.4f   D4.10 floor at s = b/10: %.4f" % (F(0.2), 0.1 * F(1 - 1e-12)))
print("  fixing the leftover set to one set (C(b,L)):   %.4f" % -(-(0.2 * math.log(0.2) + 0.8 * math.log(0.8))))
