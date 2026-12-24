"""Referee of P4T2: independent evaluation of Theorem U3's explicit bound (W2/P4T2-BAND-JOINT.md 4.1, parameters of
W2/P4T-TOP-BAND.md 4.1 with the new D) and of Theorem B's Delta_B; prime b = 2^k (size only; pi <= 3/b), m = 1,
eps = 1/8.  Written from the statements, not from params_u3.py.  The bound is minimised over R' in [2, R] and over
k0 on a fine grid (any choice is allowed by the theorem).  Largest q: scan of a 1 % geometric grid over [qlo, qhi],
reporting the largest passing q AND whether any larger grid point passes (non-monotonicity check)."""
import math, sys
LN3 = math.log(3)

def lse(xs):
    m = max(xs); return m + math.log(sum(math.exp(x - m) for x in xs))

def lB(q, k0):          # ln sum_{k<=k0} C(q,k): exact-ish upper bound
    if 2 * k0 >= q: return q * math.log(2)
    return math.log(k0 + 1) + math.lgamma(q + 1) - math.lgamma(k0 + 1) - math.lgamma(q - k0 + 1)

def lam_of(k, j, rho, sig):
    d = 3 * j + rho; kap = 26 * d + 1; W = 160 * j + 53 * rho + sig + 5
    return kap, W, 4 * (W * (k + 1) + j + 4)

def deltaB(k, q, eps):
    lnb = k * math.log(2); B = 2.0 ** k
    Kp = math.ceil(max(math.e ** 2 * q, q + math.log(6 / eps))); rho = math.ceil((2 * q + math.log(4 / eps)) / lnb)
    j = q + Kp + 1; kap, W, lam = lam_of(k, j, rho, 1); hT = kap + 5
    if B < 64 * (W + hT) * k or 5 * lam + kap > (B - 2) / 5 - 1 - hT: return None
    U = 5 * hT + 2 * kap + 7; bA = 4 * lam + U
    mu = 1 - q * (bA + q) / B - q * q / B
    b6 = 2.0 ** (k / 6)
    tau = 1.01 * (q ** .5 + q ** (1 / 3)) / (b6 - 1) + 2 * hT * q * (1 + 3 / b6) / B
    return (2 / B + q * bA / (B - q) + eps / mu + (1 + eps / mu) * (12 * lam * q / B * math.exp(4 * lam * q / B)
            + 3 * 2.0 ** (-k / 3) + U * q / B + tau) + 2 * lam * q * (1 / (B - bA) + eps / (B * mu)))

