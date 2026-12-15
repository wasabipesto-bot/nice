# Is the plain label floor(lambda_K (m+1)/m^3), lambda_K = x^3 b^-K mod m^3, exact at low positions K-1 = 0,1,2?
import sys
sys.path.insert(0, '.')
from ends import low_exact
for j in range(3, 9):
    m = 4 * 3 ** j; b = m + 1; M = m ** 3; binv = pow(b, -1, M)
    bad = {0: 0, 1: 0, 2: 0, 3: 0}; ex = {}
    for x in range(1, m):
        ed = low_exact(x, m, 3, 4)
        lam = x ** 3 % M
        for K in range(1, 5):
            lam = lam * binv % M
            if (m + 1) * lam // M != ed[K - 1]:
                bad[K - 1] += 1; ex.setdefault(K - 1, (x, (m + 1) * lam // M, ed[K - 1]))
    print(f"j={j} m={m}: mismatches by position {bad}; examples {ex}")
