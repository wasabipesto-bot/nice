# Referee A numerics for PR 46 (exact where possible, floats with wide margins elsewhere)
from math import sin, cos, pi, sqrt, floor, ceil
from fractions import Fraction as Fr
W = lambda t: (2-abs(t)+sin(pi*abs(t))/pi)/4 if abs(t) <= 2 else 0.0
e = 30; m = 2**e; b = m+1; P = m//8
# table of 2W(j/8 * m/b) upper bounds vs claim
claim = [.999,.988,.960,.910,.835,.738,.624,.501,.377,.263,.166,.091,.041,.013,.002]
for j in range(1,16):
    v = 2*W(j/8*m/b); v0 = 2*W(j/8)
    print(j, round(v0,6), round(v,6), claim[j-1], 'OK' if v <= claim[j-1] else 'FAIL')
print('2W(m/b)=', 2*W(m/b))
def c(u):
    if abs(abs(u)-0.5) < 1e-12: return 0.5
    return 2*abs(cos(pi*u))/(pi*abs(1-4*u*u))
for B in (2**24+1, 2**30+1):
    mm = B-1; best = 0
    for k in range(2001):
        v = k/2000
        s = sum(c((mm/B)*(i-v)) for i in range(-3000,3001))
        best = max(best, s)
    print('max_v sum |c((m/b)(i-v))| over v grid, b=',B, best)
print('sum |c(i)| =', sum(c(i) for i in range(-10**5,10**5+1)), '4/pi=',4/pi)
# T, margins at e = 30
E = -(-m//10); T = (E-5)//2
print('T/m', T/m, '2b/T', 2*b/T)
print('reflection size 768*256*4200 =', 768*256*4200, 'm=', m, 'ratio', m/(768*256*4200))
print('row1 max 6|tau|qD^2 = 6*2*4199*(2*511)*16 =', 6*2*4199*1022*16, ' row2 =', 6*8*4199*4095, 6*8*4199*3*16)
K1, K8 = 2**19, 2**22
for g,cg,K in ((1,3,K1),(4,1,K8)):
    n2 = ceil(T/2); val = cg*(1+((T-1)*g)//K)*(b*K/m)/n2 - 0.5
    print('Lemma 9 g',g,'exact',val,'paper bound',2*cg*(g+K/T)*b/m-.5)
print('B_T(512)=',(1+512**2/(4*T*T))/sqrt(512),' B_T(2^18)=',(1+2**36/(4*T*T))/2**9,' B_T(2^20)=',(1+2**40/(4*T*T))/2**10)
print('first pass cost', 7.66*.0442+40.1*.001+8/b**3)
print('mtheta bound', 256**.75/(.04999*3.14*.1))
print('|jY|_m bound r=1', 1/(.04999*3.14*sqrt(.007)))
print('sum i^-2 to 15', sum(1/i**2 for i in range(1,16)), ' .38+1.65(6.4/24)^2', .38+1.65*(6.4/24)**2)
print('2nd pass |U| r<2^18:', (2**17)**1.5/((T*sin(pi/240))**2) , ' p|t|/m', 2**21*23/m)
print('d=1 |t|>=9:', .081+.501*(6.4/9)**2, ' G=1:', .081+.501*.64, ' G=2 q=1 |t|>=3', .081+(.91+.501/4+.091/9)*(1.6/3)**2, ' G=8 |t|>=13', .081+1.65*(6.4/13)**2)
print('sec3: V0 >=', 2/pi-1.282*(6.4/180)**2-.32*(35**-2+1/35), ' |V(m)|<=', 2/(3*pi)+1.282*(6.4/180)**2+.32*(35**-2+1/35)+2*pi/b, ' rhs', .002*1.282*20.01+.501*.23+8/b**3)
print('sec3 sizes', 180**3 + 35**3*49, '< m', m)
# sec 5
H = floor(.009*P); S = floor(.19*P); R = floor(.065*P)
print('H/P,S/P,R/P', H/P, S/P, R/P)
M = R/P - (P/(3.14*85*S))**2 - P**2/(3.14**2*R*S*85**2)
print('M >=', M, ' final', (H/P)*(S/P)*M*sqrt(P), ' with .063:', .00899*.18999*.063*sqrt(P))
print('sep (81+121)*85^3 =', 202*85**3, ' P =', P, ' ratio', P/(202*85**3))
for q in (1,3,5,7,9):
    for t in (1,3,5,7,9,11):
        if (q,t)==(1,1): continue
        D = t*H/P; d0 = max(0,(4-.8*t)/(2*q)+D+7*t/(2*q*P)) + t/P
        print(' q',q,'t',t,'width', round(max(2*D, d0+D),4), end=';')
    print()
print('arc length check .144N-8 > 4R:', (1-.856)*2*P-8, 4*R)
print('4S+1 <= E-3', 4*S+1, E-3, ' sweep: 4/sqrt(P)', (6+4*sqrt(P))/P)
# same at e=29 for the binding conditions
P29 = 2**26; print('e=29: sep ok?', 202*85**3 < P29, ' final', .00899*.18999*.063*sqrt(P29), ' refl', 825753600 <= 2**29)
