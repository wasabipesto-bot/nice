"""C3: decade scan in M0 (prime p, eta = 0): invertibility, kappa*m, rigorous bracket of |t* - t0|/rho.
usage: c3_scan.py b"""
import sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cc import *
from c2_scale import fmt

b = int(sys.argv[1])
D = design(b)
p, q, rho, t0, iota = D['p'], D['q'], D['rho'], D['t0'], D['iota']
gaps, Lam, Lall = formal_gaps(D)
tt_ext = [Fr(0)] + t0[1:] + [Fr(1)]
st_len = [tt_ext[l + 1] - tt_ext[l] for l in range(q + 1)]
need = 24 * iota * p * p / rho
print('b=%d  proof m (eta=0) = %s' % (b, fmt(need)))
print('%10s %11s %9s %11s %12s %12s %12s %s' % ('M0', 'm', '||G||_1~', 'kappa*m', 'e', '|t*K-t0|/rho', 'bound/rho', 'status'))
Ms = sorted(set([1, 2, 3, 4, 5, 8, 16, 32] + [10 ** k for k in range(1, 26)] + [3 * 10 ** k for k in range(1, 25)]))
for M0 in Ms:
    m = 2 * (p - 1) * M0
    FK, zc, _, _ = known_part(D, M0)
    M_col = 19 + 3 * sum(zc[l] * st_len[l] for l in range(q + 1))
    S = [None] + [19 * Lall[j] + 3 * sum(zc[l] * Lam[l][j] for l in range(q + 1)) for j in range(1, q + 1)]
    F0 = FK.at(t0)
    Fi = Fid(D, m, t0)
    nG = sum(abs(x - y) for x, y in zip(F0, Fi))
    BK = [[FK.sl[j][c] for j in range(1, p + 1)] for c in range(p)]
    inv = inverse(BK)
    if inv is None:
        print('%10s %11s %9.1f  SINGULAR (known part)' % (fmt(Fr(M0)), fmt(Fr(m)), float(nG)))
        continue
    kappa = max(abs(x) for r in inv for x in r)
    e = kappa * sum(S[1:p + 1])
    tauK = matvec(inv, [Fr(5 * (m + 1), b) - F0[c] for c in range(p)])
    nK = max(abs(x) for x in tauK)
    if e < 1:
        bd = (nK + kappa * M_col) / (1 - e)
        st = 'inside K_rho/2 (rigorous)' if bd < rho / 2 else 'not shown inside'
        print('%10s %11s %9.1f %11.3f %12s %12s %12s %s' % (fmt(Fr(M0)), fmt(Fr(m)), float(nG), float(kappa * m), fmt(e),
                                                           fmt(nK / rho), fmt(bd / rho), st))
    else:
        print('%10s %11s %9.1f %11.3f %12s %12s %12s %s' % (fmt(Fr(M0)), fmt(Fr(m)), float(nG), float(kappa * m), fmt(e),
                                                           fmt(nK / rho), '-', 'perturbation inconclusive'))
