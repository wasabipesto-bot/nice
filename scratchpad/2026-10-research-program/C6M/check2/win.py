# C6M check2: test the checker's digit formulas (mine.my_formulas logic, re-implemented per position) against
# TRUE digits of n_k^2, n_k^3 without building n_k^m in full:
#  (a) LOW window: n = H b^E + (b^E-1)/p + tau = H b^E + (1 + b + ... + b^{E-1}) + tau, so n mod b^W = rep_W + tau;
#      the digits 0..W-1 of n^m are those of (rep_W + tau)^m mod b^W (exact integers).
#  (b) TOP window: n_t = H b^G + rep_G = floor(n / b^{E-G}); n^m lies in [n_t^m, (n_t+1)^m) b^{m(E-G)}; every digit
#      position where both ends give the same floor is certified (exact integers).
#  (c) ORACLE: digit_j(n^m) = floor(X / (p^m b^j)) mod b with X = (alpha b^E + beta)^m = sum c_l b^{lE}, computed
#      exactly from X mod (p^m b) above position j and floor(c_{l*} / b^g) below it (proof in CHECK.md sec. 6).
#      The oracle is first validated against full big-integer digits at k = 13, 17 (every position).
# usage: python3 win.py validate 13 17 | python3 win.py k31 W G nrandom
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mine import par, nk, digits
from math import comb


def setup(k):
    P = par(k)
    p = P['p']
    al = 1 + p * P['H']; be = -1 + p * P['tau']
    P['c'] = {m: [comb(m, l) * al ** l * be ** (m - l) for l in range(m + 1)] for m in (2, 3)}
    return P


