# Referee A, PR 48: §4 upper list, residue set mod 243, §5 local test, e>=19 inequality.
import math
from fractions import Fraction as Fr
m=3**19
def F(t):
    t=abs(t)
    return 0.0 if t>=2 else (2-t+math.sin(math.pi*t)/math.pi)/4
rows=[]; near=[]
for G in (1,3,9):
    for q in range(1,54):
        if q%3==0 or q>=2*G: continue
        for t in range(1,15):
            if t%3==0 or math.gcd(q,t)!=1: continue
            S=0.0; i=1
            while i*q<2*G:
                S+=min(1.0,(7.18*G/(27*i*t))**2)*(2*F(i*q/G)+2/m); i+=1
            if abs(S-0.3)<1e-3: near.append((G,q,t,S))
            if S>=0.3: rows.append((G,q,t,S))
print("retained (G,q,|t|,S):"); [print(" ",r) for r in rows]
print("near .3 (within 1e-3):",near)
Sres=set()
for G,q,t,_ in rows:
    qi=pow(q,-1,243)
    for sg in (1,-1): Sres.add(sg*t*qi%243)
pos=sorted(min(z,243-z) for z in Sres)
print("S mod 243 (+-):",sorted(set(pos)), "size",len(Sres))
claimS=[1,2,4,5,35,49,61,73,91,97,98,104,119,121]
print("matches PROOF list:", sorted(set(pos))==claimS)
leanS=sorted([1,2,4,5,35,49,61,73,91,97,98,104,119,121,122,124,139,145,146,152,170,182,194,208,238,239,241,242])
print("Lean slopes == my S:", sorted(Sres)==leanS)
roots=[A for A in range(81) if A**3%243 in Sres]
print("roots mod 81:",roots)
# A^3 mod 243 depends only on A mod 81; check also over 0..242
assert all((A**3-(A%81)**3)%243==0 for A in range(243*3))
pairs=[(A,C) for A in roots for C in roots if A%3==C%3 and A%9!=C%9]
print("ordered pairs agree mod 3, differ mod 9:",len(pairs))
p7=[(A,C) for A,C in pairs if (3*C-2*A)*A*A%243 in Sres]
print("pass Z7:",len(p7),p7)
p71=[(A,C) for A,C in p7 if (3*A-2*C)*C*C%243 in Sres]
print("pass Z7 and Z1:",p71)
p1=[(A,C) for A,C in pairs if (3*A-2*C)*C*C%243 in Sres]
print("pass Z1 alone:",len(p1))
# full brute force over A,C mod 243 (not via roots), units only
bad=[(A,C) for A in range(243) for C in range(243) if A%3 and C%3 and A%3==C%3 and A%9!=C%9
     and A**3%243 in Sres and C**3%243 in Sres and (3*C-2*A)*A*A%243 in Sres and (3*A-2*C)*C*C%243 in Sres]
print("brute force mod 243 survivors:",bad)
# e>=19 inequality (second test), exact
lhs=Fr(71,10)*27*16*Fr(5401,100)*6900
print("7.1*27*16*54.01*6900 =",float(lhs)," 3^18=",3**18," 3^19=",3**19," ratio to 3^19:",float(lhs/3**19))
# the bound actually needed: 3067.2*|t'| <= m with |t'| < 54*B0*6880.x ; compute 6880.x
T=Fr(888,10000)  # T>= .04439 m
import decimal
mth = 729**0.75/(0.04439*3.14*math.sqrt(0.0214))
print("m*theta bound in middle case (<6900?):",mth)
print("unit: m*theta at r<=81 (<800?):",81**0.75/(0.04439*3.14*math.sqrt(0.0642)))
print("unit |Z|_m bound (<40?):",1/(0.04439*3.14*math.sqrt(0.038)))
print("|jZ|_m bound (<235?):",1/(0.04439*3.14*math.sqrt(0.00094)))
print("1/(3.14*.04439)=",1/(3.14*0.04439))
print("unit first test: 7.1*800*162*729 =",7.1*800*162*729)
print("G=27: 7.1*27*16*53*235 =",7.1*27*16*53*235)
for e in (16,17,18,19):
    mm=3**e; E=-(-888*mm//10000); Tt=(E-5)//2
    print("e",e,"E",E,"T",Tt,"T/m>=.04439:",Tt>=Fr(4439,100000)*mm, " .0888m+m/9+4<m/5:", Fr(888,10000)*mm+Fr(mm,9)+4 < Fr(mm,5) , "margin", float(Fr(mm,5)-Fr(888,10000)*mm-Fr(mm,9)-4))
print("Lemma 9 masses:", 2*3*(1+59049/(0.04439*3**19))*(1+1/3**19)-.5, 2*1*(9+27*59049/(0.04439*3**19))*(1+1/3**19)-.5)
print("unit cost:",5.51*.0642+45.1*.00238, " mid cost:",17.57*(.0214-.00238)+45.1*.00238, " 4.4 cost:",17.57*.0042+45.1*.00238)
print("1/sqrt(243)=",1/math.sqrt(243)," 1/sqrt(3^11)=",1/math.sqrt(3**11)," 1/sqrt(3^7)=",1/math.sqrt(3**7)," 1/sqrt(3^10)=",1/math.sqrt(3**10))
print(".45+53*.00094=",.45+53*.00094, " |t|<=14 test:",.45+1.65*(7.18/45)**2, "sum i^-2 to 53:",sum(1/i/i for i in range(1,54)))
print("2f in (4): 2b/T<45.1 at T=.04439m:", 2*(1+1/3**19)/0.04439)
