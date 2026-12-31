"""Referee B, PR 298: own checks of nonnegative / mass_one / translation / tail_one / tail / record_kernel,
written from the statement only. Exact Fractions for positions, distances, rho; Decimal at 70 digits for
kernel values (error of every printed sum < 1e-58, see hp.py). Part F is a float scan that only LOCATES
maxima; every maximum reported is re-evaluated at 70 digits."""
import math
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from decimal import Decimal
from fractions import Fraction as Q

from hp import ERR, PI, block_abs, dist, sinpi, weight, weight_direct, weight_tent

MAXD, MAXQ = 300, 2100  # size limit
FOURPI = 4 * PI
out = []


def say(*a):
    s = " ".join(str(v) for v in a)
    out.append(s)
    print(s, flush=True)


def W(D, q, x):
    assert 1 <= D <= MAXD and 1 <= q <= MAXQ
    return [weight(D, q, x, j) for j in range(q)]


def far_set(q, x, rho, strict=False):
    return [j for j in range(q) if (dist(Q(x) - Q(j, q)) > rho if strict else dist(Q(x) - Q(j, q)) >= rho)]


def xs_for(q):
    s = {Q(k, 8 * q) for k in range(-8, 9)}
    s |= {Q(1, 7), Q(-1, 3), 1 - Q(1, 3 * q), Q(5, 2) + Q(1, 5 * q), Q(-7, 11 * q), Q(-5, 2)}
    return sorted(s)


def hs_for(D, q):
    return [Q(1, 10**6 * q * D), Q(1, 100 * q * D), Q(1, 2 * q * D), Q(1, 2 * q), Q(1, q), Q(1, D),
            Q(-1, 3), Q(1), Q(-1), 2 + Q(1, 7 * q), Q(-1, 2 * q * D)]


stats = dict(cases=0, mass_dev=Decimal(0), min_w=Decimal(1), trans=0, trans_ratio=(Decimal(0), None),
             trans_fail=0, period=Decimal(0), tails=0, ties=0, tail_ratio=(Decimal(0), None), tail_fail=0,
             nontriv=0, strict_diff=0, empty_ok=0, def_dev=Decimal(0))


def run_case(D, q, xs, hs, extra_rho, check_def=False):
    for x in xs:
        w = W(D, q, x)
        stats["cases"] += 1
        stats["min_w"] = min(stats["min_w"], min(w))
        stats["mass_dev"] = max(stats["mass_dev"], abs(sum(w) - 1))
        if check_def:
            for j in range(q):
                a = weight_direct(D, q, x, j)
                b = weight_tent(D, q, x, j)
                stats["def_dev"] = max(stats["def_dev"], abs(a - w[j]), abs(b - w[j]))
        for h in hs:
            v = W(D, q, x + h)
            s = sum((abs(a - b) for a, b in zip(w, v)), Decimal(0))
            stats["trans"] += 1
            if h.denominator == 1:
                stats["period"] = max(stats["period"], s)
            else:
                r = s / (D * abs(Decimal(h.numerator) / Decimal(h.denominator)))
                if r > stats["trans_ratio"][0]:
                    stats["trans_ratio"] = (r, (D, q, x, h))
                if r > FOURPI + ERR:
                    stats["trans_fail"] += 1
                    say("TRANSLATION FAIL", D, q, x, h, r)
        ds = {dist(Q(x) - Q(j, q)) for j in range(q)} - {Q(0)}
        for rho in sorted(ds | set(extra_rho)):
            fj = far_set(q, x, rho)
            t = sum((w[j] for j in fj), Decimal(0))
            stats["tails"] += 1
            if rho in ds:
                stats["ties"] += 1
                fs = far_set(q, x, rho, strict=True)
                if len(fs) < len(fj):
                    stats["strict_diff"] += 1
            if rho > Q(1, 2):
                assert not fj
                stats["empty_ok"] += 1
            bound = min(Decimal(1), 8 / (D * Decimal(rho.numerator) / Decimal(rho.denominator)))
            if t > bound + ERR:
                stats["tail_fail"] += 1
                say("TAIL FAIL", D, q, x, rho, t)
            if fj and 8 < D * rho:
                stats["nontriv"] += 1
            r = t * D * Decimal(rho.numerator) / Decimal(rho.denominator)
            if r > stats["tail_ratio"][0]:
                stats["tail_ratio"] = (r, (D, q, x, rho))


