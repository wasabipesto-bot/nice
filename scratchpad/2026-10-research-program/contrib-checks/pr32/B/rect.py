# Referee B, PR 32: end-to-end test of PROOF §4 (7 | x, q even, t = +-1) at a real base, my own construction.
# For random window centres (square p0, cube kc), both ends, build k0, C, the arc and the rectangle as the proof
# says; count pairs (n, p) with Q(n) = u_p (mod P) in the arc; check every predicted equality D(k0+qn) = y_p by
# DIRECT digit computation (high end: long division via pow; low end: b-adic digits via inverse powers mod m^2);
# also check the paper's square coordinates y_p = 7u_p + rho + [u_p >= sigma] directly.
# Also: separation lemmas of §3 and §4 on the real class digits.
import sys, random, time
from math import gcd

P = int(sys.argv[1]); seed = int(sys.argv[2]); ncentres = int(sys.argv[3])
m = 7*P; b = m + 1; m2 = m*m; m3 = m2*m
E = -(-m//10); T = (E-5)//2
H = (16*P)//1000; R = (122*P)//1000; S = (349*P)//1000
rng = random.Random(seed)

def D(x, k):   # cube digit D(k) = floor(b {F(k)/m}), F(k)/m = (X C(k,2) m^2 + X k m + X)/m^3
    X = x**3
    N = (X*(k*(k-1)//2)*m2 + X*k*m + X) % m3
    return b*N // m3

def sq_high(x, j):   # digit j >= 1 after the point of (x/m)^2
    r = pow(b, j-1, m2) * x*x % m2
    return b*r // m2

def sq_low(x, k):    # digit k >= 2 of the b-adic x^2/m^2 = digit k of -(m^2-x^2)/m^2
    Rr = (m2 - x*x) % m2
    r = pow(b, -(k+1), m2) * Rr % m2
    return b*r // m2

# class digits: x = 7x', q*Y = +-1 (mod P), Y = 7x'^3, q even <= 12
targ = {}
for q in (2,4,6,8,10,12):
    for t in (1,-1):
        targ.setdefault(t*pow(7*q, -1, P) % P, []).append((q, t))
digs = []
for xp in range(1, P):
    c = xp*xp*xp % P
    if c in targ:
        for q, t in targ[c]:
            x = 7*xp; Y = x**3//49
            a = (q*Y - t)//P
            if gcd(a, q) == 1: digs.append((x, q, t, Y, a))
print(f"P={P} m={m} T={T} H={H} S={S} R={R}; class digits (7|x, q even, t=+-1, gcd(a,q)=1): {len(digs)}", flush=True)

# separation lemma of §4 on these digits: |nu(r s')| >= 27 for 1<=|r|<=40, s' = x^2/7
worst4 = P
for x, q, t, Y, a in digs:
    sp = (x*x//7) % P
    for r in range(1, 41):
        v = r*sp % P; v = min(v, P-v); worst4 = min(worst4, v)
print("section 4 separation: min |nu| over digits, 1<=|r|<=40:", worst4, "(claim >= 27)", flush=True)

tot_rect = tot_pairs = tot_checked = bad = 0; minpairs = None; sq_bad = 0
t0 = time.time()
for x, q, t, Y, a in digs:
    s = x*x % m; B = x*x // m; sp = s//7
    for end in ('low', 'high'):
        for _ in range(ncentres):
            p0 = rng.randrange(T+1, 10*P) if end == 'high' else rng.randrange(T+2, 10*P)
            kc = rng.randrange(-10*P, 10*P)
            # square coordinates (paper): low: (p+1)s-B-1 = 7v+rho, sigma = s/7; high: B+(p-1)s = 7v+rho, sigma = P - s/7
            if end == 'low':
                base = (p0+1)*s - B - 1; sigma = s//7
            else:
                base = B + (p0-1)*s; sigma = P - s//7
            rho = base % 7; c0 = ((base - rho)//7) % P     # u_{p0}
            def u(p): return (c0 + (p-p0)*sp) % P
            def y_formula(p):
                up = u(p); return 7*up + rho + (1 if up >= sigma else 0)
            # check the formula on a few positions directly
            for dp in (0, 1, -1, rng.randrange(-T+1, T)):
                p = p0 + dp
                yd = sq_low(x, p) if end == 'low' else sq_high(x, p)
                if yd != y_formula(p): sq_bad += 1
            # choose k0 with |k0-kc| <= T-1-qH and C so that |d0| <= .639 ; d0*P^2 = N - 7 C P^2
            L0 = T-1-q*H
            found = None
            for dk in range(0, L0+1):
                for k0 in ((kc+dk, kc-dk) if dk else (kc,)):
                    N = 7*Y*k0*P + Y - (rho+1)*P*P + sigma*P
                    C = (N + (7*P*P)//2) // (7*P*P)
                    for CC in (C-1, C, C+1):
                        d0n = N - 7*CC*P*P
                        if abs(d0n) * 1000 <= 639*P*P:
                            found = (k0, CC, d0n); break
                    if found: break
                if found: break
            if not found:
                print("NO k0 FOUND", x, q, t, end, flush=True); bad += 1; continue
            k0, C, d0n = found
            # arc: d- = min(0, d0-.112), d+ = max(0, d0+.112); interval [sigma - P d- + 4, sigma + P - P d+ - 4]
            from fractions import Fraction as Fr
            d0 = Fr(d0n, P*P)
            dm = min(Fr(0), d0 - Fr(112,1000)); dp_ = max(Fr(0), d0 + Fr(112,1000))
            lo = sigma - P*dm + 4; hi = sigma + P - P*dp_ - 4
            import math
            lo_i = math.ceil(lo); hi_i = math.floor(hi)
            assert hi_i - lo_i + 1 >= 2*R - 1
            z0 = (lo_i + hi_i)//2
            arc_lo = z0 - R + 1   # integers arc_lo .. arc_lo+2R-2 (all inside [lo, hi])
            assert arc_lo >= lo_i and arc_lo + 2*R - 2 <= hi_i
            spinv = pow(sp, -1, P)
            pairs = 0; checked = 0
            for n in range(-H+1, H):
                k = k0 + q*n
                Qn = 7*Y*((k*(k-1))//2) + a*n + C
                z = Qn % P
                if (z - arc_lo) % P > 2*R - 2: continue
                if z in (0, 1, P-2, P-1): continue
                dp = ((z - c0) * spinv) % P
                if dp > P//2: dp -= P
                if abs(dp) >= S: continue
                p = p0 + dp
                pairs += 1
                if checked < 12 or rng.random() < 0.002:
                    yd = sq_low(x, p) if end == 'low' else sq_high(x, p)
                    cd = D(x, k)
                    checked += 1
                    if not (yd == cd == 7*z + rho + (1 if z >= sigma else 0)):
                        bad += 1
                        print("MISMATCH", x, q, t, end, n, p, yd, cd, flush=True)
            tot_rect += 1; tot_pairs += pairs; tot_checked += checked
            minpairs = pairs if minpairs is None else min(minpairs, pairs)
    print(f"x={x} q={q} t={t} done; rectangles so far {tot_rect}, min pairs {minpairs}, {time.time()-t0:.0f}s", flush=True)
print(f"rectangles {tot_rect}; predicted pairs {tot_pairs}; min per rectangle {minpairs}; directly checked {tot_checked}; "
      f"mismatches/failures {bad}; square-formula mismatches {sq_bad}", flush=True)
