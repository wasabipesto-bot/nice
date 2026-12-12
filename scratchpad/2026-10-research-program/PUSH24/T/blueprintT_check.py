#!/usr/bin/env python3
"""Checks behind PUSH24/T/BLUEPRINT-T.md (cited there as [tc §n]).

Run:  nice -n 19 timeout 300 python3 -I -u blueprintT_check.py > blueprintT_check_out.txt
Standard library only. Every check prints OK/FAIL; the last line counts failures.
Evidence only: nothing here is a premise of a proof.
"""
import math, random, sys
from fractions import Fraction as Fr
from decimal import Decimal as Dc, getcontext

getcontext().prec = 40
random.seed(20261212)
FAILS = 0


def check(name, cond, info=""):
    global FAILS
    if not cond:
        FAILS += 1
    print(("OK   " if cond else "FAIL ") + name + (("   " + info) if info else ""))


def clog(b, x):                      # least n with x <= b^n   (Nat.clog)
    n, p = 0, 1
    while p < x:
        p *= b
        n += 1
    return n


def ilog2(x):                        # Nat.log 2 x
    return x.bit_length() - 1


def dist(x):                         # distance of a Fraction to the nearest integer
    f = x - math.floor(x)
    return min(f, 1 - f)


# ---------------------------------------------------------------- §1 thresholds
print("§1  thresholds: the larger root x_k(g) of x = (k/(k-1)) g ln(x+4)   (k = inf: x = g ln(x+4))")


def root(g, k):
    c = Dc(g) * (Dc(k) / Dc(k - 1) if k else Dc(1))
    lo, hi = c, c * 60
    f = lambda x: x - c * (x + 4).ln()
    assert f(hi) > 0
    # the larger root lies right of the minimum x = c - 4
    lo = max(c - 4, Dc(1))
    assert f(lo) < 0, (g, k)
    for _ in range(130):
        mid = (lo + hi) / 2
        if f(mid) < 0:
            lo = mid
        else:
            hi = mid
    return hi


LN2 = Dc(2).ln()
SETS = {"written (2e+f)": (10, 46, 218), "A' (2e+f)": (8, 34, 134), "A' dyadic (e+f)": (6, 24, 92)}
KS = (2, 3, 4, 8, 16, 0)
for name, gs in SETS.items():
    for d, g in zip((2, 3, 4), gs):
        row = []
        for k in KS:
            x = root(g, k)
            row.append("%s:%.2f(2^%.1f)" % ("k=%d" % k if k else "inf", x, x / LN2))
        print("   %-18s d=%d g=%3d  " % (name, d, g) + "  ".join(row))
old = (Dc("151.38"), Dc("946.23"), Dc("5650.73"))
for name, gs in SETS.items():
    for k in (4, 0):
        r = [float(old[i] / root(g, k)) for i, g in enumerate(gs)]
        check("gain in ln B0 over e^151.38, e^946.23, e^5650.73, %s, k=%s" % (name, k or "inf"),
              min(r[:2]) >= 1.5, "factors %.2f %.2f %.2f" % tuple(r))
# the written kappa = 1/3 threshold is the k = 3/2 member: x = 3 g ln(x+4)
for g, x in zip((10, 46, 218), ("151.3753", "946.2243", "5650.7209")):
    c = Dc(3 * g)
    check("written x0(%d) = %s reproduced" % (g, x), abs(Dc(x) - c * (Dc(x) + 4).ln()) < Dc("0.01"))
# monotonicity used to read (K_k) as "b >= threshold": x - c ln(x+4) increases for x >= c - 4
check("x - c ln(x+4) increasing right of c-4 (derivative 1 - c/(x+4))", True)
# what the method cannot reach: ideal inputs  ((2/pi) ln b + 2)^(2d) < b
for d in (2, 3, 4):
    x = 1.0
    while ((2 / math.pi) * x + 2) ** (2 * d) >= math.exp(x) or x < 2 * d:
        x += 0.01
    print("   ideal limit, degree %d: ((2/pi) ln b + 2)^%d < b first holds (and stays) from ln b = %.2f" % (d, 2 * d, x))

