# Write the parameter file for gcount.c: k p m s E rho rho2, w0[3] (a, d, c), U limbs, v0 v1c v2, square y00 st y10,
# h, and (mode conv) the s+1 coefficients A_i mod p^3 as base-p limbs.
import sys
sys.path.insert(0, sys.argv[1])
from c6 import params
k = int(sys.argv[2]); mode = sys.argv[3]; out = sys.argv[4]
jj = int(sys.argv[5]) if len(sys.argv) > 5 else None
P = params(k, j=jj, withT=(mode == "conv"))
p, m, s, E = P['p'], P['m'], P['s'], P['E']
a, c, h, z, Ds, V, J = P['a'], P['c'], P['h'], P['z'], P['Ds'], P['V'], P['J']
d = (-a - c + 2 - 3 * s + m * V + 3 * (h + z) ** 2 + 3 * (s - 1) * Ds * Ds) % p
st = (m + 2 * J * p) // 3
y10 = (2 * z + (s - 1) * st + m - 1) % p
with open(out, 'w') as f:
    f.write(f"{k} {p} {m} {s} {E} {P['rho']} {P['rho2']} {a} {d} {c} {P['v0']} {P['v1c']} {P['v2']} {2*h % p} {st} {y10}\n")
    if mode == 'conv':
        p3 = p ** 3
        for i in range(s + 1):
            A = (p * P['H'][i] + p * p * P['T'][i] + (1 if i == 0 else 0) - (1 if i == s else 0)) % p3
            f.write(f"{A % p} {A // p % p} {A // (p*p)}\n")
print(k, P['j'], m, s, 'd', d)
