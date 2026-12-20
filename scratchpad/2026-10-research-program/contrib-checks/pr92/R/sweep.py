"""Independent recomputation of the ledger of unit-list PROOF.md (C12.64) at M = 16,000,000.
Derived from PROOF.md alone; all decisions in exact rationals with outward rounding (rig.py).
Usage: python3 ledger.py <path to rowdp binary>
"""
import sys, subprocess, json, time
from fractions import Fraction as Fr
from math import gcd, isqrt
from rig import (Q, up, lo, PI_LO, PI_HI, sqrt_lo, sqrt_up, invsqrt_up, root_up,
                 abssin_pi_up, cdiv)

ROWDP = sys.argv[1]
OUT = {}
def log(*a):
    print(*a, flush=True)

M = int(sys.argv[2]) if len(sys.argv) > 2 else 16_000_000
SQ = isqrt(M)
assert SQ * SQ == M and M % 20 == 0
a = Fr(1, 2) - Fr(1, M)
w = Fr(7, 100)
h = Fr(29999, 10 ** 6)
assert w + h < Fr(1, 10) - Fr(5, M)
T0 = M // 20 - 3
S = Fr(SQ, T0)
b0 = up(Fr(1, 4) * invsqrt_up(T0))  # >= 1/(4 sqrt T0)
A = invsqrt_up(SQ)               # >= M^(-1/4)
I, J = 512, 128
PI2_LO = lo(PI_LO * PI_LO)
Y = up(1 / (2 * PI2_LO * a * a))   # >= 1/(2 pi^2 a^2)
Y0 = 2 * a / 3                     # exact
v = 1 - Y0                         # exact (sum of nonzero Y_i)
waa = w * a * a                    # exact main term

# ---- x_j upper bounds, j = 1..4096 ----
XMAX = 4096
x = [w] + [None] * XMAX
for j in range(1, XMAX + 1):
    x[j] = up(abssin_pi_up(w * j) * abssin_pi_up(h * j) / (PI2_LO * h * j * j))
    assert x[j] <= w
u = up(2 * sum(x[1:]) + Fr(2) / (PI2_LO * h * 4096))
sq = {}
def sqrt_up_c(n):
    if n not in sq:
        sq[n] = sqrt_up(n)
    return sq[n]
H1 = up(2 * sum(sqrt_up_c(j) * x[j] for j in range(1, XMAX + 1)) + Fr(4) / (PI2_LO * h * 64))
K = up(2 * Y * (sum(1 / (j * sqrt_lo(j)) for j in range(1, 65)) + Fr(2, 8)))
log("u", float(u), "H1", float(H1), "K", float(K), "Y", float(Y), "b0", float(b0), "S", float(S))

# ---- baseline C ----
assert Fr(18, SQ) + b0 <= S, "axis condition through 324"
C = up(S * (w + u - w * Y0) + (4 * Y * w + 4 * Y0 / (PI2_LO * h)) / (18 * SQ))
log("C", float(C))
OUT["C"] = str(C)

# ---- tails of section 3 ----
def V(B):
    t = root_up(Fr(B ** 3, 4 * M * M), 6) + b0 - S
    return t if t > 0 else Fr(0)
U0 = Fr(0); U1 = Fr(0)
for blk in range(62):
    lo_j, hi_j = 129 + 64 * blk, 192 + 64 * blk
    U0 += max(x[j] for j in range(lo_j, hi_j + 1))
    U1 += max(sqrt_up_c(j) * x[j] for j in range(lo_j, hi_j + 1))
assert 192 + 64 * 61 == 4096
# envelopes at t = 4096 + 64 jj, jj >= 0: first value + integral over jj
U0 += Fr(1) / (PI2_LO * h * 4096 ** 2) + Fr(1) / (PI2_LO * h * 64 * 4096)
U1 += Fr(1) / (PI2_LO * h * 4096 * 64) + Fr(2) / (PI2_LO * h * 64 * 64)   # 4096^{3/2}=262144=4096*64; integral 2/(64*sqrt(4096))
U0 = up(2 * U0); U1 = up(2 * U1)
uprime = up(2 * sum(x[129:4097]) + Fr(2) / (PI2_LO * h * 4096))
vi = Fr(2) * Y / I
ki = up(4 * Y * invsqrt_up(I))
maxsqx = max(sqrt_up_c(j) * x[j] for j in range(1, J + 1))
tails = up(2 * A * (U0 * K + U1 * v) + V(64) * uprime * v
           + 2 * A * (w * ki + vi * maxsqx) + V(2 * J) * u * vi)
log("tails", float(tails), "V64", float(V(64)), "V256", float(V(256)))
OUT["tails"] = str(tails)

