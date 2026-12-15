"""Referee B, PR 26: exact/Decimal recomputation of the parameter chain of clt-rate PROOF.md (own code)."""
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Fr
import math
getcontext().prec = 600

def ln(x):  # Decimal natural log of a positive integer
    return Dm(x).ln()

def ceil(x):
    i = int(x)
    return i if i == x else (i + 1 if x > 0 else i)

def check(b):
    t = ln(b); ell = b.bit_length() - 1; L = (b + 3) // 5; M = L - 2
    u = t ** Dm("0.75") / Dm(b) ** Dm("0.25")
    Om = 1 / (14 * u)
    q = 2 * ceil(15 * Om * Om)
    r = ceil(t); p = 2 * r; a0 = 2 * p
    def par(a):
        j = ceil(a * t)
        lam = (161 * j + 53 * a + 4) * (ell + 1)
        kap = 26 * (3 * j + a) + 1
        eta = 6 * lam + 2 * kap + 13
        return j, lam, kap, eta
    jq, lq, kq, eta = par(q); ja, la, ka, xi = par(a0)
    out = {}
    out["Om2>=t"] = Om * Om >= t
    out["4r<q"] = 4 * r < q
    out["30Om2<=q<=31Om2"] = 30 * Om * Om <= q <= 31 * Om * Om
    out["C sub W (lam,kap)"] = lq >= la and kq >= ka
    out["eta_a<=1500at^2 (q)"] = eta <= 1500 * q * t * t
    out["eta_a<=1500at^2 (a0)"] = xi <= 1500 * a0 * t * t
    out["eta<=256sqrt(bt)"] = eta <= 256 * (Dm(b) * t).sqrt()
    out["xi<=6200t^3"] = xi <= 6200 * t ** 3
    out["eta<=0.001b"] = eta <= Dm(b) / 1000
    out["size q"] = 3 * lq + kq + 2 <= L
    out["size a0"] = 3 * la + ka + 2 <= L
    out["(3a) xi/sqrt b<=3u"] = xi / Dm(b).sqrt() <= 3 * u
    out["(3b) 2sqrt(r eta)/sqrt b<=33u"] = 2 * (Dm(r * eta)).sqrt() / Dm(b).sqrt() <= 33 * u
    out["j_q>=e^2 q, >=qt"] = jq >= Dm(math.e) ** 2 * q and jq >= q * t
    out["j_a0>=e^2 p, >=a0 t"] = ja >= Dm(math.e) ** 2 * p and ja >= a0 * t
    # (A3) in logs: q*ln b >= ln(5e) + 2 ln(q+1) + q ln(49.28 Om sqrt b)
    lhs = q * t; rhs = Dm(5 * math.e).ln() + 2 * Dm(q + 1).ln() + q * (Dm("49.28") * Om * Dm(b).sqrt()).ln()
    out["(A3)"] = lhs >= rhs
    out["Om<=0.15sqrt b"] = Om <= Dm("0.15") * Dm(b).sqrt()
    out["q<=0.24b"] = q <= Dm("0.24") * b
    # (6): 5(3e)^p b^{-p} <= 1
    out["(6)"] = p * (Dm(3 * math.e).ln() - t) + Dm(5).ln() <= 0
    # (7): 3*4^-r <= 3/b
    out["(7)"] = r * Dm(4).ln() >= t
    # Lemma 12 step: 50 eta / b <= u
    out["50eta/b<=u"] = 50 * eta / Dm(b) <= u
    # full bound with sigma_g >= 0.3 sqrt b (worst case), terms as in proof
    sg = Dm("0.3") * Dm(b).sqrt()
    pi = Dm(str(math.pi))
    t4 = 3 / Dm(b) + (Dm("0.66") / sg) / pi + Dm("3.048") / Om  # 2^-q and b^{1-q} terms negligible
    shift = Dm("0.4") * (2 * (Dm(r * eta)).sqrt() + xi) / sg
    scale = Dm("4.03") * eta / (sg * sg) / Dm("0.95") / (2 * pi * Dm(math.e)).sqrt()
    total = t4 + 6 / Dm(b) + shift + scale
    out["(4)<=44u"] = t4 <= 44 * u
    out["total<=100u"] = total <= 100 * u
    return out, dict(t=float(t), u=float(u), Om=float(Om), q=q, r=r, a0=a0, eta=eta, xi=xi,
                     total_over_u=float(total / u), rhs=float(100 * u), t4u=float(t4/u), shiftu=float(shift/u))

bases = []
for k in (100, 101, 120, 150, 200, 300, 500, 1000, 2000, 3000):
    for base in (2 ** k, 3 * 2 ** (k - 1), 2 ** (k + 1) - 1):
        b = base
        while b % 5 == 1:
            b += 1
        bases.append(b)
bad = 0
for b in bases:
    o, v = check(b)
    fails = [k for k, ok in o.items() if not ok]
    bad += len(fails)
    print(f"log2b={math.log2(b):.3f} fails={fails} total/u={v['total_over_u']:.3f} (4)/u={v['t4u']:.3f} shift/u={v['shiftu']:.3f} 100u={v['rhs']:.4e}")
o, v = check(2 ** 100 + 1)
print("b=2^100+1:", v)
print("TOTAL FAILS", bad)
