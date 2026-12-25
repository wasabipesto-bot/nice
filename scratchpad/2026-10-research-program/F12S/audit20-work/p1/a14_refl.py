# Auditor's tests of R1 refl_int41, R2 three_centres14, R3 two_centres14 on exact instances (Fractions), with the
# real constant c0 chosen ADVERSARIALLY: the left phase of one pair is put inside the no-collision interval, so that
# the statement has to be saved by another pair. A test instance satisfies every hypothesis of the frozen statement
# except hcinj; the statement then says some two positions in [lo, hi] have equal labels, and we look for that pair
# among the positions of the text's proof.
import random, math
from fractions import Fraction as Fr

def cdiv(a, b): return (a + b - 1) // b
def E41(m): return cdiv(84 * m, 1000)
Dint = {1: 12, 8: 3, 3: 2}
rnd = random.Random(1414)
stats = {}
def bump(k, v=1): stats[k] = stats.get(k, 0) + v

def label(m, F):           # digit m (F/m) = floor((m+1) * fract(F/m))
    u = F / m
    return math.floor((m + 1) * (u - math.floor(u)))
def Fq(m, X, c1, eta, c0, k):
    return Fr(X * k * (k - 1), 2) + c1 * k + Fr(eta * X * k, m) + c0
def beta_frac(m, F):
    v = Fr(m + 1, m) * F
    return v - math.floor(v)