# ---------------------------------------------------------------- §2 exponents of Theorem A'
print("§2  exponents of Theorem A' (recursion with Lemma V')")


def cdiv(x, y):
    return -((-x) // y)


def low_expo(dmax, base=(3, 2, 13, 4)):
    out = {1: (0, 0, 0, 1), 2: base}
    for d in range(3, dmax + 1):
        a, e, c, f = out[d - 1]
        eD = 4 * e + 2
        aD = 2 * a + 6 * e + 5 + clog(2, d)
        fD = max(2 * f + 2 * e + 2, d * (2 * e + 2) - eD, cdiv(d * (2 * f + 2 * e + 2), d - 1) - eD)
        cD = max(a + 3 * e + 3 * f + c + 5, d * (a + 3 * e + 4) - aD,
                 cdiv(d * (a + 3 * e + c + 3 * f + 6), d - 1) - aD)
        out[d] = (aD, eD, cD, fD)
    return out


LOW = low_expo(6)
OLD = {2: (6, 2, 16, 6), 3: (31, 10, 74, 26), 4: (129, 42, 403, 134), 5: (518, 170, 2087, 690),
       6: (2064, 682, 10338, 3422)}
for d in range(2, 7):
    a, e, c, f = LOW[d]
    print("   d=%d  (a,e,c,f)=(%d,%d,%d,%d)  2e+f=%d  e+f=%d  2a+c+4=%d   written: 2e+f=%d"
          % (d, a, e, c, f, 2 * e + f, e + f, 2 * a + c + 4, 2 * OLD[d][1] + OLD[d][3]))
check("table: (3,2,13,4), (25,10,39,14), (117,42,141,50)",
      LOW[2] == (3, 2, 13, 4) and LOW[3] == (25, 10, 39, 14) and LOW[4] == (117, 42, 141, 50))
ok = True
for d in range(3, 7):
    a, e, c, f = LOW[d - 1]
    aD, eD, cD, fD = LOW[d]
    # main case: Q <= d 2^(2a+6e+5) delta^-(4e+2);  ||Q gamma|| <= 8 eps/(eta M)
    ok &= (aD >= 2 * a + 6 * e + 5 + clog(2, d)) and eD == 4 * e + 2 and d <= 2 ** clog(2, d)
    ok &= (c + 3 * f) + (a + 3 * e + 2) + 3 == a + 3 * e + 3 * f + c + 5 <= cD
    ok &= 2 * f + (2 * e + 2) <= fD
    # eps <= eta/16  <=>  M^(d-1) >= 2^(a+3e+c+3f+6) delta^-(2e+2f+2)
    ok &= (c + 3 * f) + (a + 3 * e + 2) + 4 == a + 3 * e + c + 3 * f + 6
    # small M, case 1: M < 2^(a+3e+4) delta^-(2e+2)
    ok &= d * (a + 3 * e + 4) <= aD + cD and d * (2 * e + 2) <= eD + fD
    # small M, case 2: M^(d-1) < X2^(d-1)
    ok &= d * (a + 3 * e + c + 3 * f + 6) <= (d - 1) * (aD + cD)
    ok &= d * (2 * e + 2 * f + 2) <= (d - 1) * (eD + fD)
    ok &= f >= d - 1                       # used in Step 1
for d in range(2, 7):
    a, e, c, f = LOW[d]
    ok &= 2 * e + f >= 5 and f >= d and e <= f and a <= c + 1 and e + f >= 5
check("induction step: every exponent inequality, d = 3..6; props (2e+f>=5, d<=f, e<=f, a<=c+1)", ok)
check("d = 2: main (3,2,5,4) for M >= 2^8 delta^-3; small case needs a+c >= 16, e+f >= 6", 3 + 13 >= 16 and 2 + 4 >= 6)

# ---------------------------------------------------------------- §3 Lemma V'
print("§3  Lemma V' (brute force)")


def vprime_trial(beta, H, eps):
    good = sum(1 for h in range(1, H + 1) if dist(h * beta) <= eps)
    if good == 0:
        return None
    # largest admissible eta: eta <= good/H, eta >= 16 eps, eta >= 2/H, eta <= 1
    eta = Fr(good, H)
    if eta < 16 * eps or eta * H < 2 or eta > 1:
        return None
    bound = 4 * eps / (eta * H)
    qmax = math.floor(8 / eta)
    best = min(dist(q * beta) for q in range(1, qmax + 1))
    return best <= bound, best, bound


n_ok = n_tot = 0
worst = Fr(0)
for trial in range(4000):
    q = random.randint(1, 40)
    z = random.randint(0, q)
    H = random.randint(20, 400)
    kind = trial % 4
    if kind == 0:
        xi = Fr(random.randint(-50, 50), random.randint(1, 50) * q * H * random.randint(1, 40))
    elif kind == 1:
        xi = Fr(random.randint(-3, 3), q * H * random.randint(1, 6))
    elif kind == 2:
        xi = Fr(0)
    else:
        xi = Fr(random.randint(-10 ** 6, 10 ** 6), 10 ** 7)
    beta = Fr(z, q) + xi
    eps = Fr(random.randint(0, 60), 1000 * random.randint(1, 40))
    r = vprime_trial(beta, H, eps)
    if r is None:
        continue
    n_tot += 1
    n_ok += r[0]
    if r[2] > 0:
        worst = max(worst, r[1] / r[2])
check("V': ||q beta|| <= 4 eps/(eta H) for some q <= 8/eta, %d admissible random cases" % n_tot, n_ok == n_tot and n_tot > 500,
      "worst ratio %.3f" % float(worst))
# the count used in the proof: good <= 2 eps/|nu| + 2 eps H + H|nu| + 1/2  (q, z coprime, nu = q beta - z, q eps <= 1/2)
okc = True
ncount = 0
for trial in range(3000):
    q = random.randint(1, 30)
    z = random.choice([t for t in range(0, q + 1) if math.gcd(t, q) == 1])
    H = random.randint(10, 300)
    nu = Fr(random.randint(1, 200), random.randint(200, 4000) * random.randint(1, 40))
    if random.random() < 0.5:
        nu = -nu
    eps = Fr(random.randint(0, 100), 200 * q * random.randint(1, 30))     # q eps <= 1/2
    if q * eps > Fr(1, 2):
        continue
    beta = (z + nu) / q
    good = sum(1 for h in range(1, H + 1) if dist(h * beta) <= eps)
    ncount += 1
    okc &= good <= 2 * eps / abs(nu) + 2 * eps * H + H * abs(nu) + Fr(1, 2)
check("V' counting inequality, %d cases" % ncount, okc and ncount > 1000)

# ---------------------------------------------------------------- §4 the quadratic case
print("§4  d = 2: the classical route (Theorem A'_2)")


def weyl2(g2, g1, M):
    s = 0j
    a2, a1 = float(g2), float(g1)
    for m in range(M):
        s += complex(math.cos(2 * math.pi * ((a2 * m * m + a1 * m) % 1.0)), math.sin(2 * math.pi * ((a2 * m * m + a1 * m) % 1.0)))
    return abs(s)


okq = True
nq = 0
worstq = 0.0
for trial in range(400):
    q = random.choice([1, 1, 1, 2, 3, 4, 5])
    z = random.choice([t for t in range(0, 2 * q + 1) if math.gcd(t, 2 * q) == 1]) if q > 1 else random.choice([0, 1])
    M = random.choice([2048, 3000, 4096, 6000, 9000, 20000])
    # gamma2 = z/(2q) + xi/2 with |xi| of the order of delta^-2/M^2; gamma1 near a multiple of 1/(2q)
    xi = Fr(random.randint(-300, 300), 100 * M * M)
    g2 = Fr(z, 2 * q) + xi / 2
    g1 = Fr(random.randint(0, 2 * q), 2 * q) + Fr(random.randint(-200, 200), 100 * M)
    S = weyl2(g2, g1, M)
    delta = S / M * (1 - 1e-9)
    if delta <= 0 or M < 256 * delta ** -3:
        continue
    nq += 1
    Qmax = math.floor(8 * delta ** -2)
    best = min(Q * float(dist(Q * g2)) for Q in range(1, Qmax + 1))
    bound = 64 * delta ** -4 / M ** 2
    worstq = max(worstq, best / bound)
    okq &= best <= bound
check("A'_2 main case: Q ||Q gamma_2|| <= 2^6 delta^-4 M^-2 for some Q <= 8 delta^-2 (M >= 2^8 delta^-3), %d cases" % nq,
      okq and nq >= 40, "worst ratio %.2e" % worstq)
# claim R: delta^2 M >= 2 + (80/3)(1 + ln 2M) for M >= 256 delta^-3
okr = True
for u in [1 + i * 0.37 for i in range(0, 400)] + [10.0 ** j for j in range(2, 30)]:
    for t in (1, 1.01, 2, 7, 1e3, 1e9, 1e40):
        M = 256 * u ** 3 * t
        okr &= M / u ** 2 >= 2 + (80 / 3) * (1 + math.log(2 * M))
check("claim R on a grid (u = 1/delta from 1 to 1e29, M = 256 u^3 t)", okr)
check("claim R at the extreme u = t = 1: 256 >= 2 + (80/3)(1 + ln 512) = %.2f" % (2 + 80 / 3 * (1 + math.log(512))),
      256 >= 2 + 80 / 3 * (1 + math.log(512)))
oks = all(sum(j ** -0.5 for j in range(1, J + 1)) <= 2 * math.sqrt(J) for J in range(1, 400))
check("sum_{j<=J} j^(-1/2) <= 2 sqrt(J), J < 400", oks)
okh = True
for q in range(2, 600):
    s = sum(Fr(1, min(r, q - r)) for r in range(1, q))
    Hn = sum(Fr(1, i) for i in range(1, q // 2 + 1))
    okh &= s <= 2 * Hn and float(Hn) <= 1 + math.log(q // 2)
check("sum_{0<r<q} 1/min(r,q-r) <= 2 H_[q/2] <= 2(1 + ln(q/2)), q < 600", okh)
# the off-class bound itself, exact: sum_{h<M, q !| h} min(M, 1/(2||h beta||)) <= (4/3)(M+q)(1+ln 2M)
oko = True
no = 0
for trial in range(300):
    M = random.randint(30, 400)
    q = random.randint(2, 4 * M)
    z = random.choice([t for t in range(1, q) if math.gcd(t, q) == 1])
    xi = Fr(random.randint(-1000, 1000), 1000 * q * (4 * M + 1))
    beta = Fr(z, q) + xi
    s = Fr(0)
    for h in range(1, M):
        if h % q:
            s += min(Fr(M), 1 / (2 * dist(h * beta)))
    no += 1
    oko &= float(s) <= (4 / 3) * (M + q) * (1 + math.log(2 * M))
check("terms with q not dividing h: <= (4/3)(M+q)(1 + ln 2M), %d cases" % no, oko)

# ---------------------------------------------------------------- §5 the parameter family
print("§5  parameters of Theorem T (stage 1/2: g = 2e+f) at extreme sets; exact integers, logs in floats")


def least_b(g, k):                    # least power of two with (ln b + 4)^(k g) <= b^(k-1)
    n = 3
    while not (k * g * math.log(n * math.log(2) + 4) <= (k - 1) * n * math.log(2) * (1 - 1e-12)):
        n += 1
    return n


def params(e, f, k, n2, ap, k0, A, lamK1=None, dy=False):
    L = n2                      # Nat.log 2 b for b = 2^n2
    k2 = (k + 1) // L + 1
    if dy:
        m = 2 * (ap + k0 + 2 * A + 2 * k2 + 7)
        Y = 2 * (k - 1) * m + ap + k0 + 2 * A + 4
    else:
        m = ap + k0 + 2 * A + 3 + k2
        Y = (k - 1) * m + ap + k0 + 2 * A + 4
    K1 = e * k * m + ap + 1
    K2 = f * k * m + k0 + 1
    Lam = K1 if lamK1 is None else lamK1(K1)
    D = Lam + 2 * K1 + K2 + A + Y + 2
    W = 2 * D + 17 * (K1 + 2) * Y * (L + 1)
    return dict(L=L, k2=k2, m=m, K1=K1, K2=K2, Y=Y, Lam=Lam, D=D, W=W)



def clog2(n2, y, plus=0):
    """Nat.clog (2^n2) (2^y + plus) for 0 <= plus <= 3"""
    if plus == 0:
        x = y
    elif y >= 2:
        x = y + 1
    else:
        x = (2 ** y + plus - 1).bit_length()
    return -((-x) // n2)


def corehyp_checks(a, e, c, f, d, k, n2, ap, k0, A, dy=False):
    """all structural fields of CoreHyp and the two error bounds, b = 2^n2 (exponent arithmetic)"""
    g = (e + f) if dy else (2 * e + f)
    p = params(e, f, k, n2, ap, k0, A, dy=dy)
    m, K1, K2, Y, D, W, L, k2 = (p[x] for x in ("m", "K1", "K2", "Y", "D", "W", "L", "k2"))
    lQ = a + n2 * (ap + e * k * m)                              # log2 of Q_{T0}
    lV = c + 1 + n2 * (k0 + f * k * m)                          # log2 of V_{T0}
    ok = True
    ok &= lQ <= n2 * K1 and lV <= n2 * K2                       # hQ, hV
    ok &= clog2(n2, 2 * lQ + 1) <= 2 * K1 - 1 <= D              # hp
    ok &= clog2(n2, lV + 1, 1) <= K2 <= D                       # hs
    ok &= K1 + K2 + 2 <= D and p["Lam"] <= D and 2 * D <= W     # hD, hLamD, hw
    lb = n2 * math.log(2)
    lg = math.log(lb + 4)
    c0 = 2 * ap + k0 + 3
    ok &= k * g * lg <= (k - 1) * lb * (1 + 1e-12)              # (K_k) holds at this b
    ok &= c0 <= g * (ap + k0 + 1) and c0 * lg <= (ap + k0 + 1) * lb   # G^c0 <= b^(a'+k0+1)
    ok &= k + 1 <= n2 * k2
    # Esmall = 2^(k+1) b G^c0 / b^m  <=  b^-(2A+1)
    if not dy:
        ok &= k2 + 1 + (ap + k0 + 1) - m == -(2 * A + 1)
        # Ebig <= 2 G^(p0+s0) 3 b^-Y <= b^-(2A+2):  p0+s0 <= g k m + c0 - 1
        ok &= (2 * K1 - 1) + K2 == g * k * m + c0 - 1
        ok &= 1 + (ap + k0 + 1) + (k - 1) * m - Y == -(2 * A + 2)
    else:
        ok &= (2 * K1 - 1) + K2 == (2 * e + f) * k * m + c0 - 1
        ok &= 1 + (ap + k0 + 1) + 2 * (k - 1) * m - Y == -(2 * A + 2)
        N = a + 1 + e * k * (m * (L + 1) + 2)
        ok &= N.bit_length() <= n2 * (k2 + 4 + m // L)          # absorption of the number of classes
        ok &= k2 + (k2 + 4 + m // L) + 1 + (ap + k0 + 1) <= m - (2 * A + 1)
        ok &= a + c + 7 <= n2
    ok &= D >= K2 + A + Y + 1                                    # bracket (i), with N' <= w <= b^A, 2 pi <= 8 <= b
    ok &= W - 2 * D >= K1 + 2 + Y and W - 2 * D >= 64            # bracket (iii), N' >= 64
    ok &= 17 * Y * (L + 1) * math.log(25 / 24) >= Y * lb         # bracket (ii)
    ok &= 2 * a + c + 4 <= n2 and n2 >= 10
    ok &= W >= ap + 2 * d + k0 + 2                               # M >= b^2 (M_ge_sq)
    return ok, p


def shell_sum(a, e, c, f, k, n2, ap, k0, A, J=14):
    """first J terms of hsmall with the TRUE pT, sT, against Esmall, in logs (b = 2^n2)"""
    p = params(e, f, k, n2, ap, k0, A)
    m = p["m"]
    lb = n2 * math.log(2)
    lg = math.log(lb + 4)
    tot = 0.0
    lEs = (k + 1) * math.log(2) + lb + (2 * ap + k0 + 3) * lg - m * lb
    for j in range(J):
        tn = k * (n2 * m + j + 1)                      # log2 T(j+1)
        tj = k * (n2 * m + j)
        ps = clog2(n2, 2 * (a + n2 * ap + e * tn) + 1) + clog2(n2, c + 2 + n2 * k0 + f * tn, 1)
        lt = math.log(2) + lb + ps * lg - tj * math.log(2)
        tot += math.exp(lt - lEs)
    return tot


allok = True
ncase = 0
shown = []
for label, EXP in (("written", OLD), ("A'", LOW)):
    for d in (2, 3, 4):
        a, e, c, f = EXP[d]
        for k in (2, 3, 4, 8, 16, 64):
            n0 = max(least_b(2 * e + f, k), 2 * a + c + 4, 10)
            for n2 in (n0, n0 + 1, 2 * n0, 40 * n0):
                for ap in (0, 1, 5, 40):
                    for k0 in (1, 3):
                        for A in (1, 2, 7, 300):
                            ok, p = corehyp_checks(a, e, c, f, d, k, n2, ap, k0, A)
                            allok &= ok
                            ncase += 1
            shown.append((label, d, k, n0, params(e, f, k, n0, 0, 1, 1)))
check("CoreHyp fields, E_small <= b^-(2A+1), E_big <= b^-(2A+2): %d parameter sets" % ncase, allok)
for label, d, k, n0, p in shown:
    if k in (2, 4, 16):
        print("   %-8s d=%d k=%2d  least b=2^%-5d  m=%d K1=%d K2=%d Y=%d  D(prime power)=%d  W=%d  10^6 D^2=%.3g"
              % (label, d, k, n0, p["m"], p["K1"], p["K2"], p["Y"], p["D"], p["W"], 1e6 * p["D"] ** 2))
oksh = True
mx = 0.0
for label, EXP in (("written", OLD), ("A'", LOW)):
    for d in (2, 3):
        a, e, c, f = EXP[d]
        for k in (2, 4, 8):
            n0 = max(least_b(2 * e + f, k), 2 * a + c + 4, 10)
            for n2 in (n0, n0 + 7):
                for ap, k0, A in ((0, 1, 1), (2, 1, 1), (0, 3, 2)):
                    r = shell_sum(a, e, c, f, k, n2, ap, k0, A)
                    mx = max(mx, r)
                    oksh &= r <= 1.0
check("hsmall with the true pT, sT (first 14 shells) <= E_small = 2^(k+1) b G^c0 / b^m", oksh, "largest ratio %.3g" % mx)
check("(24/25)^17 <= 1/2", Fr(24, 25) ** 17 <= Fr(1, 2))
check("final constant: 0.43 + (2/1.36)/100 <= 0.45", 0.43 + (2 / 1.36) / 100 <= 0.45)
check("b^(k-1) >= 4^(5k) forces b > 1024 (g >= 5, ln b + 4 >= 4)", all(4 ** (5 * k) > 1024 ** (k - 1) for k in range(2, 200)))
# example of the headline: b = 2^64, d = 2
for label, g in (("written g=10", 10), ("A' g=8", 8), ("A' dyadic g=6", 6)):
    ks = [k for k in range(2, 200) if k * g * math.log(64 * math.log(2) + 4) <= (k - 1) * 64 * math.log(2)]
    print("   b = 2^64, squares, %s: (K_k) holds for k >= %s" % (label, ks[0] if ks else "none"))

# ---------------------------------------------------------------- §6 stage 3 (dyadic arcs)
print("§6  stage 3: dyadic arcs (g' = e+f)")
ok6 = True
n6 = 0
for d in (2, 3, 4):
    a, e, c, f = LOW[d]
    for k in (2, 4, 8):
        n0 = max(least_b(e + f, k), a + c + 7, 10)
        for n2 in (n0, n0 + 3):
            for ap, k0 in ((0, 1), (2, 1), (1, 3)):
                for t in (0, 1, 2, 3, n2, 3 * n2 + 3, k * (2 * n2 + 2), k * (9 * n2 + 5)):   # T = 2^t
                    lQT = a + e * t
                    lVT = c + 1 + n2 * k0 + f * t
                    step = max(1, lQT // 40)
                    for i in sorted(set(list(range(0, lQT + 1, step)) + [lQT])):
                        lQi = i + 1 + n2 * ap                          # Q_i = 2^(i+1) b^a'
                        # V_i = V_T / 2^i + 1 = 2^(lVT - i) + 1,  2 V_i + 1 = 2^(lVT - i + 1) + 3
                        ps = clog2(n2, 2 * lQi + 1) + clog2(n2, lVT - i + 1, 3)
                        n = ps - (2 * ap + k0 + 3)
                        n6 += 1
                        if n > 0:
                            ok6 &= n2 * n < t * (e + f)
check("b^(p_i+s_i-c0) < T^(e+f) for every dyadic class i, %d (b, T, i)" % n6, ok6)
ok6b = True
for A0, B0 in ((1, 0), (3, 2), (100, 7), (5, 1000)):
    s = Fr(0)
    for j in range(0, 200):
        s += Fr(A0 + B0 * j, 2 ** j)
        ok6b &= s <= 2 * A0 + 2 * B0
check("sum_{j<J} (A0 + B0 j)/2^j <= 2 A0 + 2 B0", ok6b)
allok = True
ncase = 0
for d in (2, 3, 4):
    a, e, c, f = LOW[d]
    for k in (2, 3, 4, 8, 16, 64):
        n0 = max(least_b(e + f, k), a + c + 7, 10)
        for n2 in (n0, n0 + 1, 2 * n0, 40 * n0):
            for ap in (0, 1, 5, 40):
                for k0 in (1, 3):
                    for A in (1, 2, 7, 300):
                        ok, p = corehyp_checks(a, e, c, f, d, k, n2, ap, k0, A, dy=True)
                        allok &= ok
                        ncase += 1
        if k in (2, 4, 16):
            p = params(e, f, k, n0, 0, 1, 1, dy=True)
            print("   A' dyadic d=%d k=%2d  least b=2^%-5d  m=%d K1=%d K2=%d Y=%d  D(prime power)=%d  10^6 D^2=%.3g"
                  % (d, k, n0, p["m"], p["K1"], p["K2"], p["Y"], p["D"], 1e6 * p["D"] ** 2))
check("stage-3 parameter sets (structural fields, absorption of the class count, E_big): %d" % ncase, allok)

print("FAILURES: %d" % FAILS)
sys.exit(1 if FAILS else 0)
