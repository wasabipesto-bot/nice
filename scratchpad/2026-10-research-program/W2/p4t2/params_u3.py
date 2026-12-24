"""Arithmetic for Theorem U3 of W2/P4T2-BAND-JOINT.md: the explicit bound (prime b of size 2^k, m = 1, eps = 1/8),
minimised over the stopping level R' and the cut k0; largest q on a grid with upper <= 1 + 3 eps and Theorem B's
lower >= 1 - 2 eps.  Arithmetic only (logs throughout)."""
import math

def lse(*xs):
    m = max(xs); return m + math.log(sum(math.exp(x - m) for x in xs))

def lbinom_cum(q, k0):  # ln sum_{k<=k0} C(q,k), upper bound ln((k0+1) C(q,k0)) for k0 <= q/2, else q ln 2
    if k0 >= q / 2: return q * math.log(2)
    return math.log(k0 + 1) + math.lgamma(q + 1) - math.lgamma(k0 + 1) - math.lgamma(q - k0 + 1)

def u3(k, q, eps=1 / 8, verbose=False):
    lnb = k * math.log(2); ell = k; B = math.exp(lnb) if k < 1000 else None
    Bf = lambda: math.exp(lnb)
    Kp = math.ceil(max(math.e ** 2 * q, q + math.log(6 / eps)))
    rho = math.ceil((2 * q + math.log(4 / eps)) / lnb)
    Rbar = math.ceil(lnb / math.log(3))
    sigma = math.ceil((q + math.log(64 * Rbar / eps)) / lnb)
    j = q + Kp + 1; d = 3 * j + rho; kap = 26 * d + 1
    W = 160 * j + 53 * rho + sigma + 5; lam = 4 * (W * (ell + 1) + j + 4)
    DT = sigma
    D = Rbar + 4 + math.ceil((q + math.log(1024 * q * Rbar ** 2 / eps)) / lnb)
    c = kap + 6 + DT + D
    b = Bf()
    Hs = min(b / (40 * q), b / (64 * k)) - W
    R = 0
    while (3 ** (R + 1) - 1) * c / 2 <= Hs: R += 1
    if R < 2: return None
    hh = lambda i: (3 ** i - 1) * c / 2
    Rb = math.ceil(q / eps)
    beta = lambda i: 2 * Rb * lam + 2 * lam + 2 * kap + 5 * hh(i) + 7
    mu = lambda i: 1 - q * (beta(i) + q) / b - q * q / b
    if mu(R) <= 0.1 or beta(R) + q > b / 4 or 2 * Rb * lam + lam + kap > b / 5 - 2 - hh(R): return (float('inf'), 0, False)
    F = lambda i: math.exp(2 * q * (beta(i) + q) / b)
    Kf = lambda i: (1 + eps / mu(i)) * math.exp(2 * q * beta(i) / b) * F(i)
    SB = 2 * Rb * lam * 3 * q / b
    ST = 1.01 * (math.sqrt(q) + q ** (1 / 3)) / (math.exp(lnb / 6) - 1) + 2 * hh(1) * q * (1 + 3 * math.exp(-lnb / 6)) / b
    U0 = (1 + eps / mu(1)) * math.exp(2 * q * beta(1) / b) * (1 + F(1) * (SB + ST))
    Th = lambda i: 3 * hh(i) + 2 * kap + 9 + 2 * DT
    cum = [0.0]
    for i in range(1, R + 1): cum.append(cum[-1] + math.log(q * Th(i) / b))
    lPi = lambda r: lse(cum[r], math.log(4 * q * r * r) + (1 - D + r) * lnb) if r >= 1 else 0.0
    lPi2 = lambda r: lse(cum[r], math.log(8 * q * r * r) + (2 - D + r) * lnb)
    lP = -q + math.log(1 - 2 * q * q / b)
    best = None
    chains = [0.0, 0.0]
    for r in range(1, R): chains.append(chains[-1] + Kf(r + 1) * math.exp(lPi(r)))
    Rps = list(range(2, R + 1))
    for Rp in Rps:
        chain = chains[Rp]
        exc = (Rp + 1) * (3 * math.exp((-1 / 3 - hh(1)) * lnb - lP) + math.exp(-sigma * lnb - lP) + 5 * math.exp((-4 / 3 - DT) * lnb - lP))
        k0s = sorted(set([0, 1, 2, 3] + [int(1.05 ** i) for i in range(1, 450) if int(1.05 ** i) <= q]))
        for k0 in k0s:
            s0 = math.ceil((k0 + 1) / 2)
            l1 = math.log(Kf(Rp)) + lbinom_cum(q, k0) + lPi(Rp - 1)
            x = math.e * q * Th(Rp) / (s0 * b)
            l2 = math.log(2) + s0 * math.log(x) + lPi2(Rp - 1) - lP if x < 1 else 50
            rem = math.exp(min(l1, 50)) + math.exp(min(l2, 50))
            up = (U0 + chain + rem + exc) / (1 - q / Rb)
            if best is None or up < best[0]: best = (up, Rp, k0, rem, chain, exc)
    # Theorem B lower bound
    WB = 160 * j + 53 * rho + 6; lamB = 4 * (WB * (ell + 1) + j + 4); hT = kap + 5
    betaA = 4 * lamB + 5 * hT + 2 * kap + 7; muB = 1 - q * (betaA + q) / b - q * q / b
    tau = 1.01 * (math.sqrt(q) + q ** (1 / 3)) / (math.exp(lnb / 6) - 1) + 2 * hT * q * (1 + 3 * math.exp(-lnb / 6)) / b
    dB = (2 / b + q * betaA / (b - q) + eps / muB + (1 + eps / muB) * (12 * lamB * q / b * math.exp(4 * lamB * q / b)
          + 3 * math.exp(-lnb / 3) + (5 * hT + 2 * kap + 7) * q / b + tau) + 2 * lamB * q * (1 / (b - betaA) + eps / (b * muB)))
    if verbose:
        print(f"  k={k} q={q}: R={R} best R'={best[1]} k0={best[2]} upper={best[0]:.4f} rem={best[3]:.2e} chain={best[4]:.2e} "
              f"exc={best[5]:.2e} lower={1-dB:.4f} D={D} kappa={kap}")
    return best[0], 1 - dB, True

if __name__ == "__main__":
    eps = 1 / 8
    for k in [100, 200, 400, 1000]:
        lnb = k * math.log(2); best = None
        good = lambda q: (lambda r: r is not None and r[2] and r[0] <= 1 + 3 * eps and r[1] >= 1 - 2 * eps)(u3(k, q, eps))
        lo, hi = 1, 1
        while good(hi * 2): hi *= 2
        lo, hi = hi, hi * 2          # good(lo), not good(hi): bisect to 2 %
        while hi > lo * 1.02:
            mid = int((lo * hi) ** 0.5)
            if good(mid): lo = mid
            else: hi = mid
        best = lo
        asym = lnb ** 3 / (6 * math.sqrt(3) * math.log(3) * math.log(lnb))
        print(f"b=2^{k}: largest q (grid) for Theorem U3: {best}; U2 (W2/P4T-TOP-BAND.md): see its table; "
              f"c1 (ln b)^3/ln ln b with c1 = 1/(6 sqrt3 ln3): {asym:.0f}")
        if best: u3(k, best, eps, verbose=True)
