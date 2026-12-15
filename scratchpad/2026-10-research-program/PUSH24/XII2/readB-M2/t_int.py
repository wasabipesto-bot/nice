# Intercept facts: Theorem M Corollary (three p-odd digits incl m-2), Lemma Omega step 2-4 (B*, s, some pair rho <= 0.8),
# R1 sum = +-1/M (mod 4), and the slope sets of Omega / R6 on actual digits.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, sys.argv[1])
from rb import *
P_lo, P_hi, every = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
primes = [P for P in range(P_lo | 1, P_hi, 2) if P % 3 == 1 and is_prime(P)][::every]
def d4(x, y):
    z = (x - y) % 4; return min(z, 4 - z)
maxrho = 0; bad = 0; npairs = 0; r1 = 0
for P in primes:
    M = 2*P; m = 4*M
    fam = family(M)
    odd = [(x, r, t, p) for x, r, t, p in fam if p % 2 == 1]
    if len(odd) != 3 or not any(x == m - 2 for x, *_ in odd): bad += 1; print('COR FAIL', P, odd)
    om = [f for f in odd if f[0] != m - 2]
    for A, C in ((om[0], om[1]), (om[1], om[0])):
        a, c = A[0], C[0]
        As, Bs, Cs = Fr(a*a, m), Fr(2*a*c, m), Fr(c*c, m)
        eps = A[2]*C[2]
        if (Bs - Fr(eps, P)) % 8 != 0: bad += 1; print('B* FAIL', P)
        s = As + Cs
        if (s + Fr(1, 2*P)) * 2 % 2 != 1: bad += 1; print('(5) FAIL', P)
        ic = {'bot': -Cs, 'nbot': Cs - Bs, 'ntop': Bs - As, 'top': As}
        # slopes mod P vs table (omega := r_c^2)
        w = (C[1]**2) % P
        sl = {'bot': (c*c//4) % P, 'nbot': (a*c//2 - c*c//4) % P, 'ntop': (a*c//2 - a*a//4) % P, 'top': (a*a//4) % P}
        exp = {'bot': w, 'top': w*w % P, 'nbot': (2*eps - w) % P, 'ntop': (2*eps - w*w) % P}
        if sl != exp: bad += 1; print('SLOPE FAIL', P)
        rho = min(d4(ic[x], ic[y]) for x, y in (('bot', 'top'), ('bot', 'ntop'), ('top', 'ntop'), ('bot', 'nbot')))
        maxrho = max(maxrho, float(rho)); npairs += 1
    # R1 pairs
    for X in om:
        for a, c in ((m - 2, X[0]), (X[0], m - 2)):
            As, Bs, Cs = Fr(a*a, m), Fr(2*a*c, m), Fr(c*c, m)
            ic = {'bot': -Cs, 'nbot': Cs - Bs, 'ntop': Bs - As, 'top': As}
            three = [ic[k] for k in (('bot', 'nbot', 'ntop') if a == m - 2 else ('nbot', 'ntop', 'top'))]
            ssum = sum(three) % 4
            if ssum != (Fr(-1, M) % 4 if a == m - 2 else Fr(1, M)): bad += 1; print('R7 sum FAIL', P)
            # R6 slopes
            om_ = (c*c//4) % P if a == m - 2 else (a*a//4) % P
            t = X[2]
            sset = {om_, (2*t + (2*t - 1)*om_) % P, ((2*t - 1) + 2*t*om_) % P}
            act = {'bot': (c*c//4) % P, 'nbot': (a*c//2 - c*c//4) % P, 'ntop': (a*c//2 - a*a//4) % P, 'top': (a*a//4) % P}
            used = [act[k] for k in (('bot', 'nbot', 'ntop') if a == m - 2 else ('nbot', 'ntop', 'top'))]
            if set(used) != sset: bad += 1; print('R6 slope FAIL', P, used, sset)
            r1 += 1
print('primes', len(primes), primes[0], primes[-1], 'omega pairs', npairs, 'max rho', round(maxrho, 4), 'R1 pairs', r1, 'failures', bad)
