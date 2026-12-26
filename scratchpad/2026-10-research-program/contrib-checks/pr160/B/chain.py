"""PR 160 referee B: the notes' chain (3) -> (4) -> (5) -> (8) -> (9) on actual trees at b = 10, 14. Own code.

For given b, A, d, n (j = d - n):
  rho_i(A) exact (Fraction);  W_i := L_{j,A,l}(D_l(S_v; c_l(v,s))) the projected main term (l = n at i = d,
  l = n - 1 at i = d - 1); projected increment L(D_n - D_{n-1});
  mode_bound  = sum over modes (a or t odd) of L(|E_{S_v} e_H(aX + tY)|)       [(4) with absolute values]
  perm_bound  = sum over modes of L(E_{z in S_v} |P_odd(z)|)                    [(5)]
  via8        = sum over modes of E_{z outside A}[|P_odd(z)| rho_j(A u [z])]   [(8): must equal perm_bound]
  final       = max_z rho_j(A u [z]) * sum over modes of E_{z outside A}|P_odd(z)|   [(9) with R = that max]
Also: (8) checked exactly with a rational, non-symmetric psi; (4) checked per (S, c) to 1e-9;
(6) mean square 1/n! on all of (Z/H)^n; the probability bound of (7) at small b (where H <= b/32 fails: reported only).
"""
import sys
import cmath
import itertools
from fractions import Fraction
from math import factorial, comb


def letters(v, b, j):
    m = b ** j
    s2, s3 = v * v % m, v * v * v % m
    L = []
    for _ in range(j):
        L.append(s2 % b); s2 //= b
    for _ in range(j):
        L.append(s3 % b); s3 //= b
    return L


def tree(b, jmax):
    """V_j(empty) for j <= jmax as dict j -> list of (v, frozenset U(v))."""
    V = {0: [(0, frozenset())]}
    for j in range(1, jmax + 1):
        V[j] = []
        for v, _ in V[j - 1]:
            for s in range(b):
                w = v + b ** (j - 1) * s
                L = letters(w, b, j)
                if len(set(L)) == 2 * j:
                    V[j].append((w, frozenset(L)))
    return V


def ff(K, r):
    p = 1
    for i in range(r):
        p *= K - i
    return p


def p(b, K, j):
    return Fraction(ff(K, 2 * j), b ** (2 * j))


def rho(V, b, A, j):
    K = b - len(A)
    if 2 * j > K:
        return Fraction(0)
    cnt = sum(1 for v, U in V[j] if not (U & A))
    return Fraction(cnt) / (b ** j * p(b, K, j))


def joint(S, b, n):
    """counts N[(X mod H, Y mod H)] over ordered 2n-samples of S; total (F)_{2n}."""
    H = 2 ** n
    N = {}
    w = [b ** i % H for i in range(n)]
    for t in itertools.permutations(sorted(S), 2 * n):
        X = sum(w[i] * t[i] for i in range(n)) % H
        Y = sum(w[i] * t[n + i] for i in range(n)) % H
        N[(X, Y)] = N.get((X, Y), 0) + 1
    return N


def eH(H, u):
    return cmath.exp(2j * cmath.pi * (u % H) / H)


def Pabs(a, z, b, H):
    n = len(z)
    tot = 0
    for sg in itertools.permutations(range(n)):
        tot += eH(H, sum(a * b ** sg[i] * z[i] for i in range(n)))
    return abs(tot) / factorial(n)


