# Experiment 7: final arithmetic at k = 36369 (and a few larger k), in natural logs. Falsified if any claimed
# inequality of 7.3', 8.5, 8.6 fails numerically.
import math
E = 2820
for k in (36369, 36370, 36371, 40001, 10 ** 6):
    if k % 4 == 0: continue
    lb = k * math.log(2)                 # ln b
    Gb = 2 * lb + 4
    Phi = lb - 2328 * math.log(Gb)       # (B2)
    # E_tot = 174 G^28 b^-2 + 64 pi G^2358 b^-3, and the claimed 376 b^-1.987
    lnEs = math.log(174) + 28 * math.log(Gb) - 2 * lb
    lnEb = math.log(64 * math.pi) + 2358 * math.log(Gb) - 3 * lb
    lnEtot = max(lnEs, lnEb) + math.log1p(math.exp(min(lnEs, lnEb) - max(lnEs, lnEb)))
    claim = math.log(376) - 1.987 * lb
    # centre: |R-1| <= (lam+2eps)/(1-lam-eps), lam = 1.5 E^2 (b-1)/(N(b+1)) ~ 1.5E^2/b
    lam_b = 1.5 * E * E                  # lam*b (b/N, (b-1)/(b+1) are 1 + O(1e-10000))
    Rterm_b = lam_b + 0.42               # (lam + 2 eps)*b
    # second term relative: (E_tot + b rho^M') * 0.7238 sqrt(b) / (1-0.21/b)
    lnrho = M_rho = None
    ln_brho = lb + (2 ** 0 * 0) # placeholder
    ln_brhoM = lb + (math.exp(lb) / 2) * math.log(0.96) if lb < 700 else -float('inf')
    ln2nd = math.log(0.7238) + 0.5 * lb + lnEtot  # b rho^M' is -inf in logs here
    tot_b_over = Rterm_b                # in units of 1/b; 2nd term is exp(ln2nd)*b relative
    second_times_b = math.exp(ln2nd + lb) if ln2nd + lb > -700 else 0.0
    print(f"k={k}: Phi={Phi:.3f} (>0); ln E_tot={lnEtot:.2f} vs ln(376 b^-1.987)={claim:.2f} ok={lnEtot <= claim}; "
          f"ln(E_small)={lnEs:.2f} ln(E_big)={lnEb:.2f}; centre |R-1|*b<= {Rterm_b:.1f} (<=1.1929e7: {Rterm_b <= 1.1929e7}); "
          f"2nd term*b={second_times_b:.3g}; total*b <= {Rterm_b + second_times_b:.6g} <= 1.2e7: {Rterm_b + second_times_b <= 1.2e7}")
    # 8.6 at C = sqrt(ln b)/5 and C = 0, 1
    for C in (0.0, 1.0, math.sqrt(lb) / 5):
        u = 6.01 * C * C
        ln_eu = u
        # |R-1| claim: 33850 C/sqrt b + 2 b^-0.75 ; compute the pieces as stated
        def lse(*xs):
            xs = [x for x in xs if x != -float('inf')]; m = max(xs)
            return m + math.log(sum(math.exp(x - m) for x in xs))
        lC = math.log(C) if C > 0 else -float('inf')
        ln_nup = math.log(16921) + lC - 0.5 * lb
        ln_num = lse(ln_nup, math.log(1.193e7) - lb)
        lhs = lse(math.log(1.0001) + lse(ln_nup, ln_num), math.log(0.43) - 0.7596 * lb)  # /(1-1e-5000) negligible
        rhs = lse(math.log(33850) + lC - 0.5 * lb, math.log(2) - 0.75 * lb)
        lhsR, rhsR = lhs, rhs
        ln_second = math.log(377) - 1.987 * lb + math.log(0.7238) + 0.5 * lb - math.log(0.99) + 0.2404 * lb
        claim2 = math.log(276) - 1.246 * lb
        # exact e^{-u} vs b^{-0.2404}: u/lnb
        print(f"    C={C:.3f}: u/ln b={u/lb:.4f} (<=0.2404); ln|R-1| lhs={lhsR:.4f} rhs={rhsR:.4f} ok={lhsR<=rhsR}; ln 2nd={ln_second:.2f} <= {claim2:.2f}: {ln_second <= claim2}; "
              f"final 3.4e4(C+1)/sqrt b ln={math.log(3.4e4*(C+1)) - 0.5*lb:.2f}")
# exponent arithmetic in 7.3'
print("-2+28/2328 =", -2 + 28 / 2328, " -3+2358/2328 =", -3 + 2358 / 2328, " 64*pi =", 64 * math.pi,
      " 0.7238*376 =", 0.7238 * 376, " 1.5E^2 =", 1.5 * E * E, " 6E =", 6 * E,
      " 0.7237*sqrt((b+1)/(b-1)) bound uses sqrt(pi/6)=", math.sqrt(math.pi / 6),
      " -ln 0.96 =", -math.log(0.96), " 377*0.7238/0.99 =", 377 * 0.7238 / 0.99,
      " 1.21e7 check: 1.2e7+1.21 <= 1.21e7 ", 1.2e7 + 1.21 <= 1.21e7)
