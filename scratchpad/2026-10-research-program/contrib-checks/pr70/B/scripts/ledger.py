#!/usr/bin/env python3
# Referee B, PR 70: own recomputation of the unit ledger at m = M = 10^16.
# Trapezoid U_{a,b}: integral a, width b; Uhat(n) = sin(pi a n) sin(pi b n)/(pi^2 b n^2).
# Sums over n != 0 to N=NT exactly (float, fsum), tails: S0 <= 2/(pi^2 b N), S1/2 <= 4/(pi^2 b sqrt N)
# (XII15 section 5). Float rounding (relative ~1e-12) is negligible against the margins; reported margins
# are printed so that the reader can see it.
import math, sys
from fractions import Fraction
NT = 200000
PI = math.pi
M = 10**16

_cache = {}
def sums(a, b):
    key = (a, b)
    if key in _cache: return _cache[key]
    s0 = []; s1 = []
    for n in range(1, NT + 1):
        v = abs(math.sin(PI * a * n) * math.sin(PI * b * n)) / (PI * PI * b * n * n)
        s0.append(v); s1.append(math.sqrt(n) * v)
    S0 = 2 * math.fsum(s0) + 2 / (PI * PI * b * NT)
    S1 = 2 * math.fsum(s1) + 4 / (PI * PI * b * math.sqrt(NT))
    _cache[key] = (S0, S1)
    return S0, S1

def hat(a, b, n):
    if n == 0: return a
    return abs(math.sin(PI * a * n) * math.sin(PI * b * n)) / (PI * PI * b * n * n)

def norms(w, h, p, c):
    u, H = sums(w, h)
    v, K = sums(p, c)
    B0 = (w + u) * (1 - p + v)          # zero term kept, as the contribution does
    B1 = H * (1 - p + v) + (w + u) * K
    return u, H, v, K, B0, B1

out = []
def pr(*a):
    s = ' '.join(str(x) for x in a); print(s); out.append(s); sys.stdout.flush()

# ---------- pass 1 (section 2) ----------
w, h, p, c = .083999, .016, .047001, .012
a0 = .035
u, H, v, K, B0, B1 = norms(w, h, p, c)
L = 256
m = M
cbrt = 215443.4690031884  # 10^(16/3)
T = m / 20 - 3
e = m / (300 * T)
lam = a0 * (1 - PI**2 * e**2 / 6) - (1 + PI**2 * e**2 / 4) / (3 * a0 * 3600)
left = (w - p) * lam
t_l0 = H * (1 - p) / math.sqrt(m)
t_ord = math.sqrt(L) / cbrt * (w + u) * v
t_exc = 4 * m ** -0.25 * (H * (p + 2 / (PI**2 * c * L**2)) + (w + u) * (math.sqrt(p / PI) + 3 / (PI**2 * c * L**1.5)))
t_T = math.sqrt(m) / T * B0
err2 = t_l0 + t_ord + t_exc + t_T
err1 = m ** -0.25 * B1 + t_T     # the old bound (1), Q = 1, d = 1
pr('PASS1 u,H,v,K =', u, H, v, K, ' B0,B1 =', B0, B1)
pr('PASS1 support w+h =', w + h, '< .1-5/M =', .1 - 5 / M, '; plateau p-c =', p - c, '>= a0+2/M')
pr('PASS1 lambda =', lam, ' left (w-p)lam =', left)
pr('PASS1 (2) terms: l=0', t_l0, ' ordinary', t_ord, ' exceptional', t_exc, ' sqrt(m)/T B0', t_T)
pr('PASS1 (2) total =', err2, ' old bound (1) =', err1, ' margin left/(2) =', left / err2)
# where does (2) stop being enough? scan m downward (trapezoid admissibility aside)
def pass1_ok(mm):
    TT = mm / 20 - 3; ee = mm / (300 * TT)
    ll = a0 * (1 - PI**2 * ee**2 / 6) - (1 + PI**2 * ee**2 / 4) / (3 * a0 * 3600)
    e2 = (H * (1 - p) / math.sqrt(mm) + math.sqrt(L) * mm ** (-1 / 3) * (w + u) * v
          + 4 * mm ** -0.25 * (H * (p + 2 / (PI**2 * c * L**2)) + (w + u) * (math.sqrt(p / PI) + 3 / (PI**2 * c * L**1.5)))
          + math.sqrt(mm) / TT * B0)
    return (w - p) * ll - e2
lo, hi = 1e10, 1e16
for _ in range(200):
    mid = math.sqrt(lo * hi)
    if pass1_ok(mid) > 0: hi = mid
    else: lo = mid
pr('PASS1 least m with (2) < left (same trapezoids, ignoring the 5/m support margin): ~%.3e' % hi)

# ---------- pass 2 table (section 3) ----------
def D_of(Qm, tm, tp, rho, nu, mm=M):
    al = .1 - 2 * rho - 9 / mm
    return max(0.0, 1 - al * tm) / (2 * Qm) + tp / (2 * mm) + nu

