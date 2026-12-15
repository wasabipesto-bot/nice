# Referee B, PR 40: which inequalities of PR 34 (cofactor-four) force its threshold, and their least P.
# Own code; floats only for monotone-in-P quantities, checked at the reported points.
import math
def ceil_frac(num, den): return -((-num)//den)
def T_even(P):  # E = ceil(P/2+140), T = floor((E-5)/2)
    E = ceil_frac(P + 280, 2); return (E - 5)//2
def T_odd(P):   # E = ceil(3P/10 - 150)
    E = ceil_frac(3*P - 1500, 10); return (E - 5)//2
def ineqs(P):
    m = 4*P; b = m + 1; Te = T_even(P); To = T_odd(P); tail = 8/b**3
    ev_med = 2*b*math.sqrt(P)/Te**2 + tail
    od_med = 2*b*math.sqrt(m)/To**2 + tail
    od_smooth = 1.5*m**1.5/To**2 + tail
    out = {}
    out['even: median + 7*.05 < .5'] = .5 - (ev_med + .35)
    out['even 2.2 |t|>=4'] = .5 - (ev_med + (2.55/4)**2*(.92 + .51/4 + .11/9) + 1e-6)
    out['even 2.2 |t|=2,q>=4'] = .5 - (ev_med + .51*.84 + 1e-6)
    H = P*25//1000; S = P*249//1000
    out['even 2.4 (H/P)(S/P)(.13)sqrtP > 1+8/sqrtP'] = (H/P)*(S/P)*.13*math.sqrt(P) - (1 + 8/math.sqrt(P))
    out['odd: median + 7*.05 < .5'] = .5 - (od_med + .35)
    out['odd I separation 49*70^3+8^3*110^2 < P'] = P - (49*70**3 + 8**3*110**2)
    out['odd I |s|>=70: smooth+6*.708*.029 < .245'] = .245 - (od_smooth + 6*.708*.029 + 1e-6)
    out['odd I |s|<70: median + 6*.708*.001 < .5'] = .5 - (od_med + 6*.708*.001)
    out['odd II |tau|>=11'] = .5 - (od_med + .51*(26.7/(3.14*11))**2 + 1e-6)
    out['odd II |tau|<11: smooth + .51*.280 < .245'] = .245 - (od_smooth + .51*.280 + 1e-6)
    out['_values'] = (ev_med, od_med, od_smooth, b/To)
    return out
def least_P(key, lo=10**5, hi=10**9):
    # margins are increasing in P; bisection for the least P with margin > 0
    while hi - lo > 1:
        mid = (lo + hi)//2
        if ineqs(mid)[key] > 0: hi = mid
        else: lo = mid
    return hi
for P in (4000037, 36000007):
    d = ineqs(P); print('P =', P, 'costs (even median, odd median, odd smooth, b/T_odd) =', ['%.5f' % v for v in d['_values']])
    for k, v in d.items():
        if k != '_values': print('   %-48s margin %+.6g' % (k, v))
print('least P at which each PR 34 inequality holds (as written, with PR 34 constants):')
for k in ineqs(4000037):
    if k != '_values': print('   %-48s %d' % (k, least_P(k)))
