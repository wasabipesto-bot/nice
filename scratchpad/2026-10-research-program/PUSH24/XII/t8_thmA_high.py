"""T8: high end of a = m-2, 4 | m: square top digits m-3, 0, 4j-8; cube top digit j = (m - R'_j + eps'_j) mod b with
R'_j = (4j^2 - 24j + 26) mod m, eps'_j in {0, -1} (in {0, 1} for j <= 2); K = 3 + (first j whose cube digit repeats an earlier cube digit
or equals the square's leading digit m-3); cube-cube repeats iff R'_i = R'_j and eps' equal."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
lo, hi = int(sys.argv[1]), int(sys.argv[2])
bad = 0; cnt = 0; epsfail = 0; hist = {}
for b in range(lo, hi):
    m = b - 1
    if m % 4 or b % 5 == 1: continue
    M = m // 4; L = -(-b // 5); a = m - 2
    jmax = m // 8 + 10
    sq = [high_sq(b, a, j) for j in range(1, jmax + 1)]
    cu = [high_cu(b, a, j) for j in range(1, jmax + 1)]
    exp_sq = [m - 3, 0] + [4 * j - 8 for j in range(3, jmax + 1)]  # valid while 4j - 8 < b
    if sq != exp_sq:
        bad += 1; print('SQ FAIL', b); continue
    # empirically determine eps'_j = cu_j - (m - R'_j) mod b and check it is 0/1 with the rule [R'_j <= 8 j - 4]? report
    seen = {}; pred = None
    for j in range(1, jmax + 1):
        R = (4 * j * j - 24 * j + 26) % m
        e = (cu[j - 1] - (m - R)) % b
        if e not in (0, 1, b - 1, b - 2): bad += 1; print('EPS RANGE FAIL', b, j, e); break
        key = (R, e)
        if (key in seen or cu[j - 1] == m - 3) and pred is None: pred = j
        seen.setdefault(key, j)
    Kt = K(b, a, L); cnt += 1
    if pred is not None and Kt != min(pred + 3, L - 1):
        bad += 1; print('K FAIL', b, Kt, pred)
    if pred is None and Kt < min(jmax + 3, L - 1):
        bad += 1; print('K FAIL none', b, Kt)
    if pred is not None:
        r = round(pred + 3 - m / 8, 1); hist[r] = hist.get(r, 0) + 1
print('bases', cnt, 'failures', bad)
print('K - m/8 histogram, values > -3:', sorted((k, v) for k, v in hist.items() if k > -3), ' cases', sum(hist.values()))
