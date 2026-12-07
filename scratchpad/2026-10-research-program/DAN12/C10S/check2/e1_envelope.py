# Experiment 1: Lemma 3.1' envelope, brute force. Falsified if any ratio > 1.
import math
from fractions import Fraction

def phi1abs(u):
    s = math.sin(math.pi * u)
    if abs(s) < 1e-14:
        return 1.0
    return abs(math.sin(math.pi * B * u) / (B * s))

def gp(a, b):
    m = min(a, b - 1 - a)
    return 1.0 if m <= 1 else 1.0 / (2 * (m - 1))

for B in (64, 256, 1024, 4096):
    w = 1.0 / (2 * (B - 1))
    thetas = [-w + 2 * w * j / 20 for j in range(21)]
    worst_true = (0, None); worst_mod = (0, None)
    for a in range(B):
        g = gp(a, B)
        npts = 41 if (min(a, B - 1 - a) <= 4) else 9
        ts = [(a + j / (npts - 1) * (1 - 1e-12)) / B for j in range(npts)]
        for t in ts:
            p1t = phi1abs(t)
            for th in thetas:
                mu = phi1abs(-th)
                r1 = phi1abs(t - th) / g
                r2 = mu * p1t / g
                if r1 > worst_true[0]: worst_true = (r1, (a, t * B, th * B))
                if r2 > worst_mod[0]: worst_mod = (r2, (a, t * B, th * B))
    Gp = sum(gp(a, B) for a in range(B))
    H = sum(Fraction(1, j) for j in range(1, B // 2 - 1))
    print(f"b={B}: max|phi1(t-th)|/g'={worst_true[0]:.6f} at (a,bt,b*th)={worst_true[1]}; "
          f"max|mu phi1(t)|/g'={worst_mod[0]:.6f} at {worst_mod[1]}; G'={Gp:.6f} "
          f"4+H={float(4+H):.6f} ln b+4.307={math.log(B)+4.307:.6f} G_b={2*math.log(B)+4:.6f}")

# restricted to cells with m(a) >= 2 (where g' < 1), the binding cells
print("cells with m(a)>=2 only:")
for B in (64, 256, 1024, 4096):
    w = 1.0 / (2 * (B - 1))
    thetas = [-w + 2 * w * j / 40 for j in range(41)]
    wt = 0; wm = 0; at = am = None
    for a in range(B):
        if min(a, B - 1 - a) < 2: continue
        g = gp(a, B)
        npts = 81 if (min(a, B - 1 - a) <= 4) else 9
        for j in range(npts):
            t = (a + j / (npts - 1) * (1 - 1e-12)) / B
            p1t = phi1abs(t)
            for th in thetas:
                r1 = phi1abs(t - th) / g; r2 = phi1abs(-th) * p1t / g
                if r1 > wt: wt, at = r1, (a, round(t*B, 4), round(th*B, 4))
                if r2 > wm: wm, am = r2, (a, round(t*B, 4), round(th*B, 4))
    print(f"b={B}: true {wt:.6f} at {at}; model {wm:.6f} at {am}")
