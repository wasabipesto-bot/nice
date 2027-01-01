"""PR 314 referee B: the contributed controls recomputed with own code (check.py read, not run).

(1) the record-size example of the notes: b = 10^6, i = d = 10^5, gamma = 1/1000, c = 25001/200000, with
    N = b^88100 - 1, b^88100, b^88100 + 1 and, added here, N = b^e exactly (e = 88099.5, b^e = 10^528597).
(2) the 18 small spectral cases: spectrum vs direct spatial-grid mean of |A|^2 over the sample, and the
    largest gap spectrum - max high response (the 'omitting the low energy' control).
"""
from fractions import Fraction as Q
from math import floor, ceil, pi
import cmath, itertools

LIMIT_BITS = 4_000_000


def chk(x):
    if x.bit_length() > LIMIT_BITS:
        raise SystemExit("size limit")
    return x


def record():
    b, i, d = 10 ** 6, 100000, 100000
    c, g = Q(25001, 200000), Q(1, 1000)
    assert 100 * g < min(c, 1 - 4 * c) and ceil(Q(100) / g) <= i <= d <= b // 10
    gi = int(g * i)
    m = floor(c * i)
    G, R, D = b ** gi, chk(b ** (i - m)), b ** (m + gi)
    bm = b ** m
    rad = 10 ** (2 * m)
    assert rad ** 3 == bm  # b^(m/3) = 10^25000 exactly
    e = (1 - c + 6 * g) * d
    assert e == Q(176199, 2)
    Nexact = 10 ** 528597  # = b^e exactly (b = 10^6, 6e = 528597)
    out = [f"record: m={m}, gamma*i={gi}, e={e}, radius=b^(m/3)=10^{2*m} exact"]
    for lab, N in (('b^e exactly', Nexact), ('b^88100-1', b ** 88100 - 1), ('b^88100', b ** 88100),
                   ('b^88100+1', b ** 88100 + 1)):
        chk(N)
        ok = []
        ok.append(N >= Nexact)
        ok.append(G ** 5 * R <= N and 16 * D <= N and N >= 8)
        H = N // (G * R)
        ok.append(H * G * R <= N < (H + 1) * G * R and 2 * G * H * R >= N and H >= G ** 3)
        for K in (rad, rad + 1, D):
            ok.append(16 * H * R * K <= N * N)
        for K in (rad, rad + 1):
            ok.append(H * R * K >= G ** 6 * N)
        ok.append(8 * G ** 21 <= bm)
        Hdesc = ('b^500' if H == b ** 500 else 'b^500-1' if H == b ** 500 - 1 else
                 '10^2997' if H == 10 ** 2997 else 'other')
        out.append(f"  N={lab}: H={Hdesc}; checks {sum(ok)}/{len(ok)} pass")
    return out


def wave(x):
    return cmath.exp(2j * pi * float(x - floor(x)))


def small():
    res = []
    for n, xi in [(Q(32), Q(-2)), (Q(119, 3), Q(-1, 7)), (Q(35), Q(2, 3))]:
        for h, beta in [(1, Q(1, 9)), (3, Q(1, 5)), (5, Q(1, 7))]:
            for a in [{(0, 0): .9j, (-2, 1): .2 + .2j},
                      {(1, -1): .2 - .3j, (2, -2): .3j, (-2, 0): -.5}]:
                ts = [(j + xi) / n for j in range(ceil(n / 2 - xi), ceil(3 * n / 4 - xi))]
                rho = {}
                for k in a:
                    rho[k] = sum(abs(sum(wave(hh * beta * (2 * k[0] * t + 3 * k[1] * t * t)) for hh in range(h)) / h) ** 2
                                 for t in ts) / len(ts)
                spec = sum(abs(cc) ** 2 * rho[k] for k, cc in a.items())
                q = 5
                tot = 0.0
                for t in ts:
                    for x, y in itertools.product(range(q), repeat=2):
                        A = sum(sum(cc * wave(k[0] * (Q(x, q) + hh * beta * 2 * t) + k[1] * (Q(y, q) + hh * beta * 3 * t * t))
                                    for k, cc in a.items()) for hh in range(h)) / h
                        tot += abs(A) ** 2
                grid = tot / (len(ts) * q * q)
                high = max(rho[k] for k in a if max(map(abs, k)) > 1)
                low = sum(abs(cc) ** 2 for k, cc in a.items() if max(map(abs, k)) <= 1)
                res.append((abs(spec - grid), spec - high, spec <= low + high + 1e-12, len(ts)))
    return res


if __name__ == '__main__':
    print("\n".join(record()))
    r = small()
    print(f"small: {len(r)} cases; sample sizes {sorted(set(x[3] for x in r))}; max |spectrum - grid mean| = "
          f"{max(x[0] for x in r):.3g}; split held {sum(x[2] for x in r)}/{len(r)}; "
          f"max (spectrum - max high rho) = {max(x[1] for x in r):.6f}")
