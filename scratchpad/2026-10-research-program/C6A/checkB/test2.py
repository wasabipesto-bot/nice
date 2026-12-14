# Referee B experiment 2 (k = 26, 27 canonical): (i) every prefix residue W_t (mod p^3), W'_t (mod p^2) from an
# independent Kronecker cube/square of A against Lemmas 2.2-2.4 closed forms; (ii) the true low digits of n^2, n^3
# (positions < Y, computed exactly mod b^Y) against the digit formulas at every used position there.
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rb import *
from test1 import digits_pow2

k = int(sys.argv[1]); Ypos = int(sys.argv[2]); t0 = time.time()
P = params(k, canon_j(k))
p, s, m, E, b, L = P['p'], P['s'], P['m'], P['E'], P['b'], P['L']
p2, p3 = p * p, p ** 3
# (i) A coefficients and Kronecker powers
A = []
for i in range(s + 1):
    H = P['h'] if i == 0 else (P['z'] if i == s else P['Ds'])
    T = P['T0'] if i == 0 else (P['Ts'] if i == s else P['Ti'](i))
    A.append(p * H + p2 * T + (1 if i == 0 else 0) - (1 if i == s else 0))
assert all(x > 0 for x in A)
sh = 3 * max(A).bit_length() + 2 * (s + 1).bit_length() + 4
sh = (sh + 7) // 8 * 8; SB = sh // 8
X = 0
for i in reversed(range(s + 1)): X = (X << sh) | A[i]
X2 = X * X; X3 = X2 * X
X3b = X3.to_bytes((3 * s + 2) * SB, 'little'); X2b = X2.to_bytes((2 * s + 2) * SB, 'little')
slot = lambda bb, t: int.from_bytes(bb[t * SB:(t + 1) * SB], 'little')
mask = (1 << sh) - 1
B = pow(b, m, p3)
bad3 = bad2 = 0; w = 0; w2 = 0
for t in range(3 * s + 1):
    w = (w * B + slot(X3b, t)) % p3
    if t < 3 * s:
        a_, i = divmod(t, s)
        if a_ == 0: pred = 1 + p * P['v0'] + p2 * ((P['a'] - 2 * i) % p)
        elif a_ == 1: pred = (p - 2) + p * P['v1c'] + p2 * ((P['d'] + i) % p)
        else: pred = 1 + p * P['v2'] + p2 * ((P['c'] + i) % p)
        bad3 += (w != pred)
    else:
        bad3 += (w != 0)
st = (m + 2 * P['J'] * p) // 3
for t in range(2 * s):
    w2 = (w2 * B + slot(X2b, t)) % p2
    h_, i = divmod(t, s)
    if h_ == 0: pred = 1 + p * ((2 * P['h'] + i * st) % p)
    else: pred = (p - 1) + p * ((2 * P['z'] + (s - 1) * st + m - 1 - i * st) % p)
    bad2 += (w2 != pred)
# Lemma 2.4
if P['odd']: S = (V2 := P['V'] * P['V'] * pow(3, -1, p) - 3 * s - 1) % p
else: S = (P['V'] ** 2 // 3 - 3 * s - 1) % p
print(f"k={k} j={P['j']} s={s} m={m}: W_t mismatches {bad3}/{3*s+1}, W'_t mismatches {bad2}/{2*s}, "
      f"Lemma 2.4 a+c+d==S: {(P['a'] + P['c'] + P['d']) % p == S}  [{time.time()-t0:.0f}s]", flush=True)
del X, X2, X3
# (ii) n mod b^Y
N = k * Ypos; MOD = (1 << N) - 1
nl = ((1 << N) - 1) // p                      # (b^Y - 1)/p = sum_{i<Y} b^i  (Y <= E)
assert Ypos <= E
for i in range(s + 1):
    pos = E - i * m
    if pos < Ypos + 2:
        H = P['h'] if i == 0 else (P['z'] if i == s else P['Ds'])
        T = P['T0'] if i == 0 else (P['Ts'] if i == s else P['Ti'](i))
        nl += (H + p * T) << (k * pos)
nl &= MOD
n2 = (nl * nl) & MOD; n3 = (n2 * nl) & MOD
d2 = digits_pow2(n2, k); d3 = digits_pow2(n3, k)
d2 += [0] * (Ypos - len(d2)); d3 += [0] * (Ypos - len(d3))
print(f"  low parts computed [{time.time()-t0:.0f}s]", flush=True)
mis3 = mis2 = n3c = n2c = 0
X2s = excl(P, True, 2); Xs1 = excl(P, False, 1)
for t in range(3 * s - 1, 2 * s - 1, -1):
    i = t - 2 * s
    for r in range(m):
        y = 3 * E - t * m - 1 - r
        if y >= Ypos: continue
        if r in X2s: continue
        Y, th = cube_Y_theta(P, 2, i, r); g = Y + (Y >= th)
        mis3 += (g != d3[y]); n3c += 1
    if 3 * E - t * m - 1 - (m - 1) >= Ypos: break
for t in range(2 * s - 1, s - 1, -1):
    i = t - s
    for r in range(m):
        y = 2 * E - t * m - 1 - r
        if y >= Ypos: continue
        if r in Xs1: continue
        X1 = sq_X1(P, 1, i, r)
        if X1 == 0: continue
        mis2 += (X1 + 1 != d2[y]); n2c += 1
    if 2 * E - t * m - 1 - (m - 1) >= Ypos: break
print(f"  true low digits (positions < {Ypos}): cube third-2 used positions {n3c}, mismatches {mis3}; "
      f"square half-1 used positions {n2c}, mismatches {mis2}  [{time.time()-t0:.0f}s]", flush=True)
