# Q5 brute-force validation: independent evaluation of the objective for a dumped factor set.
# usage: python3 validate.py dumpfile [I]   (I: average over all of I_b instead of A_b)
# Enumerates every L-digit n with Python big integers, keeps n in A_b (legal interval: digit lengths of n^2 and
# n^3 sum to b; residue n^2(n+1) = b(b-1)/2 mod b-1), and computes |mean prod_j g_j(digit_j)| with digit positions
# read straight from n^2 and n^3 (square digits first, then cube digits), independently of gen.c / opt.c.
import sys, cmath
def digs(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out
f = open(sys.argv[1]); b, L, L2, L3, M = map(int, f.readline().split())
g = [[0j] * b for _ in range(b)]
for line in f:
    j, d, re, im = line.split(); g[int(j)][int(d)] = complex(float(re), float(im))
tot = 0j; cnt = 0; cntI = 0
for n in range(b ** (L - 1), b ** L):
    s, c = digs(n * n, b), digs(n ** 3, b)
    if len(s) + len(c) != b: continue
    cntI += 1
    if len(sys.argv) < 3 and (n * n * (n + 1) - b * (b - 1) // 2) % (b - 1): continue
    assert len(s) == L2 and len(c) == L3
    p = 1 + 0j
    for j, d in enumerate(s + c): p *= g[j][d]
    tot += p; cnt += 1
print("b=%d |I_b|=%d |A_b|=%d (file M=%d) value=%.6e" % (b, cntI, cnt, M, abs(tot) / cnt))
