"""Referee A, PR 30: own exact/small tests (written from the mathematics; no contributed code used).
A: G's line transition (8) and the 72-multiplicity of I+, exact big-integer powering.
B: G's mean-square line estimate (9) for random restricted U, all (v,w), small b incl. 6 | b.
C: exact DFS count of restricted collision-free low parts (2s digits distinct, all in U) vs the independent model.
D: §2 differencing identity and |F_a| in [Y-1, Y+1], small exact instance.
E: §3 product formula c_e(alpha) and the telescoped low block, exact small instance.
"""
import cmath, math, random, sys
from fractions import Fraction as Fr
random.seed(20261215)
TAU = 2 * math.pi
ex = lambda t: cmath.exp(1j * TAU * t)

def digit(x, b, i):
    return (x // b ** i) % b

# ---------- A ----------
def testA():
    worst = 0
    for b in (7, 12, 30, 37, 60, 64, 210):
        for trial in range(30):
            k = random.randint(2, 7)
            a = b - 1 + b * b * random.randrange(b ** (k - 2)) if k > 2 else b - 1
            C2, C3 = a * a // b ** k, a ** 3 // b ** k
            c2, c3 = C2 % b, C3 % b
            Iplus = {}
            for d in range(b):
                a2 = a + d * b ** k
                A, B = digit(a2 * a2, b, k), digit(a2 ** 3, b, k)
                assert A == (c2 - 2 * d) % b and B == (c3 + 3 * d) % b, (b, k, d)
                # inverse on the line
                assert (A + B - c2 - c3) % b == d
                assert (3 * A + 2 * B) % b == (3 * c2 + 2 * c3) % b
                n2, n3 = digit(a2 * a2, b, k + 1), digit(a2 ** 3, b, k + 1)
                I = (3 * n2 + 2 * n3) % b
                Iplus[I] = Iplus.get(I, 0) + 1
            worst = max(worst, max(Iplus.values()))
            assert max(Iplus.values()) <= 72
    print("A: transition (8) exact; max multiplicity of I+ observed", worst, "(bound 72)")

# ---------- B ----------
def testB():
    worst_ratio = 0
    for b in (12, 18, 25, 30):
        for trial in range(3):
            u = random.choice((0.3, 0.5, 0.8))
            U = [1 if random.random() < u else 0 for _ in range(b)]
            uu = sum(U) / b
            Uh = [sum(U[v] * ex(z * v / b) for v in range(b)) / b for z in range(b)]
            eps = max(abs(Uh[z]) for z in range(1, b))
            # points of line I: (A,B) with 3A+2B=I
            lines = [[] for _ in range(b)]
            for A in range(b):
                for B in range(b):
                    lines[(3 * A + 2 * B) % b].append((A, B))
            assert all(len(l) == b for l in lines)
            for v in range(b):
                for w in range(b):
                    tot = 0
                    for I in range(b):
                        R = sum((U[A] * U[B] - uu * uu) * ex((v * A + w * B) / b) for A, B in lines[I]) / b
                        tot += abs(R) ** 2
                    ms = tot / b
                    if eps > 0:
                        worst_ratio = max(worst_ratio, ms / eps ** 2)
                    assert ms <= 5 * eps ** 2 + 1e-9, (b, v, w, ms, eps)
    print("B: (9) holds in all cases; max of mean-square / eps^2 =", round(worst_ratio, 4), "(bound 5)")

# ---------- C ----------
def testC():
    for b, s, u in ((30, 6, 0.8), (30, 6, 0.6), (40, 6, 0.8), (50, 5, 0.7)):
        # U: random blocks of length 3 with probability u, then forced to contain the 4 starting labels
        U = set()
        for st in range(0, b, 3):
            if random.random() < u:
                U.update(range(st, min(b, st + 3)))
        U.update((1, b - 2, b - 1, 2))
        start = {1, b - 2, b - 1, 2}
        count = 0
        nodes = 0
        def dfs(a, k, used):
            nonlocal count, nodes
            nodes += 1
            if k == s:
                count += 1
                return
            for d in range(b):
                a2 = a + d * b ** k
                A, B = digit(a2 * a2, b, k), digit(a2 ** 3, b, k)
                if A != B and A in U and B in U and A not in used and B not in used:
                    dfs(a2, k + 1, used | {A, B})
        dfs(b - 1, 2, frozenset(start))
        Usz = len(U)
        model = 1.0
        for k in range(2, s):
            avail = Usz - 2 * k
            model *= avail * (avail - 1) / b  # expected valid digits in the independent model
        print(f"C: b={b} s={s} |U|={Usz}: exact count {count}, independent model {model:.1f}, ratio {count/model:.3f}")

# ---------- D ----------
def testD():
    b, s, T = 7, 1, 2
    m = s + T
    S, X, P, Q = b ** s, b ** T, b ** m, b - 1
    H = 3
    Y = Fr(X, Q)
    a2, a3 = Fr(random.randrange(b ** (2 * m - T)), b ** (2 * m - T)), Fr(random.randrange(b ** (3 * m - T)), b ** (3 * m - T))
    f = lambda n: float((a2 * n * n + a3 * n ** 3) % 1)
    for r in range(Q):
        lhs = 0
        for a in range(S):
            Fa = [H * P + a + S * x for x in range(X) if (H * P + a + S * x - r) % Q == 0]
            assert Y - 1 <= len(Fa) <= Y + 1
            lhs += abs(sum(ex(f(n)) for n in Fa)) ** 2
        rhs = 0
        allr = [n for n in range(H * P, (H + 1) * P) if (n - r) % Q == 0]
        for h in range(-int(Y) - 1, int(Y) + 2):
            st = h * S * Q
            for n in allr:
                if H * P <= n + st < (H + 1) * P:
                    rhs += ex(f(n + st) - f(n))
        assert abs(lhs - rhs) < 1e-6, (r, lhs, rhs)
    print("D: differencing identity and |F_a| bounds exact for b=7, s=1, T=2, all residues r")

# ---------- E ----------
def testE():
    b, w, m = 5, 4, 2
    allowed = [list(range(b)) if i < m else random.sample(range(b), random.randint(1, b)) for i in range(w)]
    G = [y for y in range(b ** w) if all(digit(y, b, i) in allowed[i] for i in range(w))]
    worst = 0
    for h in range(b ** w):
        al = Fr(h, b ** w)
        direct = sum(ex(-float(al * y % 1)) for y in G) / b ** w
        prod = 1
        for i in range(w):
            prod *= sum(ex(-float(al * d * b ** i % 1)) for d in allowed[i]) / b
        worst = max(worst, abs(direct - prod))
        low = sum(ex(-float(al * y % 1)) for y in range(b ** m)) / b ** m
        lowp = 1
        for i in range(m):
            lowp *= sum(ex(-float(al * d * b ** i % 1)) for d in range(b)) / b
        assert abs(low - lowp) < 1e-9
        if al != 0:
            dist = min(al, 1 - al)
            assert abs(low) <= 1 / (2 * b ** m * float(dist)) + 1e-12
    print("E: product expansion max discrepancy", worst, "; telescoped low block and 1/(2P||alpha||) bound hold")

for t in sys.argv[1:]:
    {"A": testA, "B": testB, "C": testC, "D": testD, "E": testE}[t]()
