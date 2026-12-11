import math, itertools
from fractions import Fraction as F

T = {2: (6, 2, 16, 6), 3: (31, 10, 74, 26), 4: (129, 42, 403, 134), 5: (518, 170, 2087, 690), 6: (2064, 682, 10338, 3422)}
X0 = {2: 151.3753054766, 3: 946.2243380856, 4: 5650.720906148, 5: 32060.28947659, 6: 173188.4765725}

def par(d, A, ap, k0, lamb, L):
    a, e, c, f = T[d]
    g = 2 * e + f
    m0 = math.ceil(1.8 * A + (2 * ap + k0) / (2 * g)) + 4
    K1 = e * m0 + ap + 1
    K2 = f * m0 + k0 + 1
    tau1 = (2 * ap + k0 + 2) / (3 * g)
    Y = m0 / 3 + 1.2 * A + 2 + tau1
    c1 = 17 * Y
    D = math.ceil(lamb * K1) + K2 + ap + math.ceil(2.2 * A + m0 / 3) + 4
    Wl = 2 * D + (K1 + 2) * math.ceil(c1 * L)
    return D, Wl, g

worstW = -1e300; worstLam = -1e300; worstD = -1e300; worstW4 = -1e300; worstDsec = -1e300
for d in range(2, 7):
    for lnb in (X0[d] + 0.01, X0[d] * 1.5, 1e4, 1e5, 1e6, 1e7):
        if lnb < X0[d]:
            continue
        L = lnb / math.log(2)
        for A in (1, 1.0001, 1.5, 2, 3.7, 10, 100, 1e3, 1e4, 1e6):
            x = A * lnb
            for ap in sorted({0, 1, 7, int(L)}):
                for lamb in (1, 2, L / 3, L):
                    D, Wl, g = par(d, A, ap, 1, lamb, L)
                    C = 0.33 * math.sqrt(x)
                    lam = (C + 1) * D * math.exp(-x / 2)
                    worstW = max(worstW, math.log(Wl) - x)
                    worstLam = max(worstLam, math.log(lam / 1e-3) if lam > 0 else -1e300)
                    worstD = max(worstD, D / (0.111 * x**3))
                    worstDsec = max(worstDsec, D / ((1.9 * g + 6.7) * x + 1.645 * g * x * x))
                    worstW4 = max(worstW4, Wl / (4 * x**4))
print("max ln(Wlow/w)", worstW, "max ln(lam/1e-3)", worstLam, "max D/(0.111x^3)", worstD, "max D/second bound", worstDsec, "max Wlow/(4x^4)", worstW4)

# part (ii): exact epsilon at extremes, b huge (b^2/(b^2-1) -> 1, (b-1)/(b+1) -> 1) and b = e^151.38
def epsU(N):
    return 0.2001 / N + (1 + 0.7237 * math.sqrt(N)) * math.exp(-0.4111 * N) + 0.7237 * math.sqrt(N) * 2 ** (1 - N) / (N - 1)
worst = 0
for D in (60, 228, 1068, 10**4, 10**8, 10**12):
    for lam in (1e-3, 1e-4, 1e-6):
        for Cmode in (0, 1, 2, 'max'):
            # w with (C+1)D/sqrt(w)=lam; for 'max', C = 0.33 sqrt(ln w): iterate
            if Cmode == 'max':
                w = (D / lam) ** 2
                for _ in range(100):
                    C = 0.33 * math.sqrt(math.log(w))
                    w = ((C + 1) * D / lam) ** 2
                C = 0.33 * math.sqrt(math.log(w))
            else:
                C = Cmode
                w = ((C + 1) * D / lam) ** 2
            w = math.ceil(w)
            if C > 0.33 * math.sqrt(math.log(w)) + 1e-12:
                continue
            N = w - 2 * D
            for sgn in (1, -1):
                bb = 1.0  # b^2/(b^2-1) ~ 1, (b-1)/(b+1) ~1 at b>=e^151
                y0b = C * math.sqrt(w)  # y0 / b
                s2b = N / 12  # sigma_N^2 / b^2
                Xb = D  # X/b
                u = y0b**2 / (2 * s2b)
                nup = y0b * Xb / s2b
                num = (2 * y0b * Xb + Xb**2) / (2 * s2b)
                eU = epsU(N)
                den = math.exp(-num) - eU * math.exp(u)
                assert den > 0
                eps = (math.exp(nup) - math.exp(-num) + 2 * eU * math.exp(u)) / den
                lamv = (C + 1) * D / math.sqrt(w)
                bound = 25 * lamv + 0.43 * w ** (-1 / 3)
                if eps / bound > worst:
                    worst = eps / bound
                    print("new worst", D, lam, Cmode, C, w, eps, bound, eps / bound)
print("max eps/(25lam+0.43w^-1/3)", worst)
