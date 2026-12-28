"""PR 212, referee A: own exact checks (standard library only; written from the mathematics, no contributed code).

Part 1  identities at small splits (formulas only; not the theorem's regime):
  window digit = floor(b^(j+1) eta^3 / p^(3s)) mod b; bottom s-m letters depend on eta mod p^(s-m) only;
  top m letters = floor(b^m c / p^s), c = Q^((k-1)s) eta^k mod p^s; ord_p(sum k_j b^j) = first j;
  reduced denominator of the t^2 coefficient after an arbitrary perturbation with denominator | p^(s-2).
Part 2  joint counts (point (d)): low property (2s distinct, nonzero, outside I) and window positions in I,
  exact joint count against the product prediction, at small splits.
Part 3  exact constants: 6/13, kernel normaliser, F_c(k) <= 3^k, the family Q = p^8+8p^4+1, sizes corners.
"""
import sys, resource, random
from fractions import Fraction as Fr
from math import comb

try:
    resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))
except Exception as e:  # macOS may refuse; fall back on an RSS check
    print("memcap refused:", type(e).__name__)


def rss_ok():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    r = r if sys.platform == "darwin" else r * 1024
    assert r < 2.5e9, "memory bound"


def digits(n, b, k):
    out = []
    for _ in range(k):
        out.append(n % b)
        n //= b
    return out


