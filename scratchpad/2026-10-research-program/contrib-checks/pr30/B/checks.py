"""Referee B checks for PR 30 (own code, standard library only). Exact integers / decimals."""
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as F
import itertools, random, cmath, math

getcontext().prec = 40
ln = lambda x: Dm(x).ln()
e = Dm(1).exp()

def J(u):
    u = Dm(u); a = Dm(2) / 5
    t = (u - a) * ln(u - a) if u > a else Dm(0)
    return u * ln(u) - t - a

print("== constants (40-digit Decimal) ==")
c1 = -J(F(4, 5).__float__().__str__() if False else Dm(4) / 5) - Dm(1) / 5 * ln(Dm(1) / 5) - Dm(2) / 5 * ln(Dm(4) / 5)
print("(i) exponent", c1, "< 0.624:", c1 < Dm("0.624"))
dext = Dm(2) / 5 + Dm(2) / 5 * (1 - (-Dm(1) / 2).exp())
dall = dext + (1 - 1 / e) / 5
print("D_ext", dext, "> 0.5573:", dext > Dm("0.5573"), " D", dall, "> 0.6838:", dall > Dm("0.6838"))
c2 = Dm(2) / 5 - Dm(4) / 5 * ln(Dm(2) / 5) - Dm(1) / 5 * ln(Dm(1) / 5)
c3 = Dm(2) / 5 - Dm(2) / 5 * ln(Dm(2) / 5) - Dm(3) / 5 * ln(Dm(3) / 5)
print("(ii) M,V limit", c2, "<1.455:", c2 < Dm("1.455"), " common", c3, "<1.074:", c3 < Dm("1.074"))
print("1-3/(5e)", 1 - Dm(3) / (5 * e))
# check limit formula of (ii) equals -J(2/5)-1/5 log 1/5 - 2/5 log 2/5
print("  -J(2/5)-..", -J(Dm(2) / 5) - Dm(1) / 5 * ln(Dm(1) / 5) - Dm(2) / 5 * ln(Dm(2) / 5))
# small delta: cost and coverage are continuous (delta=1e-6)
for dl in ["0.01", "0.001", "0.000001"]:
    d = Dm(dl)
    cost = -J(Dm(2) / 5 + d) - Dm(1) / 5 * ln(Dm(1) / 5) - Dm(2) / 5 * ln(Dm(2) / 5 - d)
    cov = Dm(2) / 5 + (1 - 1 / e) / 5 + (Dm(2) / 5 - d) * (1 - (-(Dm(2) / 5) / (Dm(2) / 5 - d)).exp())
    print("  delta", dl, "cost", cost, "coverage", cov)

print("== G line transition, exact, a = b-1 mod b^2 ==")
def digit(x, i, b): return x // b**i % b
bad = 0; maxmult = 0; tests = 0
rng = random.Random(1)
for b in [5, 6, 7, 8, 9, 10, 12, 18, 30]:
    for k in [2, 3, 4]:
        for _ in range(20):
            a = (b - 1) + b * b * rng.randrange(b**(k - 2)) if k > 2 else b - 1
            c2 = digit(a * a, k, b); c3 = digit(a**3, k, b)
            Ivals = {}
            for d in range(b):
                ap = a + d * b**k
                A = digit(ap * ap, k, b); B = digit(ap**3, k, b)
                tests += 1
                if A != (c2 - 2 * d) % b or B != (c3 + 3 * d) % b: bad += 1
                c2p = digit(ap * ap, k + 1, b); c3p = digit(ap**3, k + 1, b)
                Ip = (3 * c2p + 2 * c3p) % b
                Ivals[Ip] = Ivals.get(Ip, 0) + 1
                # c2+ = const + 2d + floor((c2-2d)/b), c3+ = const - 6d + floor((c3+3d)/b)
                C2 = (a * a) // b**k; C3 = a**3 // b**k
                if c2p != ((C2 + 2 * a * d) // b) % b or c3p != ((C3 + 3 * a * a * d) // b) % b: bad += 1
            maxmult = max(maxmult, max(Ivals.values()))
print("transition mismatches", bad, "of", tests, "; max multiplicity of I+", maxmult, "(claim <= 72)")
print("start digits", [(digit((b - 1)**2, 0, b), digit((b - 1)**2, 1, b), digit((b - 1)**3, 0, b), digit((b - 1)**3, 1, b)) for b in [5, 7, 10]])

print("== (9) line-transform bound, exact over random sets ==")
worst = 0
for b in [6, 7, 8, 9, 10]:
    for _ in range(6):
        U = [1 if rng.random() < 0.6 else 0 for _ in range(b)]
        u = sum(U) / b
        Uh = [sum(U[x] * cmath.exp(2j * math.pi * z * x / b) for x in range(b)) / b for z in range(b)]
        eps = max(abs(Uh[z]) for z in range(1, b))
        for v in range(b):
            for w in range(b):
                tot = 0
                for I in range(b):
                    R = sum((U[A] * U[B] - u * u) * cmath.exp(2j * math.pi * (v * A + w * B) / b)
                            for A in range(b) for B in range(b) if (3 * A + 2 * B - I) % b == 0) / b
                    tot += abs(R)**2
                tot /= b
                if eps > 0: worst = max(worst, tot / (eps * eps))
print("max (1/b)sum_I|R|^2 / eps^2 =", round(worst, 4), "(claim <= 5)")

print("== full leading block [HP,(H+1)P) inside I_b ==")
def ln_b(x, b):
    n = 0
    while x: x //= b; n += 1
    return n
for b in [22, 23, 24, 27, 28, 30, 32, 33, 37, 40, 42, 43, 45, 47, 48, 50, 52, 53, 57, 62, 64, 67, 72, 128, 512, 2048]:
    if b % 5 == 1: continue
    L = (b + 3) // 5; m = L - 1; P = b**m
    good = []
    for H in range(1, b):
        # lengths monotone in n: check both ends of the block
        lo, hi = H * P, (H + 1) * P - 1
        if all(ln_b(n * n, b) + ln_b(n**3, b) == b for n in (lo, hi)): good.append(H)
    print(b, "t=", b - (5 * m + 2), "full blocks H:", (good[0], good[-1], len(good)) if good else None)
