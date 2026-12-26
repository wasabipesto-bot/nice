# Referee B, PR 176: direct brute-force average from the definition, to validate qavg.c.
import sys, cmath, math
def ln(x, b):
    k = 0
    while x: x //= b; k += 1
    return k
def avg(b, c):  # c: list of L units/zeros for positions L+j
    L = -(-b // 5); M = b - 1; t = b * (b - 1) // 2 % M
    s = 0; cnt = 0
    for n in range(b ** (L - 1), b ** L):
        if ln(n * n, b) + ln(n ** 3, b) != b: continue
        if n * n * (n + 1) % M != t: continue
        u = n ** 3 // b ** L; ph = 0
        for j in range(L):
            d = u % b; u //= b; ph += c[j] * d * d
        s += cmath.exp(2j * math.pi * (ph % b) / b); cnt += 1
    return abs(s) / cnt, cnt
b = int(sys.argv[1]); c = [int(x) for x in sys.argv[2].split(',')]
print(b, c, *avg(b, c))