# ---- determinant(D) ----
def determinant(D):
    # sum over 1<=i<=I, 1<=j<=4096 of 4 x_j (Y/i^2) [sqrt(D(i+j)/M) + b0 - S]_+  + tails
    base = S - b0
    ex = {}
    for s_ in range(2, I + XMAX + 1):
        t = sqrt_up(Fr(D * s_, M)) - base
        ex[s_] = t if t > 0 else Fr(0)
    exq = {k: cdiv(t.numerator * Q, t.denominator) for k, t in ex.items()}
    tot = Fr(0)
    for i in range(1, I + 1):
        row = sum(xq[j] * exq[i + j] for j in range(1, XMAX + 1))
        tot += Fr(row, i * i)
    tot = up(4 * Y * tot / (Q * Q))
    tail = up(sqrt_up(Fr(D, M)) * (vi * H1 + ki * u + 2 * K / (PI2_LO * h * 4096) + 4 * v / (PI2_LO * h * 64)))
    return up(tot + tail)

xq = [cdiv(t.numerator * Q, t.denominator) for t in x]

# ---- row box via the integer dynamic program ----
XS = 10 ** 15
xint = [cdiv(x[j].numerator * XS, x[j].denominator) for j in range(J + 1)]
MESH = 10 ** 12
Tstart = ((S - b0).numerator * MESH) // (S - b0).denominator

def heights():
    T = Tstart
    out = []
    while M * T ** 4 < (I * I + J * J) * MESH ** 4:
        Tn = cdiv(103 * T, 100)
        out.append((T, Tn))
        T = Tn
    return out
HTS = heights()
log("heights", len(HTS), "start", Tstart)

def box(D=None, B=None):
    tasks = {}
    plan = []
    for (T, Tn) in HTS:
        MT4 = M * T ** 4            # compare against (.)*MESH^4
        MT2 = M * T ** 2            # compare against (.)*MESH^2
        d = MT4 // MESH ** 4 + 1    # least integer > M t^4
        rhs = 4 * M * M * T ** 6    # e^3 * MESH^6 > rhs
        e = max(1, round((rhs / MESH ** 6) ** (1 / 3)) - 3)
        while e ** 3 * MESH ** 6 <= rhs:
            e += 1
        while e > 1 and (e - 1) ** 3 * MESH ** 6 > rhs:
            e -= 1
        d = min(d, 2 * J + 1); e = min(e, 2 * J + 1)
        rows = []
        for i in range(1, I + 1):
            def ok(j):
                if (i * i + j * j) * MESH ** 4 <= MT4:
                    return False
                if D is not None and D * (i + j) * MESH ** 2 <= MT2:
                    return False
                if B is not None and (B * B * i ** 3 + j ** 3) * MESH ** 2 <= MT2:
                    return False
                return True
            if not ok(J):
                jm = J + 1
            else:
                lo_, hi_ = 0, J        # ok(hi_) True; find least
                while hi_ - lo_ > 1:
                    mid = (lo_ + hi_) // 2
                    if ok(mid):
                        hi_ = mid
                    else:
                        lo_ = mid
                jm = hi_
            key = (jm, d, e)
            tasks.setdefault(key, None)
            rows.append(key)
        plan.append((Tn - T, rows))
    keys = list(tasks)
    inp = "%d\n%s\n%s\n" % (J, " ".join(str(xint[j]) for j in range(1, J + 1)),
                             "\n".join("%d %d %d" % k for k in keys))
    res = subprocess.run([ROWDP], input=inp, capture_output=True, text=True, check=True)
    vals = [int(s_) for s_ in res.stdout.split()]
    assert len(vals) == len(keys)
    best = dict(zip(keys, vals))
    tot = Fr(0)
    for dT, rows in plan:
        tot += dT * sum((Fr(best[k], i * i) for i, k in enumerate(rows, 1) if best[k]), Fr(0))
    return up(2 * Y * tot / (MESH * XS))

# ---- condition (4): caps ----
def rhs_terms(L, N):
    """list of upper bounds of 2 x_{kN} Y/(kL)^2, k=1..64, and the tail inside 1/sqrt r"""
    terms = [up(2 * x[k * N] * Y / (k * L) ** 2) for k in range(1, 65)]
    tail = up(4 * Y / (3 * PI_LO * L * L * N * 512))
    return terms, tail

def rhs_up(r, terms, tail):
    s_ = tail + sum(sqrt_up_c(gcd(k, r)) * terms[k - 1] for k in range(1, 65))
    return up(s_ * invsqrt_up(r))

def cap(L, N, mu, restrict10=False):
    terms, tail = rhs_terms(L, N)
    s_ = tail + sum(sqrt_up_c(k) * terms[k - 1] for k in range(1, 65))
    r = int((s_ / mu) ** 2)   # floor; r > this fails even with gcd <= k
    while r >= 1:
        if restrict10 and gcd(r, 10) != 1:
            r -= 1; continue
        if mu <= rhs_up(r, terms, tail):
            return r
        r -= 1
    return 0

