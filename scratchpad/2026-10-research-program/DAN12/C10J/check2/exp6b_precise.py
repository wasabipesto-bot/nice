# High-precision check of the two near-zero Phi_j(k0) values (j=7, j=14) with decimal (60 digits).
from decimal import Decimal as D, getcontext
getcontext().prec = 60
L2 = D(2).ln()
def Phi(j, k): return k * L2 - 2328 * (j * L2 + (k * L2 + 2).ln())
for j, k in ((7, 51503), (7, 51504), (14, 68770), (14, 68771), (10, 58941), (1, 36368)):
    print(j, k, Phi(j, D(k)))
