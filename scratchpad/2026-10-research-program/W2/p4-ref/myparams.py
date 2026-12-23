"""Referee re-evaluation of the bounds of Theorems B and U (W2/P4-SINGLE-LABELS.md 4.1, 5.2) as the referee reads
them; written independently of W2/p4/params.py.  b = 2^lb, prime b.  Everything relative to b in log2 space."""
import math
LN2 = math.log(2)

def par(lb, q, M, eps):
    Kp = math.ceil(max(math.e ** 2 * q, q + math.log(6 / eps)))
    rho = math.ceil((2 * q + math.log(4 / eps)) / (lb * LN2))
    j = M + Kp + 1; sig = 1; d = 3 * j + rho; kap = 26 * d + 1
    W = 160 * j + 53 * rho + sig + 5; lam = 4 * (W * (math.floor(lb) + 1) + j + 4)
    return Kp, rho, j, kap, W, lam

def ob(x, lb):            # x / b
    return 0.0 if x <= 0 else 2.0 ** (math.log2(x) - lb)

def deltaB(lb, q, M, eps):
    Kp, rho, j, kap, W, lam = par(lb, q, M, eps)
    hT = kap + 5
    # (S_B): b >= 64 (W + hT) log2 b ; 5 lam + kap <= m_T = L - 1 - hT with L >= (b - 2)/5
    if lb < 100 or lb < math.log2(64 * (W + hT) * lb) or lb < math.log2(5 * (5 * lam + kap + hT + 1) + 2):
        return None
    betaA = 4 * lam + 5 * hT + 2 * kap + 7; U = 5 * hT + 2 * kap + 7
    mu = 1 - ob(M * (betaA + M), lb) - ob(q * q, lb)
    gA_inv = ob(1, lb) / (1 - ob(betaA, lb))
    pilow = ob(12 * lam * q, lb)
    b6 = 2.0 ** (lb / 6)
    tau = 1.01 * (q ** 0.5 + q ** (1 / 3)) / (b6 - 1) + ob(2 * hT * q * (1 + 3 / b6), lb)
    D = (ob(2, lb) + ob(M * betaA, lb) / (1 - ob(M, lb)) + eps / mu
         + (1 + eps / mu) * (pilow * math.exp(4 * ob(lam * q, lb)) + 3 * 2.0 ** (-lb / 3) + ob(U * q, lb) + tau)
         + 2 * lam * M * (gA_inv + eps * ob(1, lb) / mu))
    return D

def upperU(lb, q, M, Mbar, eps, Rb, Hexp=None):
    """Theorem U's bound on #E/(#I_b P_b(m)).  H = b/(400 log2 b) (report) or b^Hexp (referee's repair)."""
    Kp, rho, j, kap, W, lam = par(lb, q, M, eps)
    lH = lb - math.log2(400 * lb) if Hexp is None else Hexp * lb
    # R_t = largest i with (3^i - 1)(kap + 5)/2 <= H, in log space (exact enough: off by one only at ties)
    Rt = math.floor((lH + 1 - math.log2(kap + 5)) / math.log2(3) + 1e-12)
    while Rt >= 1 and math.log2(3) * Rt + math.log2(1 - 3.0 ** (-Rt)) + math.log2(kap + 5) - 1 > lH: Rt -= 1
    lhR = math.log2(3) * Rt + math.log2(1 - 3.0 ** (-Rt)) + math.log2(kap + 5) - 1      # log2 of h_(R_t)
    def obl(lx): return 2.0 ** (lx - lb)
    beta_over_b = ob(2 * (Rb + 1) * lam + 2 * kap + 7, lb) + 5 * obl(lhR)
    mu = 1 - M * (beta_over_b + ob(M, lb)) - ob(q * q, lb)
    lnF = M * math.log(Mbar) + 2 * M * (beta_over_b + ob(M, lb))
    # all edge sums in natural-log space (they underflow doubles at large b)
    lSB = math.log(6 * Rb * lam * q) - lb * LN2
    lST_lead = math.log(1.01 * (q ** 0.5 + q ** (1 / 3))) - lb / 6 * LN2 + 1e-12
    lST_deep = math.log(2 * q) + (lhR - lb) * LN2
    mx = max(lSB, lST_lead, lST_deep)
    lsum = mx + math.log(sum(math.exp(x - mx) for x in (lSB, lST_lead, lST_deep)))
    lFS = lnF + lsum
    FS = math.exp(lFS) if lFS < 700 else float('inf')
    lnPb = -q - q * math.lgamma(Mbar + 1)                 # m = Mbar on every label; corrections O(M^2/b)
    absterm = math.exp(math.log(4) - lb / 3 * LN2 - lnPb)
    den = 1 - M / Rb - M / Rt
    up = (math.exp(2 * q * beta_over_b) * (1 + eps / mu) * (1 + FS) + absterm) / den
    lg = (lnF + lST_deep) / math.log(10)
    return up, dict(Rt=Rt, F=math.exp(min(700, lnF)), F_ST_deep=(f'1e{lg:.1f}'), den=den)

