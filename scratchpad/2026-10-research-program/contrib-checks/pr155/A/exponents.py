#!/usr/bin/env python3
"""PR 155 referee A: the exponents 1/16 and 1/40 recomputed from the proof's own cost recurrence
   cost(b,o,w) = poly(b) * (1 + M*T + M * 2^b * b * d * (2T + N*Q/T) + Z),  T = ceil(sqrt(N Q)),
with C = b^(L+o), Q = b^w, d = b^ceil((e+o+w)/2), N = U/d, U = b^(s+e), B = b^s, M >= B^(19/20).
Exact arithmetic (Fractions, integer exponents of b); the 2^b threshold by floats with a stated margin.
Also the base-64 numbers for the practical question."""
from fractions import Fraction as F
import math

def params(b):
    L = (b + 3) // 5; s = L // 2; e = L - 2 * s
    return L, s, e

print("== 1. asymptotic exponents (in B) of sqrt(U Q d), worst case in each row ==")
rows = {"row1 (o=0, w<=s/2)": (F(0), F(1, 2), F(1, 16)), "row2 (any o, w<=s/3)": (None, F(1, 3), F(1, 40))}
for name, (o, wfrac, delta) in rows.items():
    # d exponent: ceil((e+o+w)/2) <= 1 + (o+w)/2 ; row1: o=0 -> w/2 ; row2: o+w <= s -> s/2
    dexp = wfrac / 2 if o == 0 else F(1, 2)
    x = (1 + wfrac + dexp) / 2              # sqrt(U Q d) <= b^O(1) * B^x
    Mexp = F(20, 19) * x                    # B <= M^(20/19)
    total = 1 + Mexp                        # M * sqrt(UQd)
    best = 2 - total                        # saving available before the 2^b mask factor
    slack = best - delta
    print(f"{name}: x = {x}, M-exponent of sqrt(UQd) = {Mexp}, cost exponent (no masks) = {total} = 2 - {best}; "
          f"claimed delta = {delta}; slack for 2^b = {slack} = {float(slack):.6f}; notes use 1/100: "
          f"{'OK' if slack > F(1,100) else 'FAILS'} (margin {slack - F(1,100)})")

print("\n== 2. finite-b check of the two displayed bounds (exact integer exponents of b), 7 <= b <= 1500 ==")
bad = 0; checked = 0
for b in range(7, 1501):
    L, s, e = params(b)
    for o in range(0, s + 1):
        for w in range(0, s - o + 1):
            dexp = (e + o + w + 1) // 2
            assert dexp <= s + e and 2 * s + 2 * dexp >= L + o + w      # d | U, m | (Bd)^2
            uqd = (s + e) + w + dexp                                    # log_b (U Q d)
            if o == 0 and 2 * w <= s:
                checked += 1
                if 4 * uqd > 8 + 7 * s: bad += 1; print("row1 violation", b, o, w)   # UQd <= b^2 B^(7/4)
            if 3 * w <= s:
                checked += 1
                if 6 * uqd > 12 + 11 * s: bad += 1; print("row2 violation", b, o, w)  # UQd <= b^2 B^(11/6)
print(f"checked {checked} (b,o,w) cases, violations {bad}")

print("\n== 3. where 2^b <= M^(slack) with M = B^(19/20): the threshold b0 (float, margin 1e-9 relative) ==")
def threshold(slack):
    # condition b ln2 <= slack*(19/20)*s*ln b, with s/b -> 1/10 (s >= (b-7)/10, so s/b = 1/10 - O(1/b)):
    # ln b >= ln2 / ((19/200) * slack), up to a relative O(1/b) correction
    return math.log(2) / (F(19, 200) * slack)
for name, sl in [("notes' 1/100", F(1, 100)), ("row1 true slack 5/304", F(5, 304)), ("row2 true slack 23/2280", F(23, 2280))]:
    print(f"{name}: 2^b <= M^slack holds for ln b >= about {threshold(sl)}")

print("\n== 4. base 64 ==")
b = 64; L, s, e = params(b); B = b**s; U = b**(s + e)
print(f"L={L} s={s} e={e} B=b^s={B} (2^{6*s}) U={U} B^(19/20)=2^{F(19,20)*6*s}={2**(F(19,20)*6*s):.4e}")
prod = 1.0
for i in range(2 * s): prod *= (b - i) / b
model6 = b**s * prod
print(f"uniform model for T_6(64) (bottoms y<B with 12 distinct low digits of y^2,y^3): {model6:.4e}; "
      f"recorded T_k/model at k=1..4 is 0.8730-0.8742 (AGENDA/check-B/out_composite.txt) -> T_6 ~ {0.874*model6:.4e}")
print(f"X range [b^(L-s-1), b^(L-s)) = {b**(L-s)-b**(L-s-1):.4e} prefixes; same model for 12 distinct top digits: "
      f"{(b**(L-s)-b**(L-s-1))*prod:.4e}")
for o, w in [(0, 3), (0, 2), (0, 1), (2, 2)]:
    C, Q = b**(L + o), b**w; d = b**((e + o + w + 1) // 2); N = U // d
    T = math.isqrt(N * Q); T += (T * T < N * Q)
    per_triple = 2 * T + N * Q // T + T       # runs (<= 2 min(t,N) + NQ/T) plus the step search
    va = (b - 1) * d                          # residue classes (v, a), all realised by a dense X
    print(f"o={o} w={w}: d=b^{(e+o+w+1)//2}={d} N={N} Q={Q} T={T}; work per (y,triple) >= {per_triple:.3e}; "
          f"(v,a) classes {va}; per y without any mask factor >= {va*per_triple:.3e} "
          f"vs brute force per y = |X| <= {b**(L-s):.3e}")

print("\n== 5. the kill criterion of angle F (ADVISOR/2026-12-12-subexp.md): b = 40, s = 4, w = 1, o = 0 ==")
b = 40; L, s, e = params(b); B = b**s; U = b**(s + e); o, w = 0, 1
C, Q = b**(L + o), b**w; d = b**((e + o + w + 1) // 2); N = U // d
T = math.isqrt(N * Q); T += (T * T < N * Q)
print(f"L={L} s={s} e={e} d={d} N={N} Q={Q} T={T}: runs per (y, a) >= NQ/T = {N*Q//T}; per y over the {d} values of a "
      f"(one mask, one residue v): >= {d*(N*Q//T)}; the criterion asks for an amortised run cost below Q = {Q} per low residue")

print("\n== 6. base 64: output term Z_w of the SHORTENED test (uniform model, as CUBE/conj4_accounting.py) ==")
from math import lgamma, log, log10
def lfall(b, m): return (lgamma(b + 1) - lgamma(b - m + 1) - m * log(b)) / log(10)
b = 64; L, s, e = params(b); logA = 21.7     # log10 |A_64| from CUBE/conj4_accounting.txt
for w in range(0, s + 1):
    # 4s forced digits distinct (full commonTops), each of w window digits outside them (repeats allowed)
    logZ = logA + lfall(b, 4 * s) + w * log10((b - 4 * s) / b)
    print(f"w={w}: log10 Z_w ~ {logZ:.2f}")
print("record: base-64 search made 1.7e19 pair tests in all (log10 19.23); 1.3e16 survivors (BX.3)")
