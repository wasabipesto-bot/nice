"""Lemmas P, S, C, E from the definitions (psi and D computed as b^(k+1) x^3 mod m^3, no normal form used).
For each base b = 1 mod 4 in [lo, hi) with M >= 400, each family digit with t = +-1, each divisor D of M
(all of them, also D > sqrt(M)/8), walls S (sampled in [-M, M]):
  S1: q-equality as digit statement: F(k1)/m - F(k2)/m = 2te/(Mm) mod 1, tested as psi(k1) - psi(k2) = t*lambda(e) mod 1
      (psi exact), for e = e0 + 2Dw, w = 0..5 and e = E;
  S2: the sweep identity psi(k2(e)) - psi(k2(e0)) = t[(e^2-4e)-(e0^2-4e0)]/(4M) - t(e-e0)/(4M^2) mod 1;
  P : Lemma P's implication (condition => equal digits);
  C : collision at e0 or E (E = least e0+2Dw with G >= M), and whether Lemma E's hypotheses hold;
  NEG: the sweep identity with step D instead of 2D (e = e0 + D), to see the 2D is needed.
Usage: exp_walls.py lo hi [walls_per]"""
import sys, os, math, time, random
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import family

lo, hi = int(sys.argv[1]), int(sys.argv[2])
WPER = int(sys.argv[3]) if len(sys.argv) > 3 else 6
random.seed(lo * 7919 + hi)
t0 = time.time()
cnt = dict(walls=0, S1=0, S2=0, P=0, C_small=0, C_large=0, NEGtests=0)
fail = dict(S1=0, S2=0, P=0, C_small=0, C_large=0, NEGfail=0, Ebound=0, Gbound=0, star=0)
examples = []


def divisors(n):
    ds = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            ds.append(i)
            if i * i != n:
                ds.append(n // i)
        i += 1
    return sorted(ds)


for b in range(lo, hi):
    if b % 4 != 1:
        continue
    m = b - 1; M = m // 4
    if M < 400:
        continue
    m3 = m ** 3
    fam = [f for f in family(b) if abs(f[2]) == 1]
    if not fam:
        continue
    Ds = divisors(M)
    rt = math.sqrt(M) / 8
    for (x, r, t, p) in fam:
        X = x ** 3

        def psi(k):
            return Fr(pow(b, k + 1, m3) * X % m3, m3)

        def dig(k):
            return b * (pow(b, k, m3) * X % m3) // m3

        for D in Ds:
            mod = M // D
            s0 = (1 - t * p) % mod
            # walls in [-M, M]: s0 + j*mod; restrict to even if D even
            cands = []
            step = mod if not (D % 2 == 0 and mod % 2 == 1) else 2 * mod
            base = s0
            if D % 2 == 0:
                if mod % 2 == 0 and s0 % 2 == 1:
                    continue  # no walls
                if mod % 2 == 1 and s0 % 2 == 1:
                    base = s0 + mod
            nwalls = (2 * M) // step + 1
            js = random.sample(range(-nwalls // 2 - 1, nwalls // 2 + 1), min(WPER, nwalls + 2))
            for j in js:
                S = base + j * step
                cnt['walls'] += 1
                e0 = D if (D % 2 == 0 or S % 2 == 1) else 2 * D
                assert (S - e0) % 2 == 0 and e0 % D == 0
                # E of Lemma E
                w = 1
                while True:
                    E = e0 + 2 * D * w
                    G = (E - e0) * (E + e0 - 4)
                    if G >= M:
                        break
                    w += 1
                if not (M <= G < M + 4 * D * E):
                    fail['Gbound'] += 1
                if not (E <= math.sqrt(M) + 4 * D + 1):
                    fail['Ebound'] += 1
                es = [e0 + 2 * D * w for w in range(6)] + [E]
                p0 = psi((S - e0) // 2)
                for e in es:
                    k1, k2 = (S + e) // 2, (S - e) // 2
                    lam = Fr(e * (4 * M + 1), 2 * M * M)
                    # S1
                    cnt['S1'] += 1
                    dlt = psi(k1) - psi(k2) - t * lam
                    if dlt.denominator != 1:
                        fail['S1'] += 1
                    # S2
                    cnt['S2'] += 1
                    pe = psi(k2)
                    rhs = t * Fr((e * e - 4 * e) - (e0 * e0 - 4 * e0), 4 * M) - t * Fr(e - e0, 4 * M * M)
                    if (pe - p0 - rhs).denominator != 1:
                        fail['S2'] += 1
                        if len(examples) < 10:
                            examples.append(("S2", b, x, t, p, D, S, e0, e))
                    # P
                    cond = (pe < 1 - lam) if t == 1 else (pe >= lam)
                    if cond:
                        cnt['P'] += 1
                        if dig(k1) != dig(k2):
                            fail['P'] += 1
                            examples.append(("P", b, x, D, S, e))
                # C
                coll = dig((S + e0) // 2) == dig((S - e0) // 2) or dig((S + E) // 2) == dig((S - E) // 2)
                small = D <= rt
                theta = t * (Fr(G, 4 * M) - Fr(E - e0, 4 * M * M))
                th = theta - math.floor(theta)
                nrm = min(th, 1 - th)
                lamE = Fr(E * (4 * M + 1), 2 * M * M)
                if small:
                    cnt['C_small'] += 1
                    if nrm < lamE:
                        fail['star'] += 1
                    if not coll:
                        fail['C_small'] += 1
                        examples.append(("C", b, x, D, S, e0, E))
                else:
                    cnt['C_large'] += 1
                    if not coll:
                        fail['C_large'] += 1
                    # Lemma C itself (not E) holds whenever ||Theta|| >= lambda(E): check that implication
                    if nrm >= lamE and not coll:
                        examples.append(("C-implication", b, x, D, S, e0, E))
                # NEG: step D (only meaningful when D even, e = e0 + D has e = S mod 2)
                if D % 2 == 0:
                    e = e0 + D
                    cnt['NEGtests'] += 1
                    pe = psi((S - e) // 2)
                    rhs = t * Fr((e * e - 4 * e) - (e0 * e0 - 4 * e0), 4 * M) - t * Fr(e - e0, 4 * M * M)
                    if (pe - p0 - rhs).denominator != 1:
                        fail['NEGfail'] += 1
print("bases [%d,%d) counts %s" % (lo, hi, cnt))
print("failures %s  (C_large and NEGfail are not lemma failures: outside Lemma E's hypothesis / wrong step)" % fail)
print("examples", examples[:10])
print("time %.1fs" % (time.time() - t0))
