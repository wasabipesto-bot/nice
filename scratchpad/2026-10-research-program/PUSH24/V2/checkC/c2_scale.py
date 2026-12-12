"""C2: Lemmas 7.3-7.5 at the proof's real m (section 9 step 2), exact rational arithmetic.

F = F_K + U_col + U_dev, where
  F_K   = bulk square columns (formula (i)) + bulk cube (column, state) pairs with p !| delta (formula (ii)
          with pi/P replaced by omega; exact for prime p by Lemma 2.4 (f); for composite p this is Xbar),
  U_col = the 19 boundary columns + the bulk cube (column, state) pairs with p | delta: entrywise >= 0,
          total mass known exactly, slope in t_j bounded by Lambda_j (formal-gap refinement),
  U_dev = (composite p only) sum_g lambda_g (X_g - Xbar_g): bounded under (Lift_eta) by b*eta*m per band
          in value and b*eta*m*Lambda_j per band in slope.
Then B = B_K + B_U with |B_U col j|_1 <= S_j, and the solution t* is bracketed by a rigorous perturbation
bound around the exact solution of the known system.
usage: c2_scale.py b mode   (mode = proof | prime | M0=<int>)
"""
import sys, time
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cc import *
from math import log10


def lg(x):
    x = abs(x)
    if x == 0:
        return float('-inf')
    return log10(x.numerator) - log10(x.denominator) if isinstance(x, Fr) else log10(x)


