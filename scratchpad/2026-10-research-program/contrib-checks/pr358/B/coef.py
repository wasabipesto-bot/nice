from fractions import Fraction as Fr
# piece 1: F=t^2, S=t^3 on [1/2,2/3]; piece 2: F=t^3, S=t^2 on [2/3,199/200]
h=Fr(1,2); s=Fr(2,3); e=Fr(199,200)
dF = (s**2-h**2) + (e**3-s**3)
dS = (s**3-h**3) + (e**2-s**2)
c = Fr(2,5)*dF + Fr(19,50)*dS
print("dF",dF,"dS",dS)
print("coef",c,float(c))
print("claimed", Fr(337879303,540000000), c==Fr(337879303,540000000))
rec = Fr(19,50)*((e**2-h**2)+(e**3-h**3))
print("record lower (19/50)(..)",rec,float(rec))
print("slopes: piece1 ends", Fr(3,2)*h, Fr(3,2)*s, " piece2 ends", 2/(3*s), 2/(3*e), float(2/(3*e)))
