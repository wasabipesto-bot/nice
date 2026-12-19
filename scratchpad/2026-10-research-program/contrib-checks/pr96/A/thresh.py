"""Referee A, PR 96: for each row, the M below 16,000,000 at which the ledger mu changes sign.
Reports M_fail_hi = largest tested M with mu_hi <= 0 (row certainly fails there) and
M_ok_lo = smallest tested M with mu_lo > 0 (row certified there), by bisection (relative step 1e-4)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger import row, ROWS, ONE

LOWEST = 5_000_001  # below this w+h < g(.1-5/M) fails


def bis(g, d, which):
    def ok(M):
        o = row(g, d, M, caps=False, verbose=False)
        return (o['mu'].lo > 0) if which == 'lo' else (o['mu'].hi > 0)
    lo, hi = LOWEST, 16_000_000
    if ok(lo):
        return None
    assert ok(hi)
    while hi - lo > max(1, hi // 10000):
        mid = (lo + hi) // 2
        if ok(mid):
            hi = mid
        else:
            lo = mid
    return lo, hi


rows = ROWS if len(sys.argv) < 2 else [tuple(map(int, sys.argv[1].split(',')))]
for g, d in rows:
    a = bis(g, d, 'lo')
    b = bis(g, d, 'hi')
    print('g=%d d=%d  mu_lo>0 from M=%s (fails/uncertain at %s);  mu_hi<=0 at M=%s (positive at %s)' %
          (g, d, a and a[1], a and a[0], b and b[0], b and b[1]), flush=True)