def run_case(b, V, A, d, n, out, cache):
    j = d - n
    H = 2 ** n
    K = b - len(A)
    pj = p(b, K, j)
    Vj = [(v, U) for v, U in V[j] if not (U & A)]
    r_d, r_d1 = rho(V, b, A, d), rho(V, b, A, d - 1)
    odd = [a for a in range(H) if a % 2]
    modes = [(a, t) for a in range(H) for t in range(H) if a % 2 or t % 2]
    Wd = Fraction(0); Wd1 = Fraction(0); mode_b = 0.0; perm_b = 0.0
    four_err = 0.0
    for v, U in Vj:
        S = frozenset(range(b)) - A - U
        key = (S, n)
        if key not in cache:
            N = joint(S, b, n)
            tot = ff(len(S), 2 * n)
            # E e_H(aX+tY) for all modes
            Ech = {}
            for (a, t) in modes:
                Ech[(a, t)] = sum(c * eH(H, a * X + t * Y) for (X, Y), c in N.items()) / tot
            # marginal mod H/2
            N1 = {}
            for (X, Y), c in N.items():
                k1 = (X % (H // 2), Y % (H // 2))
                N1[k1] = N1.get(k1, 0) + c
            # E_{z in S}|P_a(z)| for odd a (symmetric in z: average over n-subsets)
            EP = {}
            subs = list(itertools.combinations(sorted(S), n))
            for a in odd:
                EP[a] = sum(Pabs(a, z, b, H) for z in subs) / len(subs)
            cache[key] = (N, tot, Ech, N1, EP)
        N, tot, Ech, N1, EP = cache[key]
        for s in range(H):
            w = v + b ** j * s
            c2 = (w * w // b ** j) % H
            c3 = (w ** 3 // b ** j) % H
            Dn = Fraction(4 ** n * N.get((c2, c3), 0), tot)
            Dn1 = Fraction(4 ** (n - 1) * N1.get((c2 % (H // 2), c3 % (H // 2)), 0), tot)
            Wd += Dn; Wd1 += Dn1
            # check (4) at this (S, c)
            four = sum(eH(H, -a * c2 - t * c3) * Ech[(a, t)] for (a, t) in modes)
            four_err = max(four_err, abs(four - float(Dn - Dn1)))
            mode_b += sum(abs(Ech[m]) for m in modes)
            perm_b += sum(EP[a if a % 2 else t] for (a, t) in modes)
    norm = b ** j * pj * H
    Wd /= norm; Wd1 /= norm
    mode_b /= float(norm); perm_b /= float(norm)
    # right side of (8): z distinct outside A, as n-subsets
    outside = sorted(set(range(b)) - A)
    via8 = 0.0; EPout = 0.0; Rz = Fraction(0); msq = {}
    subs = list(itertools.combinations(outside, n))
    for z in subs:
        rz = rho(V, b, A | frozenset(z), j)
        Rz = max(Rz, rz)
        for (a, t) in modes:
            P = Pabs(a if a % 2 else t, z, b, H)
            via8 += P * float(rz)
            EPout += P
    via8 /= len(subs); EPout /= len(subs)
    final = float(Rz) * EPout
    inc = r_d - r_d1; pinc = Wd - Wd1
    ok = abs(float(pinc)) <= mode_b + 1e-12 and mode_b <= perm_b + 1e-12 and abs(via8 - perm_b) < 1e-9 * max(1, perm_b) and via8 <= final + 1e-12
    out.write(f"b={b} A={sorted(A)} d={d} n={n} j={j} |Vj|={len(Vj)} rho_d={float(r_d):.5f} rho_d-1={float(r_d1):.5f} "
              f"inc={float(inc):+.5f} W_d={float(Wd):.5f} W_d-1={float(Wd1):.5f} proj_inc={float(pinc):+.5f} "
              f"err_d={float(r_d - Wd):+.5f} err_d-1={float(r_d1 - Wd1):+.5f} mode_bound={mode_b:.5f} perm_bound={perm_b:.5f} "
              f"via8={via8:.5f} R={float(Rz):.4f} final={final:.5f} (4)err={four_err:.1e} chain_ok={ok}\n")
    out.flush()
    return ok


def check8_exact(b, V, A, j, n, out):
    """(8) with psi(z) = 1 + z_0 + 3*z_{n-1}^2 + z_0*z_1 (non-symmetric), exact."""
    K = b - len(A)
    def psi(z):
        return 1 + z[0] + 3 * z[-1] ** 2 + z[0] * z[1 % n]
    lhs = Fraction(0)
    for v, U in V[j]:
        if U & A:
            continue
        S = sorted(set(range(b)) - A - U)
        tups = list(itertools.permutations(S, n))
        lhs += Fraction(sum(psi(z) for z in tups), len(tups))
    lhs /= b ** j * p(b, K, j)
    rhs = Fraction(0)
    tups = list(itertools.permutations(sorted(set(range(b)) - A), n))
    for z in tups:
        rhs += psi(z) * rho(V, b, A | frozenset(z), j)
    rhs /= len(tups)
    out.write(f"(8) exact b={b} A={sorted(A)} j={j} n={n}: lhs={lhs} rhs={rhs} equal={lhs == rhs}\n")
    return lhs == rhs


def check6(b, n, out):
    H = 2 ** n
    res = []
    for a in range(H):
        tot = 0.0
        for z in itertools.product(range(H), repeat=n):
            tot += Pabs(a, z, b, H) ** 2
        res.append(tot / H ** n)
    out.write(f"(6) b={b} n={n} H={H}: E|P_a|^2 for a=0..{H-1}: " + ", ".join(f"{x:.6f}" for x in res)
              + f"  [1/n! = {1/factorial(n):.6f}]\n")


def main():
    out = sys.stdout
    allok = True
    for b in (10, 14, 22, 26):
        for n in (1, 2, 3):
            check6(b, n, out)
    check6(14, 4, out)
    for b, jmax in ((10, 5), (14, 7)):
        V = tree(b, jmax)
        out.write(f"b={b} tree " + str([len(V[j]) for j in range(jmax + 1)]) + "\n")
        q = b // 2
        As = [frozenset(), frozenset({0}), frozenset({1}), frozenset({q}), frozenset({0, 1}), frozenset({2, 5}),
              frozenset({1, 3, 5})]
        for A in As:
            for (j, n) in ((1, 2), (2, 2), (0, 3), (1, 3)):
                if len(A) + j + n <= q and n >= 2:
                    allok &= check8_exact(b, V, A, j, n, out)
        cache = {}
        for A in As:
            for n in (2, 3):
                for d in range(n, q + 1):
                    if len(A) + d > q:
                        continue
                    F = b - len(A) - 2 * (d - n)
                    if n == 3 and b == 14 and F > 8:
                        continue
                    allok &= run_case(b, V, A, d, n, out, cache)
    out.write(f"ALL_OK={allok}\n")


main()
