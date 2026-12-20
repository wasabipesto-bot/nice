# Task 4 numeric lines (exact integers) and task 5: what the ProbeC57 window guards establish (control with
# non-class digits at the same m). lab = Lumen.Wall.digit; Lean's Int / and % with positive divisor = Python's.
from fractions import Fraction as F
from math import gcd
import random
print('== tight lines (exact integers)')
# g = 3, large_p_even: 500(U + 78R) < 147RU at R = 4, U = 2001
L, Rr = 500*(2001 + 78*4), 147*4*2001
print(f'g=3 R=4 U=2001: 500(U+78R) = {L} < 147RU = {Rr}: {L < Rr}, margin {1 - F(L, Rr):.4f} ({float(1-F(L,Rr))*100:.2f} %)')
print('   design form 500/D + 3000c/H with c=13:', float(F(500,4) + F(3000*13, 2001)), '< 147')
# g = 4, R = 1, p = 3, H = 2001, c = 17: 500(H + 102 D) < 196 D H
L, Rr = 500*(2001 + 102*3), 196*3*2001
print(f'g=4 R=1 p=3 H=2001 c=17: 500(H+102D) = {L} < 196DH = {Rr}: {L < Rr}, margin {float(1-F(L,Rr))*100:.2f} %')
print('   design form 500/D + 3000c/H:', float(F(500,3) + F(3000*17, 2001)), '< 196')
# is H >= 2001 really the least H at R = 1? m = 4pH > 16e6, p <= H  =>  H^2 >= pH > 4e6  => H >= 2001
print('   least H with H^2 > 4e6:', next(h for h in range(1, 10**4) if h*h > 4*10**6))
# both lines are monotone in (D, H) beyond the corner: d/dD and d/dH of RHS-LHS positive there
for (name, a, b, c0, D0, H0) in [('g3', 500, 500*78, 147, 4, 2001), ('g4R1', 500, 500*102, 196, 3, 2001)]:
    ok = all(a*H + b*D < c0*D*H for D in range(D0, D0+60) for H in range(H0, H0+3000, 7))
    print(f'   {name}: holds on a grid D in [{D0},{D0+60}), H in [{H0},{H0+3000}): {ok}')
print('== one more line at the smallest admissible m: g = 8, H = m/8 >= 2,000,001 (m = 16,000,008)')
H = 2000001; m = 8*H
print('   hb 2*35^2 =', 2*35**2, '<= H:', 2*35**2 <= H, '; 32(m+1) <= 33m:', 32*(m+1) <= 33*m,
      '; 1000*(6*33+1) + 500H < 98m:', 1000*199 + 500*H < 98*m, f'({1000*199+500*H} < {98*m})')
print('   and g = 7 m odd, least H = m/7 with m > 16e6, m = 7H odd: H =', next(h for h in range(2285714, 2285720) if 7*h > 16*10**6 and h % 2 == 1))
H = 2285715; m = 7*H
print('   g7_odd: 2*31^2 <= H:', 2*31**2 <= H, '; 28(m+1) <= 29m:', 28*(m+1) <= 29*m, '; 1000*175 + 500H < 98m:', 175000 + 500*H < 98*m)
print('   small_p g=3 corner p=7 (5 excluded by Adm), H=2667: 500(H+21p+1) < 147pH:', 500*(2667+21*7+1) < 147*7*2667,
      '; at p=5 (prover used p>=5):', 500*(2667+105+1) < 147*5*2667)
print('   small_p g=7 corner p=3, H=1143: 500(H+45p+1) < 343pH:', 500*(1143+135+1) < 343*3*1143)
print('   least H: g=3', next(h for h in range(1, 10**5) if 3*2000*h > 16*10**6), ' g=7', next(h for h in range(1, 10**5) if 7*2000*h > 16*10**6))
print('   g4_R12 R=2 corner D=6,H=1415:', 500*(1415+102*6) < 196*6*1415, ' least H with H^2>2e6:', next(h for h in range(1,10**4) if h*h > 2*10**6))
print('   g4_R4_big D=8,U=256:', 500*(256+54*8) < 196*8*256, '; D=4, U=10^6+1:', 500*(10**6+1+216) < 196*4*(10**6+1))

print('== ProbeC57 window guards: samples and a control')
def digit(m, X, k):
    phase = X*(m*m*k*(k-1) + 2*m*k + 2)
    return (((m+1)*phase) // (2*m**3)) % (m+1)
def winOK(m, X, a):
    n = (49*m - 1)//500 + 1
    L = [digit(m, X, a+i) for i in range(n)]
    return len(set(L)) < len(L)
samples = {(3,1,9): [(2001, 546), (2004, 327), (2013, 81), (2076, 741), (2091, 729)],
   (4,1,8): [(2004, 2002), (2016, 94), (2024, 2022), (2028, 46), (2032, 546)],
   (4,2,16): [(2004, 1000), (2016, 50), (2024, 1010), (2028, 44), (2032, 294)],
   (4,1,16): [(2004, 20), (2068, 52), (2076, 716), (2108, 288), (2116, 768)],
   (7,1,49): [(2023, 994), (2044, 35), (2051, 238), (2121, 973), (2128, 287)],
   (8,1,64): [(2008, 1000), (2024, 1008), (2056, 1024), (2072, 108), (2088, 344)]}
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n**.5)+1))
def exc57(g, Q, T, m):
    GP = lambda G: m % G == 0 and isprime(m//G)
    GPow2 = lambda G: m % G == 0 and (m//G) & (m//G - 1) == 0
    Pow2 = m & (m-1) == 0
    return ((g,Q,T) == (3,1,9) and (GP(3) or GPow2(3))) or ((g,Q,T) in [(4,1,8),(4,2,16)] and (GP(4) or GP(8) or Pow2 or GPow2(3))) \
        or ((g,Q,T) == (4,1,16) and GP(4)) or ((g,Q,T) == (7,1,49) and GPow2(7))
tot = ok = 0
for (g,Q,T), l in samples.items():
    for m, x in l:
        cls = gcd(m, x*x) == g and ((Q*x**3 - T) % (g*m) == 0 or (Q*x**3 + T) % (g*m) == 0)
        res = [winOK(m, x**3, a) for a in [-50, 0, 1, 17, m//2, m]]
        tot += len(res); ok += sum(res)
        print(f'   {(g,Q,T)} m={m} x={x}: class digit {cls}, outside Exc57 {not exc57(g,Q,T,m)}, windows {sum(res)}/6')
print(f'   samples: {ok}/{tot} windows have a repeated label')
random.seed(20261220)
tot = ok = 0
for (g,Q,T), l in samples.items():
    for m, _ in l:
        for _ in range(5):
            x = random.randrange(1, m)
            for a in [-50, 0, 1, 17, m//2, m]:
                tot += 1; ok += winOK(m, x**3, a)
print(f'   control (random x, same m, same a): {ok}/{tot} windows have a repeated label')
n = (49*2001 - 1)//500 + 1
import math
print(f'   birthday estimate: {n} labels among {2002} values, P(no repeat) ~ exp(-n(n-1)/2N) = {math.exp(-n*(n-1)/(2*2002)):.2e}')
# a control at larger m where the window claim has teeth only for long-end digits: positions -v..-1 / ends
