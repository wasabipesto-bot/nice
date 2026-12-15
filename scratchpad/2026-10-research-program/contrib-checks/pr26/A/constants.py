"""Referee A, PR 26: parameter and constant ledger with exact ceilings (Decimal, 360 digits; bases up to 2^1000)."""
from decimal import Decimal as D, getcontext
import math, sys
getcontext().prec = 360  # must exceed the digits of b (ceilings of Omega^2 ~ sqrt b)
E = D(1).exp(); PI = D("3.14159265358979323846264338327950288419716939937510582097494459230781640628620899862803482534211706798")
fails = 0
def ck(c, m):
    global fails
    if not c:
        fails += 1; print("FAIL", m)

def ceil(x):
    i = int(x)
    return i if D(i) >= x else i + 1

def run(b, verbose=False):
    assert b % 5 != 1 and b >= 2 ** 100
    t = D(b).ln(); ell = b.bit_length() - 1; L = (b + 3) // 5; M = L - 2
    sb = D(b).sqrt()
    u = t ** D("0.75") / D(b) ** D("0.25")
    Om = 1 / (14 * u)
    q = 2 * ceil(15 * Om * Om); r = ceil(t); p = 2 * r; a0 = 2 * p
    def par(a):
        j = ceil(a * t)
        lam = (161 * j + 53 * a + 4) * (ell + 1)
        kap = 26 * (3 * j + a) + 1
        eta = 6 * lam + 2 * kap + 13
        return j, lam, kap, eta
    jq, lq, kq, eta = par(q); ja, la, ka, xi = par(a0)
    # |G_a| = 5M - 2kap - 2 - 6lam (card_midE with s = lam)
    g = 5 * M - 2 * kq - 2 - 6 * lq; W = 5 * M - 2 * ka - 2 - 6 * la; h = W - g
    ck(b - eta <= g <= b and b - xi <= W <= b, "sizes")
    ck(3 * lq + kq + 2 <= L and 3 * la + ka + 2 <= L, "size condition")
    ck(4 * r < q and 30 * Om ** 2 <= q <= 31 * Om ** 2, "q range")
    ck(Om * Om >= t and r <= D("1.02") * t, "Omega^2>=t, r<=1.02t")
    ck(lq > la and kq > ka, "C subset W")
    ck(eta <= 256 * (D(b) * t).sqrt() and xi <= 6200 * t ** 3 and h <= eta and eta <= D(b) / 1000, "(2)")
    ck(D(xi) / sb <= 3 * u and 2 * (D(r) * eta).sqrt() / sb <= 33 * u, "(3)")
    # CLT Theorem A hypotheses at (Omega, q, rho=q, j=jq)
    ck(Om >= 1 and q >= 4 * E * E * Om * Om, "A1")
    ck(jq >= E * E * q and jq >= q * t, "A2")
    lhs = q * t; rhs = (5 * E).ln() + 2 * D(q + 1).ln() + q * (D("49.28") * Om * sb).ln()
    ck(lhs >= rhs, "A3")
    ck(Om <= D("0.15") * sb and q <= D("0.24") * b, "A6")
    # E1-for-mixed-avoidance requirements at a0
    ck(ja >= E * E * p and ja >= a0 * t, "j_{a0} >= e^2 p, a0 t")
    # model variance lower bound and Lemma 3(e) (as cited)
    sg = D("0.3") * sb
    # (4)
    t4 = D(3) / b + (D("6.34") * D(2) ** (-min(q, 4000)) + D("0.66") / sg) / PI + D("3.048") / Om \
        + (2 * Om / PI + D("0.4")) * 10 * E * D(b) ** (1 - min(q, 50)) / sg
    ck(t4 <= 44 * u, "(4) <= 44u")
    # (5)-(7) numerics
    ck(5 * (3 * E / b) ** p <= 1, "(6)")
    ck(3 * D(4) ** (-r) + D(3) / b <= D(6) / b, "(7)")
    shift = 2 * (D(r) * eta).sqrt() + xi
    ck(shift <= 36 * u * sb, "shift <= 36u sqrt b")
    tshift = D("0.4") * shift / sg
    s1 = D("4.03") * eta / (D("0.09") * b)
    ck(s1 < D("0.05"), "|s-1|<0.05")
    t12 = s1 / ((1 - s1) * (2 * PI * E).sqrt())
    ck(t12 <= 50 * D(eta) / b <= u, "Lemma 12 term")
    total = t4 + D(6) / b + tshift + t12
    ck(total <= 100 * u, "total <= 100u")
    if verbose:
        print(f"b=2^{math.log2(b):.4f}: t={float(t):.4f} u={float(u):.6e} Om={float(Om):.2f} q={q} r={r} a0={a0}"
              f" eta={eta} xi={xi} h={h}")
        print(f"   (4)={float(t4/u):.3f}u shift={float(tshift/u):.3f}u L12={float(t12/u):.2e}u total={float(total/u):.3f}u"
              f"  100u={float(100*u):.7e}  xi/(3u sqrt b)={float(D(xi)/sb/(3*u)):.4f}")
    return float(total / u)

b0 = 2 ** 100 + 1
run(b0, True)
worst = 0; n = 0
for k in list(range(100, 400)) + list(range(400, 1001, 50)):
    for c in (1, D("1.5"), D("1.999")):
        b = int(D(2) ** k * c)
        while b % 5 == 1 or b < 2 ** 100:
            b += 1
        worst = max(worst, run(b, k in (100, 101, 200, 1000) and c == 1)); n += 1
print(n, "bases; worst total/u =", round(worst, 4))
print("FAILS:", fails)
sys.exit(1 if fails else 0)
