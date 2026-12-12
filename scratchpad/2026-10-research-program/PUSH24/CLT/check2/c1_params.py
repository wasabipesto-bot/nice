#!/usr/bin/env python3
"""Independent recomputation of PROOF.md §4: hypotheses (A1)-(A6) of Theorem A and its bound,
with the exact integer ceilings, at b = 2^k (k = 100, 101, 150, 200, 500, 1000) and b = 2^k + small.
Logs via Decimal (60 digits).  Standard library only."""
from decimal import Decimal as D, getcontext
import math
getcontext().prec = 80
E = D(1).exp()
PI = D("3.14159265358979323846264338327950288419716939937510582097494459230781640628620899")

def ln(x):
    return D(x).ln()

def ceil(x):
    i = int(x)
    return i if D(i) >= x else i + 1

def run(b):
    L = (b + 3) // 5
    ell = b.bit_length() - 1
    Lg = ln(b)
    B1 = (Lg / 6).exp() if False else (D(b).ln() / 6).exp() * (Lg ** (D(-2) / 3))
    Om = D("0.0255") * B1
    q = 2 * ceil(2 * E * E * Om * Om)
    rho = ceil(D("0.81") * q) + 2
    j = ceil(rho * Lg)
    lam = (161 * j + 53 * rho + 4) * (ell + 1)
    kap = 26 * (3 * j + rho) + 1
    eta = 6 * lam + 2 * kap + 13
    sqb = D(b).sqrt()
    A1 = q >= 4 * E * E * Om * Om
    A2 = (j >= E * E * q) and (j >= rho * Lg)
    # A3 in logs: rho*ln b >= ln(5e) + 2 ln(q+1) + q ln(49.28 Om sqrt b)
    lhs = rho * Lg
    rhs = ln(5 * E) + 2 * ln(q + 1) + q * ln(D("49.28") * Om * sqb)
    A3 = lhs >= rhs
    A4 = 3 * lam + kap + 2 <= L
    A5 = eta <= D("0.001") * b
    A6 = (Om <= D("0.15") * sqb) and (q <= D("0.24") * b)
    # sigma_g lower bound used: 0.3 sqrt b; compute also the true sigma_b
    sg = D("0.3") * sqb
    bound = (D(3) / b + (D("6.34") * (D(2) ** (-min(q, 10**6))) + D("0.66") / sg) / PI
             + D("3.048") / Om + 2 * eta / (sg * (2 * PI).sqrt()) + D("2.42") * eta / (sg * sg))
    unit = Lg ** (D(2) / 3) * (-(Lg / 6)).exp()
    cor = 180 * unit
    # true sigma_b
    getcontext().prec = 3 * len(str(b)) + 60
    x = (b * (1 - D(1) / b).ln()).exp()
    y = (b * (1 - D(2) / b).ln()).exp()
    s2 = b * (x - y) - D(b) * b * (x * x - y)
    getcontext().prec = 80
    # what eta/sigma_b actually is
    return dict(L=L, ell=ell, Om=float(Om), q=q, rho=rho, j=j, lam=lam, kap=kap, eta=eta,
                A=(A1, A2, A3, A4, A5, A6), A3margin=float(lhs - rhs), A5ratio=float(eta / b),
                bound=float(bound), ratio=float(bound / unit), cor=float(cor),
                eta_over_sigma=float(eta / s2.sqrt()), sigma_over_sqrtb=float(s2.sqrt() / sqb),
                c0dev=float(s2 - (1 / E) * (1 - 2 / E) * b))

for k in [100, 101, 150, 200, 300, 1000, 3000]:
    for off in [0, 1, 2]:
        b = 2 ** k + off
        if b % 5 == 1:
            continue
        r = run(b)
        print(f"b=2^{k}+{off}: Om={r['Om']:.4g} q={r['q']:.4g} rho={r['rho']:.4g} j={r['j']:.4g} "
              f"lam={r['lam']:.4g} eta={r['eta']:.4g} hyps={r['A']} A3margin={r['A3margin']:.4g} "
              f"eta/b={r['A5ratio']:.3g} eta/sigma_b={r['eta_over_sigma']:.4g} sigma/sqrt b={r['sigma_over_sqrtb']:.6f} "
              f"sigma^2-c0 b={r['c0dev']:.5f}")
        print(f"     ThmA bound={r['bound']:.6g} = {r['ratio']:.3f} * L^(2/3) b^(-1/6); Cor A RHS 180*...={r['cor']:.6g}")

# where does 180 (ln b)^(2/3) b^(-1/6) cross 1 ?
lo, hi = 1.0, 400.0  # in log2 b
f = lambda t: math.log(180) + (2/3) * math.log(t * math.log(2)) - t * math.log(2) / 6
for _ in range(200):
    mid = (lo + hi) / 2
    if f(mid) > 0: lo = mid
    else: hi = mid
print(f"180 (ln b)^(2/3) b^(-1/6) = 1 at log2 b = {lo:.3f}")