def ordp(n, p):
    assert n != 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def part1(p, Q, ms):
    b = p * Q
    s = b // 10
    assert b == 10 * s
    bad = 0
    for eta in range(p ** s):
        y = Q ** s * eta
        y3 = y ** 3
        assert y3 < b ** (3 * s)
        W = [y3 // b ** (2 * s + i) % b for i in range(s)]  # low-first window
        for j in range(s):
            if W[s - 1 - j] != b ** (j + 1) * eta ** 3 // p ** (3 * s) % b:
                bad += 1
        for k in (2, 3):
            low = digits(y ** k, b, s)
            c = pow(Q, (k - 1) * s, p ** s) * eta ** k % p ** s
            for m in ms:
                top = low[s - m:]
                val = sum(d * b ** i for i, d in enumerate(top))
                if val != b ** m * c // p ** s:
                    bad += 1
                # bottom s-m letters from eta mod p^(s-m) alone
                e2 = eta % p ** (s - m)
                low2 = digits((Q ** s * e2) ** k, b, s - m)
                if low2 != low[:s - m]:
                    bad += 1
    rss_ok()
    return bad


def part1_modes(p, Q, s, m, trials, rng):
    """ord of U and the reduced denominator of the t^2 coefficient, with perturbations of denominator | p^(s-2)."""
    b = p * Q
    bad = 0
    for _ in range(trials):
        ks = [0] * s
        j0 = rng.randrange(s)
        ks[j0] = rng.choice([x for x in range(-(p - 1), p) if x != 0])
        for i in range(j0 + 1, s):
            ks[i] = rng.randrange(-(p - 1), p)
        U = sum(k * b ** i for i, k in enumerate(ks))
        if ordp(U, p) != j0:
            bad += 1
        z, z2 = rng.randrange(p ** m), rng.randrange(p ** m)
        if z == z2:
            continue
        v = ordp(z - z2, p)
        coef = Fr(3 * U * p ** (s - m) * (z - z2) * p ** 2, p ** (3 * s))
        pert = Fr(rng.randrange(-10 ** 6, 10 ** 6), p ** (s - 2))
        tot = coef + pert
        tot -= (tot.numerator // tot.denominator)
        D = 2 * s + m - j0 - v - 2
        if tot.denominator != p ** D or not D > s - 2:
            bad += 1
    return bad


def part2(p, Q, w, Js):
    b = p * Q
    s = b // 10
    inI = [abs(Fr(d, b) - Fr(1, 2)) <= Fr(w, 2) for d in range(b)]
    nI = sum(inI)
    N = 0
    nlow = 0
    win = {J: 0 for J in Js}
    joint = {J: 0 for J in Js}
    for eta in range(p ** s):
        y = Q ** s * eta
        N += 1
        E = digits(y * y, b, s) + digits(y ** 3, b, s)
        good = len(set(E)) == 2 * s and all(d != 0 and not inI[d] for d in E)
        W = digits(y ** 3 // b ** (2 * s), b, s)  # low-first
        nlow += good
        for J in Js:
            ok = all(inI[W[i]] for i in range(s - J))
            win[J] += ok
            joint[J] += ok and good
    rss_ok()
    print(f"  (p,Q,s)=({p},{Q},{s}) w={w} |I|={nI} eta-count={N} low-good={nlow}")
    for J in Js:
        pred = Fr(nlow * win[J], N)
        print(f"    J={J}: tested positions {s-J}: window-in-I={win[J]} joint={joint[J]} "
              f"independence prediction={float(pred):.3f}")


def part3():
    out = []
    out.append(("2*sum (3/16)^k = 6/13 < 1", 2 * Fr(3, 16) / (1 - Fr(3, 16)) == Fr(6, 13)))
    out.append(("4*16^2 = 1024", 4 * 16 ** 2 == 1024))
    out.append(("4^l/C(2l,l) <= 2l+1, l<3000", all(4 ** l <= (2 * l + 1) * comb(2 * l, l) for l in range(1, 3000))))
    ok = True
    for p in range(11, 400):
        if any(p % q == 0 for q in range(2, int(p ** .5) + 1)):
            continue
        for w in (Fr(1, 25), Fr(1, 100)):
            mc = int((1 - w) * p) - 2  # lambda p - O(1), O(1) = 2
            Fk = Fr(1)
            for k in range(1, p // 2 + 1):
                Fk = Fk * p / (mc - (k - 1))
                if Fk > 3 ** k:
                    ok = False
    out.append(("F_c(k)=p^k/(m_c)_k <= 3^k, k<=p/2, m_c=floor((1-w)p)-2, 11<=p<400", ok))
    ok = True
    for p in range(7, 3000):
        if any(p % q == 0 for q in range(2, int(p ** .5) + 1)):
            continue
        Q = p ** 8 + 8 * p ** 4 + 1
        b = p * Q
        ok &= (b % 10 == 0) and (Q % p != 0) and (p ** 8 <= Q <= p ** 9)
    out.append(("Q=p^8+8p^4+1: 10|b, p!|Q, p^8<=Q<=p^9 (primes 7..3000)", ok))
    ok = True
    for m in (1, 2, 3, 7):
        for s in (10000 * m, 10000 * m + 1, 30000 * m + 5):
            n = s - m - 1
            for j in (4000 * m, s - 1):
                for v in (0, m - 1):
                    for r in (0, 1000 * m - 1):
                        D = 2 * s + m - j - v - 2
                        ok &= (D - 2 * r >= 500 * m) and (n - r >= 500 * m) and (2 * n - D >= 500 * m)
                        ok &= D >= s  # hence D > s-2
                        ok &= (2 * n - D) == j + v - 3 * m
    out.append(("sizes corners and 2n'-D = j+v-3m, D >= s", ok))
    # the step |inner|/N bound in the case r >= 1000m: q/N^2 <= p^(-s+2m+2) <= p^(-500m) iff s >= 502m+2
    out.append(("s>=10000m => s-2m-2 >= 500m (m>=1)", all(10000 * m - 2 * m - 2 >= 500 * m for m in range(1, 10 ** 4))))
    # count: 2^(-d-2) (9H)^(-s) >= (20H)^(-s) iff (20/9)^s >= 2^(d+2); with s >= 10 d it holds for d >= 1
    out.append(("(20/9)^s >= 2^(d+2) when s >= 10d, d in 1..200", all(Fr(20, 9) ** (10 * d) >= 2 ** (d + 2) for d in range(1, 200))))
    # relative error: (4096 H)^(-s) 2^(d+2) -> 0; at H=100, s=10d: tiny
    out.append(("(4096*100)^(-10d)*2^(d+2) < 1e-50, d>=1", all(Fr(2 ** (d + 2), 409600 ** (10 * d)) < Fr(1, 10 ** 50) for d in range(1, 50))))
    # survival at the initial levels: 1 - 2w - 5/p... >= 1/2 at w <= 1/25
    out.append(("1 - 2/25 >= 1/2 and (1/(0.96-0.5))^2 <= 9", 1 - Fr(2, 25) >= Fr(1, 2) and (1 / (Fr(96, 100) - Fr(1, 2))) ** 2 <= 9))
    # lambda_i range: 0.96 - 2s/b = 0.96 - 1/5 = 0.76
    out.append(("lambda_s = 24/25 - 1/5 = 19/25 = 0.76", Fr(24, 25) - Fr(1, 5) == Fr(76, 100)))
    out.append(("0.96p - p/2 = 0.46p ; 0.76-0.1 = 0.66; 0.46 > 1/3", Fr(96, 100) - Fr(1, 2) == Fr(46, 100) and Fr(76, 100) - Fr(1, 10) == Fr(66, 100)))
    # falling factorial fraction (7s)_(2s)/b^(2s) >= (1/2)^(2s), b=10s
    out.append(("(7s)_(2s)/(10s)^(2s) >= 4^(-s), s in 1..60", all(
        Fr(eval('*'.join(str(7 * s - i) for i in range(2 * s))), (10 * s) ** (2 * s)) >= Fr(1, 4 ** s) for s in range(1, 60))))
    for name, val in out:
        print(f"  [{'ok' if val else 'FAIL'}] {name}")


if __name__ == "__main__":
    rng = random.Random(212)
    print("Part 1: identities")
    for (p, Q, ms) in ((3, 10, (1, 2)), (3, 20, (1, 2, 3)), (3, 30, (1, 2, 4)), (7, 10, (1, 2, 3)), (3, 40, (1, 3, 5))):
        print(f"  ({p},{Q}) m in {ms}: mismatches {part1(p, Q, ms)}")
    for (p, Q, s, m) in ((5, 6, 3, 1), (7, 10, 7, 2), (11, 10, 11, 3), (13, 10, 13, 4), (101, 10, 101, 7)):
        print(f"  modes ({p},{Q},s={s},m={m}): failures {part1_modes(p, Q, s, m, 4000, rng)}")
    print("Part 2: joint counts (small splits; formulas only)")
    for (p, Q, w) in ((3, 20, Fr(1, 5)), (3, 30, Fr(1, 5)), (7, 10, Fr(1, 5)), (7, 10, Fr(2, 5)), (3, 40, Fr(1, 5))):
        part2(p, Q, w, (0, 1, 2, 3))
    print("Part 3: exact constants")
    part3()
    print("MARK-END")
