# Bisection for the least M at which the section-5 margin mu stays positive (rows given), using ledger.row
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ledger
from iv import show

def mu_at(Mv, idx):
    ledger.M = Mv
    out = {}
    g, d = ledger.ROWS[idx]
    ledger.row(g, d, out)
    return out['mu']

for idx in [int(t) for t in sys.argv[1:]]:
    lo, hi = 1_000_000, 16_000_000   # mu(hi) > 0 known
    m = mu_at(lo, idx)
    if m[0] > 0:
        print("row", ledger.ROWS[idx], "positive already at", lo, show(m)); continue
    while hi - lo > 1000:
        mid = (lo + hi) // 2
        m = mu_at(mid, idx)
        if m[0] > 0:
            hi = mid
        else:
            lo = mid
        print("  ", ledger.ROWS[idx], mid, show(m, 9), flush=True)
    print("row", ledger.ROWS[idx], "mu>0 at M =", hi, "not at M =", lo, flush=True)
