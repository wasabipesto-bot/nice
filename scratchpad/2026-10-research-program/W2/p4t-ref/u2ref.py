"""Referee of P4T: independent evaluation of Theorem U2's explicit bound (W2/P4T-TOP-BAND.md 4.1) and Theorem B's
Delta_B (W2/P4-SINGLE-LABELS.md 4.1), prime b = 2^k (size only; pi <= 3/b), every label once, eps = 1/8.
Written from the statements, not from params_u2.py."""
import math
LN3 = math.log(3)

def common(k, q, eps):
    lnb = k * math.log(2)
    Kp = math.ceil(max(math.e ** 2 * q, q + math.log(6 / eps)))
    rho = math.ceil((2 * q + math.log(4 / eps)) / lnb)
    return lnb, Kp, rho

def lam_of(k, j, rho, sig):
    d = 3 * j + rho; kap = 26 * d + 1; W = 160 * j + 53 * rho + sig + 5
    return kap, W, 4 * (W * (k + 1) + j + 4)

def deltaB(k, q, eps):
    lnb, Kp, rho = common(k, q, eps); B = 2.0 ** k
    j = q + Kp + 1; kap, W, lam = lam_of(k, j, rho, 1); hT = kap + 5
    if B < 64 * (W + hT) * k or 5 * lam + kap > (B - 2) / 5 - 1 - hT: return None
    U = 5 * hT + 2 * kap + 7; bA = 4 * lam + U; gA = B - bA
    mu = 1 - q * (bA + q) / B - q * q / B
    b6 = 2.0 ** (k / 6)
    tau = 1.01 * (q ** .5 + q ** (1 / 3)) / (b6 - 1) + 2 * hT * q * (1 + 3 / b6) / B
    pil = 12 * lam * q / B
    return (2 / B + q * bA / (B - q) + eps / mu + (1 + eps / mu) * (pil * math.exp(4 * lam * q / B) + 3 * 2.0 ** (-k / 3)
            + U * q / B + tau) + 2 * lam * q * (1 / gA + eps / (B * mu)))

def upperU2(k, q, eps, detail=False):
    lnb, Kp, rho = common(k, q, eps); B = 2.0 ** k
    Rbar = math.ceil(lnb / LN3)
    sig = math.ceil((q + math.log(64 * Rbar / eps)) / lnb)
    j = q + Kp + 1; kap, W, lam = lam_of(k, j, rho, sig)
    DT = sig
    D = Rbar + 2 + math.ceil((q * math.log(2) + math.log(64 * q * Rbar ** 2 / eps)) / lnb)
    c = kap + 6 + DT + D
    Hs = min(math.floor(B / (40 * q)), math.floor(B / (64 * k)) - W)
    h = lambda i: (3 ** i - 1) * c // 2
    R = 0
    while h(R + 1) <= Hs: R += 1
    Rb = math.ceil(q / eps)
    L = (B + 3) / 5 - 1
    beta = lambda i: 2 * Rb * lam + 2 * lam + 2 * kap + 5 * h(i) + 7
    mu = lambda i: 1 - q * (beta(i) + q) / B - q * q / B
    S2 = R >= 2 and D <= L / 4 and 2 * Rb * lam + lam + kap <= L - 1 - h(R) and beta(R) + q <= B / 4 and mu(R) > 0
    if not S2: return None
    K = lambda i: (1 + eps / mu(i)) * math.exp(2 * q * beta(i) / B) * math.exp(2 * q * (beta(i) + q) / B)
    SB = 6 * Rb * lam * q / B
    nT1 = 2 * h(1)                                   # crude count of T'_1 positions (<= 2 h_1)
    STp = 1.01 * (q ** .5 + q ** (1 / 3)) / (2.0 ** (k / 6) - 1) + nT1 * q * (1 + 3 * 2.0 ** (-k / 6)) / B
    U0 = (1 + eps / mu(1)) * math.exp(2 * q * beta(1) / B) * (1 + math.exp(2 * q * (beta(1) + q) / B) * (SB + STp))
    th = lambda i: 3 * h(i) + 2 * kap + 9 + 2 * DT
    def logPi(r):
        a = sum(math.log(q * th(i) / B) for i in range(1, r + 1))
        bb = math.log(4 * q * r * r) + (1 - D + r) * lnb
        m = max(a, bb); return m + math.log(math.exp(a - m) + math.exp(bb - m))
    chain = sum(K(r + 1) * math.exp(logPi(r)) for r in range(1, R))
    lPb = -q + math.log(1 - 2 * q * q / B)          # lower bound of ln P_b(m) (Lemma W (c), g = b)
    last = min(q * math.log(2) + math.log(K(R)) + logPi(R - 1), logPi(R) - lPb)
    last = math.exp(min(last, 50.0))
    lx = [math.log(3) + (-1 / 3 - h(1)) * lnb, -sig * lnb, math.log(5) + (-4 / 3 - DT) * lnb]
    m = max(lx); lxi = m + math.log(sum(math.exp(v - m) for v in lx))
    lexc = math.log(R + 1) + lxi - lPb
    exc = math.exp(lexc) if lexc < 50 else float('inf')
    up = (U0 + chain + last + exc) / (1 - q / Rb)
    if detail: return up, dict(R=R, D=D, sig=sig, kap=kap, U0=U0, chain=chain, last=last, exc=exc)
    return up

if __name__ == '__main__':
    eps = 1 / 8
    for k in (100, 200, 400, 1000):
        grid = sorted(set(int(1.05 ** i) for i in range(1, 400)))
        best_grid = None
        for q in grid:
            u = upperU2(k, q, eps); dB = deltaB(k, q, eps)
            if u is None or dB is None: continue
            if u <= 1 + 3 * eps and 1 - dB >= 1 - 2 * eps: best_grid = q
        # first failure above best_grid on the integers (coarse then fine)
        q = best_grid; step = max(1, best_grid // 200)
        while True:
            u = upperU2(k, q + step, eps); dB = deltaB(k, q + step, eps)
            if u is None or dB is None or u > 1 + 3 * eps or 1 - dB < 1 - 2 * eps: break
            q += step
        u, info = upperU2(k, best_grid, eps, detail=True)
        u2_, info2 = (upperU2(k, q + step, eps, detail=True) or (None, {}))
        asym = (k * math.log(2)) ** 2 / (2 * math.log(2) * LN3)
        print(f"b=2^{k}: largest grid q = {best_grid} (upper {u:.4f}, 1-Delta_B {1-deltaB(k,best_grid,eps):.4f}, R={info['R']}); "
              f"largest integer q found (step {step}) = {q}; at q+step: {info2}; eps*log3 b = {eps*k/math.log2(3):.1f}; "
              f"(ln b)^2/(2 ln2 ln3) = {asym:.0f}")
