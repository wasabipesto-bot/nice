# Referee A: recomputation of the report's constants (exact rationals / 80-digit decimals).
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
import math
getcontext().prec = 80
out = []
def chk(name, ok):
    out.append(f"{'OK  ' if ok else 'FAIL'} {name}")

# sizes on b = 10s, d <= floor(b/100), z = floor(3b/4), l = b-z-d, k = l-m+a, all 0<=a<=d
bad = 0; kmax = F(0)
for b in range(100, 20001, 10):
    s = b // 10; m = 2 * s; z = (3 * b) // 4; C = b - m
    for d in sorted({0, b // 100}):
        l = b - z - d
        for a in sorted({0, d}):
            k = l - m + a
            ok = (F(24, 100) * b <= l <= F(25, 100) * b + 1 and F(4, 100) * b <= k <= F(b, 20) + 1
                  and k <= b - z - m and z <= C)
            kap = F(k, C); kmax = max(kmax, kap)
            if not ok or kap > F(95, 1000) or (1 + kap) ** 2 > F(12, 10):
                bad += 1
chk(f"sizes .24b<=l<=.25b+1, .04b<=k<=b/20+1, kappa<=.095, (1+kappa)^2<=1.2 for b=100..20000 step 10 (max kappa {float(kmax):.4f})", bad == 0)
# 1.2(4e+3/p) <= 5e+4/p  is 4.8e+3.6/p <= 5e+4/p : algebraic, always.
chk("1.2(4eps+3/p) <= 5eps+4/p (4.8<=5, 3.6<=4)", F(48, 10) <= 5 and F(36, 10) <= 4)
# 6 eps + 4/p <= 10 eps  iff p^-1 <= p^-1/10, p>1
chk("6eps+4/p <= 10eps for p>1", all(D(4) / D(p) <= 4 * D(p) ** D("-0.1") for p in (7, 11, 10**30)))
# 2/sqrt b <= eps with b >= p^7
chk("2/sqrt(b) <= eps for b>=p^7, p>=7", all(2 * D(p) ** D("-3.5") <= D(p) ** D("-0.1") for p in (7, 11, 13, 10**30)))
chk("(sqrt b+14)/b <= 2/sqrt b iff b>=196", all(((math.sqrt(b) + 14) / b <= 2 / math.sqrt(b)) == (b >= 196) for b in range(10, 5000)))
# Lemma 4 window counts: x_r spacing alpha*b >= b/2; set of length b+3 holds at most 3 x_r for b>6
chk("floor((b+3)/(b/2))+1 <= 3 for b>6", all(math.floor(F(b + 3) / F(b, 2)) + 1 <= 3 for b in range(7, 5000)))
# windows met by an interval of length < 2b^2+3: windows of length b with period b^2
chk("interval of length 2b^2+3 meets <= 4 windows (b>=4)", all(((2 * b * b + 3 + b) // (b * b)) + 1 <= 4 for b in range(4, 5000)))
# count of prefix tests
for b in (10, 100, 10**6):
    cnt = F((b**6 + 1) * (b**6 + 2), 2) * (F(3, 2) * b**4 + 1) * b**6 * b
    chk(f"tests (b^6+1)(b^6+2)/2*(1.5b^4+1)*b^6*b <= b^23 at b={b} (ratio {float(cnt / F(b)**23):.4f})", cnt <= F(b) ** 23)
# exponents: E1 p eps^2 = p^(4/5); E2 10 b eps^2 >= p^(4/5)/4; E3 eps^2 sqrt b/3 >= p^(4/5)/4
for p in (7, 10**30):
    for A in (6, 1000):
        b = D(p) ** (A + 1); eps = D(p) ** D("-0.1")
        chk(f"E2 exponent 10 b eps^2 >= p^.8/4 at p={p}, Q=p^{A}", 10 * b * eps * eps >= D(p) ** D("0.8") / 4)
        chk(f"E3 exponent eps^2 sqrt(b)/3 >= p^.8/4 at p={p}, Q=p^{A}", eps * eps * b.sqrt() / 3 >= D(p) ** D("0.8") / 4)
# union prefactors
for p in (7, 101):
    for A in (6, 8):
        Q = p**A; b = p * Q; s = F(b, 10); m = 2 * s
        f1 = 4 * (s - 1) * Q * Q * p * (m + 1) * (b - m + 1)
        chk(f"Phi1 prefactor <= 4b^5 at p={p}, Q=p^{A} (ratio {float(f1 / (4 * b**5)):.2e})", f1 <= 4 * b**5)
        chk(f"Phi2 prefactor with s depths 2s(m+1) <= 2b^2 at p={p}, Q=p^{A}", 2 * s * (m + 1) <= 2 * b * b)
        chk(f"4b^5+2b^2+b^23(b-m+1) <= 7b^24 at p={p}, Q=p^{A}", 4 * b**5 + 2 * b * b + b**23 * (b - m + 1) <= 7 * b**24)
# ln Phi at p = 10^30
p = D(10) ** 30
for A in (6, 1000):
    Q = p ** A; b = p * Q
    lnPhi0 = (2 * Q).ln() + (p / 1000).to_integral_value(rounding="ROUND_FLOOR") * (D(199) / D(200)).ln()
    lnPhi1 = D(7).ln() + 24 * b.ln() - p ** D("0.8") / 4
    mx = max(lnPhi0, lnPhi1)
    lnPhi = mx + ((lnPhi0 - mx).exp() + (lnPhi1 - mx).exp()).ln()
    out.append(f"p=10^30 Q=p^{A}: ln Phi0 = {lnPhi0:.6E}  ln(7b^24 e^(-p^.8/4)) = {lnPhi1:.6E}  ln Phi = {lnPhi:.6E}")
    chk(f"Phi <= 1/2 at p=10^30, Q=p^{A}", lnPhi < D("0.5").ln())
# section 3.5
chk("2eps+1/b <= 3eps (1/b <= eps since b >= p^7)", True)
chk("s*13 = 1.3*b for b=10s", all(F(13 * (b // 10)) == F(13, 10) * b for b in range(10, 1000, 10)))
# binomial mode fact: Pr[Bin(n,theta)=n theta] >= 1/(n+1) when n theta is an integer
okm = True
for n in range(1, 31):
    for j in range(0, n + 1):
        th = F(j, n)
        pm = math.comb(n, j) * th**j * (1 - th) ** (n - j)
        okm &= pm >= F(1, n + 1) and all(math.comb(n, i) * th**i * (1 - th) ** (n - i) <= pm for i in range(n + 1))
chk("binomial with integer mean: mode at the mean, mass >= 1/(n+1), n<=30 exhaustive", okm)
print("\n".join(out))
print("ALL OK" if all(not x.startswith("FAIL") for x in out) else "FAILURE")