def report(title):
    say("==", title)
    say(" offset cases", stats["cases"], "| min weight", stats["min_w"], "| max |mass-1|", f"{stats['mass_dev']:.3E}")
    say(" max deviation of closed form from the definition and from the triangular expansion", f"{stats['def_dev']:.3E}")
    say(" translations", stats["trans"], "| failures of 4 pi D|x-y|", stats["trans_fail"],
        "| max sum|dw| at integer shifts", f"{stats['period']:.3E}")
    r, at = stats["trans_ratio"]
    say(" largest sum|dw|/(D|x-y|) =", f"{r:.12f}", "at (D,q,x,h) =", at, "; 4 pi =", f"{FOURPI:.12f}",
        "; ratio/4pi =", f"{r / FOURPI:.6f}")
    say(" tails", stats["tails"], "| exact ties", stats["ties"], "| ties where strict '>' drops a node",
        stats["strict_diff"], "| rho>1/2 empty", stats["empty_ok"], "| failures of min(1,8/(D rho))",
        stats["tail_fail"], "| nonempty far sets with 8/(D rho)<1", stats["nontriv"])
    r, at = stats["tail_ratio"]
    say(" largest tail*D*rho =", f"{r:.12f}", "at (D,q,x,rho) =", at)


def reset():
    for k in ("cases", "trans", "trans_fail", "tails", "ties", "tail_fail", "nontriv", "strict_diff", "empty_ok"):
        stats[k] = 0
    stats.update(mass_dev=Decimal(0), min_w=Decimal(1), trans_ratio=(Decimal(0), None), period=Decimal(0),
                 tail_ratio=(Decimal(0), None), def_dev=Decimal(0))


EXTRA = [Q(1, 2), Q(1, 2) + Q(1, 1000), Q(2, 3), Q(1), Q(3, 2)]

# A. small grids, every D <= 10, q in D..2D+2 and 3D, all listed offsets and shifts
reset()
for D in range(1, 11):
    for q in sorted(set(range(D, 2 * D + 3)) | {3 * D}):
        run_case(D, q, xs_for(q), hs_for(D, q), EXTRA + [Q(1, 2 * D), Q(1, D)], check_def=(D <= 6 and q <= 8))
report("A small grids: 1<=D<=10, D<=q<=2D+2 and q=3D")

# B. middle grids
reset()
for D in (16, 32, 64, 128):
    for q in (D, D + 1, 2 * D + 1):
        xs = [Q(k, 8 * q) for k in range(0, 9)] + [Q(-1, 3 * q), Q(1, 7)]
        hs = [Q(1, 10**6 * q * D), Q(1, 2 * q * D), Q(1, q), Q(1)]
        run_case(D, q, xs, hs, EXTRA)
for (D, q) in ((12, 25 * 4), (40, 81 * 9), (6, 13 * 27), (100, 201 * 10)):  # q = (2D+1) b^m
    run_case(D, q, [Q(0), Q(1, 2 * q), Q(1, 3)], [Q(1, 10**6 * q * D), Q(1, q)], EXTRA)
report("B middle grids: D in 16..128, q in D, D+1, 2D+1; four meshSize grids (2D+1)b^m")

say("== C mutants")
# C1. q = D - 1 (and lower) in mass_one
for D in (2, 3, 5, 8, 16, 33):
    q = D - 1
    m0 = sum(W(D, q, Q(0)), Decimal(0))
    xh = Q(1, 2 * q)
    mh = sum(W(D, q, xh), Decimal(0))
    xz = Q(1, 4 * q)
    mz = sum(W(D, q, xz), Decimal(0))
    say(f" q=D-1, D={D}: mass(0)-(1+2/D) = {m0 - 1 - Decimal(2) / D:.2E}; mass(1/(2q))-(1-2/D) = "
        f"{mh - 1 + Decimal(2) / D:.2E}; mass(1/(4q))-1 = {mz - 1:.2E}  (D=2 has q=1)")
# general q < D: mass = 1 + 2 sum_{l>=1, lq<D} (1-lq/D) cos(2 pi l q x)
dev = Decimal(0)
nmut = 0
for D in range(2, 13):
    for q in range(1, D):
        for x in (Q(0), Q(1, 7), Q(-2, 5 * q), Q(1, 3)):
            m = sum(W(D, q, x), Decimal(0))
            f = Decimal(1)
            l = 1
            while l * q < D:
                f += 2 * Decimal(D - l * q) / D * sinpi(2 * l * q * x + Q(1, 2))
                l += 1
            dev = max(dev, abs(m - f))
            nmut += 1
