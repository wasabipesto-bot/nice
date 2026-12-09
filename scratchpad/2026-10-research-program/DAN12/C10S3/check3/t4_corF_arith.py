# Arithmetic of S3 sec.7 / Prop 7.3* / sec.8 and Corollary F, with A = log_b w, in high-precision Decimal.
# All exponentials handled as logarithms or Decimal with huge exponent range. Integer parameters exact.
from decimal import Decimal as Dm, getcontext, ROUND_CEILING, ROUND_FLOOR
import sys
ctx = getcontext()
ctx.prec = 80
ctx.Emax = 10**17
ctx.Emin = -10**17

LN2 = Dm(2).ln()
PI = Dm('3.14159265358979323846264338327950288419716939937510582097494459230781640628620899')

def ceil(x):
    return int(x.to_integral_value(rounding=ROUND_CEILING))
def floor(x):
    return int(x.to_integral_value(rounding=ROUND_FLOOR))

def params(A):
    a = ceil(A); m0 = ceil(Dm('1.8') * A) + 4
    K1 = 78 * m0 + 1; K2 = 232 * m0 + 1; D = 311 * m0 + 3 * a + 5
    c1 = 17 * (Dm(m0) / 3 + Dm('1.2') * A + 2)
    return a, m0, K1, K2, D, c1

def Wlow(A, L):
    a, m0, K1, K2, D, c1 = params(A)
    return 2 * D + (K1 + 2) * ceil(c1 * L)

def epsU(N):  # N Decimal
    return Dm('0.2001') / N + (1 + Dm('0.7237') * N.sqrt()) * (Dm('-0.4111') * N).exp() + \
        Dm('0.7237') * N.sqrt() * (Dm(2) ** (1 - N)) / (N - 1)

def eps_exact(lnb, w_ln, D, C):
    """exact epsilon(b,w,s) of S3 for |y0| = C b sqrt(w), w = e^{w_ln}, N = w - 2D, X = D(b-1)."""
    b = None
    binv2 = (-2 * lnb).exp()           # b^-2
    binv = (-lnb).exp()
    w = w_ln.exp()
    N = w - 2 * D
    r = w / N
    # sigma_N^2 = N (b^2-1)/12 ; y0 = C b sqrt w ; X = D (b-1)
    # u = y0^2/(2 sigma^2) = 6 C^2 b^2 w / (N (b^2-1)) = 6 C^2 r /(1 - b^-2)
    u = 6 * C * C * r / (1 - binv2)
    # nu+ = |y0| X / sigma^2 = 12 C b sqrt(w) D (b-1) / (N (b^2-1)) = 12 C D r / (sqrt(w) (1 + b^-1))
    nup = 12 * C * D * r / (w.sqrt() * (1 + binv))
    # X^2/(2 sigma^2) = 6 D^2 (b-1)^2 / (N (b^2-1)) = 6 D^2 (1 - b^-1) / (N (1 + b^-1))
    x2 = 6 * D * D * (1 - binv) / (N * (1 + binv))
    num_ = nup + x2
    eU = epsU(N)
    den = (-num_).exp() - eU * u.exp()
    if den <= 0:
        return None, None
    def expm1(x):   # avoids cancellation when |x| is astronomically small
        return x + x * x / 2 + x * x * x / 6 if abs(x) < Dm('1e-25') else x.exp() - 1
    eps = (expm1(nup) - expm1(-num_) + 2 * eU * u.exp()) / den
    lam = (C + 1) * D / w.sqrt()
    bound = 25 * lam + Dm('0.43') * (-(w_ln / 3)).exp()
    return eps, bound

def grid_A():
    As = set()
    for i in range(0, 401):                       # 1 .. 5 by 0.01
        As.add(Dm(1) + Dm(i) / 100)
    for k in range(1, 60):                        # just above / at jumps of ceil(1.8A) and ceil(A)
        for base in (Dm(k) / Dm('1.8'), Dm(k)):
            for d in (Dm(0), Dm('1e-30'), Dm('1e-9')):
                x = base + d
                if x >= 1:
                    As.add(x)
    e = Dm(0)
    while e <= 6:                                 # 10^0 .. 10^6 log grid, 40 per decade
        As.add((Dm(10) ** e).quantize(Dm('1e-20')))
        e += Dm(1) / 40
    return sorted(As)

