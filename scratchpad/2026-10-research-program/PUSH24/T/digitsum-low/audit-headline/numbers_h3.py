"""HeadlineBest (gap H1): exact checks. ln 2 bracketed by the series sum 1/(j 2^j) + tail, rounded outward."""
from fractions import Fraction as F
import math
N = 260
lo = sum(F(1, j * 2**j) for j in range(1, N + 1)); hi = lo + F(1, (N + 1) * 2**N)
lo = F(math.floor(lo * 10**12), 10**12); hi = F(math.ceil(hi * 10**12), 10**12)  # outward-rounded, still rigorous
LOW = {2: (3, 2, 13, 4), 3: (25, 10, 39, 14), 4: (117, 42, 141, 50)}
def holds(n, k, g):   # (n ln2 + 4)^(kg) <= 2^(n(k-1)), proved with the upper bound of ln 2
    u = n * hi + 4
    return u.numerator**(k*g) <= 2**(n*(k-1)) * u.denominator**(k*g)
def fails_all_k(n, g):  # g ln(x+4) >= x with x = n ln2 (lower bound) => hK fails for every k >= 2
    l = n * lo + 4
    return l.numerator**g >= 2**n * l.denominator**g
def D1(e, f, k, L, lam=1, a1=0, kap=1, A=1):
    k2 = (k + 1) // L + 1
    m = 2*(a1+kap+2*A+2*k2+7)
    K1 = e*k*m + a1 + 1; K2 = f*k*m + kap + 1
    Y = 2*(k-1)*m + a1 + kap + 2*A + 4
    return math.ceil(lam*K1) + 2*K1 + K2 + A + Y + 2
for d, n, k, c, p, q in ((2, 28, 40, F(2341,100), 20, 91), (3, 166, 332, F(11907,100), 48, 331), (4, 848, 1272, F(592), 138, 1271)):
    a, e, cc, f = LOW[d]; g = e + f
    print(f"d={d} g={g}: hK at 2^{n}, k={k}: {holds(n, k, g)}; at 2^{n-1} fails for every k: {fails_all_k(n-1, g)}; "
          f"(2^{n} itself is not a k-independent fail: {not fails_all_k(n, g)})")
    # least k at 2^n
    xf = n*math.log(2); kk = math.ceil(xf/(xf - g*math.log(xf+4))) - 2
    while not holds(n, kk, g): kk += 1
    print(f"   least k at 2^{n} (exact at k and k-1): {kk}")
    # Lean's numerals
    print(f"   n*ln2+4 <= {float(c)}: {n*hi+4 <= c} (value {float(n*hi+4):.5f}); {c}^{p} <= 2^{q}: {c.numerator**p <= 2**q * c.denominator**p}; "
          f"p*n = k*g: {p*n == k*g}, q = k-1: {q == k-1}")
    print(f"   separate 5*2^{2*a+cc+4} <= 2^{n}: {5*2**(2*a+cc+4) <= 2**n}; hK_mono side kg <= (k-1)(n ln2+4): {k*g <= (k-1)*(n*lo+4)}")
    print(f"   D (a'=0, A=1, b=2^{n}, lambda=1): k={k}: {D1(e, f, k, n)}; k=4 at its own threshold: see AUDIT-HEADLINE")
    # the limit: root of g ln(x+4) = x, in bits
    x = 3*g
    for _ in range(200): x = g*math.log(x+4)
    print(f"   limit k->inf: ln b > {x:.4f}, b > 2^{x/math.log(2):.3f}")
print("k=4 D at 2^40, 2^237, 2^1190:", D1(2,4,4,40), D1(10,14,4,237), D1(42,50,4,1190))
