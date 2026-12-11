import cmath, math
from fractions import Fraction as F

def e(x):
    return cmath.exp(2j * math.pi * x)

def digits(N, b, w):
    return [(N // b**i) % b for i in range(w)]

def phi1(t, b):
    return sum(e(-d * t) for d in range(b)) / b

def Ucounts(b, N):
    c = [1]
    for _ in range(N):
        out = [0] * (len(c) + b - 1)
        for i, v in enumerate(c):
            for d in range(b):
                out[i + d] += v
        c = out
    return [F(v, b**N) for v in c]

def run(b, w, D, P, I):
    vals = [P(n) for n in I]
    assert all(0 <= v < b**w for v in vals)
    Mp = w - 2 * D
    edge = list(range(D)) + list(range(w - D, w))
    mid = list(range(D, w - D))
    UM = Ucounts(b, Mp)
    def Um(x):
        return UM[x] if 0 <= x < len(UM) else F(0)
    def chiJ(th, J):
        xJ = J / (b - 1)
        mu = phi1(xJ - th, b)
        tot = 0
        for v in vals:
            dg = digits(v, b, w)
            se = sum(dg[i] for i in edge)
            tot += e((th - xJ) * se) * e(J * v / (b - 1))
        return mu**Mp * tot / len(vals)
    def chi(th):
        return sum(e(th * sum(digits(v, b, w))) for v in vals) / len(vals)
    K = (b - 1) * w + 60
    smax = (b - 1) * w
    worst = 0
    worst_true = 0
    for s in range(0, smax + 1):
        lhs = 0
        tru = 0
        for k in range(K):
            th = k / K
            lhs += sum(chiJ(th, J) for J in range(b - 1)) * e(-th * s)
            tru += chi(th) * e(-th * s)
        lhs /= K; tru /= K
        rhs = F(0)
        cnt = 0
        for v in vals:
            if (v - s) % (b - 1) == 0:
                se = sum(digits(v, b, w)[i] for i in edge)
                rhs += Um(s - se)
            if sum(digits(v, b, w)) == s:
                cnt += 1
        rhs = (b - 1) * rhs / len(vals)
        worst = max(worst, abs(lhs - float(rhs)))
        worst_true = max(worst_true, abs(tru - cnt / len(vals)))
    # Lemma 7.2 expansions at a few theta
    worst_exp = 0
    for th in (0.123, 0.377, 0.71):
        Zs = []
        for h in range(b**w):
            Zs.append(sum(e(h * v / b**w) for v in vals) / len(vals))
        S = 0
        SJ = [0] * (b - 1)
        for h in range(b**w):
            al = h / b**w
            pr = 1
            for i in range(w):
                pr *= phi1(b**i * al - th, b)
            S += pr * Zs[h]
            for J in range(b - 1):
                xJ = J / (b - 1)
                muJ = phi1(xJ - th, b)
                q = 1
                for i in range(w):
                    q *= phi1(b**i * al - th, b) if i in edge else muJ * phi1(b**i * al - xJ, b)
                SJ[J] += q * Zs[h]
        worst_exp = max(worst_exp, abs(S - chi(th)), max(abs(SJ[J] - chiJ(th, J)) for J in range(b - 1)))
    print(f"b={b} w={w} D={D} M={len(vals)}: inversion err {worst:.2e}, true-prob err {worst_true:.2e}, expansion err {worst_exp:.2e}")

run(5, 5, 1, lambda n: n * n + n + 1, range(0, 40))
run(6, 4, 1, lambda n: n**3 + 2 * n, range(0, 10))
run(7, 4, 1, lambda n: 2 * n**3 - n + 3, range(1, 9))
run(4, 6, 2, lambda n: 3 * n * n + 2, range(0, 30))
