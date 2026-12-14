# C6M check2 (independent checker, 2026-12-14). Standard library only. Written from PROOF.md sec. 1 definitions,
# not from c6m_lib.py.  Usage: python3 mine.py k [k ...]
#   For each k: builds n_k as a big integer, checks n in I_b (n < b^L and len(n^2)+len(n^3) = b), computes the
#   exact D (all digits), the clean-position union |S0 u C0| from TRUE digits, compares the checker's own digit
#   formulas with true digits on and beyond the clean ranges, and measures the lemma quantities.
import sys, math, time, random


def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x:
        hi *= 2
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** e <= x:
            lo = m
        else:
            hi = m
    return lo


def par(k):
    b = 1 << k; p = b - 1
    L = (b + 3) // 5; E = L - 3
    h = -((-7 * p) // 30) + 4          # ceil(7p/30) + 4
    d = p // 10 - 4
    M = E - 3 * h + 3 * d
    i2, i3, i4, i8, i9 = (pow(x, -1, p) for x in (2, 3, 4, 8, 9))
    A = (-3 * h * h * i2 + 3 * h * i2 - i8) % p
    B = (-3 * d * d * i2 - 3 * d * i2 - i8) % p
    C = (6 * h * d + 3 * h * E + E * (E - 1) * i2 + (M + 1) ** 2 * i4) % p
    J = (C + B - 2 * A - 2) * i9 % p
    T = ((B - A - 1) * i3 - J) % p
    K = (3 * J + A) % p
    U = iroot(b, 5) if k % 4 == 1 else iroot(b * b, 5)
    H = h + p * J + p * p * U
    tau = d + p * T
    return dict(k=k, b=b, p=p, L=L, E=E, h=h, d=d, M=M, A=A, B=B, C=C, J=J, T=T, K=K, U=U, H=H, tau=tau)


def nk(P):
    bE = P['b'] ** P['E']
    return P['H'] * bE + (bE - 1) // P['p'] + P['tau']


def digits(x, k):
    s = bin(x)[2:]
    pad = (-len(s)) % k
    s = '0' * pad + s
    n = len(s) // k
    return [int(s[len(s) - (i + 1) * k: len(s) - i * k], 2) for i in range(n)]   # lowest first


def my_formulas(P):
    """Checker's own derivation (CHECK.md sec. 3): dict string -> (positions func, digit list on clean range)."""
    p, h, d, E, M, J, T = (P[x] for x in 'p h d E M J T'.split())
    out = {}
    out['sqtop'] = [(2 * E - 1 - r, 2 * h + r) for r in range(E - 7)]
    out['sqbot'] = [(E - 1 - r, 2 * d + E - r) for r in range(E - 7)]
    N = (-3 * J + 3 * T + 3 * h * E + E * (E - 1) // 2 + 6 * h * d) % p
    c1, c2, c3 = [], [], []
    for r in range(E - 11):
        y = (3 * J + 3 * h * h + 3 * h * r + r * (r - 1) // 2) % p; z = 3 * h + r
        c1.append((3 * E - 1 - r, y + (y + z >= p), y, z))
        y = (N - 1 + M * r - r * (r - 1)) % p; z = p + M - 2 * r - 1      # u = p-2: carry iff y+z >= p-1
        c2.append((2 * E - 1 - r, y + (y + z >= p - 1), y, z + 1))
        s = r - E
        y = (3 * d * d - 3 * T - 3 * d * s + s * (s - 1) // 2 - 1) % p; z = p + s - 3 * d
        c3.append((E - 1 - r, y + (y + z >= p), y, z))
    out['c1'], out['c2'], out['c3'] = c1, c2, c3
    return out


def lam(p):
    return sum(1 / math.sin(math.pi * a / p) for a in range(1, p)) / p


def run(k):
    t0 = time.time()
    P = par(k); b, p, E, L = P['b'], P['p'], P['E'], P['L']
    print(f'=== k = {k}: p = {p}, q = {(p - 1) // 30 if k % 4 == 1 else (p - 7) // 30}, L = {L}, E = {E}, h = {P["h"]}, '
          f'd = {P["d"]}, M = {P["M"]}, U = {P["U"]}, J = {P["J"]}, T = {P["T"]}')
    n = nk(P)
    assert n % 1 == 0
    n2, n3 = n * n, n * n * n
    D2, D3 = digits(n2, k), digits(n3, k)
    assert D2[-1] != 0 and D3[-1] != 0
    inI = (n < b ** L) and (len(D2) + len(D3) == b)
    print(f'n < b^L: {n < b ** L}; len(n^2), len(n^3) = {len(D2)}, {len(D3)}; sum = b: {len(D2) + len(D3) == b}; in I_b: {inI}')
    Dex = len(set(D2) | set(D3))
    print(f'D exact = {Dex}; 3b/4 = {3 * b // 4}; 4D >= 3b: {4 * Dex >= 3 * b}; D/b = {Dex / b:.6f}')
    F = my_formulas(P)
    mism = {}
    for key, lst in F.items():
        D = D2 if key.startswith('sq') else D3
        mism[key] = sum(1 for t in lst if D[t[0]] != t[1])
    print('formula mismatches on clean ranges (square r<=E-8, cube r<=E-12):', mism)
    # how far beyond the clean range do the formulas stay right (extend r with same formulas)
    ext = {}
    for key in ('sqtop', 'sqbot'):
        for r in range(E - 7, E):
            pos, dig = (2 * E - 1 - r, 2 * P['h'] + r) if key == 'sqtop' else (E - 1 - r, 2 * P['d'] + E - r)
            if D2[pos] != dig:
                ext[key] = r; break
        else:
            ext[key] = None
    print('first r beyond clean range where the square formula fails:', ext)
    S0 = set(D2[t[0]] for t in F['sqtop'] + F['sqbot'])
    C0 = set(D3[t[0]] for t in F['c1'] + F['c2'] + F['c3'])
    print(f'|S0| (true digits, clean) = {len(S0)} (2(E-7) = {2 * (E - 7)}); |S0 u C0| (true) = {len(S0 | C0)}; '
          f'4|S0uC0| >= 3b: {4 * len(S0 | C0) >= 3 * b}')
    ys = [t[2] for key in ('c1', 'c2', 'c3') for t in F[key]]
    print(f'pre-carry repeats: {len(ys) - len(set(ys))} of {len(ys)}')
    # lemma quantities
    lp = lam(p)
    R = E - 11
    S0p = S0 | set(x - 1 for x in S0)
    print(f'lambda_p = {lp:.5f}; |S0\'| = {len(S0p)}')
    bnd6 = 2 * lp * (lp + R / p) * math.sqrt(p)
    for key in ('c1', 'c2', 'c3'):
        cnt = sum(1 for t in F[key] if t[2] in S0p)
        main = R * len(S0p) / p
        print(f'  P-lemma 6.1 {key}: #y in S0\' = {cnt}, main {main:.2f}, dev {cnt - main:+.2f}, bound {bnd6:.1f}, '
              f'dev/bound {abs(cnt - main) / bnd6:.2e}, dev/sqrt p {(cnt - main) / math.sqrt(p):+.3f}')
    # N_ij exact
    pos = {}
    for i, key in enumerate(('c1', 'c2', 'c3'), 1):
        for r, t in enumerate(F[key]):
            pos[t[2]] = (i, r, int(t[2] + t[3] >= p))
    Nij = {}
    for i, key in enumerate(('c1', 'c2', 'c3'), 1):
        for t in F[key]:
            y, z = t[2], t[3]
            if y + z >= p and y + 1 not in S0 and y + 1 in pos:
                j, s, cj = pos[y + 1]
                if cj == 0:
                    Nij[(i, j)] = Nij.get((i, j), 0) + 1
    # Omega directly
    zet = {1: [t[3] for t in F['c1']], 2: [t[3] for t in F['c2']], 3: [t[3] for t in F['c3']]}
    Sstar = set(p - x for x in S0)
    tot = 0; maxdev = 0
    for i in (1, 2, 3):
        for j in (1, 2, 3):
            zi = sorted(zet[i]); zj = sorted(zet[j])
            import bisect
            Om = 0
            for v in range(1, p):
                if v in Sstar:
                    continue
                a = len(zi) - bisect.bisect_right(zi, v)
                c = bisect.bisect_left(zj, v)
                Om += a * c
            main = Om * (p - (1 if i == j else (-1 if {i, j} in ({1, 2}, {2, 3}) else 1))) / p ** 3
            # Legendre (a_i a_j / p): a = (1/2, -1, 1/2), p = 7 mod 8: (2/p)=1, (-1/p)=-1
            got = Nij.get((i, j), 0)
            tot += got
            maxdev = max(maxdev, abs(got - main))
            print(f'  N({i},{j}) = {got}, main |Omega|#Q/p^3 = {main:.3f}, |Omega| = {Om}')
    print(f'  sum N = {tot}; max |N - main| / sqrt p = {maxdev / math.sqrt(p):.4f}; '
          f'(8/1125) p = {8 * p / 1125:.2f}')
    # identity check
    Ptot = sum(1 for key in ('c1', 'c2', 'c3') for t in F[key] if t[1] not in S0)
    print(f'  identity |C0 \\ S0| = sum P - sum N: {len(C0 - S0)} = {Ptot} - {tot}: {len(C0 - S0) == Ptot - tot}')
    print(f'secs {time.time() - t0:.1f}')
    return P


if __name__ == '__main__':
    for k in map(int, sys.argv[1:]):
        run(k)
        sys.stdout.flush()
