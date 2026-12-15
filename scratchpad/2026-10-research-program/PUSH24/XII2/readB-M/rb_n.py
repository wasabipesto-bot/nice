# Reading B: Lemma N (digits, psi), Lemma 5, Lemma 8, Lemma 7, parity of complementary pairs, Corollary roots.
import random, sys, math
from fractions import Fraction as Fr
sys.path.insert(0, sys.argv[1])
from rb_lib import *

random.seed(20261215)
# Lemma N: digits from definitions vs closed form, small and medium bases with 4 | m
cnt = 0
bases = [5, 9, 13, 17, 33, 41, 97, 101] + random.sample(range(105, 4001, 4), 25)
for b in bases:
    m = b - 1
    M = m // 4
    fam = family(m)
    for (x, r, t, p) in fam[:4]:
        n = 12
        hd = high_digits(x ** 3, m ** 3, b, n)
        ld = low_digits_neg(x ** 3, m ** 3, b, n)
        for j in range(1, n + 1):
            assert hd[j - 1] == Dk(x, m, j - 1), (b, x, j)
            cnt += 1
        for j in range(n):
            assert ld[j] == Dk(x, m, -j - 1), (b, x, j)
            cnt += 1
        if abs(t) == 1:
            for k in list(range(-6, 7)) + [random.randrange(-10 ** 6, 10 ** 6) for _ in range(5)]:
                assert psi_formula(M, t, p, k) == psi_def(x, m, k), (b, x, k)
                # Lemma N(ii): F(k) - 4q(k) - W(k) = 0 mod m
                X = x ** 3
                F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
                q = t * k * k + (p - t) * k
                W = Fr(p, M) + Fr(2 * t * k, M) + Fr(t, 2 * M * M)
                d = F - 4 * q - W
                assert d.denominator == 1 and d.numerator % m == 0
                cnt += 2
print("Lemma N digits/psi/(ii): checks", cnt, "bases", len(bases), "OK")

# Lemma 5 congruence: for 4 | m, every even n with n^2+n^3 = m/2 mod m has 2 v2(n) = v2(m)-1, v2(m) odd
c5 = 0
for m in range(4, 1201, 4):
    e = (m & -m).bit_length() - 1
    for n in range(0, m, 2):
        if (n * n + n ** 3) % m == (m // 2) % m:
            vn = 0 if n == 0 else (n & -n).bit_length() - 1
            assert n != 0 and e % 2 == 1 and 2 * vn == e - 1, (m, n)
            c5 += 1
print("Lemma 5: residues satisfying the congruence", c5, "all consistent")

# Lemma 8: digit 2, bases 51..3000 (any b)
for b in range(51, 3001):
    m = b - 1
    sq = high_digits(4, m * m, b, 3)
    cu = high_digits(8, m ** 3, b, 3)
    assert sq == [0, 4, 8] and cu == [0, 0, 8], b
    assert low_digits_pos(4, m * m, b, 2) == [4, 8] and low_digits_neg(8, m ** 3, b, 1) == [8], b
print("Lemma 8 digits: bases 51..3000 OK")
# tails exactly at x = 1/51
x = Fr(1, 51)
T2 = 4 * (x / (1 - x) ** 2 + 2 * x / (1 - x)); T3 = 8 * ((1 - x) ** -3 - 1)
print("T2 =", float(T2), "T3 =", float(T3))

# Lemma 7, parity, Corollary, Corollary 1, over m = 4M, M <= 1500
for M in range(3, 601):
    m = 4 * M
    fam = family(m)
    f = factor(M)
    has1 = any(q % 3 == 1 for q in f) or f.get(3, 0) >= 2
    pm = [(x, t, p) for (x, r, t, p) in fam if abs(t) == 1]
    if not has1:
        assert sorted(x for x, _, _ in pm) == sorted({2, m - 2}), M
    d = {x: p for x, t, p in pm}
    for x in d:
        assert (d[x] + d[m - x]) % 2 == 1, (M, x)
    if M % 2 == 0:
        assert all(abs(t) == 1 for (_, _, t, _) in fam), M  # t = +-2 impossible when M even
    if M % 2 == 0 and M // 2 > 3 and len(f) == 2 and f.get(2) == 1 and f.get(M // 2) == 1:
        P = M // 2
        if P % 3 == 1:
            assert len(pm) == 6
            odd = [x for x, t, p in pm if p % 2]
            assert len(odd) == 3 and m - 2 in odd, M
            for a in odd:
                for c in odd:
                    if a != c:
                        assert (a - c) % P != 0
print("Lemma 7 / parity / Cor 1 / Corollary roots: M <= 600 OK")
