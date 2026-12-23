"""Parameters and the error budget Delta of Theorem B (W2/P4-SINGLE-LABELS.md, section 4).

Works with log2 b (b may be astronomically large).  Pure arithmetic, no claims beyond evaluating the
formulas of the report.  Usage: python3 params.py
"""
import math

E2 = math.e ** 2


def params(lb, q, M, eps):
    """lb = log2 b.  Returns the dict of parameters of Theorem B (sigma = 1, c_T = 1)."""
    lnb = lb * math.log(2)
    ell = math.floor(lb)                       # l = floor(log2 b)
    Kp = math.ceil(max(E2 * q, q + math.log(6 / eps)))
    rho = math.ceil((2 * q + math.log(4 / eps)) / lnb)
    j = M + Kp + 1
    sigma = 1
    d = 3 * j + rho
    kappa = 26 * d + 1
    W = 160 * j + 53 * rho + sigma + 5
    lam = 4 * (W * (ell + 1) + j + 4)
    hT = kappa + 5
    return dict(Kp=Kp, rho=rho, j=j, d=d, kappa=kappa, W=W, lam=lam, hT=hT)


def check_size(lb, p):
    """(S) at h = hT and 5*lam + kappa <= m_T = L - 1 - hT, with L >= (b-1)/5.  In log2 form."""
    b_needed_S = math.log2(64 * (p['W'] + p['hT']) * lb)          # log2 of 64 (W + h) log2 b
    # 5 lam + kappa + hT + 2 <= (b - 1)/5 - 1  <=  L - 1
    b_needed_A = math.log2(5 * (5 * p['lam'] + p['kappa'] + p['hT'] + 3) + 1)
    return lb >= 100 and lb >= b_needed_S and lb >= b_needed_A


def delta(lb, q, M, eps, omega=1, prime=True):
    """Upper bound for Delta of Theorem B, computed in log2 space (b = 2^lb may be huge).
    prime=True: b prime >= 5 (every bottom position has probability <= 3/b per label).
    prime=False: general b with omega = omega(b), using Z2 <= 4^omega b^(1/2), Z3 <= 6^omega b^(2/3)."""
    p = params(lb, q, M, eps)
    if not check_size(lb, p):
        return None, p
    L2 = math.log2
    def ov_b(x):                      # x / b for x > 0
        return 2.0 ** (L2(x) - lb) if x > 0 else 0.0
    lam, kappa, hT = p['lam'], p['kappa'], p['hT']
    U = 5 * (1 + hT) + 2 * kappa + 2
    betaA = 4 * lam + U
    muA = 1 - ov_b(M * (betaA + M)) - ov_b(q * q)
    if prime:
        beta_low = ov_b(q * 4 * lam * 3)
    else:
        beta_low = (2.0 ** (L2(q) + 2 * omega - lb / 2) + 2.0 ** (L2(q) + omega * L2(6) - lb / 3)
                    + ov_b(q * 4 * lam) + 2.0 ** (L2(14 * q) + omega * L2(3) - lb / 2))
    b16 = 2.0 ** (-lb / 6)
    tau_top = 1.01 * (q ** 0.5 + q ** (1 / 3)) * b16 / (1 - b16) + ov_b(2 * (hT - 2) * q * (1 + 2 * b16))
    terms = dict(
        exceptional=ov_b(2),
        M1=eps / muA,
        g_vs_b=ov_b(M * betaA) * 1.01,
        bottom=(1 + eps / muA) * beta_low * math.exp(min(700.0, 4 * ov_b(lam * q))),
        partial0=(1 + eps / muA) * 3 * 2.0 ** (-lb / 3),
        topgap=(1 + eps / muA) * ov_b(U * q),
        topdet=(1 + eps / muA) * tau_top,
        band=ov_b(2 * lam * M) * 1.01 + ov_b(2 * lam * M) * eps / muA,
    )
    return sum(terms.values()), dict(p, **terms)


