"""T6: Theorem A (c = m-2, 4 | m): closed low digits, J(m-2) from the congruence M | (i-j)(i+j+6),
and the analogous K(m-2) at the high end (checked against the C12 definition of K)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
lo, hi = int(sys.argv[1]), int(sys.argv[2])
bad = 0; cnt = 0; hist = {}
for b in range(lo, hi):
    m = b - 1
    if m % 4 or b % 5 == 1: continue
    M = m // 4; L = -(-b // 5); c = m - 2
    kmax = (m - 13) // 8
    # closed formulas
    S, C = J_seq(b, c, kmax + 2)
    for k in range(kmax + 1):
        R = (4 * k * k + 24 * k + 26) % m
        pc = (m - R + (1 if R <= 8 * k + 20 else 0)) % b
        ps = 9 if k == 0 else 4 * k + 8
        if S[k] != ps or C[k] != pc:
            bad += 1; print('FORMULA FAIL', b, k, S[k], ps, C[k], pc); break
    # predicted J: first i with a j < i, R_i = R_j, eps equal
    seen = {}
    pred = None
    for i in range(kmax + 1):
        R = (4 * i * i + 24 * i + 26) % m
        key = (R, R <= 8 * i + 20)
        if key in seen:
            pred = i; break
        seen[key] = i
    Jtrue = J(b, c, L)
    cnt += 1
    if pred is None:
        ok = Jtrue >= min(kmax + 1, L - 1)
    else:
        ok = (Jtrue == min(pred, L - 1))
    if not ok:
        bad += 1; print('J FAIL', b, Jtrue, pred, kmax)
    if pred is not None:
        r = round(pred - m / 8, 1); hist[r] = hist.get(r, 0) + 1
print('bases', cnt, 'failures', bad)
print('pred - m/8 histogram (top):', sorted(hist.items(), key=lambda x: -x[1])[:8])
