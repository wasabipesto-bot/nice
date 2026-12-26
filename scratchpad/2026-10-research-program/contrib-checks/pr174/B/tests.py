# Exact tests of the intermediate statements of PR 174, written from the mathematics (not from check.py).
# Each test prints: name, cases, failures, mutant failures (a mutant must fail somewhere to show the test can fail).
import sys, random
from fractions import Fraction as Fr
from math import gcd, isqrt
random.seed(174)

def omega(n):
    c, p, w = n, 2, 0
    while p * p <= c:
        if c % p == 0:
            w += 1
            while c % p == 0: c //= p
        p += 1
    return w + (1 if c > 1 else 0)

def primes_of(n):
    c, p, out = n, 2, []
    while p * p <= c:
        if c % p == 0:
            out.append(p)
            while c % p == 0: c //= p
        p += 1
    if c > 1: out.append(c)
    return out

def frac1(q):  # fractional part of a Fraction
    return q - (q.numerator // q.denominator)

def dist1(q):  # distance to nearest integer
    f = frac1(q)
    return min(f, 1 - f)

def report(name, cases, fails, mfails):
    print(f"{name}: cases={cases} failures={fails} mutant_failures={mfails}", flush=True)

# T1, section 2: for one column y/B = u/t (lowest terms), N = b t^2, J(x) = t^2x^3+3tux^2+3u^2x.
# Claim: for a fixed target of J mod N and a fixed profile d (part of gcd((tx+u)^3, b) on primes not dividing t),
# the number of classes x mod N is at most 3^w(b) d^(2/3).  Mutant: 3^w replaced by 1.
def T1(cases_bs):
    cases = fails = mf = 0
    for b, s in cases_bs:
        B = b ** s; w = omega(b); pb = primes_of(b)
        for t in [t for t in range(1, B + 1) if B % t == 0]:
            N = b * t * t
            if N > 200000: continue
            for u in range(t):
                if gcd(u, t) != 1: continue
                cnt = {}
                for x in range(N):
                    J = (t*t*x**3 + 3*t*u*x*x + 3*u*u*x) % N
                    c = (t*x + u) ** 3; d = 1
                    for p in pb:
                        if t % p == 0: continue
                        k = 0; bb = b
                        while bb % p == 0: bb //= p; k += 1
                        v = 0; cc = c
                        while cc % p == 0 and v < k: cc //= p; v += 1
                        d *= p ** v
                    cnt[(J, d)] = cnt.get((J, d), 0) + 1
                for (J, d), c in cnt.items():
                    cases += 1
                    if c ** 3 > 27 ** w * d * d: fails += 1        # c <= 3^w d^(2/3), exact in integers
                    if c ** 3 > d * d: mf += 1
    report("T1 sec2 classes per (target, profile) <= 3^w d^(2/3)", cases, fails, mf)

# T2, identity (4): s = 1, t | b, frac(P(r+b(k0+j)) - P(r+b k0)) = frac(3 j u (2 r t + u)/t^2). Mutant: 2rt - u.
def T2(bmax):
    cases = fails = mf = 0
    for b in range(2, bmax + 1):
        for t in [t for t in range(1, b + 1) if b % t == 0]:
            for u in range(t):
                if gcd(u, t) != 1: continue
                for _ in range(6):
                    r = random.randrange(b); k0 = random.randrange(1, b); j = random.randrange(1, b)
                    P = lambda x: (x + Fr(u, t)) ** 3 / b
                    lhs = frac1(P(r + b*(k0 + j)) - P(r + b*k0))
                    cases += 1
                    if lhs != frac1(Fr(3*j*u*(2*r*t + u), t*t)): fails += 1
                    if lhs != frac1(Fr(3*j*u*(2*r*t - u), t*t)): mf += 1
    report("T2 identity (4)", cases, fails, mf)

# T3, section 6: s = 1, gap d; I_y(x) = P_y(x+d) - P_y(x); I_y(x) - I_y(x*) - 6 d (x - x*) y / b^2 independent of y.
# Mutant: 3 d instead of 6 d.
def T3(n):
    cases = fails = mf = 0
    for _ in range(n):
        b = random.randrange(2, 200); d = random.randrange(1, b*b); x = random.randrange(b, b*b); xs = random.randrange(b, b*b)
        P = lambda X, y: (X + Fr(y, b)) ** 3 / b
        I = lambda X, y: P(X + d, y) - P(X, y)
        vals = set(); vm = set()
        for y in random.sample(range(b), min(b, 4)):
            diff = I(x, y) - I(xs, y)
            vals.add(diff - Fr(6*d*(x - xs)*y, b*b)); vm.add(diff - Fr(3*d*(x - xs)*y, b*b))
        cases += 1
        if len(vals) != 1: fails += 1
        if len(vm) != 1: mf += 1
    report("T3 sec6 slope 6d(x-x*)/b^2", cases, fails, mf)

# T4, section 7 integer steps: (a) b | D u^3  =>  t^3 <= b^2 D, t = b/gcd(b,u).  Mutant: t^2 <= b D.
# (b) 3 D z u^2 / b^2 not an integer => its distance to Z is >= 1/t^2.  Mutant: >= 1/t.
def T4(bmax):
    ca = fa = ma = cb = fb = mb = 0
    for b in range(2, bmax + 1):
        for u in range(1, 2*b):
            t = b // gcd(b, u)
            for D in range(1, 13):
                if (D * u**3) % b == 0:
                    ca += 1
                    if t**3 > b*b*D: fa += 1
                    if t*t > b*D: ma += 1
            if b <= 120:
                for D in (1, 2, 3, 5, 6):
                    for z in range(1, b):
                        q = Fr(3*D*z*u*u, b*b)
                        if q.denominator != 1:
                            cb += 1
                            if dist1(q) < Fr(1, t*t): fb += 1
                            if dist1(q) < Fr(1, t): mb += 1
    report("T4a b|Du^3 => t^3 <= b^2 D", ca, fa, ma)
    report("T4b nonzero => >= 1/t^2", cb, fb, mb)

# T5, interpolation lemma: D = prod_{i<k}(j_k - j_i) makes D * L_i integral (all coefficients), l = 1..3.
# Mutant: D = product of consecutive differences only.
def polymul(a, c):
    out = [Fr(0)] * (len(a) + len(c) - 1)
    for i, x in enumerate(a):
        for k, y in enumerate(c): out[i+k] += x * y
    return out
def T5(n):
    cases = fails = mf = 0
    for _ in range(n):
        l = random.randrange(1, 4)
        js = sorted(random.sample(range(0, 60), l + 1))
        D = 1
        for i in range(l + 1):
            for k in range(i + 1, l + 1): D *= js[k] - js[i]
        Dm = 1
        for i in range(l): Dm *= js[i+1] - js[i]
        for i in range(l + 1):
            poly = [Fr(1)]
            for k in range(l + 1):
                if k != i: poly = polymul(poly, [Fr(-js[k], js[i] - js[k]), Fr(1, js[i] - js[k])])
            cases += 1
            if any((D * c).denominator != 1 for c in poly): fails += 1
            if any((Dm * c).denominator != 1 for c in poly): mf += 1
    report("T5 Vandermonde makes D*L_i integral", cases, fails, mf)

# T6, section 3 selector: Y offsets u_y = 3(y-y0)/G; greedy with coefficients in [1, 4^w]: sum c_y u_y coprime to q.
# Mutant: coefficients in [1, 1] (all ones).
def T6(n):
    cases = fails = mf = 0
    bases = [6, 12, 30, 60, 210, 2310, 30030, 7, 10, 36, 100]
    for _ in range(n):
        b = random.choice(bases); s = random.randrange(1, 3); B = b ** s; w = omega(b)
        ny = random.randrange(2, 7)
        Y = sorted(set(random.randrange(B) for _ in range(ny)))
        if len(Y) < 2: continue
        y0 = Y[0]; G = b*B
        for y in Y: G = gcd(G, 3*(y - y0))
        q = b*B // G
        if q == 1: continue
        us = [3*(y - y0)//G for y in Y[1:]]
        ps = primes_of(q)
        wit = []
        for p in ps:
            idx = max(i for i, x in enumerate(us) if x % p != 0)  # last index that is a unit at p
            wit.append((idx, p))
        coeff = {}; tot = 0; ok = True
        for i in sorted(set(i for i, _ in wit)):
            mine = [p for (k, p) in wit if k == i]
            c = None
            for cand in range(1, 4**w + 1):
                if all((tot + cand*us[i]) % p != 0 for p in mine): c = cand; break
            if c is None: ok = False; break
            coeff[i] = c; tot += c*us[i]
        cases += 1
        if not ok or gcd(tot, q) != 1: fails += 1
        if gcd(sum(us[i] for i in set(i for i, _ in wit)), q) != 1: mf += 1
    report("T6 selector weights <= 4^w give unit combination", cases, fails, mf)

# T7, cited lemma (172 sec2) at 174's use: a fixed value mod Q of y^2 + beta y has at most 2V/sqrt(Q) + 2^w(Q)
# points in an interval of length V.  Mutant: 2V/sqrt(Q) alone.
def T7(Qmax):
    cases = fails = mf = 0
    for Q in range(2, Qmax + 1):
        wq = omega(Q)
        for beta in range(0, Q, max(1, Q // 7)):
            vals = [(y*y + beta*y) % Q for y in range(4*Q)]
            for V in (Q // 3 + 1, Q, 3*Q):
                for st in (0, Q // 2):
                    cnt = {}
                    for y in range(st, st + V): cnt[vals[y]] = cnt.get(vals[y], 0) + 1
                    c = max(cnt.values()); cases += 1
                    if c > 2*V/Q**0.5 + 2**wq + 1e-9: fails += 1
                    if c > 2*V/Q**0.5 + 1e-9: mf += 1
    report("T7 quadratic fixed value count", cases, fails, mf)

if __name__ == "__main__":
    T1([(b, 1) for b in range(2, 41)] + [(b, 2) for b in range(2, 7)])
    T2(40); T3(400); T4(1500); T5(400); T6(3000); T7(300)