def run(L):
    lnb = L * LN2
    G = lnb + 4
    lnG = G.ln()
    fails = []
    worst = {}
    def rec(key, val):
        if key not in worst or val > worst[key][0]:
            worst[key] = (val, A)
    K_ok = lnG <= lnb / 1164
    for A in grid_A():
        a, m0, K1, K2, D, c1 = params(A)
        W = Wlow(A, L)
        lnW = Dm(W).ln()
        lnw_max = A * lnb                          # w = b^A
        # hypotheses
        chk = {}
        chk['Wlow<=b^A'] = lnW <= lnw_max
        chk['Q<=b^K1'] = 240 <= L
        chk['V<=b^K2'] = 714 <= L
        p0 = ceil(Dm(481) / L + 156 * m0); s0 = ceil(Dm(716) / L + 232 * m0)
        chk['p0<=156m0+1'] = p0 <= 156 * m0 + 1
        chk['s0<=232m0+1'] = s0 <= 232 * m0 + 1
        chk['p0,s0<=D'] = p0 <= D and s0 <= D
        chk['p0+s0<=2D<=Wlow'] = p0 + s0 <= 2 * D <= W
        chk['D>=K1+K2+2'] = D >= K1 + K2 + 2
        chk['D>=K2+4'] = D >= K2 + 4
        # E_small <= b^{-1.2A-3/2}
        ex_small = (Dm('13.62').ln() + lnb + 3 * lnG - Dm(2 * m0) / 3 * lnb) / lnb + Dm('1.2') * A
        chk['E_small'] = ex_small <= Dm('-1.5'); rec('E_small exp + 1.2A (<= -1.5)', ex_small)
        target = -(Dm(m0) / 3 + Dm('1.2') * A + 2)  # each eta' term <= b^target
        # (i) at w = b^A
        ex_i = ((2 * PI).ln() + lnw_max + (K2 - D) * lnb) / lnb
        chk['(i)'] = ex_i <= target; rec('(i) exp - target', ex_i - target)
        # (ii) at w = Wlow (worst)
        Nrho = (W - 2 * D) // (K1 + 2)
        chk['Nrho>=ceil(c1L)'] = Nrho >= ceil(c1 * L)
        ex_ii = Nrho * Dm('0.96').ln() / lnb
        chk['(ii)'] = ex_ii <= target; rec('(ii) exp - target', ex_ii - target)
        # (iii) at w = Wlow
        Mp = W - 2 * D
        chk['(iii)'] = Mp >= K1 + 4 + Dm(m0) / 3 + Dm('1.2') * A
        ex_iii = Dm(K1 + 2 - Mp)
        rec('(iii) exp - target', ex_iii - target)
        # E_big = 4 G^{p0+s0} eta', eta' <= 3 b^target
        ex_big = ((4 * 3 * Dm(1)).ln() + (p0 + s0) * lnG) / lnb + target + Dm('1.2') * A
        chk['E_big'] = ex_big <= Dm('-1.5'); rec('E_big exp + 1.2A (<= -1.5)', ex_big)
        chk['G^{p0+s0}<=b^{m0/3+1/582}'] = (p0 + s0) * lnG <= (Dm(m0) / 3 + Dm(1) / 582) * lnb
        # lambda at w = b^A, C = 0.33 sqrt(ln w)
        C = Dm('0.33') * lnw_max.sqrt()
        lnlam = (C + 1).ln() + Dm(D).ln() - lnw_max / 2
        chk['lambda<=1e-3'] = lnlam <= Dm('1e-3').ln(); rec('log10 lambda', lnlam / Dm(10).ln())
        # sizes (FB step 1)
        chk['m0<=1.8A+5'] = m0 <= Dm('1.8') * A + 5
        chk['D<=562.8A+1563'] = D <= Dm('562.8') * A + 1563
        chk['562.8A+1563<=2125.8A'] = Dm('562.8') * A + 1563 <= Dm('2125.8') * A
        chk['K1+2<=534A'] = K1 + 2 <= 534 * A
        chk['c1<=93A'] = c1 <= 93 * A
        chk['Wlow<=5e4 A^2 L'] = W <= 50000 * A * A * L
        x = lnw_max
        chk['FB3 lambda bound'] = lnlam <= ((Dm('0.33') * x.sqrt() + 1) * Dm('2125.8') * x).ln() - x / 2
        rec('D/(562.8A+1563)', Dm(D) / (Dm('562.8') * A + 1563))
        for k, v in chk.items():
            if not v:
                fails.append((str(A), k))
    return K_ok, fails, worst