def oracle(P, m, j):
    p, b, E, k = P['p'], P['b'], P['E'], P['k']
    c = P['c'][m]; pm = p ** m; mod = pm * b
    Z = 0
    for l in range(m + 1):
        if l * E >= j:
            Z = (Z + c[l] * pow(b, l * E - j, mod)) % mod
    R, Qb = Z % pm, Z // pm
    low = [l for l in range(m + 1) if l * E < j]
    F = 0
    if low:
        ls = max(low); g = j - ls * E
        F = c[ls] >> (k * g)
    return (Qb + (R + F) // pm) % b


def formula(P, string, r):
    """checker's digit formulas (CHECK.md sec. 3); returns (position, digit, m)."""
    p, h, d, E, M, J, T = (P[x] for x in 'p h d E M J T'.split())
    if string == 'sqtop':
        return 2 * E - 1 - r, 2 * h + r, 2
    if string == 'sqbot':
        return E - 1 - r, 2 * d + E - r, 2
    if string == 'c1':
        y = (3 * J + 3 * h * h + 3 * h * r + r * (r - 1) // 2) % p; z = 3 * h + r
        return 3 * E - 1 - r, y + (y + z >= p), 3
    if string == 'c2':
        N = (-3 * J + 3 * T + 3 * h * E + E * (E - 1) // 2 + 6 * h * d) % p
        y = (N - 1 + M * r - r * (r - 1)) % p; z = p + M - 2 * r - 1
        return 2 * E - 1 - r, y + (y + z >= p - 1), 3
    s = r - E
    y = (3 * d * d - 3 * T - 3 * d * s + s * (s - 1) // 2 - 1) % p; z = p + s - 3 * d
    return E - 1 - r, y + (y + z >= p), 3


RMAX = {'sqtop': -8, 'sqbot': -8, 'c1': -12, 'c2': -12, 'c3': -12}   # clean r <= E + RMAX


def validate(k):
    t0 = time.time()
    P = setup(k); n = nk(P)
    D = {2: digits(n * n, k), 3: digits(n ** 3, k)}
    bad = 0; tot = 0
    for m in (2, 3):
        for j in range(len(D[m])):
            tot += 1
            if oracle(P, m, j) != D[m][j]:
                bad += 1
    print(f'k = {k}: oracle vs full big-integer digits at every position of n^2, n^3: {tot} positions, {bad} mismatches '
          f'({time.time() - t0:.1f} s)')


def k31(W, G, nrand):
    k = 31; t0 = time.time()
    P = setup(k); p, b, E, H, tau = P['p'], P['b'], P['E'], P['H'], P['tau']
    mask = lambda W: (1 << (k * W)) - 1
    rep = lambda W: ((1 << (k * W)) - 1) // p
    # (a) low window
    x = rep(W) + tau
    low = {2: digits((x * x) & mask(W), k), 3: digits((x ** 3) & mask(W), k)}
    for m in (2, 3):
        low[m] += [0] * (W - len(low[m]))
    res = {}
    for st, m in (('sqbot', 2), ('c3', 3)):
        cnt = bad = 0
        for j in range(W):
            r = E - 1 - j
            if r > E + RMAX[st] or r < 0:
                continue
            pos, dig, _ = formula(P, st, r)
            cnt += 1; bad += (low[m][j] != dig)
        res[st] = (cnt, bad)
    # oracle agrees with the low window too
    ob = sum(oracle(P, m, j) != low[m][j] for m in (2, 3) for j in range(0, W, 7))
    print(f'(a) low window W = {W}: positions 0..{W - 1} of n^2, n^3 exact; formula checks (clean positions only): '
          f'{res}; oracle vs low window (every 7th position): {ob} mismatches')
    # (b) top window
    nt = H * (1 << (k * G)) + rep(G)
    top = {}
    for m in (2, 3):
        A, B1 = nt ** m, (nt + 1) ** m - 1
        dA, dB = digits(A, k), digits(B1, k)
        # certified positions j' with floor(A / b^j') == floor(B1 / b^j'): find the least j'
        jj = 0
        while (A >> (k * jj)) != (B1 >> (k * jj)):
            jj += 1
        top[m] = (m * (E - G), jj, dA)
    res = {}
    for st, m in (('sqtop', 2), ('c1', 3)):
        base, jj, dA = top[m]
        cnt = bad = 0
        for r in range(0, E + RMAX[st] + 1):
            pos, dig, _ = formula(P, st, r)
            jp = pos - base
            if jp < jj:
                break
            cnt += 1; bad += (dA[jp] != dig)
        res[st] = (cnt, bad)
    # head length check: length of n^m = len(A) - 0 + base when certified
    print(f'(b) top window G = {G}: certified top positions of n^2 from {top[2][0] + top[2][1]}, of n^3 from '
          f'{top[3][0] + top[3][1]}; lengths ell(n^2) = {top[2][0] + len(top[2][2])}, ell(n^3) = {top[3][0] + len(top[3][2])} '
          f'(2L-1 = {2 * P["L"] - 1}, 3L-1 = {3 * P["L"] - 1}); formula checks: {res}')
    obt = sum(oracle(P, m, top[m][0] + jp) != top[m][2][jp] for m in (2, 3) for jp in range(top[m][1], len(top[m][2]), 5))
    print(f'    oracle vs top window (every 5th certified position): {obt} mismatches')
    # (c) oracle: both ends of every string (W positions each) + random clean positions
    random.seed(20261214)
    res = {}
    for st in ('sqtop', 'sqbot', 'c1', 'c2', 'c3'):
        rmax = E + RMAX[st]
        rs = list(range(0, min(W, rmax + 1))) + list(range(max(0, rmax - W + 1), rmax + 1)) + \
             [random.randrange(rmax + 1) for _ in range(nrand)]
        bad = 0
        for r in rs:
            pos, dig, m = formula(P, st, r)
            bad += (oracle(P, m, pos) != dig)
        # just beyond the clean range: report where the formula first fails
        first = None
        for r in range(rmax + 1, E):
            pos, dig, m = formula(P, st, r)
            if oracle(P, m, pos) != dig:
                first = r; break
        res[st] = (len(rs), bad, f'first failure beyond clean range at r = {first} (E-1 = {E - 1})')
    print(f'(c) oracle at both ends ({W} each) and {nrand} random clean positions per string: ')
    for st, v in res.items():
        print(f'    {st}: {v}')
    print(f'secs {time.time() - t0:.1f}')


if __name__ == '__main__':
    if sys.argv[1] == 'validate':
        for k in map(int, sys.argv[2:]):
            validate(k)
    else:
        k31(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