if __name__ == '__main__':
    print("Theorem B, q = M = 1, eps = 0.01, b = 2^100: Delta_B =", round(deltaB(100, 1, 1, 0.01), 5))
    for lb in (100, 1000):
        lo, hi = 0.0, lb / 2
        for _ in range(50):
            mid = (lo + hi) / 2; qq = max(1, round(2 ** mid)); D = deltaB(lb, qq, qq, 0.01)
            if D is not None and D <= 0.1: lo = mid
            else: hi = mid
        print(f"Theorem B, prime b = 2^{lb}, eps = 0.01: largest log2 q with Delta_B <= 0.1 = {lo:.2f} ({lo/lb:.3f} of log2 b)")
    print("Theorem U as stated (H = b/(400 log2 b)), eps = 0.01, R_b = ceil(M/0.02):")
    for (lb, q, M, Mb) in [(100, 1, 1, 1), (100, 1, 2, 2), (100, 3, 3, 1), (1000, 20, 20, 1)]:
        up, inf = upperU(lb, q, M, Mb, 0.01, math.ceil(M / 0.02))
        print(f"  lb={lb} q={q} M={M} Mbar={Mb}: upper {up:.4f}  R_t={inf['Rt']}")
    print("Corollary U1 regime, Mbar = 2 (m = 2 on every label), eps = 1/12, M = 2*floor(eps*log3(b)/2), R_b = ceil(M/eps):")
    for lb in (10 ** 3, 10 ** 4, 10 ** 5):
        eps = 1 / 12; M = 2 * math.floor(eps * lb / math.log2(3) / 2); q = M // 2
        up, inf = upperU(lb, q, M, 2, eps, math.ceil(M / eps))
        up2, inf2 = upperU(lb, q, M, 2, eps, math.ceil(M / eps), Hexp=5 / 6)
        print(f"  lb={lb:8d} M={M:6d}: as stated upper={up:.4g} (capped at e^700 if larger) (F*S_T,deep={inf['F_ST_deep']}, R_t={inf['Rt']});"
              f"  repaired H=b^(5/6): upper={up2:.4f} (R_t={inf2['Rt']}), 1+5eps={1+5*eps:.4f}")
    print("Same with m = 1 (Mbar = 1), eps = 1/12, M = q = floor(eps log3 b):")
    for lb in (10 ** 3, 10 ** 4, 10 ** 5):
        eps = 1 / 12; M = math.floor(eps * lb / math.log2(3))
        up, inf = upperU(lb, M, M, 1, eps, math.ceil(M / eps))
        print(f"  lb={lb:8d} M={M:6d}: upper={up:.4f}, F*S_T,deep={inf['F_ST_deep']}, 1+5eps={1+5*eps:.4f}")
    print("Proposition A as written (s = lambda, h = 0, m = 1, eps = 0.01): largest q with mu > 0, b = 2^lb")
    for lb in (100, 1000):
        lo, hi = 0.0, lb
        for _ in range(60):
            mid = (lo + hi) / 2; q = max(1, round(2 ** mid)); Kp, rho, j, kap, W, lam = par(lb, q, q, 0.01)
            bg = 4 * lam + 2 * kap + 7
            ok = 1 - ob(q * (bg + q), lb) - ob(q * q, lb) > 0 and lb >= math.log2(64 * W * lb)
            if ok: lo = mid
            else: hi = mid
        print(f"  lb={lb}: log2 q_max = {lo:.2f}   vs log2 of b/(1e5 log2 b) = {lb - math.log2(1e5 * lb):.2f}")
