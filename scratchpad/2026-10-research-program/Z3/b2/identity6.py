"""Z-B2: random exact check of the integer identities in Appendix A, section 4 of the companion.

Given integers k, l, a, h, d, T, B, N and the definitions
  2 T h d = r N + x,  s arbitrary,
  z  = h (6 k T^2 d + 2 a T^2) + 3 l B r - s T N,
  s' = s T - 3 k T r,
check (i) z = 3 k T x + 2 a T^2 h + 3 l B r - s' N  and
      (ii) h (6 k T^2 d + 2 a T^2) = r (3 k T N - 3 l B) + s' N + z,
and (iii) that multiplying the second condition of (5) by T/N and substituting 2Thd = rN + x into the l-term gives
      (T/N)[6(kTN + lB) h d + 2 a T h N - s N^2] = z + 3 l B x / N   (exact rational identity),
so |z| <= T W + 3|l| B |x| / N when the bracket is at most W N in modulus.
"""
import random
from fractions import Fraction as Fr

random.seed(20261223)
for _ in range(20000):
    T = random.randint(1, 50); B = random.randint(1, 10 ** 6); N = random.randint(1, 10 ** 9)
    k, l, a = (random.randint(-10 ** 6, 10 ** 6) for _ in range(3))
    h = random.randint(1, 10 ** 6); d = random.randint(-10 ** 9, 10 ** 9); s = random.randint(-10 ** 9, 10 ** 9)
    r, x = divmod(2 * T * h * d, N)
    z = h * (6 * k * T * T * d + 2 * a * T * T) + 3 * l * B * r - s * T * N
    sp = s * T - 3 * k * T * r
    assert z == 3 * k * T * x + 2 * a * T * T * h + 3 * l * B * r - sp * N
    assert h * (6 * k * T * T * d + 2 * a * T * T) == r * (3 * k * T * N - 3 * l * B) + sp * N + z
    lhs = Fr(T, N) * (6 * (k * T * N + l * B) * h * d + 2 * a * T * h * N - s * N * N)
    assert lhs == z + Fr(3 * l * B * x, N)
print("identities (i)-(iii) hold on 20000 random integer tuples")
