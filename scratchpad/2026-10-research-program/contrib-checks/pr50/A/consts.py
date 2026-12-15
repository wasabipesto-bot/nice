# Referee A, PR 50: the explicit inequalities of sections 1-4, exact where possible.
from fractions import Fraction as Fr
import math

def m_of(j): return 4 * 3**j

print("== section 2: binding inequality 7.1*d*|t_new|*q_new*D^2 <= m, |t_new| <= c*B*|t|, |t| <= 10999999")
for j in range(25, 33):
    m = m_of(j); B = Fr(m + 1, m)
    rows = {1: (36, 1, 2592), 4: (9, 1, 648), 27: (4, 2, 216)}
    out = []
    for d, (D, q, cst) in rows.items():
        # residue bound derivation: d=1,4: |Z|_m <= 2*B*D^2*d*|t|; d=27: |2Z|_m <= 2*B*D*d*|t|
        lhs = Fr(71, 10) * d * (cst * B * 10999999) * q * D * D
        out.append((d, float(lhs / m)))
    print(j, "m=%.4e" % m, " lhs/m per d:", ["d=%d %.4f" % o for o in out])
print("check constants: 2*36^2*1 =", 2*36*36, " 2*9^2*4 =", 2*81*4, " 2*4*27 =", 2*4*27)

print("== section 2: room for the large displacement, q <= 4*700000*27")
qmax = 4 * 700000 * 27
for j in (20, 21, 22, 29):
    m = m_of(j)
    # d=1,4: M+J+2qD = 2m/36 + 2*qmax*36 <= .07m - 6 ; d=27: m/108 + 2m/27 + 2*qmax*4 <= .0888m - 6
    a = Fr(2 * m, 36) + 2 * qmax * 36 <= Fr(7, 100) * m - 6
    b = Fr(m, 108) + Fr(2 * m, 27) + 2 * qmax * 4 <= Fr(888, 10000) * m - 6
    print(j, a, b)

print("== section 3: r bounds and |t| bounds")
for name, al, gam, rcap in (("I", Fr(13, 100), Fr(14, 10000), 520000), ("II", Fr(7, 100), Fr(14, 10000), 520000),
                            ("III", Fr(888, 10000), Fr(12, 10000), 700000)):
    rstar = 1 / float(gam) ** 2
    Tm = float(al) / 2 - 3 / m_of(29)
    t_big = 2 * rcap ** 0.75 / (Tm * 3.14 * math.sqrt(gam))
    t_grid = 2 * 4 ** 0.75 / (Tm * 3.14 * math.sqrt(gam))
    print(name, "1/gamma^2=%.0f (cap %d)" % (rstar, rcap), "T/m>=%.6f" % Tm, "2m*theta<=%.0f (<11e6)" % t_big,
          "grid r<=4: %.1f" % t_grid)

print("== section 3 budgets: gamma * 2b/S")
for name, al, gam, cap, bud in (("I", .13, .0014, 31, .044), ("II", .1, .0014, 40.1, .057), ("III", .0888, .0012, 45.1, .055)):
    Sm = al / 2 - 3 / m_of(29)
    print(name, "2b/S <= %.4f (claimed < %s)" % (2 * (1 + 1 / m_of(29)) / Sm, cap), "gamma*cap=%.5f budget %s" % (gam * cap, bud))

def twof(x): return (2 - x + math.sin(math.pi * x) / math.pi) / 2
print("== 2f(3/4)=%.6f 2f(6/4)=%.6f" % (twof(.75), twof(1.5)))

print("== section 4")
print("|t|>=12, I:", .044 + .738 / (.06499 * 3.14 * 12) ** 2 + .091)
s1 = math.sin(math.pi * 6 * .065); s2 = math.sin(math.pi * 12 * .06499)
print("sin numerators: %.5f (<=.945) %.5f (<=.65)" % (s1, s2), "args", math.pi*6*.06499, math.pi*6*.065, math.pi*12*.06499, math.pi*12*.065)
print("|t|=6, I:", .044 + .738 * (.945 / (.06499 * 3.14 * 6)) ** 2 + .091 * (.65 / (.06499 * 3.14 * 12)) ** 2)
print("II d=1:", .057 + .738 / 2 + .091 * .708)
print("II mixed:", .057 + .738 / (.03499 * 3.14 * 12) ** 2 + .091 / (.03499 * 3.14 * 24) ** 2)
print("== section 5: 1/(3.14*.04439) =", 1 / (3.14 * .04439), " m/5-m/9-4 >= .0888m:", Fr(4, 45) * m_of(29) - 4 >= Fr(888, 10000) * m_of(29))
print("inactive: 215*8*860^2/T^2 at T=.04439m:", 215 * 8 * 860**2 / (.04439 * m_of(29))**2)
print("215*1200/m =", 215 * 1200 / m_of(29), "vs 1/(4*430) =", 1 / 1720)
print("5L-m values (L=ceil((m+1)/5)):", sorted({5 * (-(-(m_of(j) + 1) // 5)) - m_of(j) for j in range(1, 60)}))