say(f" q<D, 2<=D<=12, all q<D, 4 offsets ({nmut} cases): mass agrees with 1+2*sum_l(1-lq/D)cos(2pi lqx) to {dev:.2E}")
# C2. translation and tail with q < D (is D <= q needed for the inequalities themselves?)
reset()
for D in range(2, 13):
    for q in range(1, D):
        run_case(D, q, [Q(k, 8 * q) for k in range(0, 8)] + [Q(1, 7)],
                 [Q(1, 10**6 * q * D), Q(1, 4 * q * D), Q(1, 2 * q)], [Q(1, 2)])
report("C2 mutant q<D (2<=D<=12, 1<=q<D): do 4 pi D and min(1,8/(D rho)) survive?")
# C3. D = 0 (Lean: kernel 0 = 0/0 = 0): mass would be 0
say(" D=0: every weight is 0 (division by zero gives 0 in Lean), mass 0: mass_one needs 0<D (no computation needed)")
# C4. short_block with H rho < 1
for (t, rho, H) in ((Q(1, 10), Q(1, 10), 5), (Q(1, 10), Q(1, 10), 9), (Q(1, 3), Q(1, 3), 2)):
    say(f" short_block mutant H*rho={H * rho}: |B_{H}({t})| = {block_abs(H, t):.6f} vs H/2 = {H / 2}")
# short_block itself, exhaustive on t=k/60, rho = dist(t), H = ceil(1/rho)..ceil(1/rho)+3
worst = Decimal(0)
for k in range(1, 60):
    t = Q(k, 60)
    rho = dist(t)
    H0 = math.ceil(1 / rho)
    for H in range(H0, H0 + 4):
        worst = max(worst, block_abs(H, t) / (Decimal(H) / 2))
say(f" short_block true form (t=k/60, rho=dist(t), H>=1/rho): max |B_H(t)|/(H/2) = {worst:.6f}")
# dominate: H|B_D(t)|^2 <= 4 sum_{a<H}|B_a(t)|^2 at far t, H rho >= 1
worst = Decimal(0)
for D in (1, 2, 5, 9, 17):
    for k in range(1, 48):
        t = Q(k, 48)
        rho = dist(t)
        H = math.ceil(1 / rho)
        lhs = H * block_abs(D, t) ** 2
        rhs = 4 * sum((block_abs(a, t) ** 2 for a in range(H)), Decimal(0))
        worst = max(worst, lhs / rhs)
say(f" dominate (D in 1,2,5,9,17; t=k/48; H=ceil(1/dist)): max lhs/rhs = {worst:.6f}")
# C5. raw_tail with H > q
q, D, x, rho, H = 1, 50, Q(1, 100), Q(1, 100), 100
lhs = block_abs(D, x) ** 2 * H
say(f" raw_tail mutant H>q (q=1, D=50, x=rho=1/100, H=100): lhs = {lhs:.3f} vs 4H^2q = {4 * H * H * q}"
    " -> fails; with D<=q also imposed it cannot fail (far sum <= Dq <= q^2 < 4Hq)")
# C6. Far strict / rho > 1/2 / D = 1 summarized in A and B counters
say(" Far strict: the far set only shrinks, the tail only decreases -> cannot fail (room); counts in A, B")

# D. record_kernel at small exact parameters
say("== D record_kernel")


def ceil_pow(b, num, den):
    """ceil(b^(num/den)) exactly for den in (1, 2), num >= 0 integer."""
    if den == 1:
        return b ** num
    v = b ** num  # b^(num/2) = sqrt(b^num)
    r = math.isqrt(v)
    return r if r * r == v else r + 1