def Err(Qp, tp, rho, nu, B0, B1, mm=M):
    T2 = mm * min(rho / Qp, nu / tp) - 1
    return math.sqrt(Qp) * mm ** -0.25 * B1 + math.sqrt(mm) / T2 * B0

rows = [  # Qm,Qp,tm,tp, w,h,p,c, rho,nu
    (16, 60, 1, 300, .075, .024, .052, .019, .003, .004),
    (8, 15, 1, 300, .090, .0099, .070, .009, .001, .003),
    (1, 7, 10, 300, .079, .020, .048, .020, .001, .003),
    (4, 4, 4, 4, .094, .0059, .082, .0054, .0005, .0008),
    (5, 7, 5, 7, .089, .010, .066, .011, .001, .002),
]
for (Qm, Qp, tm, tp, w, h, p, c, rho, nu) in rows:
    u, H, v, K, B0, B1 = norms(w, h, p, c)
    D = D_of(Qm, tm, tp, rho, nu)
    E = Err(Qp, tp, rho, nu, B0, B1)
    pr('PASS2 Q%d-%d t%d-%d: support %.6f (<.1); p-c=%.6f >= D+2/M=%.6f %s; w-p=%.6f Err=%.6f %s' % (
        Qm, Qp, tm, tp, w + h, p - c, D + 2 / M, (p - c) >= D + 2 / M, w - p, E, (w - p) > E))

# Note on the rows with Q-range: D uses Q- and t- (worst), Err uses Q+ and t+ (worst). Also check t-range t>=Q only
# matters for diagonal rows.

# ---------- 2D step ----------
w, h, p, c, rho, nu = .088, .011, .5, .04, .0005, .002
u, H, v, K, B0, B1 = norms(w, h, p, c)
D = D_of(1, 1, 9, rho, nu)
E = Err(7, 9, rho, nu, B0, B1)
mu = w * (1 - p) - E
pr('2D: p-c=%.6f >= D+2/M=%.6f %s; w(1-p)=%.6f Err=%.6f mu=%.6f; sqrt(r)|ln| <= %.4f' % (
    p - c, D + 2 / M, (p - c) >= D + 2 / M, w * (1 - p), E, mu, .5294 / mu))
zeta32 = 2.612375348685488
pr('2D: 2 zeta(3/2)/pi^2 =', 2 * zeta32 / PI**2)
bnd = 18**3 * 7**3 * 9 * (9**2 + 7**2)
pr('2D: Lemma R magnitude bound 18^3*7^3*9*(81+49) =', bnd, '< M', bnd < M)

# ---------- (1,8) ----------
w, h, p, c, rho, nu = .0899, .01, .117, .01, .0005, .002
u, H, v, K, B0, B1 = norms(w, h, p, c)
D = D_of(1, 8, 8, rho, nu)
E = Err(1, 8, rho, nu, B0, B1)
lb = w - p * (w + h + .25)
pr('(1,8): support %.4f; p-c=%.6f >= D+2/M=%.6f %s; lower %.6f Err %.6f %s' % (w + h, p - c, D + 2 / M, (p - c) >= D + 2 / M, lb, E, lb > E))

# ---------- section 4 ----------
w, h, rho, nu = .093999, .006, .0005, .002
for Q, p, c in [(1, .493, .04), (2, .213, .01), (3, .13, .01)]:
    u, H, v, K, B0, B1 = norms(w, h, p, c)
    D = D_of(Q, Q, Q, rho, nu)
    T2 = M * min(rho / Q, nu / Q) - 1
    E = Err(Q, Q, rho, nu, B0, B1)
    W = w * (1 - p)
    # a_j = 2|Uhat(j) Phat(j)|
    NJ = 200000
    a = [0.0] + [2 * hat(w, h, j) * hat(p, c, j) for j in range(1, NJ + 1)]
    swj = math.fsum(math.sqrt(j) * a[j] for j in range(1, NJ + 1)) + 4 / (PI**2 * math.sqrt(NJ))
    cap = (swj / (W - E)) ** 2
    left_r = []
    for r in range(1, int(cap) + 1):
        Ep = Q * math.sqrt(r / M) * B1 + math.sqrt(M) / T2 * B0
        sg = math.fsum(a[j] * math.sqrt(math.gcd(j, r) / r) for j in range(1, NJ + 1)) + 2 / (PI**2 * NJ)
        if W <= Ep + sg: left_r.append((r, round(Ep + sg - W, 6)))
        else: left_r.append((r, 'excluded by %.6f' % (W - Ep - sg)))
    pr('S4 Q=%d: p-c=%.4f >= D+2/M=%.6f %s; w(1-p)=%.6f Err=%.6f cap r<=%.3f; r: %s' % (
        Q, p - c, D + 2 / M, (p - c) >= D + 2 / M, W, E, cap, left_r))

open(sys.argv[1] if len(sys.argv) > 1 else 'ledger.out', 'w').write('\n'.join(out) + '\n')