if __name__ == '__main__':
    eps = 0.01
    print("q=M=1 (one label, exactly once), eps=0.01, prime b: smallest log2 b with Delta <= 0.1")
    for lb in range(100, 400):
        D, info = delta(lb, 1, 1, eps)
        if D is not None and D <= 0.1:
            print(" log2 b =", lb, "Delta =", round(D, 4), {k: info[k] for k in ('j', 'rho', 'kappa', 'lam', 'hT')})
            break
    print("\nlargest q = 2^x (m = 1, M = q) with Delta <= 0.1, eps = 0.01 (x to 0.01), prime b / prime power b")
    for lb in [100, 128, 200, 256, 400, 512, 1000]:
        out = []
        for pr in (True, False):
            lo, hi = 0.0, lb
            for _ in range(60):
                mid = (lo + hi) / 2
                qq = max(1, int(round(2 ** mid)))
                D, _ = delta(lb, qq, qq, eps, prime=pr)
                if D is not None and D <= 0.1:
                    lo = mid
                else:
                    hi = mid
            out.append(lo)
        print(f" log2 b = {lb:6d}: log2 q_max prime = {out[0]:9.2f} ({out[0]/lb:.3f} of log2 b)   prime power = {out[1]:9.2f} ({out[1]/lb:.3f})")
    print("\nbreakdown at log2 b = 1000, q = M = 2^200, prime b, eps = 0.01")
    D, info = delta(1000, 2 ** 200, 2 ** 200, eps)
    for k, v in info.items():
        print("  ", k, v)
    print("  Delta =", D)


