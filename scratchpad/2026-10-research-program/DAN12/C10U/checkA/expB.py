# Product formula (Lemma 2.1), expansions (Lemma 7.2), inversion (Lemma 7.3) at toy size
import cmath, random, math
from itertools import product
random.seed(1)

def e(x):
    return cmath.exp(2j * math.pi * x)

def digits(N, b, w):
    return [(N // b ** i) % b for i in range(w)]

def phi1(t, b):
    return sum(e(-d * t) for d in range(b)) / b

def U(N, x, b):
    # prob N uniform digits sum to x
    dist = {0: 1.0}
    for _ in range(N):
        nd = {}
        for k, v in dist.items():
            for d in range(b):
                nd[k + d] = nd.get(k + d, 0) + v / b
        dist = nd
    return dist.get(x, 0.0)

maxerr = 0.0
# Lemma 2.1 with random f_i
for b in (3, 4, 6, 10):
    for w in (2, 3):
        fs = [[complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(b)] for _ in range(w)]
        def Ff(N):
            p = 1
            for i, dg in enumerate(digits(N, b, w)):
                p *= fs[i][dg]
            return p
        for h in range(b ** w):
            direct = sum(Ff(N) * e(-h * N / b ** w) for N in range(b ** w)) / b ** w
            alpha = h / b ** w
            prod_ = 1
            for i in range(w):
                prod_ *= sum(fs[i][dg] * e(-dg * b ** i * alpha) for dg in range(b)) / b
            maxerr = max(maxerr, abs(direct - prod_))
print('Lemma 2.1 max err', maxerr)

def run(P, b, w, D, I):
    Mp = w - 2 * D
    vals = [P(n) for n in I]
    assert all(0 <= v < b ** w for v in vals)
    edge = [i for i in range(w) if i < D or i >= w - D]
    mid = [i for i in range(D, w - D)]
    def sP(v):
        return sum(digits(v, b, w))
    def sedge(v):
        dg = digits(v, b, w)
        return sum(dg[i] for i in edge)
    Z = [sum(e(h * v / b ** w) for v in vals) / len(vals) for h in range(b ** w)]
    err = 0.0
    for _ in range(4):
        th = random.random()
        chi = sum(e(th * sP(v)) for v in vals) / len(vals)
        exp_ = 0
        for h in range(b ** w):
            a = h / b ** w
            Fh = 1
            for i in range(w):
                Fh *= phi1(b ** i * a - th, b)
            exp_ += Fh * Z[h]
        err = max(err, abs(chi - exp_))
        for J in range(b - 1):
            xJ = J / (b - 1)
            muJ = phi1(xJ - th, b)
            chiJ = muJ ** Mp * sum(e((th - xJ) * sedge(v)) * e(J * v / (b - 1)) for v in vals) / len(vals)
            expJ = 0
            for h in range(b ** w):
                a = h / b ** w
                Fh = 1
                for i in edge:
                    Fh *= phi1(b ** i * a - th, b)
                for i in mid:
                    Fh *= muJ * phi1(b ** i * a - xJ, b)
                expJ += Fh * Z[h]
            err = max(err, abs(chiJ - expJ))
    # Lemma 7.3: integral of chi_mod e(-theta s) via equispaced quadrature (trig polynomial)
    Kq = (b - 1) * w * 2 + 8
    smax = (b - 1) * w
    err3 = 0.0
    for s in range(-2, smax + 3):
        tot = 0
        for k in range(Kq):
            th = k / Kq
            cm = 0
            for J in range(b - 1):
                xJ = J / (b - 1)
                muJ = phi1(xJ - th, b)
                cm += muJ ** Mp * sum(e((th - xJ) * sedge(v)) * e(J * v / (b - 1)) for v in vals) / len(vals)
            tot += cm * e(-th * s)
        tot /= Kq
        rhs = (b - 1) * sum((1 if (v - s) % (b - 1) == 0 else 0) * U(Mp, s - sedge(v), b) for v in vals) / len(vals)
        err3 = max(err3, abs(tot - rhs))
    return err, err3

for (P, name) in ((lambda n: n * n + n + 1, 'n^2+n+1'), (lambda n: 2 * n ** 3 - n + 3, '2n^3-n+3')):
    for b in (5, 6):
        w = 5
        I = [n for n in range(0, 40) if 0 <= P(n) < b ** w][:12]
        print(name, 'b', b, 'w', w, 'D', 1, 'errs (7.2, 7.3):', run(P, b, w, 1, I))
