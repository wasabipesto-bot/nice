#!/usr/bin/env python3
"""blueprint6_check.py: numerical checks behind LEAN610/BLUEPRINT-6.md.

Run:  nice -n 19 timeout 300 python3 -I blueprint6_check.py > blueprint6_check_out.txt
Standard library only.  Every section prints one line "[ok] §n ..." or raises.
Sections are cited in the blueprint as [bc §n].
"""
import cmath
import functools
import math
import random
from fractions import Fraction as Fr
from math import comb, gcd, isqrt

random.seed(610)
print = functools.partial(print, flush=True)
KAP = 365


def digit(b, i, m):
    return m // b ** i % b


def length(b, m):
    k = 0
    while m:
        m //= b
        k += 1
    return k


# ---------------------------------------------------------------- parameters
def ell(b):
    return b.bit_length() - 1          # Nat.log 2 b


def lam(b):
    return 800 * (ell(b) + 1)


def LL(b):
    return (b + 3) // 5


def ss(b):
    return max(LL(b) - 1 - lam(b) - KAP, 0) // 2   # truncated subtraction, as in Lean


def TT(b):
    return LL(b) - 1 - ss(b)


def lead(b):
    """leading digit c0 and the two lengths (blueprint §4 D1); b % 5 != 1"""
    L = LL(b)
    t = (b + 3) % 5
    r = isqrt(b)
    if t == 0:
        return 1, 2 * L - 1, 3 * L - 2
    if t == 1:
        return r - 1, 2 * L - 1, 3 * L - 1
    if t == 2:
        return r + 1, 2 * L, 3 * L - 1
    if t == 3:
        return b - 1, 2 * L, 3 * L
    raise ValueError("b = 1 mod 5")


# ---------------------------------------------------------------- §1 lead digit
def check1():
    """For n in [c0 b^(L-1), (c0+1) b^(L-1)):  b^l2 <= b n^2, n^2 < b^l2, b^l3 <= b n^3, n^3 < b^l3.
    With e2 = l2 - (2L-2), e3 = l3 - (3L-3) these four inequalities follow from
        b^(e2-1) <= c0^2,  (c0+1)^2 <= b^e2,  b^(e3-1) <= c0^3,  (c0+1)^3 <= b^e3
    (the reduction used in the Lean proof).  Small b: checked on the numbers themselves; large b (where
    b^L cannot be written down): the four reduced inequalities."""
    small = [b for b in range(64, 700) if b % 5 != 1]
    large = [random.randrange(2 ** 100, 2 ** 101) for _ in range(300)]
    large += [random.randrange(2 ** 300, 2 ** 301) for _ in range(100)]
    large += [2 ** 100 + i for i in range(40)]
    n = 0
    for b in small + large:
        if b % 5 == 1:
            continue
        L = LL(b)
        c0, l2, l3 = lead(b)
        assert l2 + l3 == b and 1 <= c0 < b
        assert 2 * L - 1 <= l2 and 3 * L - 2 <= l3
        e2, e3 = l2 - (2 * L - 2), l3 - (3 * L - 3)
        assert e2 in (1, 2) and e3 in (1, 2, 3)
        assert b ** (e2 - 1) <= c0 ** 2 and (c0 + 1) ** 2 <= b ** e2
        assert b ** (e3 - 1) <= c0 ** 3 and (c0 + 1) ** 3 <= b ** e3
        if b < 700:
            lo = c0 * b ** (L - 1)
            hi = (c0 + 1) * b ** (L - 1) - 1
            for x in (lo, hi):
                assert b ** l2 <= b * x ** 2 and x ** 2 < b ** l2
                assert b ** l3 <= b * x ** 3 and x ** 3 < b ** l3
            if b < 200:                    # compare with the true digit lengths
                for x in (lo, hi):
                    assert length(b, x * x) == l2 and length(b, x ** 3) == l3
        n += 1
    print(f"[ok] §1 leading digit: lengths constant on [c0 b^(L-1), (c0+1) b^(L-1)), sum = b ({n} bases, "
          f"all residues mod 5 except 1; 64..699 on the numbers, near 2^100 and 2^300 on the reduced "
          f"inequalities)", flush=True)


