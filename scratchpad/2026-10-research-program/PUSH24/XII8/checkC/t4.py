"""XII8 reading C: own recomputation of Computation T (resonance table) on chosen prime ranges.
usage: t4.py libdir G Mlo Mhi [sample_count]"""
import math, sys, random
sys.path.insert(0, sys.argv[1])
from cls import isprime, klass
PI = math.pi
def F(t):
    t = abs(t); return 0.0 if t >= 2 else (2-t+math.sin(PI*t)/PI)/4
G = int(sys.argv[2]); Mlo = int(sys.argv[3]); Mhi = int(sys.argv[4])
samp = int(sys.argv[5]) if len(sys.argv) > 5 else 0
th = 0.07
def Eval(M):
    m = G*M; b = m+1; L = -(-b//5)
    return 8*math.sqrt(m/G)*(m+1)/((th*m-4)*(L-th*m-4))+3*PI**2/(4*b**3)
def Bx(X, M):
    m = G*M; b = m+1; Gm = G*m
    if X % M == 0: return float('inf'), 0
    cG = Gm/(th*m-5); s = 0; dmin = None
    for j in range(1, 2*G):
        r = (j*X) % Gm; d = min(r, Gm-r)
        dmin = d if dmin is None else min(dmin, d)
        s += 2*F(j*M/b)*(1.0 if d == 0 else min(1.0, (cG/d)**2))
    return s, dmin
primes = [p for p in range(Mlo, Mhi) if isprime(p)]
if samp:
    random.seed(G*1000+Mlo); primes = sorted(random.sample(primes, min(samp, len(primes))))
maxB = 0; maxBat = None; npairs = 0; last_ge = None; mind = None; maxtot = 0; maxtot_at = None
for M in primes:
    m = G*M; K = sorted(klass(G, M)); best_pair = 0
    for a in K:
        for c in K:
            if a == c or a+c == m: continue
            npairs += 1
            X1 = 3*a*c*c-2*c**3; X5 = a**3+3*a*c*c-6*a*a*c; X7 = 3*a*a*c-2*a**3; X3 = c**3-6*a*c*c+3*a*a*c
            B = {nm: Bx(X, M) for nm, X in (('1', X1), ('3', X3), ('5', X5), ('7', X7))}
            o1 = min(B['1'], B['5'], B['7']); o2 = min(B['1'], B['3'], B['7'])
            bp = max(o1[0], o2[0])
            for o in (o1, o2):
                mind = o[1] if mind is None else min(mind, o[1])
            best_pair = max(best_pair, bp)
            if bp > maxB: maxB = bp; maxBat = (M, a, c)
    tot = best_pair+Eval(M)
    if tot >= 0.5: last_ge = M
    if tot > maxtot: maxtot = tot; maxtot_at = M
print("G=%d primes %d in [%d,%d) (sample=%d): pairs %d, max B(pair) %.6f at %s, least best-segment d %s, largest prime with total>=1/2: %s, max total %.6f at %s"
      % (G, len(primes), Mlo, Mhi, samp, npairs, maxB, maxBat, mind, last_ge, maxtot, maxtot_at))
