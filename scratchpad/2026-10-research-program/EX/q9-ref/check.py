"""Referee checks for EX/Q-WEYL.md (Theorems B, C, Corollary C', Proposition D refinement).
Pure Python, exact integer phases. Run: python3 -I check.py > check.out"""
import cmath, math, random

random.seed(20261223)
TWO_PI = 2 * math.pi


def vp(n, p):
    if n == 0:
        return 10 ** 9
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def ssum(p, sig, a, q0, r0, U, Y):
    """Sigma over n in [U, U+Y), n = r0 mod q0, of e(a n^3 / p^sig); also N_k, Z, count."""
    q = p ** sig
    k = -(-sig // 3)
    d = 1 if p == 3 else 0
    # e*: least e >= 0 with sig - 3e <= 1 + 2d
    es = 0
    while sig - 3 * es > 1 + 2 * d:
        es += 1
    n0 = U + ((r0 - U) % q0)
    re = im = 0.0
    N = Z = cnt = 0
    for n in range(n0, U + Y, q0):
        cnt += 1
        x = (a * pow(n, 3, q)) % q
        re += math.cos(TWO_PI * x / q)
        im += math.sin(TWO_PI * x / q)
        v = vp(n, p)
        if v >= k:
            N += 1
        elif v >= es:
            Z += 1
    return complex(re, im), N, Z, cnt, q, k, es, d


def theoremB(p, sig, a, q0, r0, U, Y):
    S, N, Z, cnt, q, k, es, d = ssum(p, sig, a, q0, r0, U, Y)
    mp = 4 if p == 2 else 2
    main = 1.55 * mp * math.sqrt(p * q) * (1 + math.log(q))
    rB = abs(S - N) / (main + Z)
    zb = p ** ((1 + 2 * d) / 3) * Y / (q0 * q ** (1 / 3)) + 1
    cons = 3 * p * Y / (q0 * q ** (1 / 3)) + 2 + 6.2 * math.sqrt(p * q) * (1 + math.log(q))
    out = dict(rB0=(abs(S - N) / main if Z == 0 else 0.0), rB=rB, zok=(Z <= zb + 1e-9), z0ok=True, rcons=abs(S) / cons, rC=None,
               rerr=abs(S - N) / (math.sqrt(p * q) * (1 + math.log(q))))
    if p >= 5 and sig % 3 != 1 and Z != 0:
        out['z0ok'] = False
    if p >= 5 and sig % 3 == 0:
        out['rC'] = abs(S - N) / (2.2 * math.sqrt(p * q) * (1 + math.log(q)))
    return out


def part_A():
    print("== A: Theorem B / C on random progressions (exact phases) ==")
    primes = [2, 3, 5, 7, 11, 13]
    worst = dict(rB0=(0, None), rB=(0, None), rcons=(0, None), rC=(0, None), rerr=(0, None))
    nC = 0
    bad = []
    n_inst = 0
    for it in range(300):
        p = random.choice(primes)
        maxsig = int(40 / math.log2(p))
        sig = random.randint(1, maxsig)
        q = p ** sig
        while True:
            q0 = random.randint(1, 40)
            if q0 % p:
                break
        r0 = random.randrange(q0)
        a = random.randrange(1, q)
        while a % p == 0:
            a = random.randrange(1, q)
        Y = int(math.exp(random.uniform(math.log(5), math.log(20000))))
        U = random.choice([0, random.randrange(-q, q + 1), random.randrange(0, 10 ** 12)])
        o = theoremB(p, sig, a, q0, r0, U, Y)
        n_inst += 1
        if not o['zok'] or not o['z0ok']:
            bad.append((p, sig, a, q0, r0, U, Y, o))
        inst = (p, sig, q0, U, Y)
        for key in ('rB0', 'rB', 'rcons', 'rerr'):
            if o[key] > worst[key][0]:
                worst[key] = (o[key], inst)
        if o['rC'] is not None:
            nC += 1
            if o['rC'] > worst['rC'][0]:
                worst['rC'] = (o['rC'], inst)
    print("instances:", n_inst, " of which Theorem C applicable:", nC)
    for key, (v, inst) in worst.items():
        print(f"max {key} = {v:.4f} at (p, sigma, q0, U, Y) = {inst}")
    print("Z-bound or Z=0 violations:", len(bad))


def part_A2():
    print("== A2: adversarial: all units a, full and partial lengths, small q ==")
    worst = (0, None)
    for p, smax in ((2, 10), (3, 7), (5, 5), (7, 4)):
        for sig in range(1, smax + 1):
            q = p ** sig
            for Y in sorted(set([max(1, q // 7), q // 2 + 1, q, 3 * q + 5])):
                if Y > 30000:
                    continue
                for a in range(1, min(q, 22)):
                    if a % p == 0:
                        continue
                    for U in (0, 1, q // 3):
                        o = theoremB(p, sig, a, 1, 0, U, Y)
                        if o['rB'] > worst[0]:
                            worst = (o['rB'], (p, sig, a, U, Y))
    print(f"max |Sigma - N_k|/(Theorem B bound) = {worst[0]:.4f} at (p, sigma, a, U, Y) = {worst[1]}")


def part_B():
    print("== B: main term N_(sigma/3) of Theorem C, long progressions ==")
    for p, sig, q0, Y, U in ((5, 6, 24, 1_000_000, 0), (7, 6, 6, 600_000, 12345),
                             (5, 9, 24, 1_000_000, 0), (11, 3, 10, 200_000, 77),
                             (13, 3, 12, 200_000, 5)):
        q = p ** sig
        for a in (1, 2):
            S, N, Z, cnt, q, k, es, d = ssum(p, sig, a, q0, 7 % q0, U, Y)
            print(f"p={p} sigma={sig} q0={q0} Y={Y} a={a}: E={S.real/cnt:+.5f}{S.imag/cnt:+.5f}i  "
                  f"N_k/|P|={N/cnt:.5f}  q^(-1/3)={q**(-1/3):.5f}  |S-N|/sqrt(q)={abs(S-N)/math.sqrt(q):.3f}  "
                  f"q^(5/6)/|P|={q**(5/6)/cnt:.3f}")


def digits_len(x, b):
    n = 0
    while x:
        x //= b
        n += 1
    return n


def legal_interval(b):
    L = -(-b // 5)
    lo, hi = b ** (L - 1), b ** L
    ns = [n for n in (lo, hi - 1)]
    # find the interval of n in [lo, hi) with len(n^2)+len(n^3) == b by binary search on the
    # nondecreasing function f(n) = len(n^2)+len(n^3)
    def first_geq(t):
        a_, c_ = lo, hi
        while a_ < c_:
            m = (a_ + c_) // 2
            if digits_len(m * m, b) + digits_len(m ** 3, b) >= t:
                c_ = m
            else:
                a_ = m + 1
        return a_
    return L, first_geq(b), first_geq(b + 1)


def part_C():
    print("== C: Corollary C' at small computable bases (illustration only) ==")
    for b, p, r in ((7, 7, 1), (13, 13, 1), (25, 5, 2)):
        L, s, t = legal_interval(b)
        sig = 3 * (-(-(r * L + 1) // 3))
        q = p ** sig
        assert b ** L < q <= b ** (2 * L)
        res = []
        for r0 in (0, (b - 1) // 2):
            S, N, Z, cnt, _, k, _, _ = ssum(p, sig, 1, b - 1, r0, s, t - s)
            res.append((r0, cnt, abs(S) / cnt, N / cnt))
        print(f"b={b} L={L} I_b=[{s},{t}) |I_b|={t-s} sigma={sig} q^(-1/3)={q**(-1/3):.5f} "
              f"q^(5/6)/|P|~{q**(5/6)/((t-s)/(b-1)):.2f}")
        for r0, cnt, e, nn in res:
            print(f"   class {r0}: |P|={cnt} |E|={e:.5f} N/|P|={nn:.5f}")


def part_D():
    print("== D: band transform vanishes on unit h' when the top band factor is trivial ==")
    b, L = 5, 3
    B = b ** L
    worst_unit = 0.0
    worst_level = {}
    for trial in range(20):
        # S inside [0, L-1): top position s = L-1 trivial
        S = [s for s in range(L - 1) if random.random() < 0.7]
        cs = {s: random.randrange(1, b) for s in S}
        def G(v):
            z = 1
            for s in S:
                d = (v // b ** s) % b
                z *= cmath.exp(2j * math.pi * cs[s] * d * d / b)
            return z
        vals = [G(v) for v in range(B)]
        for h in range(1, B):
            Gh = sum(vals[v] * cmath.exp(-2j * math.pi * h * v / B) for v in range(B)) / B
            if h % b != 0:
                worst_unit = max(worst_unit, abs(Gh))
    print(f"max |G^(h')| over h' not divisible by b, 20 random S inside [0, L-1), b=5, L=3: {worst_unit:.2e}")


if __name__ == "__main__":
    part_A()
    part_A2()
    part_B()
    part_C()
    part_D()
