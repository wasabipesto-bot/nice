import sys; sys.path.insert(0, '.')
from cert import *
bad = 0; n = 0
for i in (6, 7, 9):
    B = Base(i); m, b = B.m, B.b; N = B.L + 10; BN = b ** N
    for x in range(1, m):
        A2 = x * x * pow(m * m, -1, BN) % BN; A3 = (-x ** 3) * pow(m ** 3, -1, BN) % BN
        hs = (x * x * b ** N) // (m * m); hc = (x ** 3 * b ** N) // m ** 3
        for j in range(N):
            ls, lc = A2 % b, A3 % b; A2 //= b; A3 //= b
            n += 1
            if ls != lo_sq(B, x, j) or lc != lo_cu(B, x, j): bad += 1
        for j in range(1, N):
            ds = (hs // b ** (N - j)) % b; dc = (hc // b ** (N - j)) % b
            if ds != hi_sq(B, x, j) or dc != hi_cu(B, x, j): bad += 1
    print(i, 'positions', n, 'mismatch', bad)
