"""Referee B, PR 86: attack the general algebraic lemmas of short-direction §1, §4 on real moduli.

Checked, exactly (integers), for each modulus m, digit x, step Q and the primitive relation
Q'X = g m A + tau obtained from the nearest A and division by gcd(Q, A):
  L1  g | tau; B := gcd(Q', t) equals gcd(Q', m)
  L2  e := gcd(m, B^2 X) equals gcd(m, Q'^2 X);  max(g,B) <= e <= d B^2;  d <= d_max(g) (Lemma G)
  L3  r(l,n) := Z/gcd(Z, l+nR) (Z = m/e) is the reduced denominator of Q'^2 (l+nR) X / m
  L4  (2): Z | r(v) r(v') det(v, v') for random pairs
  L5  (6): (m/d) | r B^2 g^2 (l^3 t^2 + n^3 g Q'^2)  (t = tau/g, signed)
  L6  axes: r(i,0) >= Z/|i|, r(0,j) >= Z/|j|; all small vectors (r < sqrt(Z)/|v|, |l|,|n| <= 24)
      collinear, none on an axis
  L7  diagonal: g = 1, tau = +-Q' (Q' | m, x^3 = eps mod m/Q'): m | r(1,-1) Q'^2 (x^2-1) and
      h0 := m / gcd(m, x - eps) divides gcd(m, r Q'^2)
usage: python3 lemmas.py small|big|diag
"""
import sys
import random
from math import gcd, isqrt

DMAX = {1: 1, 2: 2, 3: 3, 4: 8, 5: 5, 6: 6, 7: 7, 8: 8, 9: 27, 10: 10}
fails = {}
counts = {}


def bump(k, ok, info=None):
    counts[k] = counts.get(k, 0) + 1
    if not ok:
        fails.setdefault(k, []).append(info)


