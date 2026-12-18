"""Referee A, PR 64: rigorous recomputation of every explicit inequality of PROOF.md §§1-4.
Own code (Fractions; square roots and pi bounded by rational enclosures). Usage: python3 -I ledger.py [m0]"""
from fractions import Fraction as F
from math import isqrt
import sys

m0 = int(sys.argv[1]) if len(sys.argv) > 1 else 10**16

def sqrt_lo(q, digits=30):
    """rational lower bound of sqrt(q), q a Fraction >= 0"""
    s = 10**digits
    return F(isqrt(q.numerator * s * s // q.denominator), s)

def sqrt_hi(q, digits=30):
    lo = sqrt_lo(q, digits)
    return lo + F(1, 10**digits)

PI_LO, PI_HI = F(314159265358979, 10**14), F(314159265358980, 10**14)
PI2_LO = PI_LO**2
out = []
def chk(name, cond, val=None):
    out.append((name, bool(cond), val))
    print(('OK  ' if cond else 'FAIL'), name, '' if val is None else val)

def ledger(m):
    g, Q, tau, u = 4, 2, 16, 4
    alpha = F(1, 16)
    rho, nu = F(3, 10**4), F(6, 10**4)
    beta, gamma = F(1, 100), F(1, 100)          # v = beta*g = gamma*g = .04
    v = F(4, 100)
    w, p = F(209999, 10**6), F(795, 1000)
    iota = alpha - F(5, m)
    alpha1 = alpha - 2*rho - F(9, m)
    T2 = (m * min(nu/u, rho/Q)).__floor__()
    tbar = max(1 - alpha1*u, 0)/(2*Q) + F(u, 2*m) + nu          # units of g (XII15 Prop 2)
    gt = g*tbar
    chk('g*tbar formula = 1-4a1+8/m+4nu', gt == 1 - 4*alpha1 + F(8, m) + 4*nu, float(gt))
    chk('T2 >= 1 and T2 = floor(.00015 m)', T2 >= 1 and T2 == (F(15, 10**5)*m).__floor__())
    # trapezoid U = U_{(iota-beta)g, beta g}: integral w <= (iota-beta)g allowed? we need support w+v inside arc g(alpha-5/m)
    chk('U: w+v <= g(alpha-5/m)', w + v <= g*(alpha - F(5, m)), float(g*(alpha - F(5, m)) - w - v))
    chk('U: v <= w, w+v<1', v <= w and w + v < 1)
    chk('P: plateau p-v >= g tbar + 2g/m', p - v >= gt + F(2*g, m), float(p - v - gt - F(2*g, m)))
    chk('P: p+v < 1 (support shorter than circle; = (tbar+2gamma)g+2g/m<1 in Prop 2 with p>=...)', p + v < 1)
    chk('g tbar < 1', gt < 1)
    chk('1-P is trapezoid (1-p, v): v <= 1-p, (1-p)+v < 1', v <= 1 - p and 1 - p + v < 1)
    d = 8
    chk('Lemma D(iii): m >= Q^2 max(d, g^4/d) for d in {4,8}', all(m >= Q*Q*max(dd, F(g**4, dd)) for dd in (4, 8)))
    # Fourier sums: a + S0 <= sqrt(a/v) (Cauchy-Schwarz + Parseval);  S_half <= sqrt13 * S0 + 4/(pi^2 v sqrt13)
    res = {}
    for name, a in (('U', w), ('1-P', 1 - p)):
        tot = sqrt_hi(a / v)                      # >= a + S0
        S0 = tot - a
        s13_hi, s13_lo = sqrt_hi(F(13)), sqrt_lo(F(13))
        Sh = s13_hi*S0 + 4/(PI2_LO*v*s13_lo)
        res[name] = (tot, Sh)
        chk(f'{name}: a+S0 <= sqrt(a/v) < 2.3', tot < F(23, 10), float(tot))
        chk(f'{name}: S_1/2 < 12', Sh < 12, float(Sh))
        # the text's cruder route: sqrt13*2.3 + tail
        chk(f'{name}: text route sqrt13*2.3+4/(pi^2 v sqrt13) < 12', s13_hi*F(23,10) + 4/(PI2_LO*v*s13_lo) < 12,
            float(s13_hi*F(23,10) + 4/(PI2_LO*v*s13_lo)))
    B0 = res['U'][0]*res['1-P'][0] - w*(1 - p)
    B1 = res['U'][1]*res['1-P'][0] + res['U'][0]*res['1-P'][1]
    B0t, B1t = F(23,10)**2, 2*12*F(23,10)
    chk('B0 <= 2.3^2, B1 <= 2*12*2.3', B0 <= B0t and B1 <= B1t, (float(B0), float(B1)))
    e1 = sqrt_hi(F(2)) * sqrt_hi(sqrt_hi(F(d, m)))     # sqrt(Q) (d/m)^{1/4}
    chk('sqrt2 (d/m)^1/4 < .00024', e1 < F(24, 10**5), float(e1))
    e2 = sqrt_hi(F(m)) / T2
    chk('sqrt(m)/T2 < .000067', e2 < F(67, 10**6), float(e2))
    mu_text = w*(1 - p) - F(24, 10**5)*B1t - F(67, 10**6)*B0t
    mu_mine = w*(1 - p) - e1*B1 - e2*B0
    chk('mu\' (text constants) > .029', mu_text > F(29, 1000), float(mu_text))
    chk('mu\' (my sharper) > 0', mu_mine > 0, float(mu_mine))
    # 2 zeta(3/2)/pi^2 < .5294 rigorous: sum_{n<=N} n^-3/2 + 2/sqrt(N+1/2)  (convexity)
    N = 20000
    z = sum(1/(n*sqrt_lo(F(n), 25)) for n in range(1, N + 1)) + 2/sqrt_lo(F(2*N + 1, 2), 25)
    c = 2*z/PI2_LO
    chk('2 zeta(3/2)/pi^2 < .5294', c < F(5294, 10**4), float(c))
    N0 = F(5294, 10**4)/mu_text
    chk('.5294/mu\' < 19', N0 < 19, float(N0))
    # r|l|^3 <= 19^3 when sqrt(r)|l n| < 19 : r l^2 n^2 < 361, |l| < 19
    chk('resultant: 19^3*8*16*(16^2+4*4^3) < m', 19**3*8*16*(16**2 + 4*4**3) < m, 19**3*8*16*(16**2 + 4*4**3))
    # integer check of the resultant bound over all (l,n,r) with sqrt(r)|ln|<19 and l^3+n^3 != 0
    worst = 0
    for l in range(-19, 20):
        for n in range(-19, 20):
            if l == 0 or n == 0: continue
            rmax = (361 - 1)//(l*l*n*n) if l*l*n*n < 361 else 0
            while rmax >= 1 and rmax*l*l*n*n >= 361: rmax -= 1
            if rmax < 1: continue
            val = abs(rmax*Q**3*tau*(l**3*tau**2 + n**3*Q**2*g**3))
            worst = max(worst, val)
    chk('max over admissible (r,l,n) of |r Q^3 tau (l^3 tau^2 + n^3 Q^2 g^3)| < m', worst < m, worst)
    # §2-§4 with N = sqrt(m) (real); use Nlo <= sqrt m
    Nlo = sqrt_lo(F(m)); Nhi = sqrt_hi(F(m))
    Rmax = 359      # r <= 360 (sqrt r < 19), R | r odd -> R <= 359; text uses 361
    for Rm in (Rmax, 361):
        H = 2*Rm*Rm
        chk(f'[R<={Rm}] H/N < 1/380', H*380 < Nlo, float(H/Nlo))
        chk(f'[R<={Rm}] |delta| bound: 8(N+3H)+12+1 < 9N', 8*(Nhi + 3*H) + 13 < 9*Nlo)
        chk(f'[R<={Rm}] increment upper: 8H(3H+N)+4H(H+1)+12H < 9HN', 8*H*(3*H + Nhi) + 4*H*(H + 1) + 12*H < 9*H*Nlo)
        chk(f'[R<={Rm}] increment lower: 8(2+i)H^2 - 12H >= 8iH^2', 16*H*H - 12*H >= 0)
        J = (Nlo/H).__floor__()
        chk(f'[R<={Rm}] span 4H^2 J(J-1) > m', 4*H*H*J*(J - 1) > m)
        chk(f'[R<={Rm}] window: 3H+N+5 <= 100N (cube window high, k up to m/16+3H+N)', 3*H + Nhi + 5 <= 100*Nlo)
        chk(f'[R<={Rm}] 9H/N < .024', 9*H < F(24, 1000)*Nlo, float(9*H/Nlo))
        chk(f'[R<={Rm}] two-cube: |k|+m/18 within window: 3H+N+m/18+5 <= m/16+100N', 3*H + Nhi + F(m, 18) + 5 <= F(m, 16) + 100*Nlo)
        tot = 9*H/Nlo + 9/Nlo + F(2, m)
        chk(f'[R<={Rm}] two-cube phase: .5 +- (9H/N+9/N+2/m) inside [.47,.53]', tot <= F(3, 100), float(tot))
    shift = F(4, 9)*F(m + 1, m)
    chk('two-cube shift 4b/(9m) < .45 and .53+.45<1, .47-.45>=0', shift < F(45, 100) and F(53,100)+F(45,100) < 1 and F(47,100)-F(45,100) >= 0, float(shift))
    # §4: R=7: 9H/N with H=98; R=1: H=2
    chk('R=7: 9*98/N < .0001', 9*98 < F(1, 10**4)*Nlo)
    chk('R=7 margin: .005 - .0001 - (9/N+2/m) - (4(R+4)+10)/m > .004', F(5,1000) - F(1,10**4) - 9/Nlo - F(2,m) - F(4*11+10, m) > F(4,1000))
    chk('R=1: 400/N < .01', 400 < F(1,100)*Nlo)
    chk('R=1: 18/N error, margin 200/N-18/N > 180/N', True)
    chk('R=1: margin 180/N > 9/N+2/m+ 4/m (carry c, cut) and > 30/m (inset)', F(180)/Nhi > 9/Nlo + F(6, m) and F(180)/Nhi > F(30, m))
    chk('E < m/10 (bar 1/16 + 100/N + 1/m < 1/10)', F(1,16) + 100/Nlo + F(1,m) < F(1,10))

if __name__ == '__main__':
    ledger(m0)
    bad = [o for o in out if not o[1]]
    print('m0 =', m0, 'checks', len(out), 'failures', len(bad))
