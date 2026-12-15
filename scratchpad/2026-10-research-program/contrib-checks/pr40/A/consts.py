# PR 40 referee A: every scalar margin of four-bridge PROOF.md (and the even case of F at the new cutoff).
# Own code, standard library only. Polynomial quantities exact (Fraction); trig in double precision (error ~1e-15,
# far below every margin reported). Usage: python3 -I consts.py
import math
from fractions import Fraction as Fr

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def W2(t):  # 2W(t)
    t = abs(t)
    return 0.0 if t > 2 else (2 - t + math.sin(math.pi * t) / math.pi) / 2

def DT(T, z):
    s = math.sin(math.pi * z)
    if abs(s) < 1e-300: return 1.0
    return (math.sin(math.pi * T * z) / (T * s)) ** 2

def c_sin2(u):
    if abs(u) < 1e-12: return 0.5
    if abs(abs(u) - 1) < 1e-12: return 0.25
    return abs(math.sin(math.pi * u)) / (2 * math.pi * abs(u * (1 - u * u)))

def c_sin(u):
    if abs(abs(u) - 0.5) < 1e-12: return 0.5
    return 2 * abs(math.cos(math.pi * u)) / (math.pi * abs(1 - 4 * u * u))

def margins(P, verbose=True):
    m = 4 * P; b = m + 1
    out = {}
    # ---- even case (F sec 2 with new constants) ----
    Ee = -(-(Fr(P, 2) + 140) // 1); Te = (Ee - 5) // 2
    med_e = 2 * b * math.sqrt(P) / Te ** 2 + 8 / b ** 3
    out['even T/P in (1/4,.251)'] = (Fr(Te, P) > Fr(1, 4) and Fr(Te, P) < Fr(251, 1000), float(Fr(Te, P)))
    out['even median < .065'] = (med_e < .065, med_e)
    out['even t-bound 2P/(3.14 T sqrt.05) <= 12'] = (2 * P / (3.14 * Te * math.sqrt(.05)) < 12, 2 * P / (3.14 * Te * math.sqrt(.05)))
    out['even med+7*.05 < .5'] = (med_e + .35 < .5, med_e + .35)
    out['2.1 gap 8*12*70/P < 1/2'] = (Fr(8 * 12 * 70, P) < Fr(1, 2), 8 * 12 * 70 / P)
    out['2.1 cover 2(E-7)-252-P >= 0'] = (2 * (Ee - 7) - 252 - P >= 0, int(2 * (Ee - 7) - 252 - P))
    k255 = 2 * P / (3.14 * Te)
    w2, w4, w6 = W2(2 * P / b), W2(4 * P / b), W2(6 * P / b)
    out['2.2 2.55 >= 2P/(3.14T)'] = (k255 <= 2.55, k255)
    out['2.2 2W(2P/b),2W(4P/b),2W(6P/b) <= .92,.51,.11'] = (w2 <= .92 and w4 <= .51 and w6 <= .11, (w2, w4, w6))
    true22a = med_e + (k255 / 4) ** 2 * (w2 + w4 / 4 + w6 / 9) + 1e-6
    out['2.2a (|t|>=4) text .065+(2.55/4)^2(.92+.51/4+.11/9)+1e-6 < .5'] = (.065 + (2.55 / 4) ** 2 * (.92 + .51 / 4 + .11 / 9) + 1e-6 < .5, .065 + (2.55 / 4) ** 2 * (.92 + .51 / 4 + .11 / 9) + 1e-6)
    out['2.2a true value'] = (true22a < .5, true22a)
    d1 = DT(Te, 1 / P)
    out['2.2b D_T(1/P) < .84'] = (d1 < .84, d1)
    out['2.2b true med+2W(4P/b)D+1e-6 < .5'] = (med_e + w4 * d1 + 1e-6 < .5, med_e + w4 * d1 + 1e-6)
    out['2.3 15/P<.01; 60^3+40^3<P'] = (15 / P < .01 and 60 ** 3 + 40 ** 3 < P, None)
    H = P * 25 // 1000; S = P * 249 // 1000; R = P * 14 // 100; S2 = P * 5 // 100
    small = (Fr(P, 2 * 60 * S)) ** 2; large = Fr(P * P, 4 * R * 1600 * S)
    M = Fr(R, P) - small - large
    out['2.4 small<.002, large<.005, M>.13'] = (small < Fr(2, 1000) and large < Fr(5, 1000) and M > Fr(13, 100), (float(small), float(large), float(M)))
    lhs = float(Fr(H, P) * Fr(S, P) * M) * math.sqrt(P); rhs = 1 + 8 / math.sqrt(P)
    out['2.4 general (H/P)(S/P)M sqrtP > 1+8/sqrtP'] = (lhs > rhs, (lhs, rhs))
    lhs2 = float(Fr(H, P) * Fr(S2, P)) * math.sqrt(P)
    out['2.4 special (H/P)(S/P) sqrtP > 1+8/sqrtP'] = (lhs2 > rhs, (lhs2, rhs))
    out['2.4 text .0249*min(.0499,.2489*.13)*2000 > 1.004'] = (.0249 * min(.0499, .2489 * .13) * 2000 > 1 + 8 / 2000, .0249 * min(.0499, .2489 * .13) * 2000)
    # ---- odd case ----
    Eo = -(-(Fr(3 * P, 10) - 150) // 1); To = (Eo - 5) // 2
    out['odd .1499P<T<.15P'] = (Fr(1499, 10000) * P < To < Fr(15, 100) * P, float(Fr(To, P)))
    bT = Fr(b, To)
    out['odd b/T < 26.7'] = (bT < Fr(267, 10), float(bT))
    med_o = 2 * b * math.sqrt(m) / To ** 2 + 8 / b ** 3
    out['odd median < .357'] = (med_o < .357, med_o)
    s2w = sum(W2(j * P / b) for j in range(1, 8))
    out['sum_{j<=7} 2W(jP/b) < 3.51'] = (s2w < 3.51, s2w)
    out['o1 med+3.51*.04 < .5'] = (med_o + s2w * .04 < .5, med_o + s2w * .04)
    th = 4 ** .75 / (2 * To * .2)
    out['theta<.001'] = (th < .001, th)
    tau = float(Fr(m, To)) * 4 ** .75 / (3.14 * .2)
    out['tau bound (r=4) < 121'] = (tau < 121, tau)
    out['tau bound case II (r=1)'] = (True, float(Fr(m, To)) / (3.14 * .2))
    thin = (Fr(1, 2) - Fr(7 * 121, m)) / 7
    Uin = 8 / (To ** 2 * math.sin(math.pi * .07) ** 2)
    out['inactive theta>.07, |U|<1e-8'] = (thin > Fr(7, 100) and Uin < 1e-8, (float(thin), Uin))
    out['|U|<.708 at r=2'] = ((1 + 4 / (4 * To ** 2)) / math.sqrt(2) < .708, (1 + 4 / (4 * To ** 2)) / math.sqrt(2))
    out['2W(m/b) < .501'] = (W2(m / b) < .501, W2(m / b))
    # sec 3 cost
    g = (1 + 1 / math.sqrt(2)) / 2
    out['(1+1/sqrt2)/2 < .854'] = (g < .854, g)
    dil = math.pi * 121 * 60.5 / b; tail = .32 * (60 ** -2 + 1 / 60)
    L1 = 1.16 + dil + tail; L2 = 4 / math.pi + dil + tail
    out['L1=1.16+dil+tail <= 1.17'] = (L1 <= 1.17, L1)
    out['L2=4/pi+dil+tail <= 1.282'] = (L2 <= 1.282, L2)
    cst = math.sqrt(m) * m / To ** 2  # m^{3/2}/T^2
    cost1 = g * L1 * cst + 8 / b ** 3; cost2 = g * L2 * cst + 8 / b ** 3
    out['cost sin^2 < .179'] = (cost1 < .179, cost1)
    out['cost sin < .196'] = (cost2 < .196, cost2)
    out['text bound .854*1.17*26.7^2/4000'] = (True, (.854 * 1.17 * 26.7 ** 2 / 4000, .854 * 1.282 * 26.7 ** 2 / 4000))
    # case I
    out['sep q=1: 100^3+5^3*121^2 < P'] = (100 ** 3 + 125 * 121 ** 2 < P, 100 ** 3 + 125 * 121 ** 2)
    out['sep q>=3: 49*35^3+5^3*121^2 < P'] = (49 * 35 ** 3 + 125 * 121 ** 2 < P, 49 * 35 ** 3 + 125 * 121 ** 2)
    mT = float(Fr(m, To))
    D100 = (mT / (3.14 * 100)) ** 2; D35 = (mT / (3.14 * 35)) ** 2
    V0I = (1 - D100) / 2
    out['V(0)>=.49 (B=100)'] = (V0I > .49, V0I)
    tailI = .34 * (4 ** -3 + 1 / 32)
    out['tail |i|>=6 < .016'] = (tailI < .016, tailI)
    Vq1 = 1.17 * D100 + tailI; Vq3 = 1.17 * D35 + tailI
    out['|V(jP)| q=1 <.025, q>=3 <.086'] = (Vq1 < .025 and Vq3 < .086, (Vq1, Vq3))
    a1 = s2w - W2(4 * P / b); a3 = W2(3 * P / b) + W2(6 * P / b)
    out['active weights <3.01, <.84'] = (a1 < 3.01 and a3 < .84, (a1, a3))
    rhsI = cost1 + .708 * max(a1 * Vq1, a3 * Vq3) + 1e-6
    out['Case I final RHS < V0/2'] = (rhsI < V0I / 2, (rhsI, V0I / 2))
    out['Case I median: intervals T*100/m<4; .357+3.51*.001'] = (To * 100 < 4 * m, med_o + s2w * .001 + 1e-6)
    # case II
    out['II |tau|>=17 med+.501*(mT/(3.14*17))^2 < .5'] = (med_o + W2(m / b) * (mT / (3.14 * 17)) ** 2 + 1e-6 < .5, med_o + W2(m / b) * (mT / (3.14 * 17)) ** 2 + 1e-6)
    out['II sep 180^3+35^3*15^2 < m'] = (180 ** 3 + 35 ** 3 * 225 < m, 180 ** 3 + 35 ** 3 * 225)
    D180 = (mT / (3.14 * 180)) ** 2
    t35 = .32 * (35 ** -2 + 1 / 35)
    V0 = 2 / math.pi - L2 * D180 - t35
    Vm = 2 / (3 * math.pi) + L2 * D180 + t35 + 2 * math.pi / b
    out['II V0>.623, |V(m)|<.227'] = (V0 > .623 and Vm < .227, (V0, Vm, L2 * D180, t35))
    rhsII = cost2 + W2(m / b) * Vm + 1e-6
    out['II final RHS < V0/2'] = (rhsII < V0 / 2, (rhsII, V0 / 2))
    out['exceptional: ceil(2sqrt m)+4<.01m, .051m<.3P-160'] = (math.isqrt(m) * 2 + 6 < .01 * m and .051 * m < .3 * P - 160, None)
    if verbose:
        print(f'=== P = {P} (prime: {isprime(P)}), m = {m}, T_even = {Te}, T_odd = {To}')
        for k, (ok, v) in out.items():
            print(f'  [{"ok" if ok else "FAIL"}] {k}: {v}')
    return all(ok for ok, v in out.values())

def series_checks():
    print('=== Fourier mass checks')
    # closed forms vs direct sums, unscaled, t in [0,1/2]
    worst1 = worst2 = 0; mx1 = mx2 = 0
    for k in range(0, 501):
        t = k / 1000
        s1 = sum(c_sin2(i - t) for i in range(-2000, 2001))
        s2 = sum(c_sin(i - t) for i in range(-2000, 2001))
        if t > 0:
            f1 = math.sin(math.pi * t) * (4 - t + t * t) / (2 * math.pi * t * (1 - t * t) * (2 - t))
        else:
            f1 = 1.0
        f2 = 4 * math.cos(math.pi * t) / (math.pi * (1 - 4 * t * t)) if t < .5 else 2 * 2 / math.pi * 1 / 2 * (math.pi / 2) * 2 / math.pi * 1.0
        if t == .5: f2 = None
        worst1 = max(worst1, abs(s1 - f1)); mx1 = max(mx1, s1)
        if f2 is not None: worst2 = max(worst2, abs(s2 - f2 - 2 / (math.pi * (4 * 4000.5))) if False else abs(s2 - f2))
        mx2 = max(mx2, s2)
    print(f'  sin^2: max |direct - closed| = {worst1:.2e}; max over t of sum = {mx1:.6f} (claim <= 1.16)')
    print(f'  sin  : max |direct - closed| = {worst2:.2e} (tail truncation ~1e-4 expected); max sum = {mx2:.6f} (claim <= 4/pi = {4/math.pi:.6f})')
    # scaled sums with lambda = m/b at P = 4,000,037
    m = 4 * 4000037; lam = m / (m + 1)
    for name, c, Lc in (('sin^2', c_sin2, 1.17), ('sin', c_sin, 1.282)):
        mx = 0
        for k in range(0, 401):
            t = k / 400 - .5
            mx = max(mx, sum(c(lam * (u - t)) for u in range(-2000, 2001)))
        print(f'  scaled {name}: sup_t sum_u |c(lam(u-t))| ~ {mx:.6f} (claim L = {Lc})')
    # c formulas against quadrature
    def quad(f, u, n=20000):
        re = im = 0.0
        for k in range(n):
            t = (k + .5) / n
            v = f(t); re += v * math.cos(2 * math.pi * u * t); im -= v * math.sin(2 * math.pi * u * t)
        return math.hypot(re, im) / n
    err = 0
    for u in (0.0, .3, .5, 1.0, 1.7, -2.2, 3.5, 10.25):
        err = max(err, abs(quad(lambda t: math.sin(math.pi * t) ** 2, u) - c_sin2(u)), abs(quad(lambda t: math.sin(math.pi * t), u) - c_sin(u)))
    print(f'  |c| formulas vs midpoint quadrature: max error {err:.2e}')
    # c pi-Lipschitz: |c'(u)| <= int f(t) 2 pi t dt <= pi
    print(f'  Lipschitz const of c: sin^2 {2*math.pi*0.5:.4f}?? (int 2pi t sin^2 = pi/2), sin: int 2 pi t sin(pi t) dt = {2:.4f} (both <= pi)')
    # tail bound constants
    print('  .17/|u|^3 bound for sin^2 at |u|>=4: max ratio', max(c_sin2(u) * u ** 3 for u in [4 + k / 100 for k in range(0, 2000)]))
    print('  .16/u^2 bound for sin at |u|>=35: max ratio', max(c_sin(u) * u ** 2 for u in [35 + k / 10 for k in range(0, 2000)]))
    # parity split (2): sum_k W(a+k) gamma(k parity) for both parity assignments
    mxdev = 0
    for k in range(0, 1001):
        a = k / 1000 * 2 - 1
        e = sum(W2(a + kk) / 2 for kk in range(-4, 5) if kk % 2 == 0)
        o = sum(W2(a + kk) / 2 for kk in range(-4, 5) if kk % 2 != 0)
        mxdev = max(mxdev, abs(e - .5), abs(o - .5))
    print(f'  parity classes of aliases each sum W to 1/2: max deviation {mxdev:.2e}')

def threshold(fn_ok, lo, hi):
    # least integer P in [lo,hi] with fn_ok(P) true assuming monotone
    while lo < hi:
        mid = (lo + hi) // 2
        if fn_ok(mid): hi = mid
        else: lo = mid + 1
    return lo

if __name__ == '__main__':
    p = 4000001
    while not isprime(p): p += 1
    for P in (p, 4000037, 36000007, 10 ** 9 + 7):
        margins(P)
    series_checks()
