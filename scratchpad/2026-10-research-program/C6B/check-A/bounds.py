# Checker A: exact values of the theorems' explicit bounds, k = 21..29.
from math import floor, ceil
from conds import run
for k in range(21, 30, 2):
    R = run(k)['out']
    b = 1 << k
    a2 = R['A2']['bound']; a1 = R['A1']['bound']
    print(k, 'A2 explicit bound', float(a2), 'ceil', ceil(a2), '| A1 bound 4E-54s-2o-3m-3 =', a1,
          '| 0.9b-311b^(2/3) =', 0.9 * b - 311 * 2 ** (2 * k / 3), '| 0.8b-281b^(2/3) =', 0.8 * b - 281 * 2 ** (2 * k / 3))
