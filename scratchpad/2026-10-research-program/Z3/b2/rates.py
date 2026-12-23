"""Z-B2: recompute the companion's rate table and compare with the uniform-model optimum.

(1) C(lam,q) = .8 + .2[I(lam) + (1-lam) KL(q||lam)], Z(lam,q) = 1 - .2(1-lam) exp(-(1-q)).
(2) Uniform model: on X and Y the middle is L draws with replacement from the L labels of D, so
    U >= theta*b  <=>  occupied fraction of D >= kappa = 1 - (1-theta)/.2 (limit L/b = .2).
    Rate of Pr(X, Y, U >= theta b) in the model = .8 + .2*J(kappa), J the occupancy LDP rate
    (L balls, L boxes), by the saddle point of k! S(n,k).  Checked against an exact DP at finite L.
(3) Best Z of the companion's construction at rate <= .85 / .867, with and without the window cap lam < 1/3.
Standard library only.
"""
import math

def I(t):
    return t + (1 - t) * math.log(1 - t)

def KL(q, l):
    a = 0.0 if q == 0 else q * math.log(q / l)
    return a + (1 - q) * math.log((1 - q) / (1 - l))

def C(l, q):
    return .8 + .2 * (I(l) + (1 - l) * KL(q, l))

def Z(l, q):
    return 1 - .2 * (1 - l) * math.exp(-(1 - q))

print("table:")
for l, q in ((.332, .034), (.332, 0.0), (83 / 250, 17 / 500)):
    print(f"  lam={l} q={q}: C={C(l, q):.10f}  Z={Z(l, q):.10f}")

def t_of_kappa(k):
    # kappa = (1 - e^-t)/t, decreasing in t; solve by bisection
    lo, hi = 1e-12, 50.0
    for _ in range(200):
        m = (lo + hi) / 2
        if (1 - math.exp(-m)) / m > k:
            lo = m
        else:
            hi = m
    return (lo + hi) / 2

def J(k):
    """occupancy LDP rate for L balls in L boxes, occupied fraction exactly k (k > 1-1/e)."""
    t = t_of_kappa(k)
    H = -k * math.log(k) - (1 - k) * math.log(1 - k)
    return -(H - 1 + k * math.log(math.expm1(t)) - math.log(t))

# exact check at finite L: log Pr(occupied = k) via DP in log space
def exact_logpmf(Lb):
    lp = [-math.inf] * (Lb + 1)
    lp[0] = 0.0
    for j in range(Lb):
        new = [-math.inf] * (Lb + 1)
        for k in range(0, j + 1):
            if lp[k] == -math.inf:
                continue
            a = lp[k] + math.log(k / Lb) if k > 0 else -math.inf
            bb = lp[k] + math.log((Lb - k) / Lb)
            for kk, v in ((k, a), (k + 1, bb)):
                if v == -math.inf:
                    continue
                w = new[kk]
                new[kk] = max(w, v) + math.log1p(math.exp(-abs(w - v))) if w != -math.inf else v
        lp = new
    return lp

Lb = 1200
lp = exact_logpmf(Lb)
print("occupancy rate check (saddle vs exact DP at L=%d):" % Lb)
for k in (.70, .745, .75, .80):
    kk = round(k * Lb)
    print(f"  kappa={k}: saddle J={J(k):.5f}  exact -(1/L)log P={-lp[kk] / Lb:.5f}")

print("model optimum vs companion:")
for theta, Cc in ((.949, C(.332, .034)), (.950, C(.332, 0.0))):
    kap = 1 - (1 - theta) / .2
    print(f"  theta={theta}: kappa={kap:.4f}; model rate .8+.2J={.8 + .2 * J(kap):.5f}; companion rate {Cc:.5f}")

def best_theta_model(rate):
    # largest theta with .8+.2 J(kappa) <= rate
    lo, hi = 1 - 1 / math.e + 1e-9, 1 - 1e-9
    for _ in range(200):
        m = (lo + hi) / 2
        if .8 + .2 * J(m) <= rate:
            lo = m
        else:
            hi = m
    return 1 - .2 * (1 - lo)

def best_Z(rate, lam_cap):
    best = (0, None, None)
    n = 600
    for i in range(1, n):
        l = lam_cap * i / n
        for jq in range(0, n):
            q = l * jq / n
            if C(l, q) <= rate and Z(l, q) > best[0]:
                best = (Z(l, q), l, q)
    return best

for rate in (.85, .867):
    print(f"  rate {rate}: model best theta = {best_theta_model(rate):.5f};"
          f" construction best Z with lam<=.3326: {best_Z(rate, .3326)};"
          f" with lam<1 (no window cap): {best_Z(rate, .999)}")
print("Theorem B: 1-1/(5e) =", 1 - 1 / (5 * math.e))
print("model rate at theta .9264 (typical):", .8 + .2 * 0)
