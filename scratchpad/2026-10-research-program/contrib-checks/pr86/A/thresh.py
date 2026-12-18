"""Least M (multiple of 20, to 4 significant digits) at which each first-pass line still holds, by bisection
(the proof's rule of choice: same trapezoids; every M-dependent term recomputed).  Also the grid at a list of M."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import verify as V

mode = sys.argv[1]
if mode == 'first':
    for g in V.UP:
        lo, hi = 10**9, 4*10**10     # assume fails at lo, holds at hi
        assert V.first(g, hi, verbose=False)[0]
        ok_lo = V.first(g, lo, verbose=False)[0]
        if ok_lo:
            print('g=%d holds already at %d' % (g, lo)); continue
        while hi - lo > hi//10000:
            mid = (lo+hi)//2//20*20
            if V.first(g, mid, verbose=False)[0]:
                hi = mid
            else:
                lo = mid
        # monotonicity spot check on a grid below/above
        chk = [(Mx, V.first(g, Mx, verbose=False)[0]) for Mx in (lo//20*20, hi, (hi + hi//100)//20*20, 2*hi)]
        print('g=%d first pass fails at %d, holds at %d; spot %s' % (g, lo, hi, chk), flush=True)
        V.first(g, hi)
elif mode == 'grid':
    from collections import Counter
    for M in [int(s) for s in sys.argv[2:]]:
        bad = []
        for g in V.UP:
            for q in range(1, 41):
                for t in range(V.STEP[g], 151, V.STEP[g]):
                    o = V.solve(g, q, t, M)
                    if o == 'open':
                        bad.append((g, q, t))
        print('grid M=%d open=%d first=%s diag=%s' % (M, len(bad), bad[:12], sorted(set(V.STATS['diag']))), flush=True)
        V.STATS['diag'].clear()
