from fractions import Fraction as Fr
for lab, p, u, P, H in (('H1', 27, Fr(23,27), Fr(1,22), 7980), ('H4', 31, Fr(1), Fr(1,30), 21924), ('H2', 27, Fr(23,27), Fr(19,462), 7220)):
    T = 4; M = Fr(H, p**T); D = Fr(1, p)
    rel = abs(u**T*P - M)/M
    E = 4*(Fr(3,2)**T-1)*(D+Fr(T,p)); E2 = 4*(Fr(3,2)**(T-2)-1)*(D+Fr(T-2,p))
    print(lab, 'rel transfer error', rel, float(rel), 'E(T)', float(E), 'E(T-2)', float(E2), 'mutant fails' if rel > E2 else 'mutant holds')