def centre(m, d, D, t, H, q, W, eta, lo):
    """the least centre z >= lo + 2qD... of t(2z-1) + 2(eta H + qW) = 0 mod M; returns (z, step M/4)"""
    M = m // (d * D)
    # 2t z = t - 2(eta H + q W) (mod M); gcd(2t, M) = 4
    rhs = (t - 2 * (eta * H + q * W)) % M
    assert rhs % 4 == 0
    M4 = M // 4
    z0 = (rhs // 4) * pow((t // 2) % M4, -1, M4) % M4
    return z0, M4

def adversarial_c0(m, X, c1, eta, k, delta_sign, eps):
    """c0 with fract(beta F(k)) = 1 - eps/2 (delta > 0) or eps/2 (delta < 0): inside the no-collision interval"""
    v = beta_frac(m, Fq(m, X, c1, eta, 0, k))
    target = (1 - eps / 2) if delta_sign > 0 else eps / 2
    s = (target - v) % 1
    return s / Fr(m + 1, m)

def make_Z(m, q, t, need3, rng):
    """an odd H and Z with q Z = m H + t (Z odd; 3 not dividing Z if need3), solved directly"""
    g = math.gcd(m, q)
    if t % g: return None
    n = q // g
    H0 = (-(t // g)) * pow((m // g) % n, -1, n) % n if n > 1 else 0
    for _ in range(2000):
        H = H0 + n * rng.randrange(-10 ** 6, 10 ** 6)
        if H % 2 == 1 and (m * H + t) % q == 0:
            Z = (m * H + t) // q
            if Z % 2 == 1 and (not need3 or Z % 3 != 0):
                return H, Z
    return None

def fix_q(q, need3):   # q = 2 mod 4 and (if need3) 3 does not divide q, at most the given q
    while q >= 2 and (q % 4 != 2 or (need3 and q % 3 == 0)): q -= 1
    return q
def fix_t(t, need3):   # t = 2 mod 4 and (if need3) 3 does not divide t, |t| at most the given |t|
    s = 1 if t > 0 else -1; a = abs(t)
    while a >= 2 and (a % 4 != 2 or (need3 and a % 3 == 0)): a -= 1
    return s * a

def test_R2(i_list):
    for i in i_list:
        m = 3 * 2 ** i; E = E41(m)
        for d in (1, 8):
            D = Dint[d]; P = m // (4 * d * D)
            qmax = (E - 6 - 3 * P) // (2 * D); qmax -= qmax % 2
            tmax = (m * m - 1) // (12 * (m + 1) * d * D); tmax -= (tmax - 2) % 4
            for q in sorted({fix_q(v, True) for v in (2, 10, qmax // 2, qmax)} | {4, 12}):
                if q < 2: continue
                for t in sorted({fix_t(v, True) for v in (2, -2, 10, -10, tmax, -tmax, tmax // 3)}):
                    if abs(t) < 2: continue
                    got = make_Z(m, q, t, True, rnd)
                    if got is None: bump("R2 no Z"); continue
                    H, Z = got
                    X = d * Z
                    assert 12 * (m + 1) * d * D * abs(t) < m * m and 3 * P + 2 * q * D + 6 <= E
                    lo = rnd.choice([-E, 2, rnd.randrange(-10 ** 9, 10 ** 9)]); hi = lo + E - 7
                    z0, step = centre(m, d, D, t, H, q, 0, 1, lo)
                    assert step == P
                    z = lo + q * D + ((z0 - (lo + q * D)) % P)
                    pairs = [(z + s * P - q * D, z + s * P + q * D) for s in range(3)]
                    assert all(lo <= a and b <= hi for a, b in pairs)
                    eps = Fr(2 * (m + 1) * d * D * abs(t), m * m)
                    for which in range(4):
                        if which < 3:
                            c0 = adversarial_c0(m, X, 0, 1, pairs[which][0], 1 if t > 0 else -1, eps)
                        else:
                            c0 = Fr(rnd.randrange(10 ** 12), rnd.randrange(1, 10 ** 6))
                        coll = [label(m, Fq(m, X, 0, 1, c0, a)) == label(m, Fq(m, X, 0, 1, c0, b)) for a, b in pairs]
                        bump("R2 instances")
                        if which < 3 and not coll[which]: bump("R2 targeted pair made non-colliding")
                        if not any(coll): bump("R2 FAIL"); print("R2 FAIL", i, d, q, t, Z, c0)
                        # control: centres shifted by one (not solutions of (2)) need not collide
                        sh = [(a + 1, b + 1) for a, b in pairs]
                        if not any(label(m, Fq(m, X, 0, 1, c0, a)) == label(m, Fq(m, X, 0, 1, c0, b)) for a, b in sh):
                            bump("R2 control: shifted centres without a collision")

def test_R3(i_list):
    for i in i_list:
        m = 3 * 2 ** i; E = E41(m); P = m // 24; D = 2
        qmax = (E - 6 - 2 * P) // 4; qmax -= qmax % 2
        for q in sorted({2, 4, 6, 12, fix_q(qmax // 2, False), fix_q(qmax, False), qmax}):
            for t in sorted({fix_t(v, False) for v in (2, -2, 6, 2306, -2306, 2314, 10 ** 5, -(10 ** 5), m // 192, m // 100)}):
                got = make_Z(m, q, t, False, rnd)
                if got is None: bump("R3 no Z"); continue
                H, Z = got
                X = 3 * Z
                assert 2 * P + 4 * q + 6 <= E
                # the conclusion as a property of Z: the odd H' nearest to 2Z/m
                Hp = round(Fr(2 * Z - m, 2 * m)) * 2 + 1
                tp = 2 * Z - m * Hp
                assert tp % 4 == 2 and abs(tp) <= m
                concl = m * abs(tp) < 192 * (m + 1) * abs(t)
                lo = rnd.choice([-E, 2, rnd.randrange(-10 ** 9, 10 ** 9)]); hi = lo + E - 7
                z0, step = centre(m, 3, D, t, H, q, 0, 1, lo)
                assert step == P
                z = lo + q * D + ((z0 - (lo + q * D)) % P)
                pairs = [(z + s * P - q * D, z + s * P + q * D) for s in range(2)]
                assert all(lo <= a and b <= hi for a, b in pairs)
                eps = Fr(2 * (m + 1) * 3 * D * abs(t), m * m)
                for which in range(3):
                    c0 = adversarial_c0(m, X, 0, 1, pairs[which][0], 1 if t > 0 else -1, eps) if which < 2 else \
                        Fr(rnd.randrange(10 ** 12), rnd.randrange(1, 10 ** 6))
                    coll = [label(m, Fq(m, X, 0, 1, c0, a)) == label(m, Fq(m, X, 0, 1, c0, b)) for a, b in pairs]
                    bump("R3 instances")
                    if concl: bump("R3 conclusion holds (no claim on collisions)"); continue
                    if not any(coll): bump("R3 FAIL"); print("R3 FAIL", i, q, t, Z, c0)
                    else: bump("R3 conclusion false and a collision found")

def test_R1():
    # every (i, d) from the smallest exponent at which some instance satisfies hsize and hroom, and i = 23, 30
    for d in (1, 8, 3):
        D = Dint[d]; done = 0
        for i in range(5, 31):
            m = 3 * 2 ** i; E = E41(m); M = m // (d * D)
            qmax = (E - 6 - M // 4) // (4 * D); qmax -= qmax % 2
            if qmax < 2: continue
            tmax = (10 * m) // (71 * d * 2 * D * D)
            tmax -= (tmax - 2) % 4
            if tmax < 2: continue
            if done == 0: print("R1: smallest exponent with an instance for d=%d: i=%d" % (d, i))
            done += 1
            if done > 3 and i not in (23, 30): continue
            for q in sorted({2, 4, 6, fix_q(qmax, False), qmax}):
                if q < 2: continue
                tq = (10 * m) // (71 * d * q * D * D); tq -= (tq - 2) % 4
                for t in sorted({2, -2, 6, -6, tq, -tq, fix_t(tq, True), -fix_t(tq, True)}):
                    if tq < 2 or t % 4 != 2: continue
                    if not (71 * d * abs(t) * q * D * D <= 10 * m and M // 4 + 4 * q * D + 6 <= E): continue
                    got = make_Z(m, q, t, False, rnd)
                    if got is None: bump("R1 no Z"); continue
                    H, Z = got
                    X = d * Z
                    for eta in (1, -1):
                        W = rnd.randrange(-50, 50); c1 = d * W
                        lo = rnd.choice([-E, 2, rnd.randrange(-10 ** 6, 10 ** 6)]); hi = lo + E - 7
                        z0, step = centre(m, d, D, t, H, q, W, eta, lo)
                        z = lo + 2 * q * D + ((z0 - (lo + 2 * q * D)) % step)
                        pairs = [(z - j * q * D, z + j * q * D) for j in (1, 2)]
                        assert all(lo <= a and b <= hi for a, b in pairs), (i, d, q)
                        eps = Fr(2 * (m + 1) * d * D * abs(t), m * m)
                        for which in range(3):
                            sgn = 1 if eta * t > 0 else -1
                            c0 = adversarial_c0(m, X, c1, eta, pairs[which][0], sgn, eps * (which + 1)) if which < 2 else \
                                Fr(rnd.randrange(10 ** 12), rnd.randrange(1, 10 ** 6))
                            coll = [label(m, Fq(m, X, c1, eta, c0, a)) == label(m, Fq(m, X, c1, eta, c0, b)) for a, b in pairs]
                            bump("R1 instances")
                            if which < 2 and not coll[which]: bump("R1 targeted pair made non-colliding")
                            if not any(coll): bump("R1 FAIL"); print("R1 FAIL", i, d, q, t, eta, Z, c0)

test_R1()
test_R2([23, 24, 31, 57])
test_R3([23, 24, 31, 57])
for k in sorted(stats): print("%-55s %d" % (k, stats[k]))
print("FAILS:", stats.get("R1 FAIL", 0) + stats.get("R2 FAIL", 0) + stats.get("R3 FAIL", 0))
