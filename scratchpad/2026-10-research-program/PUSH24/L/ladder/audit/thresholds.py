# Independent recomputation of the hypothesis (m(log2 b + 5))^447 <= b of mainJ/theoremJ_A
# and of the error factor 2 m (4D)^2 / b, D = (84*(m+4)*447 + 2)(log2 b + 1).
import math
def G(b, m): return m * (b.bit_length() - 1 + 5)
def D(b, m): return (84 * (m + 4) * 447 + 2) * (b.bit_length())
for m in (2, 3, 4, 6, 10):
    # smallest L such that some b with floor(log2 b) = L satisfies G^447 <= b
    L = 1
    while (m * (L + 5)) ** 447 >= 2 ** (L + 1):
        L += 1
    bmin = max(2 ** L, (m * (L + 5)) ** 447)
    # smallest b >= bmin, in [2^L, 2^(L+1)), with m | b, 2 | b, b % 5 != 1
    b = bmin
    while not (b % m == 0 and b % 2 == 0 and b % 5 != 1):
        b += 1
    assert b < 2 ** (L + 1) and G(b, m) ** 447 <= b
    lerr = math.log2(2 * m * (4 * D(b, m)) ** 2) - math.log2(b)
    lowc = math.factorial(m) / (2 * m ** m)
    print(f"m={m}: smallest L={L}, smallest admissible b ~ 2^{math.log2(b):.3f}, "
          f"K1={84*(m+4)*447+2}, D={D(b,m)}, error factor 2m(4D)^2/b ~ 2^{lerr:.1f}, "
          f"m!/(2m^m)={lowc:.4g}")
# concrete witnesses used in Audit.lean
for (b, m) in ((2 ** 6101, 2), (3 * 2 ** 6400, 3), (2 ** 6700, 4)):
    print(m, b.bit_length() - 1, G(b, m), G(b, m) ** 447 <= b, b % m, b % 2, b % 5)
print("37548 =", 84 * 447)