def data(m, x):
    X = x ** 3
    g = gcd(m, x * x)
    d = gcd(m, X)
    Mg = m // g
    R = pow((x * x // g) % Mg, -1, Mg) if Mg > 1 else 0
    return X, g, d, R


def rel(m, x, X, g, Q):
    A = (Q * X + (g * m) // 2) // (g * m)
    tau = Q * X - g * m * A
    c = gcd(Q, A)
    return Q // c, A // c, tau // c


def check_digit(m, x, Qs, vecs, deep=False):
    X, g, d, R = data(m, x)
    if g <= 10:
        bump('G.dmax', d <= DMAX[g], (m, x, g, d))
    for Q0 in Qs:
        Q, A, tau = rel(m, x, X, g, Q0)
        if tau == 0:
            continue
        bump('L1.g|tau', tau % g == 0, (m, x, Q0))
        t = tau // g
        B = gcd(Q, abs(t))
        bump('L1.B=gcd(Q,m)', B == gcd(Q, m), (m, x, Q, t))
        e = gcd(m, B * B * X)
        bump('L2.e', e == gcd(m, Q * Q * X), (m, x, Q))
        bump('L2.bounds', max(g, B) <= e <= d * B * B, (m, x, Q, g, B, e, d))
        if g <= 10:
            bump('L2.dplus', e <= DMAX[g] * B * B, (m, x, Q))
        Z = m // e
        bump('L3.Runit', gcd(R, Z) == 1 or Z == 1, (m, x))
        rs = []
        for (l, n) in vecs:
            r = Z // gcd(Z, l + n * R)
            num = Q * Q * (l + n * R) * X
            bump('L3.denom', r == m // gcd(m, num), (m, x, Q, l, n))
            val = r * B * B * g * g * (l ** 3 * t * t + n ** 3 * g * Q * Q)
            bump('L5.elim', val % (m // d) == 0, (m, x, Q, t, l, n))
            rs.append((l, n, r))
        for i in range(0, len(rs) - 1, 2):
            (l, n, r), (l2, n2, r2) = rs[i], rs[i + 1]
            det = l * n2 - l2 * n
            if det:
                bump('L4.det', (r * r2 * det) % Z == 0, (m, x, Q, l, n, l2, n2))
        if deep:
            small = []
            sZ = Z  # small: r^2 (l^2+n^2) < Z
            for l in range(-24, 25):
                for n in range(-24, 25):
                    if l == 0 and n == 0:
                        continue
                    r = Z // gcd(Z, l + n * R)
                    if r * r * (l * l + n * n) < sZ:
                        small.append((l, n))
            ok = all(l * n2 - l2 * n == 0 for (l, n) in small for (l2, n2) in small)
            bump('L6.collinear', ok, (m, x, Q, small[:6]))
            bump('L6.noaxis', all(l != 0 and n != 0 for (l, n) in small), (m, x, Q, small[:6]))
            for i in range(1, 25):
                bump('L6.axis', (Z // gcd(Z, i)) * i >= Z and (Z // gcd(Z, i * R)) * i >= Z, (m, x, Q, i))


def vecs_rand(rng, k):
    out = [(1, -1), (1, 1), (-1, 1), (2, -1), (1, -4), (1, -2)]
    while len(out) < k:
        l, n = rng.randint(-40, 40), rng.randint(-40, 40)
        if l or n:
            out.append((l, n))
    return out


def smallmods():
    P = [10007, 10009, 30011]
    ms = [2 ** 17, 3 ** 11, 4 * 10007, 8 * 10007, 9 * 10007, 27 * 3001, 7 * 10007, 49 * 2003, 343 * 307,
          2 ** 6 * 3 ** 5, 2 ** 4 * 3 ** 3 * 7 ** 2, 360360, 720720 // 2, 10007 ** 1 * 12, 317 ** 2,
          101 ** 2 * 4, 3 * 7 * 11 * 13 * 17 * 4, 2 * 10007, 6 * 10007, 10 * 10007, 25 * 4001, 9 * 49 * 64,
          8 * 27 * 49, 4 * 9 * 5003, 2 ** 15 * 3, 3 ** 9 * 4, 999999, 1000000, 65536 * 9, 3 * 5 * 7 * 9 * 8 * 11]
    return ms


def bigmods():
    # real sizes 4e10 .. 9e12, awkward shapes
    out = [4 * 10_000_000_019, 8 * 5_000_000_029, 9 * 4_444_444_447, 27 * 1_481_481_499,
           7 * 5_714_285_731, 49 * 816_326_543, 2 ** 36 * 3, 3 ** 24, 2 ** 20 * 3 ** 10, 2 ** 40 * 7,
           200_003 ** 2, 4 * 9 * 49 * 64 * 27 * 11 * 13 * 17 * 19 * 23, 45_000_000_001, 8_999_999_999_999,
           40_000_000_003, 4 * 3 ** 20, 8 * 7 ** 12, 9 * 2 ** 34, 16 * 27 * 49 * 1_000_003]
    return out


def run_small():
    rng = random.Random(8601)
    for m in smallmods():
        xs = [x for x in range(1, m) if gcd(x, m) > 1]
        if len(xs) > 4000:
            xs = rng.sample(xs, 4000)
        units = [x for x in rng.sample(range(1, m), min(m - 1, 3000)) if gcd(x, m) == 1][:1500]
        for x in xs + units:
            Qs = rng.sample(range(1, 41), 5)
            check_digit(m, x, Qs, vecs_rand(rng, 12), deep=(rng.random() < 0.03))
        print('m', m, 'done', sum(counts.values()), flush=True)


def run_big():
    rng = random.Random(8602)
    for m in bigmods():
        xs = []
        for gg in (2, 3, 4, 7, 8, 9, 6, 12, 16, 27, 49):
            if m % gg == 0:
                for _ in range(300):
                    x = rng.randrange(1, m // gg) * gg
                    xs.append(x % m or 1)
        xs += [rng.randrange(1, m) for _ in range(1500)]
        for x in xs:
            check_digit(m, x, rng.sample(range(1, 41), 6), vecs_rand(rng, 12), deep=(rng.random() < 0.01))
        print('m', m, 'done', sum(counts.values()), flush=True)


def run_diag():
    # g = 1 digits with Q X = m A + Q eps, primitive, Q | m
    rng = random.Random(8603)
    for m in smallmods() + [5 * 7 * 9 * 8 * 11 * 13, 2 ** 6 * 3 ** 4 * 7, 4 * 27 * 7 * 13 * 19]:
        for Q in range(1, 41):
            if m % Q:
                continue
            Mq = m // Q
            for x in range(1, m):
                if gcd(x, m) != 1:
                    continue
                X = x ** 3
                for eps in (1, -1):
                    if (X - eps) % Mq:
                        continue
                    A = Q * (X - eps) // m
                    if gcd(Q, A) != 1:
                        continue
                    X_, g, d, R = data(m, x)
                    e = gcd(m, Q * Q * X)
                    Z = m // e
                    r = Z // gcd(Z, 1 - R)
                    bump('L7.div', (r * Q * Q * (x * x - 1)) % m == 0, (m, x, Q, eps))
                    h0 = m // gcd(m, x - eps)
                    bump('L7.h0', gcd(m, r * Q * Q) % h0 == 0 and h0 <= r * Q * Q, (m, x, Q, eps, r, h0))
                    t = eps * Q
                    B = gcd(Q, Q)
                    val = r * B * B * (1 * t * t + (-1) * Q * Q)
                    bump('L7.zero', val == 0, (m, x))
        print('m', m, 'done', sum(counts.values()), flush=True)


if __name__ == '__main__':
    {'small': run_small, 'big': run_big, 'diag': run_diag}[sys.argv[1]]()
    for k in sorted(counts):
        print(k, counts[k], 'fail', len(fails.get(k, [])), fails.get(k, [])[:3])
