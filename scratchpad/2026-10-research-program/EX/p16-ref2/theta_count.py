# Second referee of P16: direct counts for the paper's line 182 and Lemma Theta (b = 2^k).
# (1) Pr(n^3 = 0 mod b) against 2^-ceil(k/3), and the bound b^(-1/2) the paper's line 182 asserts for any forbidden label.
# (2) max over labels x of Pr(units digit of n^j = x), j = 2, 3, times b^(1/j), against Lemma Theta's constant 4.
# (3) units collision Pr(u^2 = u^3 mod b) against the paper's 1/b + 1/sqrt(b) (the collision part, which P16 uses).
# (4) i = 1: max_x Pr(digit_1(n^j) = x) for n uniform mod b^2, against Lemma Theta (4 b^(-1/3) + O(b^(-1/2))).
import math
from collections import Counter

print("(1)-(3) units digit, b = 2^k")
print(" k     b   Pr(n^3=0)  2^-ceil(k/3)  b^-1/2   max_x Pr(u^3=x)*b^(1/3)  max_x Pr(u^2=x)*b^(1/2)  Pr(u^2=u^3)  1/b+1/sqrt(b)")
for k in range(3, 21):
    b = 1 << k
    c3 = Counter(pow(u, 3, b) for u in range(b))
    c2 = Counter(u * u % b for u in range(b))
    coll = sum(1 for u in range(b) if (u * u - u * u * u) % b == 0)
    p0 = c3[0] / b
    print(f"{k:2d} {b:7d}  {p0:.6g}  {2**-math.ceil(k/3):.6g}  {b**-0.5:.6g}  "
          f"{max(c3.values())/b*b**(1/3):.4f}  {max(c2.values())/b*b**0.5:.4f}  {coll/b:.6g}  {1/b+b**-0.5:.6g}")
    assert c3[0] == b >> math.ceil(k / 3)

print("(4) digit index 1, n uniform mod b^2")
print(" k    b   max_x Pr(d1(n^2)=x)*b/log2(b)   max_x Pr(d1(n^3)=x)*b^(1/2)")
for k in range(3, 11):
    b = 1 << k
    M = b * b
    c2 = Counter((n * n % M) // b for n in range(M))
    c3 = Counter((n * n * n % M) // b for n in range(M))
    print(f"{k:2d} {b:5d}  {max(c2.values())/M*b/k:.4f}  {max(c3.values())/M*b**0.5:.4f}")
