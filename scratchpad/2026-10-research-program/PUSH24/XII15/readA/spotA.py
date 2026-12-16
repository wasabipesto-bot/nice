# direct-digit spot check of collisions found from the digit formulas (high end)
import sys
def dig(num, den, b, p):  # digit p>=1 after the point of num/den in base b
    return b * (pow(b, p - 1, den) * num % den) // den
for m, x in [(1000000143, 666666761), (3000000141, 2000000093), (150000075, 100000049)]:
    b = m + 1; X = x**3; s = x*x % m; q2 = x*x // m; si = pow(s, -1, m); E = -(-m // 10)
    for k in range(2, 200000):
        F = X * (k*(k-1)//2 * m*m + k*m + 1)
        D = b * (F % m**3) // m**3
        assert D == dig(X, m**3, b, k + 1)          # cube digit at position k+1 of (x/m)^3
        if D + s == m: continue
        l = (D + s) % b
        if l >= m: continue
        j = (l - q2) * si % m
        if 2 <= j <= E - 3 and dig(x*x, m*m, b, j) == D:
            print(m, x, "collision k", k, "square digit j", j, "value", D, "k/sqrt(2m) %.4f" % (k / (2*m)**0.5)); break
