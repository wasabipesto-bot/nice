# Reading B, own code: hypotheses (A1)-(A6) and the Theorem A bound under the Corollary A parameter choice.
import math
from decimal import Decimal as D, getcontext
getcontext().prec = 400

def sigma2(b, g):
    bD = D(b)
    x = (1 - 1/bD) ** g
    y = (1 - 2/bD) ** g
    return bD*(bD-1)*y + bD*x - bD*bD*x*x

def run(b):
    assert b % 5 != 1 and b >= 2**100
    Lc = math.log(b)                      # script L = ln b (float; b <= 2^3000 fine via math.log on int)
    ell = b.bit_length() - 1              # floor(log2 b)
    L = (b + 3)//5
    B1 = math.exp(Lc/6) * Lc**(-2/3)
    Om = 0.0255*B1
    q = 2*math.ceil(2*math.e**2*Om**2)
    rho = math.ceil(0.81*q) + 2
    j = math.ceil(rho*Lc)
    lam = (161*j + 53*rho + 4)*(ell + 1)
    kap = 26*(3*j + rho) + 1
    eta = 6*lam + 2*kap + 13
    m = L - 2
    g = 5*m - 2*kap - 2 - 6*lam
    ok = {}
    ok['A1'] = q >= 4*math.e**2*Om**2 and q % 2 == 0 and Om >= 1
    ok['A2'] = j >= math.e**2*q and j >= rho*Lc
    # A3 in logs: rho*ln b >= ln(5e) + 2 ln(q+1) + q ln(49.28 Om sqrt b)
    ok['A3'] = rho*Lc >= math.log(5*math.e) + 2*math.log(q+1) + q*(math.log(49.28*Om) + Lc/2)
    ok['A4'] = 3*lam + kap + 2 <= L
    ok['A5'] = 1000*eta <= b
    ok['A6'] = Om <= 0.15*math.sqrt(b) and q <= 0.24*b
    ok['g-range'] = b - eta <= g <= b - 7
    s2 = sigma2(b, g) if b < 2**550 else D(b)*D(0.0972) - D(0.7) - D(4.03)*D(eta)  # lower bound, Lemma 3(c),(b)
    sg = float(s2.sqrt())
    ok['sigma_g>=0.3sqrt b'] = sg >= 0.3*math.sqrt(b)
    ok['q<=e sg^2'] = q <= math.e*float(s2)
    ok['Om<=sg/2'] = Om <= sg/2
    # bound of Theorem A (log-safe for the centring term)
    log_cent = math.log(2*Om/math.pi + 0.4) + math.log(10*math.e) + (1 - rho)*Lc - math.log(sg)
    terms = [3/b, (6.34*2.0**(-min(q, 1000)) + 0.66/sg)/math.pi, 3.048/Om, 2*eta/(sg*math.sqrt(2*math.pi)),
             2.42*eta/sg**2, math.exp(max(log_cent, -700))]
    bound = sum(terms)
    rhs = 180*Lc**(2/3)*b**(-1/6) if b < 2**1000 else 180*math.exp((2/3)*math.log(Lc) - Lc/6)
    unit = math.exp((2/3)*math.log(Lc) - Lc/6)
    return ok, bound, rhs, bound/unit, dict(B1=B1, Om=Om, q=q, rho=rho, j=j, eta=eta, eta_over_b=eta/b,
                                            log_cent=log_cent, terms=terms)

for b in [2**100 + 1, 2**100 + 2, 2**100 + 3, 2**100 + 4, 2**101, 3*2**99 + 2, 2**150 + 2, 2**200, 2**400, 2**700 + 2, 2**1000, 2**1020 + 2]:
    if b % 5 == 1: b += 1
    ok, bound, rhs, ratio, info = run(b)
    print(f"b=2^{math.log2(b):.4f} all-ok={all(ok.values())} bound={bound:.6g} rhs={rhs:.6g} margin={(rhs-bound)/rhs:.4%} ratio={ratio:.3f}")
    if not all(ok.values()): print("   FAIL", ok)
    if b < 2**101: print("   ", {k: (round(v, 3) if isinstance(v, float) else v) for k, v in info.items() if k != 'terms'},
                         [f"{t:.4g}" for t in info['terms']])
