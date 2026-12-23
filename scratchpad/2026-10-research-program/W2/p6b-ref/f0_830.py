# Why the F0 pairs fail in the hybrid layout at b = 830, 900 but not 810 (layout of W2/p6b/hybrid.py lines 63-79,
# re-implemented): n = A b^K + u b^Hf + R(b^4), Hf = 4(3 deg R' + 1).
import sys
sys.path.insert(0, sys.argv[1])
from roots import hist, polyval, diff, family
for b in (810, 830, 900):
    m = b - 1; K = (b - 2) // 5
    A = 1
    while hist(A * b ** K, b)[0] != b: A += 1
    roots = [r for r in range(m) if (r * r * (r + 1) - b * (b - 1) // 2) % m == 0]
    r = roots[0]
    for t in (6, 9, 30, 300):
        R, Rp, c = family(t); Hf = 4 * (3 * (len(Rp) - 1) + 1); u = (r - A - sum(R)) % m
        n1 = A * b ** K + u * b ** Hf + polyval(R, b ** 4); n2 = A * b ** K + u * b ** Hf + polyval(Rp, b ** 4)
        v = diff(hist(n1, b)[1], hist(n2, b)[1])
        print(f"b={b} K={K} A={A} r={r} u={u} t={t} Hf={Hf} slot (3,(0,2,0)) at {2*Hf}..{2*Hf+4*13+4}, (3,(1,1,0)) at {K+Hf}, (2,(0,2,0)) at {2*Hf}; diff={sorted(v.items())}")
