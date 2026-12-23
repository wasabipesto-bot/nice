"""Arithmetic for Theorem U2 of W2/P4T-TOP-BAND.md (prime b = 2^k treated through its size only; the edge sums
use the prime-base bound pi <= 3/b of Lemma LOW (v), as params.py of W2/p4 does).  Evaluates the explicit bound of
Theorem U2 (upper) and Theorem B's Delta_B (lower) for m = 1 (every label once), and finds the largest q for which
upper <= 1 + 3*eps and lower >= 1 - 2*eps.  Arithmetic only, no proof.  Logs are used for b^(-x)."""
import math

def u2(k, q, eps, verbose=False):
    lnb = k * math.log(2); log2b = k; ell = k
    bf = lambda x: math.exp(x * lnb)        # b^x for x <= ~0
    Kp = math.ceil(max(math.e ** 2 * q, q + math.log(6 / eps)))
    rho = math.ceil((2 * q + math.log(4 / eps)) / lnb)
    Rbar = math.ceil(lnb / math.log(3))
    sigma = math.ceil((q + math.log(64 * Rbar / eps)) / lnb)
    j = q + Kp + 1
    d = 3 * j + rho; kap = 26 * d + 1
    W = 160 * j + 53 * rho + sigma + 5
    lam = 4 * (W * (ell + 1) + j + 4)
    DT = sigma
    D = Rbar + 2 + math.ceil((q * math.log(2) + math.log(64 * q * Rbar ** 2 / eps)) / lnb)
    c = kap + 6 + DT + D
    # H_* : min(b/(40q), b/(64 log2 b) - W), as reals relative to b
    Hs = min(1 / (40 * q), 1 / (64 * log2b)) * bf(1) - W
    R = 0
    while (3 ** (R + 1) - 1) * c / 2 <= Hs: R += 1
    if R < 2: return None
    hh = lambda i: (3 ** i - 1) * c / 2
    Rb = math.ceil(q / eps)
    L = bf(1) / 5
    adm = 2 * Rb * lam + lam + kap <= L - 1 - hh(R)
    beta = lambda i: 2 * Rb * lam + 2 * lam + 2 * kap + 5 * hh(i) + 7
    B = bf(1)
    mu = lambda i: 1 - q * (beta(i) + q) / B - q * q / B
    F = lambda i: math.exp(2 * q * (beta(i) + q) / B)
    Kf = lambda i: (1 + eps / mu(i)) * math.exp(2 * q * beta(i) / B) * F(i)
    if mu(R) <= 0.1 or mu(1) <= 0.1 or beta(R) + q > B / 4 or q * q > B / 8: return (float('inf'), 0.0, False)
    SB = 2 * Rb * lam * 3 * q / B
    ST = 1.01 * (math.sqrt(q) + q ** (1 / 3)) / (bf(1 / 6) - 1) + 2 * hh(1) * q * (1 + 3 * bf(-1 / 6)) / B
    U0 = (1 + eps / mu(1)) * math.exp(2 * q * beta(1) / B) * (1 + F(1) * (SB + ST))
    Th = lambda i: 3 * hh(i) + 2 * kap + 9 + 2 * DT
    def lPA(r):  # log of Lemma JT summed over tuples
        lp = sum(math.log(q * Th(i) / B) for i in range(1, r + 1)) + math.log(1 + 2 / B)
        la = math.log(4 * q * r * r) + (1 - D + r) * lnb
        m = max(lp, la); return m + math.log(math.exp(lp - m) + math.exp(la - m))
    chain = sum(Kf(r + 1) * math.exp(lPA(r)) for r in range(1, R))
    lrem = min(q * math.log(2) + math.log(Kf(R)) + lPA(R - 1), lPA(R) + q - math.log(1 - 2 * q * q / B))
    rem = math.exp(min(lrem, 50))
    Pmin = math.exp(-q) * (1 - 2 * q * q / B)
    exc = (R + 1) * (3 * math.exp((-1 / 3 - hh(1)) * lnb + q) + math.exp(-sigma * lnb + q) + 5 * math.exp((-4 / 3 - DT) * lnb + q)) / (1 - 2 * q * q / B)
    upper = (U0 + chain + rem + exc) / (1 - q / Rb)
    S = (64 * (W + hh(R)) * log2b <= B) and mu(R) > 0 and beta(R) + q <= B / 4 and adm
    # Theorem B (section 4.1 of the report), its own parameters: j_B = M + K' + 1, sigma = 1, h_T = kappa + 5
    sB = 1; WB = 160 * j + 53 * rho + sB + 5; lamB = 4 * (WB * (ell + 1) + j + 4)
    hT = kap + 5; betaA = 4 * lamB + 5 * hT + 2 * kap + 7; gA = B - betaA
    muB = 1 - q * (betaA + q) / B - q * q / B
    pilow = 12 * lamB * q / B
    tautop = 1.01 * (math.sqrt(q) + q ** (1 / 3)) / (bf(1 / 6) - 1) + 2 * hT * q * (1 + 3 * bf(-1 / 6)) / B
    dB = (2 / B + q * betaA / (B - q) + eps / muB + (1 + eps / muB) * (pilow * math.exp(4 * lamB * q / B) + 3 * bf(-1 / 3)
          + (5 * hT + 2 * kap + 7) * q / B + tautop) + 2 * lamB * q * (1 / gA + eps / (B * muB)))
    lower = 1 - dB
    if verbose:
        print(f"  k={k} q={q}: kappa={kap} c={c} R={R} h_R/b=2^{math.log2(hh(R)/B):.1f} D={D} sigma={sigma} "
              f"U0={U0:.4f} chain={chain:.2e} rem={rem:.2e} exc={exc:.2e} upper={upper:.4f} lower={lower:.4f} (S,adm)={S}")
    return upper, lower, S

if __name__ == "__main__":
    eps = 1 / 8
    for k in [100, 200, 400, 1000]:
        best = None; q = 1
        lo, hi = 1, 10 ** 6
        # monotone scan on a geometric then linear grid
        qs = sorted(set([int(1.05 ** i) for i in range(1, 400)]))
        for q in qs:
            r = u2(k, q, eps)
            if r is None: break
            up, low, S = r
            if S and up <= 1 + 3 * eps and low >= 1 - 2 * eps: best = q
        print(f"b=2^{k}: ln b={k*math.log(2):.1f}, (ln b)^2/(2 ln2 ln3)={(k*math.log(2))**2/(2*math.log(2)*math.log(3)):.0f}, "
              f"largest q (grid) with ratio in [1-2eps, 1+3eps], eps=1/8: {best}; eps*log3 b (Cor. U1 (a)) = {eps*k/math.log2(3):.1f}")
        if best: u2(k, best, eps, verbose=True)
