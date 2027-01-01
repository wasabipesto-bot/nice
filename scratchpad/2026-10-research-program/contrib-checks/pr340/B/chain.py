# pr340 referee B: the normalised telescoping (normalize_step + transfer algebra), exact fractions (own code).
# cost_i is modelled by w_i with 4^i w_i 4^i = Cq^i (cost_eq), C = 1; the room hypothesis gives p_i >= 4^-i.
import random
from fractions import Fraction as F

random.seed(340)
SMAX = 18
assert SMAX <= 30


def desc(n, k):
    r = 1
    for j in range(k):
        r *= max(0, n - j)
    return r


def mass(b, n, d):
    return F(desc(n, 2 * d), b ** (2 * d))


def factor(b, n, i):
    a = max(0, n - 2 * i)
    return F(a * max(0, a - 1), b * b)


stats = dict(seq=0, steps=0, bound_fail=0, acc_fail=0, mut_idx_fail=0, mut_nodiv_fail=0,
             mut_2i_fail=0, worst_ratio=F(0))
for s in range(1, SMAX + 1):
    b = 10 * s
    for n in (7 * s - 1, 7 * s, 8 * s, b):
        assert b + 4 * s <= 2 * n + 2
        for T in range(0, s + 1):
            for q in (F(1, 2), F(1, 3), F(1, 16)):
                for M in (F(1, 3), F(2)):
                    for mode in ("plus", "alt", "rand"):
                        a = {T: mass(b, n, T) * F(1, 2)}
                        a2 = {T: a[T]}
                        for i in range(T + 1, s + 1):
                            w = q ** i / F(16) ** i          # cost_i with C = 1
                            e = M * F(4) ** i * w
                            sg = 1 if mode == "plus" else ((-1) ** i if mode == "alt" else random.choice((-1, 1)))
                            a[i] = factor(b, n, i - 1) * a[i - 1] + sg * e
                            # mutant: hypothesis with the factor at the wrong index (factor(i) in place of factor(i-1))
                            a2[i] = factor(b, n, i) * a2[i - 1] + sg * e
                            stats['steps'] += 1
                            inc = a[i] / mass(b, n, i) - a[i - 1] / mass(b, n, i - 1)
                            if abs(inc) > M * q ** i:
                                stats['bound_fail'] += 1
                            # mutant: forgetting the division (bound |a_i - a_(i-1)| by M C q^i)
                            if abs(a[i] - a[i - 1]) > M * q ** i:
                                stats['mut_nodiv_fail'] += 1
                            # mutant: weight 2^i in place of 4^i (hypothesis bound M 2^i w_i): our sequence violates it,
                            # but as a hypothesis it is STRONGER, so the conclusion cannot fail (room); record violations
                            if abs(sg * e) > M * F(2) ** i * w:
                                stats['mut_2i_fail'] += 1
                        stats['seq'] += 1
                        diff = abs(a[s] / mass(b, n, s) - a[T] / mass(b, n, T))
                        if diff > 2 * M * q ** (T + 1):
                            stats['bound_fail'] += 1
                        if diff + 2 * M * q ** (s + 1) > 2 * M * q ** (T + 1):
                            stats['acc_fail'] += 1
                        if s > T:
                            stats['worst_ratio'] = max(stats['worst_ratio'], diff / (M * q ** (T + 1)))
                            d2 = abs(a2[s] / mass(b, n, s) - a2[T] / mass(b, n, T))
                            if d2 > 2 * M * q ** (T + 1):
                                stats['mut_idx_fail'] += 1
for k, v in stats.items():
    print(k, v if k != 'worst_ratio' else float(v))
# sharpness of the 2 at q = 1/2 over a long run: sum_{i=T+1}^{d} q^i / q^(T+1) -> 2
q = F(1, 2)
print("q=1/2, 60 terms: sum/q^(T+1) =", float(sum(q ** k for k in range(60))))