def deltaU(lb, q, M, Mbar, eps, Rb, prime=True, omega=1, cap56=False):
    """Error budget of Theorem U (two-sided, all positions) in log2 space.  Returns (lower, upper, info):
    lower/upper bound the ratio #E / (#I_b * P_b(m)).  Rb = number of bottom levels."""
    p = params(lb, q, M, eps)
    L2 = math.log2
    lam, kappa, W = p['lam'], p['kappa'], p['W']
    # top ladder: h_i = (3^i - 1)(kappa + 5)/2, i >= 1, up to H_max = b / (400 log2 b)
    lHmax = (5 * lb / 6) if cap56 else (lb - L2(400 * lb))   # cap56: referee's repair H = b^(5/6)
    Rt = 0
    while L2((3 ** (Rt + 1) - 1) * (kappa + 5) // 2) <= lHmax:
        Rt += 1
    if Rt < 1:
        return None, None, p
    hs = [(3 ** i - 1) * (kappa + 5) // 2 for i in range(1, Rt + 1)]
    hR = hs[-1]
    # size conditions: (S) at h = hR, and 2(Rb+1)lam + lam + kappa + hR + 1 <= L, L >= (b-1)/5
    ok = lb >= 100 and lb >= L2(64 * (W + hR) * lb) and lb >= L2(5 * (2 * (Rb + 1) * lam + lam + kappa + hR + 3) + 1)
    if not ok:
        return None, None, dict(p, Rt=Rt, hR=hR)
    def ov_b(x):
        return 2.0 ** (L2(x) - lb) if x > 0 else 0.0
    beta = 2 * (Rb + 2) * lam + 5 * hR + 2 * kappa + 7
    mu = 1 - ov_b(M * (beta + M)) - ov_b(q * q)
    F = Mbar ** M * math.exp(min(700.0, 2 * ov_b(M * (beta + M))))
    S_G = ov_b(2 * lam * q) * 1.0000001
    umax = Rb * lam
    if prime:
        S_B = ov_b(3 * 2 * umax * q)
    else:
        S_B = (2.0 ** (L2(q) + 2 * omega - lb / 2) + 2.0 ** (L2(q) + omega * L2(6) - lb / 3)
               + ov_b(2 * umax * q) + 2.0 ** (L2(14 * q) + omega * L2(3) - lb / 2))
    b16 = 2.0 ** (-lb / 6)
    S_T = 1.01 * (q ** 0.5 + q ** (1 / 3)) * b16 / (1 - b16) + ov_b(2 * hR * q * (1 + 2 * b16))
    avgTheta = 3 * sum(hs) / Rt + 2 * kappa + 9
    e2 = math.exp(min(700.0, 2 * ov_b(q * beta)))
    # log2 of a lower bound for P_b(m): e^{-q} (1 - M^2/b - q^2/b) / m!,  m! <= (Mbar!)^q
    lPb = -q / math.log(2) + L2(max(1e-300, 1 - ov_b(M * M) - ov_b(q * q))) - q * L2(math.factorial(Mbar))
    absT = 2.0 ** (L2(4) - lb / 3 - lPb)        # 4 b^(-1/3) / P_b
    absT2 = 2.0 ** (L2(5) - 4 * lb / 3 - lPb)   # 5 b^(-4/3) / P_b
    low = ((1 - 4 * 2.0 ** (-lb / 3)) * (1 - ov_b(M * beta) * 1.01) * (1 - eps / mu)
           - (1 + eps / mu) * (F + 1) * (S_B + S_T) * e2
           - (1 + eps / mu) * F * e2 * (S_G + ov_b(2 * lam * M) * 1.01 + ov_b(avgTheta * q) + S_T) - absT2)
    # NOTE: 'low' is a variant lower bound (contains F and band terms), not Theorem B's Delta_B
    up = (e2 * (1 + eps / mu) * (1 + (F + 1) * (S_B + S_T)) + absT) / (1 - M / Rb - M / Rt)
    return low, up, dict(p, Rt=Rt, hR=hR, beta=beta, F=F, S_B=S_B, S_T=S_T, S_G=S_G, avgTheta=avgTheta,
                         M_over_Rt=M / Rt, M_over_Rb=M / Rb)


if __name__ == '__main__':
    print("\nTheorem U (two-sided, all positions): ratio #E/(#I_b P_b(m)) in [lower, upper]; eps = 0.01, Rb = ceil(M/0.02)")
    for lb in [100, 200, 1000]:
        for (q, M, Mb) in [(1, 1, 1), (2, 2, 1), (3, 3, 1), (5, 5, 1), (1, 2, 2), (3, 6, 2), (10, 10, 1), (20, 20, 1)]:
            Rb = math.ceil(M / 0.02)
            lo_, up_, inf = deltaU(lb, q, M, Mb, 0.01, Rb)
            if lo_ is None:
                print(f" log2 b={lb:5d} q={q:3d} M={M:3d} Mbar={Mb}: size condition fails"); continue
            print(f" log2 b={lb:5d} q={q:3d} M={M:3d} Mbar={Mb}: [{lo_:.4f}, {up_:.4f}]  R_t={inf['Rt']} M/R_t={inf['M_over_Rt']:.3f} F={inf['F']:.3g}")

    print("\nTheorem U upper end with the repaired ladder H = b^(5/6), Mbar = 2, eps(M1) = 0.01, Rb = ceil(M/eps_avg), eps_avg = 1/12, M = floor(log3(b)/12)")
    for lb in [600, 800, 1000]:
        M = int(lb * math.log(2) / math.log(3) / 12)
        q = (M + 1) // 2
        lo_, up_, inf = deltaU(lb, q, M, 2, 0.01, math.ceil(M * 12), cap56=True)
        lo2, up2, inf2 = deltaU(lb, q, M, 2, 0.01, math.ceil(M * 12), cap56=False)
        print(f" log2 b={lb}: q={q} M={M} Mbar=2: upper (H=b^(5/6)) = {up_ if up_ is None else round(up_,4)}  R_t={inf.get('Rt')};  upper (H=b/(400 log2 b)) = {up2 if up2 is None else '%.3g' % up2}")
    print("\nTheorem B, Delta_B at q = M = 1, b = 2^100, prime, eps = 0.01:", round(delta(100, 1, 1, 0.01)[0], 5))
