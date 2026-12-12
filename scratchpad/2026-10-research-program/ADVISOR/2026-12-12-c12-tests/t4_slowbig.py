"""T4: in larger bases, only digits with q x^3 = tau (mod m), q <= 2, |tau| <= 64 (Lemma 1 says long ends must be such):
both-end square/cube-only run length N (as in t3_phase), printed when N >= frac*m with g, tau, P, R and Rrel = R/(m/g),
and the advisor's limiting bound (g - 2Q)/|tau| (eq. 24 with H = g)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t3_phase import low_run, high_run, info
lo, hi, frac = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3])
for b in range(lo, hi+1):
    if b % 5 == 1: continue
    m = b-1; cap = m//3
    for x in range(1, m):
        X = pow(x, 3, m); ok = False
        for q in (1, 2):
            r = q*X % m; r = r-m if r > m//2 else r
            if r != 0 and abs(r) <= 64: ok = True
        if not ok: continue
        for end, f in (('low', low_run), ('high', high_run)):
            N = f(b, x, cap)
            if N >= frac*m:
                d = info(b, x, end, N); g = d['g']; d['Rrel'] = round(d['R']/(m//g), 4)
                d['bound'] = None if not d['tauQ'] else round((g-2*d['Q'])/abs(d['tauQ']), 4)
                print(d, flush=True)
