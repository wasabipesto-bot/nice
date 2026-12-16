import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger_lib import *
N = 20000
# advisor's parameter set at g = 1
for g in (1,):
    mg, er = pass1(g, 1e20, 0.03, 0.023, 0.015, 44, 1000, N)
    print('advisor set g=1 m=1e20: margin %.6f err %.6f' % (mg, er))
    print(' analytic L,B U:', analytic_L(0.076, 0.023), analytic_B(0.076, 0.023), ' numeric (a+S0, Sh):', 0.076 + trap_sums(0.076, 0.023, N)[0], trap_sums(0.076, 0.023, N)[1])
best = None
for a0 in (0.025, 0.03, 0.035, 0.04, 0.045):
    for beta in (0.012, 0.016, 0.02, 0.024, 0.028):
        for gamma in (0.008, 0.012, 0.016, 0.02, 0.024):
            for Q1 in (30, 44, 60, 80):
                f = lambda m: (lambda r: r[0] > r[1])(pass1(1, m, a0, beta, gamma, Q1, 1000, N))
                mm = min_m(f, 1e10, 1e30)
                if mm and (best is None or mm < best[0]):
                    best = (mm, a0, beta, gamma, Q1)
    print('a0', a0, 'best so far', best, flush=True)
