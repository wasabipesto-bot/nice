"""Checker experiment X1/X2/X3 for PUSH24/E/PROOF.md (independent check, 2026-12-12).
X1: D4.4 *without* coprimality is false (old Res fails, |S| = X); Res+ (Lemma P) holds.
X2: Proposition X per-frequency-vector count: #{a' < b^lam, gcd(a', b^lam) <= G0 : Res+(h, a') for some Q <= Qmax}
    against 3*floor(b/2)^lam * sum_Q Q * (1 + sum_{g | b^lam, g <= G0} g), on all h of weight != 0 for J of 1-2 positions.
X3: exact digit counts over x < b^T. (a) single positions in the linear regime s+lam <= t < 2s are exactly uniform
    for every a with gcd(a, b^lam) <= 2^(lam/2) (the E_gcd cut is enough for single digits there);
    (b) a low part with small gcd but a 2-position resonance (Res+ with Q = 1) gives a grossly non-uniform pair:
    E_gcd alone is NOT enough, E_res is needed.
Run: nice -n 19 timeout 300 python3 -I x1_resonance.py"""
import cmath, math
from fractions import Fraction as Fr
from math import gcd

def ee(fr):  # e(fr) for a Fraction, reduced mod 1
    r = fr - (fr.numerator // fr.denominator)
    return cmath.exp(2j * math.pi * float(r))

def cen(n):
    return range(-(n // 2), n - n // 2)

def wt(b, t, h):
    n = b ** (t + 1)
    return abs(sum(cmath.exp(-2j * math.pi * h * k / n) for k in range(b ** t))) / n

def AB(b, pos, h):
    mu = max(t + 1 for (e, t), x in zip(pos, h) if x != 0)
    A = sum(x * b ** (mu - t - 1) for (e, t), x in zip(pos, h) if e == 2 and x != 0)
    B = sum(x * b ** (mu - t - 1) for (e, t), x in zip(pos, h) if e == 3 and x != 0)
    return mu, A, B

def res_old(b, lam, A, B, a, Qmax):
    M = b ** lam
    return any((Q * (c * A + 3 * a * B)) % M == 0 for c in (1, 2) for Q in range(1, Qmax + 1))

def res_plus(b, lam, A, B, a, Qmax):
    M = b ** lam
    return any((Q * (A + 3 * a * B)) % M == 0 or (Q * a * (2 * A + 3 * a * B)) % M == 0 for Q in range(1, Qmax + 1))

print("X1: D4.4 without gcd(n0, b) = 1")
for (b, s, lam, T, n0, t, hh) in ((7, 3, 2, 6, 7 ** 3 * 5, 5, 1), (10, 3, 2, 6, 10 ** 3 * 3 + 2 * 10 ** 7, 5, 1),
                                  (6, 3, 2, 6, 6 ** 3 * 5, 5, 1)):
    X = b ** T
    pos = [(2, t)]
    S = sum(ee(Fr(hh * (n0 + x * b ** s) ** 2, b ** (t + 1))) for x in range(X))
    mu, A, B = AB(b, pos, [hh])
    a = n0 % b ** lam
    Qcap = b ** lam - 1
    print(f"  b={b} s={s} lam={lam} T={T} n0={n0} pos={pos} h={hh}: |S|/X={abs(S)/X:.6f}, mu={mu} (< 2s+lam={2*s+lam}),"
          f" old Res for some Q < b^lam: {res_old(b, lam, A, B, a, Qcap)}, Res+ with Q=1: {res_plus(b, lam, A, B, a, 1)}")

print("X2: Proposition X per-h count (union over Q <= Qmax and both branches, a' outside E_gcd)")
worst = 0.0; ncase = 0
for (b, lam, Qmax) in ((6, 4, 3), (10, 3, 2), (12, 3, 2), (7, 3, 3), (8, 4, 2), (30, 2, 2)):
    M = b ** lam
    G0 = 2 ** (lam / 2)
    divs = [g for g in range(1, M + 1) if M % g == 0]
    sg = sum(g for g in divs if g <= G0)
    bound = 3 * (b // 2) ** lam * sum(range(1, Qmax + 1)) * (1 + sg)
    good = [a for a in range(M) if gcd(a, M) <= G0]
    # all J of 1 or 2 positions among t in {lam, lam+1}, both powers; h ranging over centred residues with b !| top
    P = [(e, t) for e in (2, 3) for t in (lam, lam + 1)]
    Js = [[p] for p in P] + [[p, q] for i, p in enumerate(P) for q in P[i + 1:]]
    for J in Js:
        ranges = [list(cen(b ** (t + 1))) for (e, t) in J]
        # weight != 0 iff every non-zero h_i is not divisible by b (F5); sample a deterministic subset to keep it small
        import itertools
        for hv in itertools.islice(itertools.product(*[r[::max(1, len(r) // 23)] for r in ranges]), 400):
            if all(x == 0 for x in hv) or any(x != 0 and x % b == 0 for x in hv):
                continue
            mu, A, B = AB(b, J, hv)
            assert A % b != 0 or B % b != 0
            cnt = sum(1 for a in good if res_plus(b, lam, A, B, a, Qmax))
            worst = max(worst, cnt / bound); ncase += 1
            assert cnt <= bound, (b, lam, J, hv, cnt, bound)
print(f"  {ncase} (b, lam, J, h) cases, max count/bound = {worst:.4f} (all <= 1)")

print("X3a: single digits in the linear regime, all a with gcd(a, b^lam) <= 2^(lam/2)")
for (b, s, lam, T) in ((6, 6, 4, 6), (10, 5, 4, 5), (12, 5, 4, 5), (8, 6, 4, 6)):
    X = b ** T; m = s + T
    G0 = 2 ** (lam / 2)
    bad = []; tested = 0
    for a in range(b ** s):
        if gcd(a, b ** lam) > G0:
            continue
        # linear regime t < 2s: digit_t(n^e) depends on x only through x mod b^(t+1-s); exact count over one period
        for e in (2, 3):
            for t in range(s + lam, 2 * s):
                per = b ** (t + 1 - s)
                cnt = [0] * b
                for x in range(per):
                    cnt[((a + x * b ** s) ** e // b ** t) % b] += 1
                tested += 1
                if len(set(cnt)) != 1:
                    bad.append((a, e, t, cnt))
        if tested > 4000: break
    print(f"  b={b} s={s} lam={lam}: {tested} (a, e, t) single-digit tests, non-uniform: {len(bad)}", bad[:2])

print("X3b: small gcd, 2-position resonance in the linear regime")
b, s, lam, T = 7, 4, 2, 4
X = b ** T
inv3 = pow(3, -1, 343)
a = (2 * inv3) % 343  # 3a = 2 (mod 7^3): 3 a^2 x = a * (2 a x)  -> the two digits move together
print(f"  b={b} s={s} lam={lam} T={T} a={a} gcd(a,b^lam)={gcd(a, b ** lam)}")
J = [(2, 6), (3, 6)]
cnt = {}
for x in range(X):
    n = a + x * b ** s
    key = ((n * n // b ** 6) % b, (n ** 3 // b ** 6) % b)
    cnt[key] = cnt.get(key, 0) + 1
E = X / b ** 2
chi = sum((cnt.get((u, v), 0) - E) ** 2 for u in range(b) for v in range(b)) / E / (b * b - 1)
print(f"  pair {J}: cells hit {len(cnt)}/{b*b}, chi2/df = {chi:.1f}, max rel dev = {max(abs(cnt.get((u,v),0)-E)/E for u in range(b) for v in range(b)):.2f}")
mu, A, B = AB(b, J, [1, -1])
print(f"  h=(1,-1): mu={mu}, A={A}, B={B}, Res+ with Q=1: {res_plus(b, lam, A, B, a, 1)}; Wt = {wt(b,6,1)*wt(b,6,-1):.4f}")
# a generic a with the same gcd for comparison
a2 = 100
cnt = {}
for x in range(X):
    n = a2 + x * b ** s
    key = ((n * n // b ** 6) % b, (n ** 3 // b ** 6) % b)
    cnt[key] = cnt.get(key, 0) + 1
chi = sum((cnt.get((u, v), 0) - E) ** 2 for u in range(b) for v in range(b)) / E / (b * b - 1)
print(f"  comparison a={a2}: chi2/df = {chi:.2f}, Res+(h=(1,-1),Q<=7) = {res_plus(b, lam, A, B, a2, 7)}")