def upperU3(k, q, eps):
    lnb = k * math.log(2); B = 2.0 ** k
    Kp = math.ceil(max(math.e ** 2 * q, q + math.log(6 / eps))); rho = math.ceil((2 * q + math.log(4 / eps)) / lnb)
    Rbar = math.ceil(lnb / LN3)
    sig = math.ceil((q + math.log(64 * Rbar / eps)) / lnb)
    j = q + Kp + 1; kap, W, lam = lam_of(k, j, rho, sig); DT = sig
    D = Rbar + 4 + math.ceil((q + math.log(1024 * q * Rbar ** 2 / eps)) / lnb)
    c = kap + 6 + DT + D
    Hs = min(math.floor(B / (40 * q)), math.floor(B / (64 * k)) - W)
    h = lambda i: (3.0 ** i - 1) * c / 2
    R = 0
    while h(R + 1) <= Hs: R += 1
    Rb = math.ceil(q / eps); L = (B + 3) / 5 - 1
    beta = lambda i: 2 * Rb * lam + 2 * lam + 2 * kap + 5 * h(i) + 7
    mu = lambda i: 1 - q * (beta(i) + q) / B - q * q / B
    if not (R >= 2 and D <= L / 4 and 2 * Rb * lam + lam + kap <= L - 1 - h(R) and beta(R) + q <= B / 4 and mu(R) > 0):
        return None
    lK = lambda i: math.log(1 + eps / mu(i)) + 2 * q * beta(i) / B + 2 * q * (beta(i) + q) / B
    SB = 6 * Rb * lam * q / B
    STp = 1.01 * (q ** .5 + q ** (1 / 3)) / (2.0 ** (k / 6) - 1) + 2 * h(1) * q * (1 + 3 * 2.0 ** (-k / 6)) / B
    U0 = (1 + eps / mu(1)) * math.exp(2 * q * beta(1) / B) * (1 + math.exp(2 * q * (beta(1) + q) / B) * (SB + STp))
    th = lambda i: 3 * h(i) + 2 * kap + 9 + 2 * DT
    cum = [0.0]
    for i in range(1, R + 1): cum.append(cum[-1] + math.log(q * th(i) / B))
    lPi = lambda r: lse([cum[r], math.log(4 * q * r * r) + (1 - D + r) * lnb])
    lPi2 = lambda r: lse([cum[r], math.log(8 * q * r * r) + (2 - D + r) * lnb])
    lPb = -q + math.log(1 - 2 * q * q / B)
    lxi = lse([math.log(3) + (-1 / 3 - h(1)) * lnb, -sig * lnb, math.log(5) + (-4 / 3 - DT) * lnb])
    chain = 0.0; best = None
    k0grid = sorted(set([0, 1, 2, 3] + [int(round(1.04 ** i)) for i in range(1, 600) if 1.04 ** i <= q]))
    for Rp in range(2, R + 1):
        if Rp >= 2: chain += math.exp(lK(Rp) + lPi(Rp - 1))     # adds K_(r+1) Pi_r for r = Rp - 1
        exc = math.exp(min(50, math.log(Rp + 1) + lxi - lPb))
        x = math.e * q * th(Rp) / B
        a1 = lK(Rp) + lPi(Rp - 1); a2 = math.log(2) + lPi2(Rp - 1) - lPb
        T1 = lambda k0: a1 + lB(q, k0)
        T2 = lambda k0: (a2 + ((k0 + 2) // 2) * math.log(x / ((k0 + 2) // 2))) if x < (k0 + 2) // 2 else 50.0
        lo_, hi_ = 0, q                       # integer bisection for the crossing of T1 (increasing) and T2
        while hi_ - lo_ > 1:
            mid = (lo_ + hi_) // 2
            if T1(mid) < T2(mid): lo_ = mid
            else: hi_ = mid
        for k0 in range(max(0, lo_ - 4), min(q, hi_ + 4) + 1):
            up = (U0 + chain + math.exp(min(T1(k0), 50)) + math.exp(min(T2(k0), 50)) + exc) / (1 - q / Rb)
            if best is None or up < best[0]: best = (up, Rp, k0, R)
    return best

if __name__ == '__main__':
    eps = 1 / 8
    for k in [int(a) for a in sys.argv[1:]]:
        qs = sorted(set(int(round(1.02 ** i)) for i in range(1, 900)))
        ok = []
        for q in qs:
            u = upperU3(k, q, eps); dB = deltaB(k, q, eps)
            good = u is not None and dB is not None and u[0] <= 1 + 3 * eps and 1 - dB >= 1 - 2 * eps
            ok.append((q, good, u))
            if not good and q > 10 * max([p for p, g, _ in ok if g] + [1]): break
        passing = [p for p, g, _ in ok if g]; qmax = max(passing)
        fails_below = [p for p, g, _ in ok if (not g) and p < qmax]
        info = [u for p, g, u in ok if p == qmax][0]
        print(f"b=2^{k}: largest passing q on 2% grid = {qmax} (upper {info[0]:.4f}, R'={info[1]}, k0={info[2]}, R={info[3]}); "
              f"failing grid points below it: {len(fails_below)}; c1(ln b)^3/ln ln b = "
              f"{(k*math.log(2))**3/(6*math.sqrt(3)*LN3*math.log(k*math.log(2))):.0f}", flush=True)
