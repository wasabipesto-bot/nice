#!/usr/bin/env python3
"""Round 9, leg L9 (builder M): OUR generator of TL section 2's direction rounds (two-lifts PROOF.md 2, 5),
with every number produced by EXACTLY the integer/rational operations of the Lean checker `R9F_Round`
(Mathlib-free, R6Enc's grid D = 2^64, R6Enc.coefU copied from round 8's gen55.py, ours).
Nothing here carries logical weight: Lean re-checks every number.

usage: python3 -I genRounds.py [--write DIR]   (prints the rounds; with --write emits the Lean data file)
"""
import sys
from fractions import Fraction as Fr
from math import isqrt, gcd

sys.set_int_max_str_digits(0)
DS = 1 << 64
NIDX = 4096
M = 10 ** 9
PILO, PIHI, PIDEN = 314159265358979323846, 314159265358979323847, 10 ** 20
S4 = 10 ** 48
KNV = 1059150093914274960315879277582728362917444411595   # layer I's KN (= l6_KNv), KU <= KN/S4
WN, WD, HN, HD = 7, 100, 29999, 1000000

def cdiv(a, b):
    return -((-a) // b)

FACT = [51090942171709440000, 8515157028618240000, 425757851430912000, 10137091700736000, 140792940288000,
        1279935820800, 8204716800, 39070080, 143640, 420, 1]
def pe8(n): return sum(FACT[i] * DS ** (20 - 2 * i) * n ** (2 * i + 1) for i in (0, 2, 4, 6, 8))
def pe10(n): return pe8(n) + n ** 21
def po(n): return sum(FACT[i] * DS ** (20 - 2 * i) * n ** (2 * i + 1) for i in (1, 3, 5, 7, 9))
SDEN = FACT[0] * DS ** 20
def redN(m, b): return b - m if b < 2 * m else m
def xLo(m, b): return (PILO * m * DS) // (PIDEN * b)
def xHi(m, b): return cdiv(PIHI * m * DS, PIDEN * b)
def sinHiX(l, h): return cdiv(max(pe10(h) - po(l), 0), SDEN)
def absSinHiN(a, b):
    m = redN(a % b, b)
    return sinHiX(xLo(m, b), xHi(m, b))
def coefU(wn, wd, hn, hd, j):
    return cdiv(absSinHiN(wn * j, wd) * absSinHiN(hn * j, hd) * hd * (PIDEN * PIDEN), PILO * PILO * hn * (j * j))

def isqrt_up(n):
    r = isqrt(n); return r if r * r >= n else r + 1
def iroot_floor(n, k):
    lo, hi = 0, 1 << ((n.bit_length() + k - 1) // k + 1)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid ** k <= n: lo = mid
        else: hi = mid - 1
    return lo
def iroot_up(n, k):
    r = iroot_floor(n, k); return r if r ** k >= n else r + 1

XS = [0] + [cdiv(coefU(WN, WD, HN, HD, j), DS) for j in range(1, NIDX + 1)]   # coefU <= xs*D
SQ = [0] + [isqrt_up(j * DS * DS) for j in range(1, NIDX + 1)]              # sq^2 >= j D^2
IPI2 = Fr(PIDEN * PIDEN, PILO * PILO)
IPI = Fr(PIDEN, PILO)

# ---- base values (upper unless said) ----
w2 = Fr(WN, WD); h2 = Fr(HN, HD)
uB = Fr(2 * sum(XS[1:]), DS) + IPI2 * Fr(2 * HD, HN * 4096)
D1B = Fr(2 * sum(XS[j] * SQ[j] for j in range(1, NIDX + 1)), DS * DS) + IPI2 * Fr(4 * HD, HN * 64)
KB = Fr(KNV, S4)
b0B = Fr(max(XS[1:17]), DS) + 2 * (Fr(sum(max(XS[17 + 32 * b: 17 + 32 * b + 32]) for b in range(127)), DS)
                                   + IPI2 * Fr(HD, HN) * Fr(32 + 4080, 4080 * 4080 * 32))
ZM = [XS[j] * SQ[j] for j in range(NIDX + 1)]
b1B = Fr(max(ZM[1:17]), DS * DS) + 2 * (Fr(sum(max(ZM[17 + 32 * b: 17 + 32 * b + 32]) for b in range(127)), DS * DS)
                                        + IPI2 * Fr(HD, HN) * (Fr(1, 4080 * 63) + Fr(2, 32 * 63)))
SLO = isqrt(M * DS * DS)                # sLo^2 <= M D^2
SHI = isqrt_up(M * DS * DS)             # sHi^2 >= M D^2
Q4 = iroot_up(cdiv(DS ** 4, M), 4)      # q^4 M >= D^4  (q/D >= M^(-1/4))
while Q4 ** 4 * M < DS ** 4: Q4 += 1
V6 = iroot_up(cdiv(32768 * DS ** 6, 4 * M * M), 6)   # v^6 4M^2 >= 32768 D^6
while V6 ** 6 * 4 * M * M < 32768 * DS ** 6: V6 += 1
Y0 = Fr(M - 2, 3 * M); OMY0 = Fr(2 * M + 2, 3 * M)
X0 = Fr(7 * (M - 2) * (M - 6), 600 * M * M)          # w2 (2 a^2 - Y0), exact
YU = IPI2 * Fr(2 * M * M, (M - 2) ** 2)              # >= YTL
C2U = (KB * w2 + Y0 * D1B) * Fr(DS, SLO) + Fr(SHI, DS) * (w2 + uB) * Fr(20, M - 60)
W5U = 2 * Fr(Q4, DS) * (b0B * KB + b1B * OMY0) + Fr(V6, DS) * uB * OMY0
GU = (KB * uB + D1B * OMY0) * Fr(DS, SLO)            # W6 = sqrt(D2) * GU
def t2(D2): return isqrt_up(D2 * DS * DS)
SC = 10 ** 40
def lit(x): return Fr(cdiv(x.numerator * SC, x.denominator), SC)
C2L, W5L, GL = lit(C2U), lit(W5U), lit(GU)
def W6U(D2): return Fr(t2(D2), DS) * GL

COL = {N: [XS[k * N] for k in range(1, 129)] for N in range(1, 33)}
def Tsum(N, gfun):
    return sum(cdiv(SQ[gfun(k)] * COL[N][k - 1], k * k) for k in range(1, 129))
def Sval(L, N, T):
    return YU * (Fr(T, DS * DS * L * L) + Fr(4 * PIDEN, 3 * PILO * N * 1408 * L * L))
def excl(mu, S, r):    # (2/sqrt r) S < mu  <=>  4 S^2 < mu^2 r
    return 4 * S * S < mu * mu * r

def mu_of(D2):
    W = W5L if D2 == 0 else min(W5L, W6U(D2))
    v = X0 - C2L - W
    return Fr((v.numerator * 10 ** 9) // v.denominator, 10 ** 9)

def one_round(D2):
    mu = mu_of(D2)
    far1 = 2 * w2 * YU * 3 / Fr(33 ** 2)
    far2 = 2 * YU * Fr(7, 5) * IPI2 / (h2 * 33 ** 2)
    assert mu > 0 and far1 < mu and far2 < mu, (mu, far1, far2)
    dirs = []; nr = 0
    for L in range(1, 33):
        for N in range(1, 33):
            if gcd(L, N) != 1: continue
            Ssq = Sval(L, N, Tsum(N, lambda k: k))
            r0 = 1
            while not excl(mu, Ssq, r0): r0 += 1
            rmax = r0 - 1
            cap = 0
            for r in range(rmax, 0, -1):
                nr += 1
                if not excl(mu, Sval(L, N, Tsum(N, lambda k, r=r: gcd(k, r))), r):
                    cap = r; break
            if cap > 0 or rmax > 0:
                dirs.append((L, N, cap, rmax))
    return mu, dirs, nr

def nextD2(dirs): return max([c * max(L, N) for (L, N, c, _) in dirs] + [0])

def rounds(n=4):
    out = []; D2 = 0
    for _ in range(n):
        mu, dirs, nr = one_round(D2)
        out.append((D2, mu, dirs, nr)); D2 = nextD2(dirs)
    return out

def RL(xs): return '[' + ', '.join('%d' % x for x in xs) + ']'
def nq(x): return '(%d, %d)' % (x.numerator, x.denominator)

def emit(out, R):
    H = '/-! Round 9, leg L9 (builder M): %s, generated by `gen/genRounds.py` (not edited by hand). -/\n\n'
    with open(out + '/R9F_RoundData.lean', 'w') as f:
        f.write('import R9F_Round\n\n' + H % 'the shared data and the four rounds of TL section 2')
        f.write('namespace F12S.R9\n\nopen F12S.R8.S.C55\n\nset_option maxRecDepth 100000\n\n')
        f.write('def l9_tab : Tab55 where\n  an := 7\n  ad := 100\n  hn := 29999\n  hd := 1000000\n  xs := %s\n\n' % RL(XS[1:]))
        f.write('def l9_sq : List Nat := %s\n\n' % RL(SQ[1:]))
        f.write('def l9_cols : List (List Nat) := [%s]\n\n' % ', '.join(RL(COL[N]) for N in range(1, 33)))
        f.write('def l9_base : l9_Base where\n  tab := l9_tab\n  sq := l9_sq\n  cols := l9_cols\n'
                '  sLo := %d\n  sHi := %d\n  q4 := %d\n  v6 := %d\n  C2 := %s\n  W5 := %s\n  G := %s\n\n'
                % (SLO, SHI, Q4, V6, nq(C2L), nq(W5L), nq(GL)))
        for i, (D2, mu, dirs, nr) in enumerate(R):
            f.write('def l9_rd%d : l9_Rd where\n  D2 := %d\n  mn := %d\n  md := %d\n  t := %d\n  dirs := [%s]\n\n'
                    % (i, D2, mu.numerator, mu.denominator, t2(D2), ', '.join('(%d, %d, %d, %d)' % d for d in dirs)))
        f.write('end F12S.R9\n')

if __name__ == '__main__':
    print('uB %.6f D1B %.6f KB %.6f b0B %.6f b1B %.6f' % (uB, D1B, KB, b0B, b1B))
    print('X0 %.0f C2L %.0f W5L %.0f ppm' % (X0 * 1e6, C2L * 1e6, W5L * 1e6))
    print('certs', SLO * SLO <= M * DS * DS, M * DS * DS <= SHI * SHI, DS ** 4 <= Q4 ** 4 * M,
          32768 * DS ** 6 <= V6 ** 6 * 4 * M * M)
    R = rounds()
    for (D2, mu, dirs, nr) in R:
        print('D2', D2, 'mu', mu, 'ppm %.1f' % (mu * 1e6), 'dirs', len(dirs), 'exact r tests', nr,
              'next', nextD2(dirs))
        print('  ', dirs)
    if len(sys.argv) > 2 and sys.argv[1] == '--write':
        emit(sys.argv[2], R)
        print('written', sys.argv[2])
