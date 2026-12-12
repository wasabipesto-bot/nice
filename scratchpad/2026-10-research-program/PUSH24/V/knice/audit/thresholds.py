# Least b with GV(b,R0,j)^447 <= b, GV = floor(log2 b) + 5 + R0 + 15*ceil(sqrt j)  (Theorem V)
# and least b with (floor(log2 b) + 17)^447 <= b  (Theorem R); exact integer arithmetic.
import math
def ceil_sqrt(j):
    r = math.isqrt(j); return r if r * r == j else r + 1
def least(c):   # least b with (floor(log2 b) + c)^447 <= b
    for L in range(1, 100000):
        lo, hi = 2 ** L, 2 ** (L + 1) - 1
        t = (L + c) ** 447
        if t <= hi:
            return max(lo, t), L
for R0, j in [(1, 0), (1, 1), (1, 4), (1, 100), (2, 0), (10, 0), (100, 0)]:
    c = 5 + R0 + 15 * ceil_sqrt(j)
    b, L = least(c)
    print(f"Theorem V R0={R0} j={j}: G = floor(log2 b)+{c}; least b = {'2^%d' % L if b == 2**L else '(%d)^447' % (L + c)}, floor(log2 b) = {L}, log2 b = {math.log2(b) if b < 2**1000 else L + math.log2(b / 2**L if False else (b >> (L - 50)) / 2**50):.4f}")
b, L = least(17)
print(f"Theorem R: least b with (floor(log2 b)+17)^447 <= b: floor(log2 b) = {L}, b = {'2^%d' % L if b == 2**L else '(%d)^447' % (L + 17)}")
# 2^5562 - 1 satisfies the R0=1, j=0 hypothesis?
print("5567^447 <= 2^5562-1:", 5567 ** 447 <= 2 ** 5562 - 1, "; 5567^447 >= 2^5561:", 5567 ** 447 >= 2 ** 5561)
# Theorem V for J = all digits: the hypothesis (log2 b + 5 + R0 + 15 ceil(sqrt b))^447 <= b never holds; spot check
print("J = all digits, b up to 10^6 (sampled):", any((int(math.log2(b)) + 6 + 15 * ceil_sqrt(b)) ** 447 <= b for b in range(1, 10**6, 997)))
# the largest j allowed at a given b: 225 j <= b is forced; at b = 2^20000, R0 = 1
L = 20000
jmax = 0
for s in range(1, 10**6):
    if (L + 6 + 15 * s) ** 447 > 2 ** L: break
    jmax = s * s
print(f"b = 2^{L}, R0 = 1: largest j allowed = {jmax} (b^(1/447) = 2^{L/447:.2f} = {2**(L/447):.1f})")
