"""T1b (round-3 Lemma 1 on real ends): for digits x with a long low end E = J(x) (collision-free, so the hypotheses hold),
T = floor((E-5)/2), cube positions k = 1..2T-1 of the low end (phase phi = F(-k-1)/m mod 1, exact rationals), triangular
weights centred: claim max_{1<=h<2m} |U(h)| >= T/(6m).  Reports the worst ratio max|U| / (T/(6m)) (claim >= 1)."""
import sys, os, math, cmath
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J
lo, hi, st, frac = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), float(sys.argv[4])
worst = (1e9, None); n = 0
for b in range(lo, hi+1, st):
    m = b-1; m3 = m**3; L = -(-b//5)
    for x in range(1, m):
        E = J(b, x, L)
        if E < frac*m: continue
        T = (E-5)//2
        if T < 20: continue
        X = x**3
        ph = []
        for k in range(1, 2*T):
            j = -k-1
            ph.append((X*((j*(j-1)//2)*m*m + j*m + 1)) % m3)
        wts = [(T-abs(i-(T-1)))/T**2 for i in range(2*T-1)]
        best = 0
        for h in range(1, 2*m):
            U = sum(w*cmath.exp(2j*math.pi*((h*p) % m3)/m3) for w, p in zip(wts, ph))
            if abs(U) > best: best = abs(U)
        r = best/(T/(6*m)); n += 1
        if r < worst[0]: worst = (r, (b, x, E, T, best))
print(f"bases {lo}-{hi} step {st}, ends >= {frac} m: {n} digits; min over digits of max|U|/(T/(6m)) = {worst[0]:.3f} at {worst[1]} (claim >= 1)")
