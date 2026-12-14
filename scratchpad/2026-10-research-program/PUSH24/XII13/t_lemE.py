import sys, os, time
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
from math import sqrt
bad = 0; n = 0; worst = [0, 0, 0, 0]
M = 331
while M < 3000000:
    M = L.next_prime(M + 1 + M // 7)
    m = 3 * M; b = m + 1; n += 1
    k, j, a = L.lemmaE_m2_high(m)
    ok = (k >= 2 and j >= 2 and L.cube_digit(b, m - 2, k) == a == L.sq_high(b, m - 2, j))
    bnd = 4 * sqrt((m + 3) / 2) + 2; worst[0] = max(worst[0], max(k + 5, j + 3) / bnd)
    k2, p, a2 = L.lemmaE_m2_low(m)
    ok2 = (k2 <= -1 and p >= 2 and L.cube_digit(b, m - 2, k2) == a2 == L.sq_low(b, m - 2, p))
    bnd = 2 * sqrt((m - 3) / 2) + 2; worst[1] = max(worst[1], max(-k2, p + 1) / (bnd + 1))
    k3, j3, a3 = L.lemmaE_m3_high(m)
    ok3 = (k3 >= 2 and j3 >= 2 and L.cube_digit(b, m - 3, k3) == a3 == L.sq_high(b, m - 3, j3))
    bnd = 6 * sqrt(4 * m / 27 + 2) + 3; worst[2] = max(worst[2], max(k3 + 5, j3 + 3) / (bnd + 1))
    k4, p4, a4 = L.lemmaE_m3_low(m)
    ok4 = (k4 <= -1 and p4 >= 2 and L.cube_digit(b, m - 3, k4) == a4 == L.sq_low(b, m - 3, p4))
    bnd = 3 * sqrt(4 * m / 27) + 8; worst[3] = max(worst[3], max(-k4, p4 + 1) / (bnd + 1))
    if not (ok and ok2 and ok3 and ok4):
        bad += 1
        if bad < 10: print('BAD', M, ok, ok2, ok3, ok4, (k, j, a), (k2, p, a2), (k3, j3, a3), (k4, p4, a4))
    if M < 40000:
        # exact ends
        for x, (kk, jj) in ((m - 2, (k, j)), (m - 3, (k3, j3))):
            K = L.K_exact(b, x)
            if K > max(kk + 5, jj + 3) - 1: bad += 1; print('K BAD', M, x, K, kk, jj)
        for x, (kk, pp) in ((m - 2, (k2, p)), (m - 3, (k4, p4))):
            J = L.J_exact(b, x)
            if J > max(-kk, pp + 1) - 1: bad += 1; print('J BAD', M, x, J, kk, pp)
        if L.K_exact(b, 3) != 7 or L.J_exact(b, 3) > 2: bad += 1; print('x=3 BAD', M)
print('primes', n, 'bad', bad, 'worst ratios', worst)
