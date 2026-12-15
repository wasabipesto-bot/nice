# Referee A, PR 52: size conditions of §§2-4 as functions of m, ratio lhs/rhs at j = 18, 19 (exact fractions).
from fractions import Fraction as F
conds = {
 "off-grid short d=1 odd  : 7.1*971*162*36^2 <= m": lambda m,B:(F(71,10)*971*162*36**2, m),
 "off-grid short d=1 even : 7.1*3264*648*9^2 <= m": lambda m,B:(F(71,10)*3264*648*81, m),
 "off-grid short d=4      : 7.1*4*971*648*9^2 <= m": lambda m,B:(F(71,10)*4*971*648*81, m),
 "translation->short, odd : 7.1*27*8*(216B*6900) <= m": lambda m,B:(F(71,10)*27*8*216*B*6900, m),
 "translation->short, even: 7.1*27*8*(54B*23200) <= m": lambda m,B:(F(71,10)*27*8*54*B*23200, m),
 "translation room odd  : m/108+2m/27+2*4*54*729 <= .0888m-6": lambda m,B:(F(m,108)+F(2*m,27)+2*4*54*729, F(888,10000)*m-6),
 "translation room even : m/108+2m/27+2*1*108*1458 <= .0888m-6": lambda m,B:(F(m,108)+F(2*m,27)+2*108*1458, F(888,10000)*m-6),
 "eps<1 odd : 2B*4*27*6900 < m": lambda m,B:(2*B*4*27*6900, m),
 "grid short d=1 : 7.1*1630*14*36^2 <= m": lambda m,B:(F(71,10)*1630*14*1296, m),
 "grid short d=4 : 7.1*4*292*7*81 <= m": lambda m,B:(F(71,10)*4*292*7*81, m),
 "grid short d=27: 7.1*27*2700*430*16 <= m": lambda m,B:(F(71,10)*27*2700*430*16, m),
 "§4 d=1: 2*354294*1630 < .3m": lambda m,B:(2*354294*1630, F(3,10)*m),
 "§4 d=4: 8*520000*292 < .3m": lambda m,B:(8*520000*292, F(3,10)*m),
 "§4 III off-grid: 54*39366*340 < .25m": lambda m,B:(54*39366*340, F(1,4)*m),
 "§4 III inactive: 215*2700 <= m/(4*430)": lambda m,B:(215*2700*4*430, m),
}
for j in (18,19):
    m=4*3**j; B=F(m+1,m); print(f"j={j} m={m}")
    for k,fn in conds.items():
        l,r=fn(m,B); print(f"   {float(l/r):8.4f}  {k}")
# derived constants
import math
T1,T2,T3=F(6499,100000),F(3499,100000),F(4439,100000)
print("mtheta row d=1 odd  ", 81**0.75/(3.14*float(T2)*math.sqrt(.0642)))
print("2mtheta row d=1 even", 2*162**0.75/(3.14*float(T2)*math.sqrt(.0642)))
print("mtheta d=27 odd     ", 729**0.75/(3.14*float(T3)*math.sqrt(.0214)))
print("2mtheta d=27 even   ", 2*1458**0.75/(3.14*float(T3)*math.sqrt(.0214)))
print("grid d=1 2mtheta    ", 2*4**0.75/(3.14*float(T2)*math.sqrt(.001)))
print("grid d=4 mtheta     ", 1/(3.14*float(T2)*math.sqrt(.001)))
print("grid d=27 2mtheta   ", 2*4**0.75/(3.14*float(T3)*math.sqrt(.00023)))
m0=4*3**19
for d,k,S in ((1,11,T2),(4,9,T2),(4,12,T2),(4,15,T2),(27,10,T3)):
    K=(4 if d<27 else 108)*3**k; g={1:1,4:4,27:9}[d]; c=3 if g==1 else 1
    mass=2*c*(g+K/(float(S)*m0))*(1+1/m0)-.5
    R=3**(k+1); T=float(S)*m0
    print(f"d={d} k={k} mass={mass:.5f} out=max({(1+R*R/(4*T*T))/math.sqrt(R):.6f}, {math.sqrt(m0/d)/T:.6f})")
cost1=(.0642-.001372)*5.527+.001372*57.2
cost4=(.0642-.004116)*7.501+(.004116-.000793)*7.527+(.000793-.000210)*8.206+.000210*57.2
cost27=(.0214-.00238)*17.562+.00238*45.1
print("telescoped costs", cost1, cost4, cost27, " 2b/S:", 2/float(T2), 2/float(T3))
print("I |t|>=12:", .044+.738/(.06499*3.14*12)**2+.091)
print("I |t|=6:", .044+.738*(.945/(.06499*3.14*6))**2+.091*(.65/(.06499*3.14*12))**2, math.sin(math.pi*6*.065), math.sin(math.pi*12*.06499))
print("II d=1:", .057+.738/2+.091*.708, " mixed:", .057+.738/(.03499*3.14*12)**2+.091/(.03499*3.14*24)**2)
print("2f(3/4), 2f(3/2):", (2-.75+math.sin(.75*math.pi)/math.pi)/2, (2-1.5+math.sin(1.5*math.pi)/math.pi)/2)
print("A tail const:", sum(1/k**2 for k in range(1,11))+.1, " |t|=340:", .45+.000002+1.65*(57.44/340)**2, " 1/(3.14*.04439)=",1/(3.14*.04439))
print("III offgrid:", .0042*45.1, " r>=3^10:", 1/math.sqrt(3**10))
print("length margin j=14: m/5 - .0888m - m/9 - 4 =", float(F(4*3**14,5)-F(888,10000)*4*3**14-F(4*3**14,9)-4), " ceil(b/5) vs E+m/9+4:", -(-(4*3**14+1)//5), (888*4*3**14+9999)//10000 -1 + (4*3**14)//9+4)
for j in range(14,20):
    m=4*3**j; E=-(-888*m//10000); print(j, "E",E, "E-1 + floor(m/9+4) =", E-1+m//9+4, "< L=",-(-(m+1)//5))
