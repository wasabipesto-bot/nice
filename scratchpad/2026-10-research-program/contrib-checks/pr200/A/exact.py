# PR 200 referee A: own exact checks (standard library only).
# 1) Counterexample of NOTES §3 at p = 5, q = 9765629 (g = 1, 2): every hypothesis of the old abstract separation
#    (without the one-prime field) holds and the divisibility holds; primality by trial division to sqrt.
# 2) The exponent window: for den 730, coefficient margin 700, which comparison exponents k make the two-case
#    argument work (short: C*2R^(k+1)U < R^730 U needs 700 + k + 2 <= 730; long: some e with k*e >= 730, 700 + e < 730).
# 3) A scaled analogue of the separation lemma, exhaustive at small R (power-of-R scales and arbitrary V).
# 4) The Slack inequalities at their boundary and a closed-form check.
import sys
from math import isqrt
def isprime(n):
    if n < 2: return False
    for t in range(2, isqrt(n) + 1):
        if n % t == 0: return False
    return True
out = []
p, q = 5, 9765629
out.append(f"q prime: {isprime(q)}; p^10 = {p**10}; p^10 <= q < 2p^10: {p**10 <= q < 2*p**10}; b = {p*q}, b%4 = {p*q%4}, b%5 = {p*q%5}, p^40 >= b: {p**40 >= p*q}, q > p^9: {q > p**9}")
for g in (1, 2):
    R = (p*q)**g; U = 1; Q = R**730; W = R**688; C = q**(730*g); r = p**(10*g); j = 1
    mod = p**(720*g)
    d0 = (-pow(q**(10*g), -1, mod)) % mod
    k = R**18 // mod + 1
    d = d0 + k*mod
    while d % q == 0: d += mod
    V = R**10 * d
    hyps = dict(eq=(R**42*W == U*Q), den=(Q % R**730 == 0), C=(0 < C < R**700), r=(abs(r) <= R), j=(abs(j) <= R),
                nz=(r*U + j*V != 0), old_ratio=((U*R**10) and V % (U*R**10) == 0 and r != 0),
                div=((C*(r*U + j*V)) % (R**42*W) == 0), V_gt_R28=(V > U*R**28), R28_ndiv=(V % (U*R**28) != 0),
                V_power_of_b=False)
    # is V a power of b?  (it must not be, else band_separate would be contradicted)
    x = V; e = 0
    while x % (p*q) == 0: x //= p*q; e += 1
    hyps["V_power_of_b"] = (x == 1)
    out.append(f"g={g}: " + ", ".join(f"{k_}={v}" for k_, v in hyps.items()))
win = []
for kk in range(1, 40):
    short = 700 + kk + 2 <= 730          # C*|rU+jV| < R^700 * 2R^(kk+1) U <= R^(kk+702) U <= R^730 U
    longok = any(kk*e >= 730 and 700 + e < 730 for e in range(1, 31))
    if short and longok: win.append(kk)
out.append(f"comparison exponents k for which both cases close (den 730, C < R^700): {win}")
# 3) scaled analogue: den D, C < R^c, comparison at k; conditions c+k+2 <= D, k*e >= D, c+e < D.
D_, c_, k_ = 12, 2, 6       # e = 2: 12 >= 12, 2+2 < 12; short: 2+6+2 = 10 <= 12
bad = 0; tested = 0
for R in (2, 3, 4, 6):
    for U in (1, R, R*R):
        for Qm in (1, 2, 3):
            Q = R**D_ * Qm; N = U*Q
            Vs = sorted({U*R**t for t in range(0, 2*D_)} | set(range(0, 3*U*R**k_ + 1, max(1, U*R**k_ // 7))))
            for V in Vs:
                ratio = V <= U*R**k_ or V % (U*R**k_) == 0
                if not ratio: continue
                for r in range(-R, R+1):
                    for j in range(-R, R+1):
                        X = r*U + j*V
                        if X == 0 or (r == 0 and V > U*R**k_): continue
                        for C in (1, 2, R**c_ - 1):
                            if not (0 < C < R**c_): continue
                            tested += 1
                            if (C*X) % N == 0: bad += 1
out.append(f"scaled analogue D={D_}, c={c_}, k={k_}: {tested} cases, divisible (should be 0): {bad}")
# 4) Slack inequalities
ok1 = all(16*40*(3 + s//4 + m) <= s*m for s in (120000, 120001, 120003, 10**6) for m in (192, 193, 10**6))
ok2 = all(3000*(4*i + 7) <= s*m and 160*(3300 + m) <= 3000*(m - 1) and 32*(3300 + m) <= 3000*m
          for s in (120000, 10**7) for m in (192, 193, 10**5) for i in range(6*m, 6*m + 6))
out.append(f"tv_slack boundary: {ok1}; step_slack boundary: {ok2}; (s-640)(m-160) - 104320 at s=120000,m=192: {(120000-640)*(192-160)-104320}")
print("\n".join(out))
