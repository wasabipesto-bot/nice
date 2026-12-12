"""T10: the g = 9 Type III core pairs found by T8 (two long digits 2m/3 -+ 3, opposite t) and any Type II long digits:
for each ordered pair of long family digits (a, c), end-passing u (u <= K(a), L - u <= J(c)), count words passing the digit-sum
congruence and, for those, find a repeated digit of n^2 (closed-form square digits)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from sqdig import terms, sq_digit
from t8_g9_M9 import family
for b in map(int, sys.argv[1:]):
    m = b-1; M = m//9; L = -(-b//5)
    fam = family(b); JK = {x: (J(b, x, L), K(b, x, L)) for x, t, h in fam}
    longd = [x for x in JK if max(JK[x][0], JK[x][1]-5) >= 0.798*M]
    tot = ds = killed = 0
    for a in longd:
        for c in longd:
            if a == c: continue
            for u in range(max(1, L - JK[c][0]), min(JK[a][1], L-1)+1):
                v = L-u; tot += 1
                n = (a*u + c*v) % m
                if (n*n*(n+1)) % m != (m*(m+1)//2) % m: continue
                ds += 1; T = terms(b, a, c, u, v); seen = set(); rep = False
                for k in range(2*L-1):
                    d = sq_digit(b, T, k)
                    if d is None: continue
                    if d in seen: rep = True; break
                    seen.add(d)
                killed += rep
    print(f"b={b} M={M} long digits {longd} (t: {[t for x,t,h in fam if x in longd]}): end-passing words {tot}, pass digit sum {ds}, killed by a square repeat {killed}", flush=True)
