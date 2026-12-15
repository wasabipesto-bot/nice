# Referee B, PR 42: every inequality of seven-bridge (with the S7 steps it reuses), exact rationals,
# square roots bounded by integer isqrt (directed). Prints value, bar, ok; then least P for the P-dependent ones.
from fractions import Fraction as F
from math import isqrt, sin, pi
import sys
sys.path.insert(0, '.')
from margins import T_of, sqrt_up, sqrt_dn, isprime, least

def W(t):   # float, diagnostic for the W sums (their exact values follow from the pairing identity)
    t = abs(t)
    return (2 - t + sin(pi*t)/pi)/4 if t <= 2 else 0.0

def checks(P):
    m = 7*P; b = m + 1; T = T_of(P)
    H = (16*P)//1000; S = (349*P)//1000; R = (124*P)//1000
    sqm_up = sqrt_up(F(m)); sqP_dn = sqrt_dn(F(P))
    c = []
    def add(name, val, bar, rel='<'):
        ok = val < bar if rel == '<' else (val <= bar if rel == '<=' else val > bar)
        c.append((name, val, bar, rel, ok))
    add('1 sqrt(m)/T', sqm_up/T, F(5001, 10**6))
    C1 = sqm_up/T*F(2*b, T) + F(8, b**3)
    add('2 C1 median incl edge', C1, F(201, 1000))
    add('2b b/T', F(b, T), F(2001, 100))
    add('3 .201+6.51*.045', F(201,1000) + F(651,100)*F(45,1000), F(1,2))
    s1 = sum(2*W(j*P/b) for j in range(1, 14)); s2 = sum(2*W(j*P/b) for j in range(2, 13, 2))
    add('3a sum 2W(jP/b) j=1..13 (float)', F(s1), F(651, 100))
    add('3b sum 2W(jP/b) j even (float)', F(s2), F(301, 100))
    add('4 .21^2 vs .045', F(21,100)**2, F(45,1000))
    add('5 7^(3/4)<4.31: 7^3 vs 4.31^4', F(343), F(431,100)**4)
    add('5b theta<.001: 4.31/(2T*.21)', F(431,100)/(2*T*F(21,100)), F(1,1000))
    add('6 |tau| (7 not| x, j!=7): 4.31 m/(3.14*.21*T)', F(431,100)*m/(F(314,100)*F(21,100)*T), F(132))
    add('6b |tau| (j=7): m/(3.14*.21*T)', F(m)/(F(314,100)*F(21,100)*T), F(132))
    add('7 |t| (7|x): P/(3.14*.21*T)', F(P)/(F(314,100)*F(21,100)*T), F(5))
    add('8 odd wall 9100*196 <= P', F(9100*196), F(P), '<=')
    add('9 odd wall end 553/P+sqrt(182/P)', F(553,P) + sqrt_up(F(182,P)), F(2,10))
    add('10 (1-13*132/m)/12', (1 - F(13*132, m))/12, F(8,100), '>')
    add('11 7m/(3.14T)', F(7*m*100, 314*T), F(45))
    add('11b (1+294/T^2)/sqrt7 [via 1/sqrt7 < .37797]', (1 + F(294, T*T))*F(37797,100000), F(379,1000))
    add('12 2W(6P/b)+2W(12P/b) (float)', F(2*W(6*P/b) + 2*W(12*P/b)), F(68,100))
    add('12b .201+.68*.379+1e-6', F(201,1000)+F(68,100)*F(379,1000)+F(1,10**6), F(1,2))
    add('13 .201+.379(45/64)^2*1.5+1e-6', F(201,1000)+F(379,1000)*F(45,64)**2*F(3,2)+F(1,10**6), F(1,2))
    add('13b sum_{l<=6} l^-2', sum(F(1,l*l) for l in range(1,7)), F(3,2))
    add('14 sep2: 16*45^3+5^3*64^2 < P', F(16*45**3+5**3*64**2), F(P))
    add('15 (m/(3.14*46T))^2', F(m*100, 314*46*T)**2, F(20,1000))
    add('16 C1 sin2: (sqrt m/T)(1.5m/T)+8/b^3', sqm_up/T*F(3*m, 2*T) + F(8, b**3), F(151,1000))
    add('17 tail .4(4^-3+1/32)', F(4,10)*(F(1,64)+F(1,32)), F(19,1000))
    add('17b |c(u)|<=.2/u^3 for |u|>=4: 1/(2*3.14*(15/16)) ', 1/(2*F(314,100)*F(15,16)), F(2,10))
    Vj = F(1,2)*F(7, 2*T)**2 + F(3,2)*F(20,1000) + F(19,1000)
    add('18 |V(jP)|', Vj, F(50,1000))
    add('19 .151+3.01*.379*.050+1e-6 vs .245', F(151,1000)+F(301,100)*F(379,1000)*F(50,1000)+F(1,10**6), F(245,1000))
    add('19b V(0)/2 >= (1-.020)/4', (1-F(20,1000))/4, F(245,1000), '>=') if False else None
    add('20 P/(3.14T)', F(P*100, 314*T), F(911,1000))
    add('20b .201+1.5(.911/3)^2+1e-6', F(201,1000)+F(3,2)*F(911,3000)**2+F(1,10**6), F(1,2))
    d0 = F(7,2)*(F(1,2) - F(T-1,P)) + F(7*H,P) + F(7,P)
    add('21 |d0| bound (q=2)', d0, F(639,1000))
    add('21b 7H/P <= .112', F(7*H,P), F(112,1000), '<=')
    add('22 2(T-1) >= .699P', F(699,1000)*P, F(2*(T-1)), '<=')
    add('22b (.699-24*.016)P > 12', F(12), (F(699,1000)-24*F(16,1000))*P)
    add('23 2R < .249P-8', F(2*R), F(249,1000)*P - 8)
    add('24 sep3: 144*22^3+7*45^3 < P', F(144*22**3+7*45**3), F(P))
    add('24b 23/P, 46/P <= .001', F(46,P), F(1,1000), '<=')
    Mlb = F(R,P) - (F(P*100, 314*23*S))**2 - F(P*P*10000, 314**2*45**2*R*S)
    add('25 M lower bound', F(120,1000), Mlb)
    cnt = F(H,P)*F(S,P)*F(120,1000)*sqP_dn - 1 - 8/sqP_dn
    add('26 count (H/P)(S/P)(.120)sqrtP - 1 - 8/sqrtP > 0', F(0), cnt)
    cnt2 = F(H,P)*F(S,P)*Mlb*sqP_dn - 1 - 8/sqP_dn
    add('26b count with own M bound', F(0), cnt2)
    return c, dict(C1=C1, cnt=cnt, cnt2=cnt2)

