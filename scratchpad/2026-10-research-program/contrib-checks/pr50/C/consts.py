# Referee C, PR 50: every explicit inequality of sections 1-5, exactly, at j = 29 (and j = 28 where relevant).
import sys, math
sys.path.insert(0, sys.argv[1] if len(sys.argv) > 1 else '.')
from fractions import Fraction as Fr
from exact import f_hi, f_lo, sin_pi_enc, PI_LO, PI_HI

def ceil(x): return -((-x.numerator) // x.denominator) if isinstance(x, Fr) else math.ceil(x)
def par(alpha, m):
    E = ceil(Fr(alpha) * m)
    return (E - 5) // 2

ok = True
def check(name, cond, detail=''):
    global ok
    ok &= bool(cond)
    print(('PASS ' if cond else 'FAIL ') + name + ('  ' + detail if detail else ''))

for j in (29, 30, 40):
    m = 4 * 3**j; b = m + 1; B = Fr(b, m)
    print(f'--- j = {j}, m = {m}')
    TI, TII, TIII = par('0.13', m), par('0.07', m), par('0.0888', m)
    SI, SII, SIII = par('0.13', m), par('0.1', m), par('0.0888', m)
    check('T/m >= .06499 (I)', Fr(TI, m) >= Fr('0.06499')); check('T/m < .065 (I)', Fr(TI, m) < Fr('0.065'))
    check('T/m >= .03499 (II)', Fr(TII, m) >= Fr('0.03499'))
    check('T/m >= .04439 (III)', Fr(TIII, m) >= Fr('0.04439'))
    for nm, S, lim in (('I', SI, 31), ('II', SII, Fr('40.1')), ('III', SIII, Fr('45.1'))):
        n2 = (S + 1) // 2
        check(f'2b/S < {lim} ({nm}); also b/n2', Fr(2*b, S) < lim and Fr(b, n2) <= Fr(2*b, S), f'{float(Fr(2*b,S)):.5f}')
    # r cutoffs: B_T(r) = (1 + r^2/(4T^2))/sqrt(r) < gamma  <=>  (1+r^2/4T^2)^2 < gamma^2 r
    for nm, T, r, g in (('I', TI, 520000, Fr('0.0014')), ('II', TII, 520000, Fr('0.0014')), ('III', TIII, 700000, Fr('0.0012'))):
        check(f'B_T({r}) < {g} ({nm})', (1 + Fr(r*r, 4*T*T))**2 < g*g*r)
        # sqrt(m)/T < gamma (r >= T branch, r | m so r <= m)
        check(f'sqrt(m)/T < gamma ({nm})', Fr(m, T*T) < g*g)
        # theta < .001: sin(pi theta) <= r^{3/4}/(T sqrt g) and sin(pi x) >= 2x  -> need r^{3/4}/(T sqrt g) < .002
        rr = r - 1
        check(f'theta < .001 ({nm})', Fr(rr**3) < (Fr('0.002') * T)**4 * g*g)
        # 2 m theta < 1.1e7 : mtheta <= r^{3/4} m /(T*3.14*sqrt g)
        c = Fr(T, m) * Fr('3.14')
        check(f'2 m theta < 11000000 ({nm})', Fr(rr**3) < (Fr(11000000, 2) * c)**4 * g*g,
              f'value {2*rr**0.75/(float(c)*float(g)**0.5):.1f}')
        lim4 = 1500 if nm != 'III' else 1200
        check(f'r=4: 2 m theta < {lim4} ({nm})', Fr(4**3) < (Fr(lim4, 2) * c)**4 * g*g,
              f'value {2*4**0.75/(float(c)*float(g)**0.5):.2f}')
    # sin(pi x) >= 3.14 x on [0, .001]: concavity, check at .001
    lo, _ = sin_pi_enc(Fr(1, 1000)); check('sin(pi x) >= 3.14x up to .001', lo >= Fr('0.00314'))
    # weights
    check('2f(3/4) < .738', 2*f_hi(Fr(3, 4)) < Fr('0.738'), f'{float(2*f_hi(Fr(3,4))):.6f}')
    check('2f(6/4) < .091', 2*f_hi(Fr(6, 4)) < Fr('0.091'), f'{float(2*f_hi(Fr(6,4))):.6f}')
    # costs gamma*2b/S + 8/b^3 + 48/T^2*(#grid) + inactive
    eps_small = Fr(8, b**3) + 16*Fr(48, TII**2)
    for nm, S, g, lim in (('I', SI, Fr('0.0014'), Fr('0.044')), ('II', SII, Fr('0.0014'), Fr('0.057')), ('III', SIII, Fr('0.0012'), Fr('0.055'))):
        cost = g*Fr(2*b, S) + eps_small + (Fr(215*8*860**2, TIII**2) if nm == 'III' else 0) + 216*Fr(48, TIII**2)
        check(f'cost < {lim} ({nm})', cost < lim, f'{float(cost):.6f}')
    # Section 4, use I, |t| >= 12 (true least |t| is 21 since t = +-6 mod 27)
    c = Fr('0.06499') * Fr('3.14')
    v = Fr('0.044') + Fr('0.738') / (c*12)**2 + Fr('0.091')
    check('sec4 I |t|>=12 total < .5', v < Fr(1, 2), f'{float(v):.5f}')
    # |t| = 6 with true D_T: sin(pi T 6/m), T/m in [.06499,.065)
    ub6 = sin_pi_enc(6*Fr('0.065'))[1]; ub12 = sin_pi_enc(12*Fr('0.06499'))[1]
    check('sin numerators <= .945, .65', ub6 <= Fr('0.945') and ub12 <= Fr('0.65'), f'{float(ub6):.5f} {float(ub12):.5f}')
    # careful: sin(pi*6T/m) increasing on T/m in [.06499,.065) since 6*.065 < .5 ; sin(pi*12 T/m): 12*.065=.78 > .5, decreasing, max at .06499
    v = Fr('0.044') + Fr('0.738')*(Fr('0.945')/(c*6))**2 + Fr('0.091')*(Fr('0.65')/(c*12))**2
    check('sec4 I |t|=6 total < .5', v < Fr(1, 2), f'{float(v):.5f}')
    # direct exact D_T at |t|=6 for the actual T (r=1, |U| = D_T(theta))
    def DT_hi(T, z):
        num = sin_pi_enc(Fr(T)*z - int(Fr(T)*z))[1] if True else None
        den = sin_pi_enc(z)[0]
        return (num/(T*den))**2
    v_true = Fr('0.044') + 2*f_hi(Fr(3,4)) * DT_hi(TI, Fr(6, m)) + 2*f_hi(Fr(6,4)) * DT_hi(TI, Fr(12, m))
    print('     sec4 I |t|=6 with the actual T:', float(v_true))
    # Section 4, use II d = 1: r = 4, 2
    v = Fr('0.057') + Fr('0.738')/2 + Fr('0.091')*Fr('0.708')
    check('sec4 II d=1 total < .5', v < Fr(1, 2), f'{float(v):.5f}')
    # Section 4 mixed: II d=4, |t| >= 12
    c2 = Fr('0.03499') * Fr('3.14')
    v = Fr('0.057') + Fr('0.738')/(c2*12)**2 + Fr('0.091')/(c2*24)**2
    check('sec4 mixed total < .5', v < Fr(1, 2), f'{float(v):.5f}')
    # Section 5 length
    check('.0888m + m/9 + 4 < m/5', Fr('0.0888')*m + Fr(m, 9) + 4 < Fr(m, 5))
    check('1/(3.14*.04439) < 7.18', 1/(Fr('3.14')*Fr('0.04439')) < Fr('7.18'))
    # Section 2 short-displacement constants
    check('4(3/2 + B/4) < 7.1', 4*(Fr(3,2) + B/4) < Fr('7.1'))
    check('3qD/2 >= 5B for qD >= 4', Fr(3*4, 2) >= 5*B)
    # windows for reflections
    qDmax = {1: 4*700000*27*36, 4: 4*700000*27*9, 27: 4*700000*27*4}
    for d, Dd, J, alpha in ((1, 36, m//36, '0.07'), (4, 9, m//36, '0.07'), (27, 4, 8*(m//108), '0.0888')):
        M = m // (d*Dd)
        check(f'd={d}: M odd power of 3, dDM=m', d*Dd*M == m and M % 2 == 1 and 3**round(math.log(M,3)) == M)
        check(f'd={d}: M+J+2qD <= alpha m - 6', M + J + 2*qDmax[d] <= Fr(alpha)*m - 6)
        check(f'd={d}: M+4qD(small) <= alpha m - 6', M + 4*2*Dd <= Fr(alpha)*m - 6)
    # the binding inequality, every row
    for d, Dd, coef in ((1, 36, 2592), (4, 9, 648), (27, 4, 216)):
        qn = 2 if d == 27 else 1
        lhs = Fr('7.1') * d * coef * B * 11000000 * qn * Dd**2
        print(f'     d={d}: 7.1 d |t_new| q_new D^2 = {float(lhs):.6e}  vs m = {m:.6e}  ratio m/lhs = {float(m/lhs):.4f}')
        check(f'binding d={d}', lhs <= m)

# the same inequality at j = 28, and the least j
for j in (27, 28, 29):
    m = 4*3**j; B = Fr(m+1, m)
    lhs = Fr('7.1') * 36**2 * 2592 * B * 11000000
    print(f'j={j}: worst-row lhs {float(lhs):.6e}, m {m:.6e}, holds {lhs <= m}')
print('ALL PASS' if ok else 'SOME FAIL')