worst = Decimal(0)
nrec = 0
for b in (2, 3, 5):
    for i in range(1, 7):
        for c in (Q(1, 5), Q(1, 3), Q(0), Q(-1)):
            for g2 in (1, 2):  # gamma = g2/(2i) style: gamma*i = g2/2 or (gamma*i = 1)
                m = max(0, math.floor(c * i))  # splitIndex = Nat floor
                gi = Q(g2, 2)  # gamma * i
                e = m + gi  # exponent of D
                D = ceil_pow(b, e.numerator, e.denominator)
                if D > 120:
                    continue
                rho_e = m + gi / 2  # rho = b^(-rho_e)
                for q in sorted({D, (2 * D + 1) * b ** m}):
                    if q > MAXQ:
                        continue
                    # rho may be irrational (b^(-1/4) etc.): test tail with the exact far set via comparison
                    rhoD = Decimal(b) ** (-Decimal(rho_e.numerator) / Decimal(rho_e.denominator))
                    for x in (Q(0), Q(1, 2 * q), Q(1, 7), Q(-1, 3)):
                        w = W(D, q, x)
                        assert abs(sum(w) - 1) < ERR
                        far = [j for j in range(q) if Decimal(dist(x - Q(j, q)).numerator) /
                               Decimal(dist(x - Q(j, q)).denominator) >= rhoD]
                        t = sum((w[j] for j in far), Decimal(0))
                        bound = 8 * Decimal(b) ** (-Decimal(gi.numerator) / Decimal(gi.denominator) / 2)
                        assert D * rhoD >= Decimal(b) ** (Decimal(gi.numerator) / Decimal(gi.denominator) / 2) - ERR
                        assert t <= bound + ERR, (b, i, c, D, q, x)
                        worst = max(worst, t / bound)
                        nrec += 1
say(f" {nrec} cases (b in 2,3,5; i<=6; c in 1/5,1/3,0,-1; gamma*i in 1/2,1; q in D, (2D+1)b^m): "
    f"all mass one, D*rho >= b^(gamma i/2), tail <= 8 b^(-gamma i/2); largest tail/bound = {worst:.6f}")
say(" (rho = b^(-m-gamma i/2) is irrational here; distances compared at 70 digits, no tie at these offsets)")

# E. float scan to LOCATE the largest ratios, re-evaluated at 70 digits
say("== E float scan (locates maxima only), then 70-digit re-evaluation")


def fw(D, q, x):
    r = []
    for j in range(q):
        t = x - j / q
        s0 = math.sin(math.pi * t)
        if abs(s0) < 1e-15:
            r.append(D / q)
        else:
            s1 = math.sin(math.pi * D * t)
            r.append(s1 * s1 / (D * q * s0 * s0))
    return r


best_t = []
best_r = []
for D in list(range(1, 65)) + [96, 128, 192, 256]:
    for q in sorted({D, D + 1, 2 * D + 1, 4 * D}):
        if q > MAXQ:
            continue
        K = 32 if D <= 64 else 8
        for k in range(K):
            xf = Q(k, K * q)
            w = fw(D, q, k / (K * q))
            h = Q(1, 10**6 * q * D)
            v = fw(D, q, k / (K * q) + float(h))
            best_t.append((sum(abs(a - b) for a, b in zip(w, v)) / (D * float(h)), D, q, xf, h))
            dd = sorted(((min((k / (K * q) - j / q) % 1, (j / q - k / (K * q)) % 1), w[j]) for j in range(q)),
                        reverse=True)
            acc = 0.0
            for (dj, wj) in dd:
                acc += wj
                if dj > 1e-12:
                    best_r.append((acc * D * dj, D, q, xf))
best_t.sort(key=lambda z: -z[0])
best_r.sort(key=lambda z: -z[0])
for (r, D, q, x, h) in best_t[:3]:
    w = W(D, q, x)
    v = W(D, q, x + h)
    s = sum((abs(a - b) for a, b in zip(w, v)), Decimal(0))
    rr = s / (D * Decimal(h.numerator) / Decimal(h.denominator))
    say(f" translation: float {r:.6f} -> 70-digit {rr:.15f} at D={D} q={q} x={x} h={h}; /4pi = {rr / FOURPI:.6f}")
seen = set()
for (r, D, q, x) in best_r:
    if (D, q, x) in seen:
        continue
    seen.add((D, q, x))
    w = W(D, q, x)
    ds = sorted({dist(x - Q(j, q)) for j in range(q)} - {Q(0)})
    bestv, bestrho = Decimal(0), None
    for rho in ds:
        t = sum((w[j] for j in far_set(q, x, rho)), Decimal(0))
        v = t * D * Decimal(rho.numerator) / Decimal(rho.denominator)
        if v > bestv:
            bestv, bestrho = v, rho
    say(f" tail: float {r:.6f} -> 70-digit tail*D*rho = {bestv:.15f} at D={D} q={q} x={x} rho={bestrho}")
    if len(seen) >= 3:
        break
# the ratio among far sets with D*rho >= 8 (where 8/(D rho) is the binding bound)
bt = [z for z in best_r]
say(f" scanned {len(best_t)} translations and {len(best_r)} (offset, rho) tail pairs in floats")
with open("sm_check.out", "w") as f:
    f.write("\n".join(out) + "\n")