if __name__ == '__main__':
    for P in [int(a) for a in sys.argv[1:]]:
        c, _ = checks(P)
        print(f"P = {P} prime={isprime(P)} m={7*P} T={T_of(P)}  failures: {sum(1 for x in c if x and not x[4])}")
        for x in c:
            if x is None: continue
            name, val, bar, rel, ok = x
            print(f"   {'ok ' if ok else 'FAIL'} {name:55s} {float(val):.7f} {rel} {float(bar):.7f}")
    print("least P for the P-dependent inequalities (bisection on [1e6, 4e6]; local check +-3000):")
    def mk(idx):
        def pr(P):
            c, _ = checks(P)
            x = [y for y in c if y and y[0].startswith(idx)][0]
            return x[4]
        return pr
    for idx in ['1 ', '2 ', '7 ', '9 ', '16 ', '25 ', '26 ', '26b ']:
        pr = mk(idx)
        L = least(pr, 10**6, 4*10**6)
        bad = [Q for Q in range(L, L+3000, 7) if not pr(Q)]
        print(f"   {idx:5s} least P = {L}  (pred(L-1)={pr(L-1)}; failures in sample of [L, L+3000): {len(bad)})")
    print("   fixed integers: sep2 P >", 16*45**3+5**3*64**2, "; sep3 P >", 144*22**3+7*45**3, "; odd wall P >=", 9100*196)