if __name__ == '__main__':
    print('B0: f(x) = x - 1164 ln(x+4), x = ln B')
    for Ls in ['15598.64', '15598.648', '15598.65', '15599']:
        x = Dm(Ls) * LN2
        print('  L=%s f=%s' % (Ls, str(+(x - 1164 * (x + 4).ln()))[:14]))
    # bisection for x0
    lo, hi = Dm(10000), Dm(11000)
    for _ in range(200):
        mid = (lo + hi) / 2
        if mid - 1164 * (mid + 4).ln() < 0: lo = mid
        else: hi = mid
    print('  x0 = %s, log2 B0 = %s, log10 B0 = %s' % (str(lo)[:16], str(lo / LN2)[:16], str(lo / Dm(10).ln())[:12]))
    print('  f decreasing on (-4,1160): f(ln2)=%s f(1160)=%s' % (str(LN2 - 1164 * (LN2 + 4).ln())[:10], str(Dm(1160) - 1164 * Dm(1164).ln())[:10]))
    print('  W_low(1, B0) =', Wlow(Dm(1), lo / LN2), ' lambda(C=0) there = %s' % str(1874 / Dm(Wlow(Dm(1), lo / LN2)).sqrt())[:8])
    print('  min w for lambda<=1e-3 at A=1, C=0: 1874^2*1e6 = %.4g' % (1874 ** 2 * 1e6))
    nA = len(grid_A())
    print('grid of A: %d values in [1, 1e6]' % nA)
    for Ls in ['15598.65', '15599', '20000', '1000000', str(lo / LN2 + Dm('1e-12'))[:24]]:
        L = Dm(Ls)
        K_ok, fails, worst = run(L)
        print('L=log2 b=%s: (K) G<=b^(1/1164): %s; failures: %d %s' % (Ls[:12], K_ok, len(fails), fails[:6]))
        for k, (v, A) in sorted(worst.items()):
            print('    worst %-32s = %s at A=%s' % (k, str(+v)[:12], str(A)[:12]))
        sys.stdout.flush()
    # exact epsilon of S3 (ii) in case (beta) (w < b, A = 1, D = 1874) at the smallest admissible w, and in case alpha
    print('exact epsilon(b,w,s) vs 25 lambda + 0.43 w^(-1/3):')
    for Ls in ['15598.65', '20000']:
        lnb = Dm(Ls) * LN2
        for Cs in ['0', '1', 'max']:
            D = 1874
            if Cs == 'max':
                # largest C <= 0.33 sqrt(ln w) with lambda = 1e-3: solve iteratively
                C = Dm(0)
                for _ in range(60):
                    wmin = (Dm(10) ** 6 * D * D * (C + 1) ** 2)
                    C = Dm('0.33') * wmin.ln().sqrt()
            else:
                C = Dm(Cs)
            w = (Dm(10) ** 6 * D * D * (C + 1) ** 2).to_integral_value(rounding=ROUND_CEILING)
            W1 = Wlow(Dm(1), Dm(Ls))
            assert w >= W1 and w.ln() < lnb and C <= Dm('0.33') * w.ln().sqrt()
            eps, bound = eps_exact(lnb, w.ln(), Dm(D), C)
            print('  beta: L=%s C=%s w=%.4g eps=%.6g bound=%.6g ratio=%.4f' % (Ls, str(C)[:8], float(w), float(eps), float(bound), float(eps / bound)))
        for A in ['1', '2.5', '10', '1000', '1000000']:
            A = Dm(A); a, m0, K1, K2, D, c1 = params(A)
            wl = A * lnb
            for Cmode in ['0', 'max']:
                C = Dm(0) if Cmode == '0' else Dm('0.33') * wl.sqrt()
                eps, bound = eps_exact(lnb, wl, Dm(D), C)
                print('  alpha: L=%s A=%s C=%s eps=%s bound=%s ratio=%s' % (Ls, A, Cmode, format(eps, '.6E'), format(bound, '.6E'), format(eps / bound, '.4f') if bound else 'n/a'))
    # E_add relative bound with A = log_b w: 1.48 b^{-1/2} w^{-0.0465}; check 2/1.36 <= 1.48 and 1.1535-1.2
    print('2/1.36 = %s (<= 1.48); 0.999*0.99/0.7237 = %s (>= 1.36); sqrt(pi/6) = %s (<= 0.7237)' % (
        str(Dm(2) / Dm('1.36'))[:8], str(Dm('0.999') * Dm('0.99') / Dm('0.7237'))[:8], str((PI / 6).sqrt())[:8]))
    # FB step 3: the stated log-derivative bound d/dx ln(0.33 sqrt x + 1) <= 0.165/x
    for x in [Dm(4), Dm(100), Dm(10812)]:
        true_ = Dm('0.165') / x.sqrt() / (Dm('0.33') * x.sqrt() + 1)
        print('  x=%s: d/dx ln(0.33 sqrt x+1) = %.4e, stated bound 0.165/x = %.4e (%s); 0.5/x = %.4e; total log-deriv bound %.4e' % (
            x, float(true_), float(Dm('0.165') / x), 'holds' if true_ <= Dm('0.165') / x else 'FAILS', float(Dm('0.5') / x),
            float(true_ + 1 / x - Dm('0.5'))))
    print('done')