def all_caps(mu, restrict=None):
    assert 6 * w * Y / 65 ** 2 < mu and 2 * Y * Fr(7, 5) / (PI2_LO * h * 65 ** 2) < mu
    res = {}
    for L in range(1, 65):
        for N in range(1, 65):
            if gcd(L, N) != 1:
                continue
            c = cap(L, N, mu)
            if c:
                res[(L, N)] = c
    return res

t0 = time.time()
# ===================== section 4 =====================
O4 = w * (2 * a * a - Y0)
surch = {}
for Np in (1, 4):
    s_ = sum(x[k * Np] * Fr(1) / (k * sqrt_lo(k)) for k in range(1, 129))
    s_ += Fr(2, 3) / (PI_LO * Np) / (128 * sqrt_lo(128))   # sum_{k>128} k^{-5/2}/(pi N') <= (2/3)128^{-3/2}/(pi N')
    surch[Np] = up(2 * Y * A * root_up(1 + Np * Np, 4) * s_)
    log('surcharge <= .001:', surch[Np] <= Fr(1, 1000))
log("surcharges", {k: float(v_) for k, v_ in surch.items()})
OUT["sec4"] = {}
mu4 = {}
for B in (1, 8, 20):
    Wb = box(B=B)
    W = up(Wb + tails)
    mu = O4 - C - W
    mu4[B] = mu
    mus = mu - (Fr(1, 1000) if B in (1, 8) else 0)
    caps = all_caps(mus)
    bound = max(r * (L ** 3 * B * B + N ** 3) for (L, N), r in caps.items())
    log("sec4 B", B, "box", float(Wb), "W", float(W), "mu", float(mu), "mu-surch", float(mus),
        "pairs", len(caps), "bound", bound, "time", round(time.time() - t0))
    log('sec4 bound < M:', bound < M)
    OUT["sec4"][B] = dict(W=str(W), mu=str(mu), bound=bound, pairs=len(caps),
                          caps={"%d,%d" % k: c for k, c in sorted(caps.items())})
c231 = cap(1, 1, mu4[1], restrict10=True)
c159 = cap(1, 4, mu4[8], restrict10=True)
log("sec4 coprime-to-10 caps: c=1:", c231, " c=2:", c159)
OUT["sec4"]["cap_c1"] = c231; OUT["sec4"]["cap_c2"] = c159

# ===================== section 5 =====================
q42 = Fr(M, 42 * T0) ** 2
O5 = w * (a * a - (Y0 - a * a) * q42 - Fr(2, M * M) - 2 / (24 * lo(PI_LO ** 4) * a * a))
log("O5", float(O5), "O4", float(O4))
D = None
passes = []
detcache = {}
while True:
    Wbox = up(box(D=D) + tails)
    W = Wbox
    if D is not None:
        if D not in detcache:
            detcache[D] = determinant(D)
        W = min(W, detcache[D])
    mu = O5 - C - W
    caps = all_caps(mu)
    Dn = max(r * max(L, N) for (L, N), r in caps.items())
    passes.append(dict(D_in=D, Wbox=str(Wbox), det=str(detcache.get(D)) if D else None, W=str(W), mu=str(mu),
                       D_out=Dn, pairs=len(caps), caps={"%d,%d" % k: c for k, c in sorted(caps.items())}))
    log("sec5 pass D_in", D, "Wbox", float(Wbox), "det", float(detcache[D]) if D else None,
        "W", float(W), "mu", float(mu), "D_out", Dn, "pairs", len(caps), sorted(caps.items()),
        "time", round(time.time() - t0))
    if Dn == D:
        break
    D = Dn
OUT["sec5"] = passes
final_caps = caps
json.dump(OUT, open("ledger_out_%d.json" % M, "w"), indent=1)
log("done sections 4-5", round(time.time() - t0))

# ===================== section 6 =====================
def toq(fr):
    return cdiv(fr.numerator * Q, fr.denominator)
Hcache = {}
def Hs_q(vv):
    """upper bound of H*(v) = (1/2) sinc^2(v/2) = 2 sin^2(pi v/2)/(pi^2 v^2), scale Q"""
    r_ = Hcache.get(vv)
    if r_ is None:
        if vv == 0:
            r_ = Q // 2
        else:
            s_ = abssin_pi_up(vv / 2)
            r_ = toq(2 * s_ * s_ / (PI2_LO * vv * vv))
        Hcache[vv] = r_
    return r_
isq = {}
def invsqrt_q(dd):
    if dd not in isq:
        isq[dd] = Q if dd == 1 else toq(invsqrt_up(dd))
    return isq[dd]

for Dd in (10, 18, 36, 60):
    if Dd not in detcache:
        detcache[Dd] = determinant(Dd)