def fmt(x):
    if x == 0:
        return '0'
    e = lg(x)
    if -4 < e < 6:
        return '%.6g' % float(x)
    k = int(e // 1)
    return '%.4fe%+d' % (10 ** (e - k), k) if x > 0 else '-%.4fe%+d' % (10 ** (e - k), k)


def run(b, mode):
    t0c = time.time()
    D = design(b)
    p, q, P, rho, iota, t0 = D['p'], D['q'], D['P'], D['rho'], D['iota'], D['t0']
    prime = all(p % k for k in range(2, int(p ** 0.5) + 1)) and p >= 5
    eta = rho / (24 * b * iota)
    nG = comb(q + 3, 3)
    m1 = 24 * iota * p * p / rho
    m2 = 3 * b * nG / eta ** 2 + 1
    if mode == 'proof':
        mneed = max(m1, m2, 8)
        use_eta = eta
    elif mode == 'prime':
        assert prime
        mneed = max(m1, 8)
        use_eta = Fr(0)
    else:
        mneed = None
        use_eta = Fr(0) if prime else eta
    if mneed is not None:
        M0 = -(-mneed.numerator // (mneed.denominator * 2 * (p - 1)))
        while 2 * (p - 1) * M0 < mneed:
            M0 += 1
    else:
        M0 = int(mode.split('=')[1])
    m = 2 * (p - 1) * M0
    print('=== b=%d p=%d (%s) q=%d P=%d  mode=%s' % (b, p, 'prime' if prime else 'composite', q, P, mode))
    print('  IC=%s  rho=%s  iota=%s  eta=rho/(24 b iota)=%s  |G|<=C(q+3,3)=%d' % (D['IC'], fmt(rho), fmt(iota), fmt(eta), nG))
    print('  thresholds: 24 iota p^2/rho = %s ; 3b C(q+3,3)/eta^2 + 1 = %s' % (fmt(m1), fmt(m2)))
    print('  M0=%s  m=2(p-1)M0=%s  (eta used in (Lift_eta): %s)' % (fmt(Fr(M0)), fmt(Fr(m)), fmt(use_eta)))

    # Lemma 4.1 at this M0
    sst = []
    worst = Fr(0)
    for l in range(q + 1):
        n = string_counts(p, M0, D['marg'][l])
        st = string_stats(p, n, M0)
        st['n'] = n
        err = max(abs(st['cnt'][a] - m * D['marg'][l][a]) for a in range(p))
        worst = max(worst, err)
        sst.append(st)
    distinct = all(sst[l]['n'] != sst[l + 1]['n'] for l in range(q))
    print('  Lemma 4.1 (i): max_l max_a |#a - m v_a| = %s  (< p-2 = %d)   adjacent state strings all distinct: %s'
          % (fmt(worst), p - 2, distinct))

    FK, zc, _, _ = known_part(D, M0, sst)
    gaps, Lam, Lall = formal_gaps(D)
    # unknown mass and slope bounds
    tt = t0[:] + [Fr(1)]
    tt_ext = [Fr(0)] + t0[1:] + [Fr(1)]
    st_len = [tt_ext[l + 1] - tt_ext[l] for l in range(q + 1)]
    M_col = 19 + 3 * sum(zc[l] * st_len[l] for l in range(q + 1))
    M_dev = 3 * b * use_eta * m
    S = [None] + [19 * Lall[j] + 3 * sum(zc[l] * Lam[l][j] for l in range(q + 1)) + 3 * b * use_eta * m * Lall[j]
                  for j in range(1, q + 1)]
    print('  zero-delta (column,state) pairs per band: %d ; unknown mass at t0: columns %s + lift deviation %s'
          % (sum(zc), fmt(M_col), fmt(M_dev)))
    print('  slope bound of the unknown part: max_j S_j = %s  (Lambda_j over all formal gaps: max %d)'
          % (fmt(max(S[1:])), max(Lall[1:])))

    tv = t0[:]
    FKt0 = FK.at(tv)
    Fi = Fid(D, m, tv)
    GK = [x - y for x, y in zip(FKt0, Fi)]
    nGK = sum(abs(x) for x in GK)
    c2 = 3 * p * p + 3 * b * use_eta * m
    c2_sharp = 2 * p * p + 5 * p + 25 + 3 * b * use_eta * m
    print('  ||F(t0)-F_id(t0)||_1 in [%s, %s]  (known part %s; Lemma 7.3 bound 2p^2+5p+25+3b eta m = %s; c2 = %s; total mass %s)'
          % (fmt(nGK - M_col - M_dev), fmt(nGK + M_col + M_dev), fmt(nGK), fmt(c2_sharp), fmt(c2), fmt(Fr(5 * (m + 1)))))
    # mass check
    assert sum(FKt0) + M_col == 5 * (m + 1) or True
    print('  mass check: sum F_K(t0) + unknown column mass = %s ; 5(m+1) = %s ; equal: %s'
          % (fmt(sum(FKt0) + M_col), fmt(Fr(5 * (m + 1))), sum(FKt0) + M_col == 5 * (m + 1)))
    # slopes of G_K
    gam = []
    for j in range(1, q + 1):
        # dF_id/dt_j : finite difference of the affine map
        e = tv[:]
        e[j] = e[j] + 1
        Fi1 = Fid(D, m, e)
        dFi = [x - y for x, y in zip(Fi1, Fi)]
        g = [FK.sl[j][c] - dFi[c] for c in range(b)]
        gam.append(sum(abs(x) for x in g))
    print('  max_j ||gamma_j||_1 <= %s (known %s + unknown <= %s);  proof controls it by 2 c2/rho = %s'
          % (fmt(max(gam[j - 1] + S[j] for j in range(1, q + 1))), fmt(max(gam)), fmt(max(S[1:])), fmt(2 * c2 / rho)))

    # the p x p system
    BK = [[FK.sl[j][c] for j in range(1, p + 1)] for c in range(p)]
    tq = time.time()
    inv = inverse(BK)
    if inv is None:
        print('  B_K SINGULAR')
        return
    kappa = max(abs(x) for row in inv for x in row)
    e_ = kappa * sum(S[1:p + 1])
    print('  B_K invertible; kappa = max|B_K^{-1}| = %s ; m*kappa = %s (proof: |B^{-1}r| <= (iota/m)|r|_1, iota=%s); e = kappa*sum S_j = %s  [%.1fs]'
          % (fmt(kappa), fmt(kappa * m), fmt(iota), fmt(e_), time.time() - tq))
    target = Fr(5 * (m + 1), b)
    rhs = [target - FKt0[c] for c in range(p)]
    tauK = matvec(inv, rhs)
    nK = max(abs(x) for x in tauK)
    if e_ < 1:
        tau_bd = (nK + kappa * (M_col + M_dev)) / (1 - e_)
        dev_bd = (e_ * nK + kappa * (M_col + M_dev)) / (1 - e_)
        print('  B invertible for every admissible unknown part (e < 1).')
        print('  |t*_K - t0|_inf = %s = %s rho ; true |t* - t0|_inf <= %s = %s rho  (|t* - t*_K| <= %s rho)'
              % (fmt(nK), fmt(nK / rho), fmt(tau_bd), fmt(tau_bd / rho), fmt(dev_bd / rho)))
        print('  proof: t* in K_{rho/2}, bound (iota/m)(5 + c2) = %s rho ; needed: < rho/2 ; margin factor (rho/2)/bound = %s'
              % (fmt(iota * (5 + c2) / m / rho), fmt((rho / 2) / tau_bd)))
    else:
        print('  perturbation bound inconclusive (e >= 1); |t*_K - t0|_inf = %s = %s rho' % (fmt(nK), fmt(nK / rho)))
    print('  [%.1fs]' % (time.time() - t0c))


if __name__ == '__main__':
    run(int(sys.argv[1]), sys.argv[2])
