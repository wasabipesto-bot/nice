"""Independent census for Theorem MixGF on 100,001 < b <= 10^6, 12 | m, 9 not | m, using ONLY bounds proved for
every F digit including t = +-2:  F3 (J <= M4/6 + 24, K <= M4/6 + 30, m >= 3888)  and, as a variant, PROOF.md
Lemma W rows (valid for t = +-1 only) where no t = +-2 digit exists (M4 even).
G3 bounds from PROOF3/PROOF4 statements: G3W(a)/(b) (d = 1 or odd prime d), G3W(c) (f >= 1, odd prime d),
T3 (my own implementation of its condition), Q3.  Closed iff Rg + Rf + 6 < L (K = R + 6 on the high digit).
Usage: census4.py lo hi stride"""
import sys, math, time
lo, hi, stride = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
t0 = time.time()


def factor(n):
    f = {}; d = 2
    while d * d <= n:
        while n % d == 0: f[d] = f.get(d, 0) + 1; n //= d
        d += 1 if d == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f


def t3(D, M):
    H = M // D; m = 3 * M
    w = 18 * D * (m + 1) / m ** 2
    N = (math.ceil(0.29 * M) - 1 - 2 * D) // H
    n = (N - 1) // 2
    return 4 * w < 1 and n >= 1 and n * n / D >= 2 * w


def g3_R(M3):
    f = (M3 & -M3).bit_length() - 1; Mp = M3 >> f; fac = factor(Mp)
    best = math.inf
    for d in [1] + sorted(fac):
        s = 2 ** (f + 2) * d; sp = s * (-(-16 // s))
        if 9 * sp * sp <= 4 * M3:
            R = M3 / (2 * d) + 2 * d + sp if f == 0 else Mp / d + 2 ** (f + 1) * d + sp
            best = min(best, R)
        if f >= 1 and d > 1:
            s = 4 * d; sp = s * (-(-16 // s))
            if 9 * sp * sp <= 4 * M3:
                best = min(best, M3 / d + d + sp)
    for D, k in fac.items():
        if k == 1 and t3(D, M3): best = min(best, math.ceil(0.29 * M3) - 1)
        if k >= 2 and D >= 37: best = min(best, 8 * M3 / D + 1)
    return best


def f_R(M4, m, use_W):
    best = M4 / 6 + 24 if m >= 3888 else math.inf
    if use_W and M4 % 2 == 0:   # no t = +-2 digits: PROOF.md Lemma W (t = +-1) rows allowed
        best = min(best, M4 / 2 + math.sqrt(M4) + 5)
        for d in factor(M4):
            if d % 2 and 64 * d * d <= M4:
                best = min(best, M4 / (2 * d) + math.sqrt(M4) + 4 * d + 1)
    return best


res = {"F3only": [0, 0], "F3+W": [0, 0]}
openb = {"F3only": [], "F3+W": []}
n = 0
for b in range(lo, hi + 1, stride):
    m = b - 1
    if m % 12 or m % 9 == 0: continue
    n += 1
    M3, M4 = m // 3, m // 4; L = -(-b // 5)
    g = g3_R(M3)
    for key, useW in (("F3only", False), ("F3+W", True)):
        fr = f_R(M4, m, useW)
        if g + fr + 6 < L: res[key][0] += 1
        else: res[key][1] += 1; openb[key].append(b)
print("census4 b in [%d,%d] stride %d: %d bases; closed/open %s; open (F3 only) %s; open (F3+W) %s; %.1fs"
      % (lo, hi, stride, n, res, openb["F3only"][:20], openb["F3+W"][:20], time.time() - t0))