log("det", {k: float(v_) for k, v_ in detcache.items()})
Cq = toq(C)
results = []
for (L, N), cp in sorted(final_caps.items()):
    tail6 = up(Y / (PI_LO * N * L * L * 576) + (w + u) * 2 / (3 * lo(PI_LO ** 4) * a * a * (79 - 24 * L) ** 3))
    for r in range(1, cp + 1):
        if L == 1 and N <= 5 and r == 1:
            continue
        rm = r * max(L, N)
        Dd = next((t for t in (10, 18, 36, 60) if t >= rm), rm)
        if Dd not in detcache:
            detcache[Dd] = determinant(Dd)
        base_q = Cq + toq(detcache[Dd]) + toq(tail6)
        for u0 in range(r):
            if gcd(u0, r) != 1:
                continue
            line = 0
            incr = {}
            for k in range(0, 25):
                g = gcd(k, r)
                dd = r // g
                f0 = (k * u0 % r) // g
                sig = 1 if dd % 2 else 2
                xkq = toq(w) if k == 0 else xq[k * N]
                shiftq = toq((1 + Fr(53, 100) * k * L) / M)
                full = invsqrt_q(dd)
                for j in range(-80, 81):
                    if k == 0 and j == 0:
                        continue
                    P = j * dd + f0
                    Pd = Fr(P, dd)
                    prod = cdiv(Hs_q(Pd) * Hs_q(k * L - Pd), Q) + shiftq
                    wt = cdiv(xkq * prod, Q)
                    if k > 0:
                        wt *= 2
                    if P == 0:
                        assert dd == 1
                        line += wt
                        continue
                    y = sig * P
                    rest = M - r * N ** 3 * y * y
                    reg = full
                    if rest > 0:
                        Fn = (M * sig * dd) ** 2 * r * L ** 3
                        Fd = 4 * T0 * T0 * rest
                        if Fn < Fd:
                            reg = cdiv(full * cdiv(Fn * Q, Fd), Q)
                    if L == 1 and N == 9:
                        Fn = (M * sig * dd) ** 2
                        Fd = 4 * T0 * T0 * 729 * y * y
                        zr = full if Fn >= Fd else cdiv(full * cdiv(Fn * Q, Fd), Q)
                        reg = max(reg, zr)
                    if L == 1 and N in (1, 4) and reg < full:
                        hh = r * abs(y) // gcd(r, abs(y))
                        if hh > 1500:
                            reg = full
                        else:
                            inc = cdiv(wt * full, Q) - cdiv(wt * reg, Q)
                            incr[hh // r] = incr.get(hh // r, 0) + inc
                    line += cdiv(wt * reg, Q)
            coh = 0
            if L == 1 and N in (1, 4):
                lowH = 100 if N == 1 else 64
                for qq in range(lowH // r + 1, 1500 // r + 1):
                    assert lowH < r * qq <= 1500
                    s_ = sum(v_ for kk, v_ in incr.items() if kk % qq == 0)
                    coh = max(coh, s_)
            tot = base_q + line + coh
            ratio = Fr(tot, Q) / waa
            results.append(((L, N), r, u0, ratio, line, coh))
    log("sec6 done", (L, N), "time", round(time.time() - t0))

log("cases", len(results))
summ = {}
for (LN, r, u0, ratio, line, coh) in results:
    s_ = summ.setdefault(LN, [0, None])
    s_[0] += 1
    if s_[1] is None or ratio > s_[1][2]:
        s_[1] = (r, u0, ratio)
for LN in sorted(summ):
    n_, (r, u0, ratio) = summ[LN]
    log("L,N", LN, "cases", n_, "worst r,u0", r, u0, "ratio_up", float(ratio), "millionths ceil", -((-ratio.numerator * 10 ** 6) // ratio.denominator))
top = sorted(results, key=lambda t_: -t_[3])[:8]
for (LN, r, u0, ratio, line, coh) in top:
    log("TOP", LN, r, u0, "ratio_up %.9f" % (ratio.numerator / ratio.denominator), "num/den", ratio.numerator * 10**12 // ratio.denominator, "coh", coh / Q)
log('all below one:', all(t_[3] < 1 for t_ in results))
OUT["sec6"] = {"cases": len(results),
               "per_pair": {"%d,%d" % LN: dict(cases=v_[0], worst_r=v_[1][0], worst_u0=v_[1][1],
                                                ratio_up=str(v_[1][2])) for LN, v_ in summ.items()},
               "top": [dict(pair="%d,%d" % t_[0], r=t_[1], u0=t_[2], ratio_up=str(t_[3]), coh_q=t_[5]) for t_ in top]}
json.dump(OUT, open("ledger_out_%d.json" % M, "w"), indent=1)
log("ALL DONE", round(time.time() - t0))
