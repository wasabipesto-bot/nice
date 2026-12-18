"""Referee A, PR 82: the exceptional low end at i = 36, x = 122067316497: exact labels of the contribution's witness and
of mine, by two formulas (modular power and binomial), with window positions."""
import sys
sys.path.insert(0, '.')
from check82 import Digit, check_cert, ceil_frac
i, x = 36, 122067316497
m = 7 << i; b = m + 1
E = ceil_frac(9 * m, 100); L2 = ceil_frac(92 * m, 1000)
dg = Digit(m, x)
print(f"m={m} x={x} x mod 14={x % 14} y=x/7={x // 7} g={dg.g} E={E} L'={L2}")
y = x // 7
Z = 49 * y ** 3 % m
for N in range(1, 14):
    r = N * Z % m
    r = r - m if r > m // 2 else r
    if abs(r) <= 46:
        print(f"list rule: N={N}: 49*N*y^3 = {r} (mod m)")
for name, k, p in [("contribution", -44016364159, 33192808717), ("mine", -44132929826, 2437692272)]:
    c1, s1 = dg.cube(k), dg.square(p, -1)
    ok = check_cert(dg, -1, ('sq', k, p), L2)
    j = -k - 1
    print(f"{name}: C({k}) = {c1}, S({p}) = {s1}, equal {c1 == s1}, binomial recheck in L'-window {ok}; "
          f"cube digit j={j}, square digit p={p}: low end <= {max(j, p)} = {max(j, p) / m:.6f} m; "
          f"in E-window: {-E <= k and p <= E - 3}")
