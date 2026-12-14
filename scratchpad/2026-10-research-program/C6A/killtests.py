# Kill tests K1-K4 (SKETCH.md, rules fixed 2026-12-14 16:03 UTC). Usage: killtests.py k [j]  (canonical member)
# K1 prefixes (independent Kronecker cube/square mod p^3, p^2) vs Lemma 3 formulas
# K2 real digits (Python ints for k <= 22, libmpdec for larger k) vs the digit formulas, on every used position;
#    n in I_b
# K3 per third: #distinct pre-carry values Y = s * #rows; #distinct digits >= that - (theta_max - theta_min);
#    square: #distinct = #used positions
# K4 G (column computation, union.py) = G (positions, formulas) = gap union of real digits on used positions <= D
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union import gap_union, W2, W3

def jcanon(k):
    b = 1 << k; mu = 5 if k % 2 else 15
    for j in valid_js(k):
        m = mu << j
        if 216 * m ** 3 >= b and 27 * m ** 3 < 512 * b:
            return j
    raise ValueError

k = int(sys.argv[1]); j = int(sys.argv[2]) if len(sys.argv) > 2 else jcanon(k)
t0 = time.time()
P = setup(k, j, a_num=16, c_num=28, den=360)
p, s, m, E, b, L = P['p'], P['s'], P['m'], P['E'], P['b'], P['L']
print(f"k={k} j={j} m={m} s={s} E={E} V={P['V']} delta={P['delta']} J={P['J']} o={P['o']} rho={P['o'] % m}")
A = A_coeffs(P); assert all(x > 0 for x in A)
M3 = p ** 3; W3l = prefixes(kron_pow(A, 3, M3), pow(b, m, M3), M3, 3 * s + 1)
M2 = p * p; W2l = prefixes(kron_pow(A, 2, M2), pow(b, m, M2), M2, 2 * s + 1)
k1c = sum(1 for t in range(3 * s) if W3l[t] != predicted_W3(P, t))
k1s = sum(1 for t in range(2 * s) if W2l[t] != predicted_W2(P, t))
print(f"K1: cube prefixes {k1c} mismatches / {3*s}, W_3s = {W3l[3*s]}; square prefixes {k1s} / {2*s}, W2_2s = {W2l[2*s]}  "
      f"[{time.time()-t0:.0f}s]", flush=True)

n = make_n(P)
if k <= 22:
    n2 = n * n; n3 = n2 * n
    mask = b - 1
    def nd(x): return (x.bit_length() + k - 1) // k
    def digs(x):
        st = format(x, 'b'); st = '0' * ((-len(st)) % k) + st
        L_ = len(st) // k
        return [int(st[(L_ - 1 - i) * k:(L_ - i) * k], 2) for i in range(L_)]
    d2 = digs(n2); d3 = digs(n3)
    del n2, n3
else:
    from bigdec import powers_digits
    d2, d3 = powers_digits(n, k)
print(f"lengths: n^2 {len(d2)}, n^3 {len(d3)}, sum {len(d2)+len(d3)} (b = {b}): n in I_b: {len(d2)+len(d3) == b}  "
      f"[{time.time()-t0:.0f}s]", flush=True)
Dmap = bytearray(b)
for x in d2: Dmap[x] = 1
for x in d3: Dmap[x] = 1
D = sum(Dmap); del Dmap

realmap = bytearray(b); formmap = bytearray(b)
mis3 = 0; used3 = 0; k3 = []
for a_ in range(3):
    u, v, w0, lam = third_consts(P, a_)
    X = excluded_rows(P, 3, a_, W3)
    Ymap = bytearray(p); dig_a = bytearray(b); rows = 0; thetas = []
    for r in range(m):
        if r in X: continue
        rows += 1
        X1 = (v + r * u) % p
        phi = r * v + (r * (r - 1) // 2) * u + (v + r * u) // p
        theta = p - X1 - (1 if u + X1 >= p else 0); thetas.append(theta)
        x = (w0 + phi) % p
        base = 3 * E - a_ * s * m - 1 - r
        for i in range(s):
            Y = (x + lam * i) % p
            g = Y + (1 if Y >= theta else 0)
            pos = base - i * m
            real = d3[pos]
            if real != g: mis3 += 1
            used3 += 1
            Ymap[Y] = 1; dig_a[g] = 1; realmap[real] = 1; formmap[g] = 1
    nY = sum(Ymap); nd_ = sum(dig_a)
    k3.append((a_, rows * s, nY, nd_, max(thetas) - min(thetas)))
mis2 = 0; used2 = 0
sqmap = bytearray(b)
for h_ in range(2):
    X = excluded_rows(P, 2, h_, W2)
    for i in range(s):
        Wt = predicted_W2(P, h_ * s + i); uu, y = Wt % p, Wt // p
        base = 2 * E - (h_ * s + i) * m - 1
        for r in range(m):
            if r in X: continue
            X1 = (y + r * uu) % p
            if h_ == 1 and X1 == 0: continue
            g = X1 + (1 if uu + X1 >= p else 0)
            real = d2[base - r]
            if real != g: mis2 += 1
            used2 += 1
            sqmap[g] = 1; realmap[real] = 1; formmap[g] = 1
nS = sum(sqmap)
print(f"K2: cube {mis3} mismatches on {used3} used positions; square {mis2} mismatches on {used2}  [{time.time()-t0:.0f}s]")
for a_, npos, nY, nd_, th in k3:
    print(f"K3: third {a_}: positions {npos}, distinct Y {nY} (disjoint: {nY == npos}), distinct digits {nd_} "
          f">= {npos} - {th}: {nd_ >= npos - th}")
print(f"K3: square: positions {used2}, distinct {nS} (injective: {nS == used2})")
Greal = sum(realmap); Gform = sum(formmap)
r = gap_union(P)
print(f"K4: G(columns) = {r['G']}, G(positions) = {Gform}, gap union of real digits = {Greal}, D = {D}; "
      f"all equal: {r['G'] == Gform == Greal}, G <= D: {r['G'] <= D}")
print(f"    G/b = {r['G']/b:.5f}, D/b = {D/b:.5f}, 3b/4 = {3*b//4}  [{time.time()-t0:.0f}s]")