# ---------------------------------------------------------------- §2 linear congruences
def check2():
    worst = 0
    for _ in range(6000):
        M = random.randrange(1, 220)
        u = random.randrange(-500, 500)
        v = random.randrange(-500, 500)
        c = sum(1 for a in range(M) if (u + a * v) % M == 0)
        assert c <= gcd(v, M) and c <= gcd(u, M)
        if c:
            assert c == gcd(v, M)
        worst = max(worst, c)
    # gcd(x y, m) <= x gcd(y, m);  b does not divide N  =>  gcd(N, b^k) <= (b // 2)^k
    for _ in range(4000):
        x = random.randrange(1, 60)
        y = random.randrange(-10 ** 6, 10 ** 6)
        m = random.randrange(1, 10 ** 6)
        assert gcd(x * y, m) <= x * gcd(y, m)
        b = random.choice([2, 3, 4, 6, 8, 9, 10, 12, 30, 36, 210, 1024])
        k = random.randrange(1, 9)
        N = random.randrange(1, b ** k * 5)
        if N % b:
            assert gcd(N, b ** k) <= (b // 2) ** k
            assert gcd(N, b ** k) <= gcd(N, b) ** k
    print(f"[ok] §2 #{{a<M : M | u+av}} <= gcd(v,M), <= gcd(u,M) (6000 cases, max count {worst}); "
          f"gcd(xy,m) <= x gcd(y,m); b∤N => gcd(N,b^k) <= (b//2)^k (4000 cases)")


# ---------------------------------------------------------------- §3 digit recursion, greedy from a prefix
def check3():
    cases = 0
    for _ in range(3000):
        b = random.randrange(2, 80)
        k = random.randrange(1, 6)
        a = random.randrange(b ** k)
        d = random.randrange(b)
        m = a + d * b ** k
        assert digit(b, k, m * m) == (a * a // b ** k + 2 * a * d) % b
        assert digit(b, k, m ** 3) == (a ** 3 // b ** k + 3 * a * a * d) % b
        i = random.randrange(k)
        e = random.choice([2, 3])
        m2 = a + random.randrange(50) * b ** k
        assert digit(b, i, m ** e) == digit(b, i, m2 ** e)
        cases += 1
    runs = 0
    minslack = 10 ** 9
    for b in list(range(16, 140)) + [150, 180, 210, 240, 256, 300, 330, 510]:
        for lam_ in (1, 2, 3):
            s = lam_ + b // 10                      # 10 (s - lam) <= b
            for _ in range(3):
                a = random.randrange(b ** (lam_ - 1)) * b + (b - 1)      # prefix = -1 mod b
                pre = a
                U = set()
                for k in range(lam_, s):
                    c2, c3 = a * a // b ** k, a ** 3 // b ** k
                    good = []
                    for d in range(b):
                        y2 = (c2 + 2 * a * d) % b
                        y3 = (c3 + 3 * a * a * d) % b
                        if y2 != y3 and y2 not in U and y3 not in U:
                            good.append(d)
                    bad = b - len(good)
                    assert bad <= 10 * (k - lam_) + 5, (b, lam_, k, bad)
                    assert bad <= (gcd(2, b) + gcd(3, b)) * len(U) + gcd(5, b)
                    minslack = min(minslack, 10 * (k - lam_) + 5 - bad)
                    assert good
                    d = random.choice(good)
                    a = a + d * b ** k
                    U |= {digit(b, k, a * a), digit(b, k, a ** 3)}
                    assert len(U) == 2 * (k + 1 - lam_)
                assert a < b ** s and a % b ** lam_ == pre
                vals = {digit(b, i, a * a) for i in range(lam_, s)} | {digit(b, i, a ** 3) for i in range(lam_, s)}
                assert len(vals) == 2 * (s - lam_)
                runs += 1
    print(f"[ok] §3 digit recursion ({cases} cases); greedy completion of a random prefix a' = -1 mod b: "
          f"bad digits <= 10(k-lam)+5 at every step, 2(s-lam) distinct values ({runs} runs, b in 16..510, "
          f"min slack {minslack})")


# ---------------------------------------------------------------- §4 exact Fourier expansion of a digit
def ee(x):
    return cmath.exp(2j * math.pi * x)


def cen(n):
    return range(-(n // 2), n - n // 2)


def check4():
    tested = 0
    maxl1 = 0.0
    for b in (2, 3, 4, 5, 6, 7, 9, 10, 12):
        for t in (0, 1, 2):
            n = b ** (t + 1)
            if n > 1800:
                continue
            for c in sorted({0, 1, b - 1}):
                coef = {}
                for h in cen(n):
                    coef[h] = sum(ee(-h * k / n) for k in range(n) if digit(b, t, k) == c) / n
                w = {h: abs(sum(ee(-h * k / n) for k in range(b ** t))) / n for h in cen(n)}
                assert abs(coef[0] - 1 / b) < 1e-9
                for h in cen(n):
                    assert abs(abs(coef[h]) - w[h]) < 1e-9          # |dcoef| = wt, any digit c
                    assert w[h] <= 1 / b + 1e-9
                    if h != 0:
                        assert w[h] <= 1 / (2 * abs(h)) + 1e-9
                        if h % b == 0:
                            assert w[h] < 1e-9                       # vanishes at multiples of b
                l1 = sum(w.values())
                maxl1 = max(maxl1, l1 / (2 + (t + 1) * math.log(b)))
                assert l1 <= 2 + (t + 1) * math.log(b) + 1e-9
                if t + 1 <= b:
                    assert l1 <= b * b
                for m in random.sample(range(10 * n), 6):
                    val = sum(coef[h] * ee(h * m / n) for h in cen(n))
                    assert abs(val - (1 if digit(b, t, m) == c else 0)) < 1e-7
                tested += 1
    # sum over centred residues of e(h t / n) = n [n | t]
    for n in (1, 2, 3, 7, 8, 12):
        for t in range(-2 * n, 2 * n + 1):
            v = sum(ee(h * t / n) for h in cen(n))
            assert abs(v - (n if t % n == 0 else 0)) < 1e-8
    print(f"[ok] §4 digit indicator = sum over centred h of dcoef(h) e(hm/b^(t+1)); |dcoef(h)| = wt(h) <= 1/b, "
          f"<= 1/(2|h|), = 0 for b | h != 0; l1 <= 2+(t+1)ln b <= b^2 ({tested} (b,t,c); max l1/bound {maxl1:.3f})")


# ---------------------------------------------------------------- §5 the chain: algebra and exponents
def frac_is_int(x):
    return Fr(x).denominator == 1


def check5():
    # exponents: InvTop 3 = (31,10,74,26), InvTop 2 = (6,2,16,6)
    a3, e3, c3, f3 = 31, 10, 74, 26
    a2, e2, c2, f2 = 6, 2, 16, 6
    # stage 1: X^3 <= 2^c3 δ^-f3 M3 is excluded by 2^80 δ^-26 M3 < X^3
    assert c3 <= 80 and f3 <= 26
    # stage 2: 2^c2 δ^-f2 (2 Q3 / X)^2 with Q3 <= 2^a3 δ^-e3
    assert c2 + 2 + 2 * a3 == 80 and f2 + 2 * e3 == 26
    # Q = Q' Q3^2
    assert a2 + 2 * a3 == 68 and e2 + 2 * e3 == 22
    # Q3 <= X from 2^80 δ^-26 < X^2:  2^40 δ^-13 >= 2^31 δ^-10
    assert 40 >= a3 and 13 >= e3
    # stage 3: X <= 2^68 δ^-23 M1 excluded by 2^80 δ^-26 M1 < X;  Q <= X from the same
    assert 68 <= 80 and 23 <= 26 and 22 <= 26
    # δ = b^-14, kap = 365: 2^80 b^364 <= b^365 and 2^68 b^308 <= b^365 for b >= 2^80
    b = 2 ** 80
    assert 2 ** 80 * b ** (14 * 26) <= b ** KAP and 2 ** 68 * b ** (14 * 22) <= b ** KAP
    assert 14 * 26 + 1 == KAP
    # algebra of the substitutions, exact rationals
    n = 0
    for _ in range(600):
        q3 = random.randrange(1, 12)
        g3 = Fr(random.randrange(-30, 30), q3)
        g2 = Fr(random.randrange(-200, 200), random.randrange(1, 40))
        g1 = Fr(random.randrange(-200, 200), random.randrange(1, 40))
        g0 = Fr(random.randrange(-200, 200), random.randrange(1, 40))
        phi = lambda x: g0 + g1 * x + g2 * x * x + g3 * x ** 3
        Q3 = q3 * random.randrange(1, 4)                 # Q3 γ3 integer
        assert frac_is_int(Q3 * g3)
        r = random.randrange(Q3)
        g2p = Q3 * Q3 * g2
        beta = 2 * g2 * Q3 * r + g1 * Q3
        for y in range(0, 7):
            assert frac_is_int(phi(Q3 * y + r) - (phi(r) + beta * y + g2p * y * y))
        Qp = Fr(g2p).denominator * random.randrange(1, 3)   # Q' γ2' integer
        Q = Qp * Q3 * Q3
        assert frac_is_int(Q * g3) and frac_is_int(Q * g2)
        rho = random.randrange(Q)
        for z in range(0, 6):
            assert frac_is_int(phi(Q * z + rho) - (phi(rho) + Q * g1 * z))
        n += 1
    # class sizes: #{y : Q y + r < X} >= floor(X/Q) >= X/(2Q) for Q <= X, and they sum to X
    for _ in range(300):
        X = random.randrange(1, 400)
        Q = random.randrange(1, X + 1)
        Y = [len(range(r, X, Q)) for r in range(Q)]
        assert sum(Y) == X and all(2 * Q * y >= X for y in Y)
    print(f"[ok] §5 chain: exponents (2^18 δ^-6 Q3^2 <= 2^80 δ^-26, Q <= 2^68 δ^-22, <= b^365 at δ = b^-14, "
          f"b >= 2^80); substitutions x = Q3 y + r and x = Q z + ρ leave integer-valued differences ({n} cases); "
          f"class sizes")


# ---------------------------------------------------------------- §6 phase, level, numE, resonance implications
def check6():
    n_id = 0
    n_c1 = n_c2 = 0
    for _ in range(4000):
        b = random.choice([2, 3, 4, 6, 10, 12, 30])
        s = random.randrange(1, 4)
        lam_ = random.randrange(1, 3)
        T = s + lam_ + random.randrange(1, 4)
        # a configuration: distinct (power, position) pairs, positions >= s + lam
        j = random.randrange(1, 5)
        pos = set()
        while len(pos) < j:
            e = random.choice([2, 3])
            hi = (2 if e == 2 else 3) * (s + T)
            pos.add((e, random.randrange(s + lam_, hi + 1)))
        pos = sorted(pos)
        fq = []
        for (e, t) in pos:
            n = b ** (t + 1)
            h = random.choice(list(range(-min(n // 2, 40), min(n - n // 2, 41))))
            if h % b == 0:
                h = 0 if random.random() < 0.7 else h
            fq.append(h)
        if all(h == 0 for h in fq):
            continue
        n0 = random.randrange(1, b ** (s + T + 1))
        while gcd(n0, b) != 1:
            n0 += 1
        E2 = sum(Fr(h, b ** (t + 1)) for (e, t), h in zip(pos, fq) if e == 2)
        E3 = sum(Fr(h, b ** (t + 1)) for (e, t), h in zip(pos, fq) if e == 3)
        g3 = b ** (3 * s) * E3
        g2 = b ** (2 * s) * (E2 + 3 * n0 * E3)
        g1 = b ** s * (2 * n0 * E2 + 3 * n0 * n0 * E3)
        g0 = n0 * n0 * E2 + n0 ** 3 * E3
        for x in range(4):
            nn = n0 + x * b ** s
            ph = sum(Fr(h * nn ** e, b ** (t + 1)) for (e, t), h in zip(pos, fq))
            assert ph == g0 + g1 * x + g2 * x * x + g3 * x ** 3
        mu = max(t + 1 for (e, t), h in zip(pos, fq) if h != 0)
        A = sum(h * b ** (mu - t - 1) for (e, t), h in zip(pos, fq) if e == 2 and h != 0)
        B = sum(h * b ** (mu - t - 1) for (e, t), h in zip(pos, fq) if e == 3 and h != 0)
        assert A == b ** mu * E2 and B == b ** mu * E3
        assert mu >= s + lam_ + 1
        # top frequency not divisible by b  =>  b does not divide A or does not divide B
        tops = [h for (e, t), h in zip(pos, fq) if t + 1 == mu and h != 0]
        if all(h % b for h in tops):
            assert A % b or B % b
        n_id += 1
        # the two implications used in es_res, for every Q that clears the denominators
        for Q in range(1, 40):
            if frac_is_int(Q * g2) and mu >= 2 * s + lam_:
                assert (Q * (A + 3 * n0 * B)) % b ** lam_ == 0
                assert (Q * (1 * A + (n0 % b ** lam_) * 3 * B)) % b ** lam_ == 0
                n_c1 += 1
            if frac_is_int(Q * g1) and mu < 2 * s + lam_:
                assert (Q * (2 * A + 3 * n0 * B)) % b ** (mu - s) == 0
                assert (Q * (2 * A + (n0 % b ** lam_) * 3 * B)) % b ** lam_ == 0
                n_c2 += 1
        # denominators used for the chain: b^(3s+3T-kap'-1) E3 etc. with kap' = 0 here
        for (e, t), h in zip(pos, fq):
            assert t + 1 <= e * (s + T) + 1
    print(f"[ok] §6 phase = γ0+γ1x+γ2x²+γ3x³, numE = b^lvl·E_e, b ∤ numE of the top power ({n_id} vectors); "
          f"Qγ2 ∈ ℤ, lvl ≥ 2s+λ ⇒ b^λ | Q(A+3aB) ({n_c1} cases); Qγ1 ∈ ℤ ⇒ b^λ | Q(2A+3aB) ({n_c2} cases)")


# ---------------------------------------------------------------- §7 few prefixes resonate
def check7():
    worst = Fr(0)
    n = 0
    for _ in range(1500):
        b = random.choice([4, 6, 8, 9, 10, 12, 30])
        lam_ = random.choice([1, 2, 3])
        if b ** lam_ > 2000:
            continue
        A = random.randrange(-10 ** 5, 10 ** 5)
        B = random.randrange(-10 ** 5, 10 ** 5)
        if A % b == 0 and B % b == 0:
            continue
        for c in (1, 2):
            Q = random.randrange(1, 50)
            cnt = sum(1 for a in range(b ** lam_) if (Q * (c * A + a * 3 * B)) % b ** lam_ == 0)
            bound = 3 * Q * (b // 2) ** lam_
            assert cnt <= bound
            worst = max(worst, Fr(cnt, bound))
            n += 1
    # the averaging inequality at b = 2^100:  6 b^(2 kap + 14) / 2^lam <= b^-14
    for b in (2 ** 100, 2 ** 100 + 12345, 2 ** 200 + 7, 2 ** 1000 + 3):
        assert 2 ** lam(b) >= 6 * b ** (2 * KAP + 28)
        assert 2 ** lam(b) > b ** 800
    print(f"[ok] §7 #{{a < b^λ : b^λ | Q(cA + 3aB)}} <= 3Q (b//2)^λ when b ∤ A or b ∤ B ({n} cases, "
          f"max ratio {float(worst):.3f}); 2^λ >= 6 b^(2κ+28) for b >= 2^100")


# ---------------------------------------------------------------- §8 parameters
def params_ok(b):
    L, s, T, l = LL(b), ss(b), TT(b), lam(b)
    assert LL(b) - 1 - l - KAP > 0
    assert 1 <= l <= s and s + l + KAP <= T and s + T == L - 1
    assert 10 * (s - l) <= b
    assert 5 * L >= b
    lo, hi2, hi3 = s + l, 2 * L - KAP - 4, 3 * L - KAP - 5
    assert lo <= hi2 <= hi3
    g = (hi2 - lo + 1) + (hi3 - lo + 1)
    assert g == 5 * L - 2 * s - 2 * l - 2 * KAP - 7
    # positions: the hypotheses of es_res / joint_count
    assert hi2 + KAP + 2 <= 2 * s + 2 * T and hi3 + KAP + 2 <= 3 * s + 3 * T
    assert hi3 + 1 <= b
    # positions are real digit positions, and the controlled block is below the good block
    assert hi2 < 2 * L - 1 and hi3 < 3 * L - 2 and s - 1 < lo and s <= 2 * L - 1
    # numerics: y = 2(s-lam)/b >= 0.1996, G = g/b, beta = 2/b + 8/b^2
    assert 10000 * 2 * (s - l) >= 1996 * b and 2 * (s - l) <= b
    beta = Fr(2, b) + Fr(8, b * b)
    G = Fr(g, b)
    assert G - beta >= Fr(7999, 10000) and G <= Fr(8, 10) and beta <= Fr(1, 10000)
    assert g >= 2
    # number of configurations
    assert comb(g, 1) + comb(g, 2) + comb(g, 3) + comb(g, 4) <= b ** 5
    assert comb(g, 1) + comb(g, 2) + comb(g, 3) + comb(g, 4) <= 4 * g ** 4
    # the lemma used in Params: 8·10^8 (ell+1) <= b
    assert 8 * 10 ** 8 * (ell(b) + 1) <= b
    return g


def check8():
    bases = [2 ** 100 + i for i in range(40)] + [random.randrange(2 ** 100, 2 ** 104) for _ in range(200)]
    bases += [random.randrange(2 ** k, 2 ** (k + 1)) for k in range(100, 420, 4) for _ in range(3)]
    n = 0
    for b in bases:
        if b % 5 == 1:
            continue
        params_ok(b)
        n += 1
    # induction used for the threshold: 8·10^8 (l+1) <= 2^l from l = 100 on
    assert 8 * 10 ** 8 * 101 <= 2 ** 100
    b = 2 ** 100 + 1                    # 2^100 = 1 mod 5 is not admissible; the least admissible base
    assert (2 ** 100) % 5 == 1 and b % 5 == 2
    print(f"[ok] §8 parameters for b >= 2^100 ({n} bases): 1 <= λ <= s, s+λ+κ <= T, s+T = L-1, "
          f"10(s-λ) <= b, g = 5L-2s-2λ-2κ-7, positions real, y >= 0.1996, 0.7999 <= G-β, G <= 0.8; "
          f"at b = 2^100+1: λ = {lam(b)}, s/b = {ss(b) / b:.6f}, g/b = {params_ok(b) / b:.6f}")


# ---------------------------------------------------------------- §9 the numbers
def check9():
    P4 = lambda x: x - x ** 2 / 2 + x ** 3 / 6 - x ** 4 / 24
    # rational bounds for 1 - 1/e:  e < 2.7182818286  =>  1/e > 0.367  =>  1 - 1/e < 0.633
    e_hi = Fr(27182818286, 10 ** 10)
    assert 1 / e_hi > Fr(367, 1000)
    assert abs(math.e - 2.718281828459045) < 1e-12 and math.e < float(e_hi)
    # the lemma `numerics` at the corner of its hypotheses (exact)
    y = Fr(1996, 10000)
    blo = Fr(7999, 10000) - Fr(8, 10) ** 2 / 2 + Fr(7999, 10000) ** 3 / 6 - Fr(8, 10) ** 4 / 24
    val = blo + y * (1 - blo)
    assert 0 <= blo <= 1
    assert val >= Fr(637, 1000)
    # random points of the hypothesis region
    worst = 1.0
    for _ in range(20000):
        yy = random.uniform(0.1996, 1.0)
        beta = random.uniform(0, 1e-4)
        G = random.uniform(0.7999 + beta, 0.8)
        f = yy + (1 - yy) * (G - G ** 2 / 2 + (G - beta) ** 3 / 6 - G ** 4 / 24 - beta)
        worst = min(worst, f)
        assert f >= 0.637
    # what the method gives: limit and the value at b = 2^100
    lim = 0.2 + 0.8 * P4(0.8)
    b = 2 ** 100 + 1
    L, s, l = LL(b), ss(b), lam(b)
    g = 5 * L - 2 * s - 2 * l - 2 * KAP - 7
    yb = Fr(2 * (s - l), b)
    br = Fr(g, b) - Fr(comb(g, 2), b ** 2) + Fr(comb(g, 3), b ** 3) - Fr(comb(g, 4), b ** 4) \
        - Fr(2, b ** 6) * (g + comb(g, 2) + comb(g, 3) + comb(g, 4))
    fb = yb + (1 - yb) * br
    assert fb >= Fr(637, 1000)
    # comparison of the binomials with the powers, as used in Main
    for gg, bb in ((g, b), (799, 1000), (80, 100)):
        G = Fr(gg, bb)
        assert Fr(comb(gg, 2), bb ** 2) <= G ** 2 / 2
        assert Fr(comb(gg, 3), bb ** 3) >= (G - Fr(2, bb)) ** 3 / 6
        assert Fr(comb(gg, 4), bb ** 4) <= G ** 4 / 24
    print(f"[ok] §9 numbers: 1-1/e < 0.633 from e < 2.7182818286; corner value of `numerics` = {float(val):.7f} "
          f">= 0.637 (random min {worst:.6f}); limit of the method {lim:.6f}; the bound of Main is "
          f"{float(fb):.6f}·b (b = 2^100+1); 1-1/e = {1 - 1 / math.e:.6f}")


# ---------------------------------------------------------------- §10 Bonferroni
def check10():
    for c in range(0, 200):
        lhs = c + comb(c, 3)
        rhs = (0 if c == 0 else 1) + comb(c, 2) + comb(c, 4)
        assert lhs <= rhs
        if c >= 1:
            assert rhs - lhs == comb(c - 1, 4)
    # double counting: sum_x C(c_v(x), j) = sum over j-subsets J of #{x : all positions of J have value v}
    from itertools import combinations
    n = 0
    for _ in range(60):
        G = random.randrange(1, 8)
        X = random.randrange(1, 30)
        bb = random.randrange(2, 5)
        val = [[random.randrange(bb) for _ in range(X)] for _ in range(G)]
        for v in range(bb):
            for j in range(1, 5):
                lhs = sum(comb(sum(1 for p in range(G) if val[p][x] == v), j) for x in range(X))
                rhs = sum(sum(1 for x in range(X) if all(val[p][x] == v for p in J))
                          for J in combinations(range(G), j))
                assert lhs == rhs
                n += 1
        # the conclusion of bonferroni_count with the exact counts (ε = max deviation)
        V = list(range(bb))
        eps = 0.0
        for j in range(1, 5):
            for J in combinations(range(G), j):
                for v in V:
                    cnt = sum(1 for x in range(X) if all(val[p][x] == v for p in J))
                    eps = max(eps, abs(cnt - X * bb ** (-j)) / X)
        hit = sum(sum(1 for v in V if any(val[p][x] == v for p in range(G))) for x in range(X))
        low = X * len(V) * (G / bb - comb(G, 2) / bb ** 2 + comb(G, 3) / bb ** 3 - comb(G, 4) / bb ** 4
                            - eps * (G + comb(G, 2) + comb(G, 3) + comb(G, 4)))
        assert low <= hit + 1e-9
    print(f"[ok] §10 Bonferroni: c + C(c,3) <= [c>=1] + C(c,2) + C(c,4), difference C(c-1,4) (c < 200); "
          f"double counting ({n} cases); `bonferroni_count` on 60 random tables")


# ---------------------------------------------------------------- §11 a toy run of the whole construction
def check11():
    """Not a check of the proof (the real parameters start at b = 2^100): the construction with toy
    parameters (λ = 1, i.e. only the lowest digit b-1 is fixed; no positions discarded), to see that nothing
    in the architecture (leading digit, prefix, greedy block, free middle) misbehaves at small size.
    `model` = y + (1-y)(1 - exp(-(1-y))), y = 2(s-λ)/b: the value if the other digits were uniform."""
    out = []
    for b in (60, 85, 120, 160):
        if b % 5 == 1:
            continue
        L = LL(b)
        l = 1
        s = (L - 1 - l) // 2
        T = L - 1 - s
        c0, l2, l3 = lead(b)
        tot = 0
        trials = 200
        for _ in range(trials):
            a = b - 1
            U = set()
            for k in range(l, s):
                c2, c3 = a * a // b ** k, a ** 3 // b ** k
                good = [d for d in range(b)
                        if (c2 + 2 * a * d) % b != (c3 + 3 * a * a * d) % b
                        and (c2 + 2 * a * d) % b not in U and (c3 + 3 * a * a * d) % b not in U]
                assert good
                a += random.choice(good) * b ** k
                U |= {digit(b, k, a * a), digit(b, k, a ** 3)}
            x = random.randrange(b ** T)
            n = c0 * b ** (L - 1) + x * b ** s + a
            assert length(b, n * n) == l2 and length(b, n ** 3) == l3 and l2 + l3 == b
            vals = {digit(b, i, n * n) for i in range(l2)} | {digit(b, i, n ** 3) for i in range(l3)}
            tot += len(vals)
        y = 2 * (s - l) / b
        out.append(f"b={b}: {tot / trials / b:.4f} (model {y + (1 - y) * (1 - math.exp(-(1 - y))):.4f})")
    print("[info] §11 toy run (λ = 1, random x, 200 samples): mean distinct/b  " + ", ".join(out)
          + f"   (1-1/e = {1 - 1 / math.e:.4f})")


# ---------------------------------------------------------------- §12 toy exponential sums
def expsum(b, s, T, pos, fq, n0):
    """|sum_{x < b^T} e(phase(fq, n0 + x b^s))| / b^T, phases reduced exactly modulo 1"""
    X = b ** T
    D = b ** (max(t for _, t in pos) + 1)
    S = 0
    for x in range(X):
        n = n0 + x * b ** s
        num = sum(h * n ** e * (D // b ** (t + 1)) for (e, t), h in zip(pos, fq)) % D
        S += cmath.exp(2j * math.pi * num / D)
    return abs(S) / X


def check12():
    """Toy scale only (the theorem's constants start at b = 2^100).  (a) Random frequency vectors with no
    small Q clearing γ3, γ2 (and γ1 when the level is below 2s+λ) have small sums: the direction used
    (es_chain / es_res).  (b) A planted resonance (two positions of the same height in [s+λ, 2s), n0 with
    2 h2 + 3 n0 h3 = 0 mod b^(λ+1)) gives |S| = X and satisfies Res with c = 2, Q = 1."""
    worst = 0.0
    cnt_none = cnt_q = 0
    for (b, s, l, T) in ((6, 1, 1, 4), (10, 1, 1, 3), (4, 2, 1, 5)):
        for _ in range(120):
            j = random.randrange(1, 4)
            pos = set()
            while len(pos) < j:
                e = random.choice([2, 3])
                pos.add((e, random.randrange(s + l, e * (s + T) - 1)))
            pos = sorted(pos)
            fq = []
            for _p in pos:
                h = random.choice([-5, -3, -2, -1, 1, 2, 3, 5, 7])
                while h % b == 0:
                    h += 1
                fq.append(h)
            n0 = random.randrange(b ** (s + T), 2 * b ** (s + T))
            while gcd(n0, b) != 1:
                n0 += 1
            E2 = sum(Fr(h, b ** (t + 1)) for (e, t), h in zip(pos, fq) if e == 2)
            E3 = sum(Fr(h, b ** (t + 1)) for (e, t), h in zip(pos, fq) if e == 3)
            g3 = b ** (3 * s) * E3
            g2 = b ** (2 * s) * (E2 + 3 * n0 * E3)
            g1 = b ** s * (2 * n0 * E2 + 3 * n0 * n0 * E3)
            mu = max(t + 1 for (e, t) in pos)
            Q = None
            for q in range(1, 61):
                if frac_is_int(q * g3) and frac_is_int(q * g2) and (mu >= 2 * s + l or frac_is_int(q * g1)):
                    Q = q
                    break
            if Q is None:
                r = expsum(b, s, T, pos, fq, n0)
                worst = max(worst, r)
                cnt_none += 1
            else:
                cnt_q += 1
    assert worst <= 0.25, worst
    # (b) planted resonance
    b, s, l, T = 10, 2, 1, 4
    t = s + l
    h2, h3 = 7, 2                                   # b = 10 is even and n0 is odd, so h3 must be even
    rs = [r for r in range(b ** (l + 1)) if gcd(r, b) == 1 and (2 * h2 + 3 * r * h3) % b ** (l + 1) == 0]
    assert rs
    n0 = rs[0] + 3 * b ** (s + T)
    assert gcd(n0, b) == 1 and (2 * h2 + 3 * n0 * h3) % b ** (l + 1) == 0
    pos, fq = [(2, t), (3, t)], [h2, h3]
    r = expsum(b, s, T, pos, fq, n0)
    assert abs(r - 1) < 1e-9
    A, B = h2, h3                                   # level = t + 1, numE 2 = h2, numE 3 = h3
    assert (1 * (2 * A + (n0 % b ** l) * 3 * B)) % b ** l == 0      # Res with c = 2, Q = 1
    print(f"[info] §12 toy exponential sums: {cnt_none} random vectors with no clearing Q <= 60: max |S|/X = "
          f"{worst:.3f} ({cnt_q} others not summed); planted resonance: |S|/X = {r:.6f}, Res holds")


if __name__ == "__main__":
    check1()
    check2()
    check3()
    check4()
    check5()
    check6()
    check7()
    check8()
    check9()
    check10()
    check11()
    check12()
    print("ALL CHECKS PASSED")
