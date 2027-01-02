"""PR 352 referee A, points (f) and (g): true arc-count errors and mode sums for x_j = b((A+j)/b)^q,
q = 3/2 or 2/3, integer b, A = tn/td rational. floor(x * 2^K) is computed exactly by integer square and
cube roots; integer phases are detected exactly; every arc endpoint used is dyadic with at most 3 bits,
so the comparisons fract(x - a) < l are exact. Exponential sums in double precision (diagnostic).
Usage: python3 count.py f MINB MAXB   |   python3 count.py g"""
import sys, time
from fractions import Fraction as Fr
from math import isqrt, cos, sin, pi, sqrt, ceil

K = 96
SC = 1 << K
MASK = SC - 1

def icbrt(N):
    if N < 2:
        return N
    x = int(float(N) ** (1 / 3) * (1 + 1e-9)) + 2
    while True:
        y = (2 * x + N // (x * x)) // 3
        if y >= x:
            break
        x = y
    while x * x * x > N:
        x -= 1
    while (x + 1) ** 3 <= N:
        x += 1
    return x

def point(q, b, tn, td):
    """x = b (t/b)^q, t = tn/td > 0: returns (floor(x*2^K), x is an integer)."""
    if q == "3/2":          # x^2 = tn^3 / (td^3 b)
        num, den = tn**3, td**3 * b
        F = isqrt((num << (2 * K)) // den)
        ex = False
        if num % den == 0:
            Q = num // den; m = isqrt(Q); ex = m * m == Q
        return F, ex
    num, den = b * tn * tn, td * td   # x^3 = b tn^2 / td^2
    F = icbrt((num << (3 * K)) // den)
    ex = False
    if num % den == 0:
        Q = num // den; m = icbrt(Q); ex = m**3 == Q
    return F, ex

def pts(q, b, A, n):
    tn0, td = A.numerator, A.denominator
    return [point(q, b, tn0 + j * td, td) for j in range(n)]

def sup_all_arcs(us, n):
    """sup over every Arc test (free endpoint values) of |count - l n| = max d - min d + 1,
    d_i = i - n u_i on the sorted u (ties: the formula takes first/last of a tie group automatically).
    u known as floor(u 2^K): certified within 2n/2^K."""
    if n == 0:
        return 0.0
    us = sorted(us)
    dmax = max((i + 1) * SC - n * u for i, u in enumerate(us))
    dmin = min((i + 1) * SC - n * u for i, u in enumerate(us))
    return (dmax - dmin) / SC + 1

def expsums(fr, hs):
    out = {}
    for h in hs:
        c = s = 0.0
        for u in fr:
            ang = 2 * pi * ((h * u) & MASK) / SC
            c += cos(ang); s += sin(ang)
        out[h] = sqrt(c * c + s * s)
    return out

def windows(b):
    def rng(lo, hi):
        k0 = ceil(lo * b); k1 = ceil(hi * b)
        return Fr(k0), max(k1 - k0, 0)
    A0 = Fr(-(-b // 8)); n0 = b - int(A0) + 1
    A1 = Fr(b, 8) + Fr(1, 2); n1 = int(b - A1) + 1
    W = [("full", "3/2", A0, n0), ("full", "2/3", A0, n0), ("nonintA", "3/2", A1, n1), ("nonintA", "2/3", A1, n1)]
    W.append(("fastL:t^2,g=u^(3/2)", "3/2") + rng(Fr(1, 4), Fr(4, 9)))
    W.append(("fastR:t^3,g=u^(2/3)", "2/3") + rng(Fr(8, 27), Fr(199, 200)**3))
    W.append(("slowL:t^3,g=u^(2/3)", "2/3") + rng(Fr(1, 8), Fr(8, 27)))
    W.append(("slowR:t^2,g=u^(3/2)", "3/2") + rng(Fr(4, 9), Fr(199, 200)**2))
    return W

def loss(T):
    return 2 / T + 1 / T**2 + 8 / T

def mode_f(minb, maxb):
    bs = [b for b in (64, 96, 100, 512, 1000, 2048, 4096, 10000, 32768, 65536, 100000, 262144, 1000000, 1048576, 4194304, 10000000)
          if minb <= b <= maxb]
    hs = list(range(1, 17))
    print("# columns: b window q A n | E_all E_[0,1/4) E_(0,1/4) #integer_phases #equal_keys | "
          "B* = min_T(11n/T+700T^3 sqrt b)  sqrt(b) | max_h|S_h|/(350*ceil(sqrt h)*sqrt b)  "
          "max_h|S_h|/(320b sqrt(mu)+9/sqrt(mu))  max_h|S_h|/sqrt(b) | chain T=1..4: loss(T)n+sum_{1<=|k|<=T^2}|S_k| >= E_all")
    for b in bs:
        t0 = time.time()
        for (lab, q, A, n) in windows(b):
            assert A >= Fr(b, 8) and A + max(n - 1, 0) <= b
            if n == 0:
                continue
            P = pts(q, b, A, n)
            fr = [F & MASK for F, _ in P]
            ints = sum(e for _, e in P)
            dup = n - len(set(fr))
            E = sup_all_arcs(fr, n)
            q4 = SC // 4
            half = abs(sum(1 for u in fr if u < q4) - n / 4)
            opn = abs(sum(1 for (F, e) in P if (F & MASK) < q4 and not e) - n / 4)
            S = expsums(fr, hs)
            r1 = max(S[h] / (350 * ceil(sqrt(h)) * sqrt(b)) for h in hs)
            r2 = max(S[h] / (320 * b * sqrt(h / b / 5) + 9 / sqrt(h / b / 5)) for h in hs)
            r3 = max(S[h] / sqrt(b) for h in hs)
            Bs = min(11 * n / T + 700 * T**3 * sqrt(b) for T in range(1, 80))
            chain = all(loss(T) * n + 2 * sum(S[h] for h in range(1, T * T + 1)) >= E for T in range(1, 5))
            print(f"{b} {lab} {q} {A} {n} | {E:.3f} {half:.2f} {opn:.2f} {ints} {dup} | {Bs:.4g} {sqrt(b):.1f} |"
                  f" {r1:.3e} {r2:.3e} {r3:.3f} | {chain}", flush=True)
        print(f"# b={b} done in {time.time()-t0:.1f}s", flush=True)

def mode_g():
    """check.py's grid, own code: 288 mode sums, 768 arc counts, with exact arc counts and float comparison."""
    sums = arcs = 0; worst = 0.0; worst_arc = 0.0; fdiff = 0; ok = True
    for b in (64, 96, 512, 2048):
        for q, qf in (("3/2", 1.5), ("2/3", 2 / 3)):
            for A, n in ((Fr(b // 8), 0), (Fr(b), 1), (Fr(b - 1), 2), (Fr(b // 8), 7 * b // 8 + 1),
                         (Fr(b, 8) + Fr(1, 2), b // 4), (Fr(b // 2), b // 3)):
                assert A >= Fr(b, 8) and A + max(n - 1, 0) <= b, (b, A, n)
                P = pts(q, b, A, n)
                fr = [F & MASK for F, _ in P]
                S = expsums(fr, (1, 4, 9))
                for h in (-9, -4, -1, 1, 4, 9):
                    mu = abs(h) / b / 5
                    rhs = 320 * b * sqrt(mu) + 9 / sqrt(mu)
                    ok &= S[abs(h)] <= rhs and rhs <= 350 * 3 * sqrt(b)
                    worst = max(worst, S[abs(h)] / rhs); sums += 1
                vals = [b * ((float(A) + j) / b) ** qf for j in range(n)]
                for a in (Fr(-1, 2), Fr(0), Fr(7, 8), Fr(9, 8)):
                    fa = (a - (a.numerator // a.denominator)) * SC   # fract(a) * 2^K, integer
                    for l in (Fr(0), Fr(1, 8), Fr(1, 2), Fr(1)):
                        L = l * SC
                        cnt = sum(1 for u in fr if ((u - fa) % SC) < L)
                        fcnt = sum(1 for x in vals if (x - float(a)) % 1 < float(l))
                        fdiff += cnt != fcnt
                        err = abs(cnt - l * n)
                        ok &= err <= Fr(11 * n, 3) + 700 * 27 * sqrt(b)
                        worst_arc = max(worst_arc, float(err) / max(n, 1)); arcs += 1
    print(f"(g) {sums} mode sums, {arcs} arc counts; all inside the check.py inequalities: {ok}")
    print(f"(g) largest |S_h|/(320b sqrt mu + 9/sqrt mu) = {worst:.6f}; largest arc error / n = {worst_arc:.4f}")
    print(f"(g) arc counts where check.py-style floating evaluation differs from the exact count: {fdiff}")
    # the two ties at b = 64
    for q, t in (("3/2", 16), ("2/3", 8)):
        F, e = point(q, 64, t, 1)
        print(f"(g) b=64, q={q}, A+j={t}: x = {F >> K} + {F & MASK}/2^K, integer: {e};"
              f" float value {64*((t/64)**(1.5 if q=='3/2' else 2/3))!r}")

if __name__ == "__main__":
    if sys.argv[1] == "g":
        mode_g()
    else:
        mode_f(int(sys.argv[2]), int(sys.argv[3]))
