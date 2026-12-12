"""X9: the assembly steps of section 9 on a real root (base 8): choose V so that l(n^2)+l(n^3) = kb, choose H_c from a
feasibility residue r, check on real digits that v = k1 - N(n) lies in Lambda (sum 0, first moment 0 mod p),
decompose v into the d_c (Lemma 2.7), then realise the correction with the switches of Definition 6.1 IN THE COUNT
FORMULA ONLY (the real integer has ~1e16+ digits), and confirm N = k 1 for that (astronomically large) root by
Lemma 1.2 when the needed number of switches is small.  Also: the set of kb reachable by
5(m+1)V + 5T + 5j + lambda (section 9) in a window."""
import sys, os, time, itertools, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from cb import *
from x2_root import build

t0 = time.time()
b, q, M0 = 8, 3, 1
p, d, _, _ = params(b)
I = build(b, q, M0, "ord", seed=31, r_res=0)
P, w, T, V, m = I["P"], I["w"], I["T"], I["V"], I["m"]
A = I["Atop"]
la = len(digits(A * A, b)) + len(digits(A ** 3, b))
# adjust V (multiple of P) so that the total length is divisible by b
for extra in range(0, 50):
    V2 = V + extra * P
    L = 5 * (m + 1) * V2 + 5 * T + la
    if L % b == 0:
        break
k = L // b
tgt = (k * (b * (b - 1) // 2)) % p
rs = [r for r in range(p) if (r * r + r ** 3) % p == tgt]
I = build(b, q, M0, "ord", seed=31, r_res=rs[0], xs_override=I["xs"], V_override=V2)
nv = pval(I["n"], b)
c2, l2 = counts(nv * nv, b); c3, l3 = counts(nv ** 3, b)
N = [x + y for x, y in zip(c2, c3)]
assert l2 + l3 == k * b, "length"
v = [k - x for x in N]
assert sum(v) == 0 and sum(c * x for c, x in enumerate(v)) % p == 0, "v not in Lambda"
assert (nv * nv + nv ** 3 - sum(c * x for c, x in enumerate(N))) % p == 0  # Lemma 0.1(c)
ap = -sum(c * x for c, x in enumerate(v)) // p
Dv = [dvec(b, c) for c in range(1, p + 1)]
vp = [x - ap * y for x, y in zip(v, Dv[p - 1])]
a = [sum(vp[c] for c in range(i + 1, b)) for i in range(1, p)] + [ap]
assert [sum(a[c] * Dv[c][kk] for c in range(p)) for kk in range(b)] == v
print(f"X9a real root b=8 q={q} m={m} V={V2}: l(n^2)+l(n^3) = {l2+l3} = k b with k = {k}; residue r = {rs[0]} "
      f"(r^2+r^3 = k b(b-1)/2 mod p); v = k1 - N = {v} lies in Lambda; v = sum a_c d_c with a = {a}  "
      f"(|a| <= (p+1)(p+2)|v|: {max(map(abs,a)) <= (p+1)*(p+2)*max(map(abs,v))})  ({time.time()-t0:.0f}s)", flush=True)

# reachable kb (section 9 shape) in a window, toy parameters
mm, PP, TT, jmax = 8, 3, 7, 2 + 9 * 3
reach = set()
for V_ in range(0, 400, PP):
    for j in range(3, jmax + 1):
        for lam in (2, 3, 4, 5):
            reach.add(5 * (mm + 1) * V_ + 5 * TT + 5 * j + lam)
lo = 5 * (mm + 1) * 200
win = range(lo, lo + 2000)
miss = [x for x in win if x % 5 != 1 and x not in reach]
print(f"X9b section-9 length shape 5(m+1)V+5T+5j+lambda (m={mm}, P={PP}, T={TT}, j<=2+(m+1)P): every L = 2,3,4,0 mod 5 in "
      f"[{lo},{lo+2000}) reachable: {not miss}; L = 1 mod 5 never reachable: {all(x % 5 != 1 for x in reach)}")
