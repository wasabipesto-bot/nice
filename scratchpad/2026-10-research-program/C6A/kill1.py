# Kill test K1-K3 at a given k (default j by the b^(1/3) rule): exact prefixes vs Lemma 3.2/3.3, digit formulas vs
# big-integer digits on all used positions, and the window claim. Usage: kill1.py k [j]
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *

def jrule(k):
    b = 1 << k
    js = valid_js(k)
    mu = 5 if k % 2 else 15
    # b^(1/3)/6 <= m < 8 b^(1/3)/3  <=>  b/216 <= m^3 < 512 b/27
    for j in js:
        m = mu << j
        if 27 * m ** 3 >= 27 * b // 216 and 27 * m ** 3 < 512 * b:
            return j
    return js[0]

k = int(sys.argv[1]); j = int(sys.argv[2]) if len(sys.argv) > 2 else jrule(k)
bigint = (len(sys.argv) <= 3 or sys.argv[3] != 'nobig')
t0 = time.time()
P = setup(k, j)
p, s, m, E, b = P['p'], P['s'], P['m'], P['E'], P['b']
print(f"k={k} j={j} m={m} s={s} E={E} V={P['V']} delta={P['delta']} J={P['J']} o={P['o']} rho={P['o']%m} "
      f"h={P['h']} z={P['z']} cstar={P['cstar']}")
A = A_coeffs(P)
assert all(x > 0 for x in A), "positivity"
M3 = p ** 3; B3 = pow(b, m, M3)
A3 = kron_pow(A, 3, M3)
W3 = prefixes(A3, B3, M3, 3 * s + 1)
bad = sum(1 for t in range(3 * s) if W3[t] != predicted_W3(P, t))
print(f"K1 cube prefixes vs Lemma 3.2-3.3: {bad} mismatches of {3*s}; W_3s = {W3[3*s]}")
M2 = p * p; B2 = pow(b, m, M2)
A2 = kron_pow(A, 2, M2)
W2 = prefixes(A2, B2, M2, 2 * s + 1)
bad2 = sum(1 for t in range(2 * s) if W2[t] != predicted_W2(P, t))
print(f"K1 square prefixes: {bad2} mismatches of {2*s}; W2_2s = {W2[2*s]}")
if not bigint:
    sys.exit(0)
n = make_n(P)
n2 = n * n; n3 = n2 * n
def nd(x): return (x.bit_length() + k - 1) // k
print(f"len n={nd(n)} L={P['L']} len n^2+n^3={nd(n2)+nd(n3)} b={b} inI={nd(n2)+nd(n3)==b}")
mask = b - 1
def digit(x, pos): return (x >> (k * pos)) & mask
# digit formula on used positions; also find how far above a site the formula fails
S3 = sites(P, 3); S2 = sites(P, 2)
used3 = 0; mis3 = 0; maxdist_fail3 = -1
for a_ in range(3):
    X = excluded_rows(P, 3, a_, 9)
    for i in range(s):
        t = a_ * s + i
        for r in range(m):
            pos = 3 * E - t * m - 1 - r
            f = cube_digit_formula(P, a_, i, r)
            g = digit(n3, pos)
            # distance to nearest site at or below pos
            dist = 0
            while pos - dist not in S3: dist += 1
            if f != g:
                maxdist_fail3 = max(maxdist_fail3, dist)
                if r not in X: mis3 += 1
            if r not in X:
                used3 += 1
                assert dist >= 9
used2 = 0; mis2 = 0; maxdist_fail2 = -1
for h_ in range(2):
    X = excluded_rows(P, 2, h_, 6)
    for i in range(s):
        t = h_ * s + i
        for r in range(m):
            pos = 2 * E - t * m - 1 - r
            f = square_digit_formula(P, h_, i, r)
            g = digit(n2, pos)
            dist = 0
            while pos - dist not in S2: dist += 1
            if f != g:
                maxdist_fail2 = max(maxdist_fail2, dist)
                if r not in X: mis2 += 1
            if r not in X:
                used2 += 1
                assert dist >= 6
print(f"K2 cube digit formula: {mis3} mismatches on {used3} used positions (w3=9); "
      f"largest site distance of any failure (all rows) = {maxdist_fail3}")
print(f"K2 square digit formula: {mis2} mismatches on {used2} used positions (w2=6); largest failing distance = {maxdist_fail2}")
D = len(set(digit(n2, i) for i in range(nd(n2))) | set(digit(n3, i) for i in range(nd(n3))))
print(f"exact D/b = {D/b:.5f}  (D={D})  time {time.time()-t0:.1f}s")
