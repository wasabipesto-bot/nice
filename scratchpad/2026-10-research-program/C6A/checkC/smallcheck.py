# Referee C: for given k (and member j, alpha, gamma'), build n with big ints, compare
# (1) lengths, (2) Lemma 3.2 digit formula floor(b x / p^e) with x from DIRECTLY computed prefix residues
# (convolution of A, not Lemma 2.2) at every used position, (3) Lemma 2.2/2.3 closed forms vs direct prefixes,
# (4) Lemma 4.1 column formula, (5) G (formula digits at used positions) vs D (true digits).
import sys
sys.path.insert(0, sys.argv[1])
from c6 import params, build_n, ndig, members

def conv(A, B, mod):
    out = [0] * (len(A) + len(B) - 1)
    for i, x in enumerate(A):
        if x:
            for j, y in enumerate(B):
                out[i + j] += x * y
    return [v % mod for v in out]

def run(k, j, al, gp):
    P = params(k, j=j, alpha=al, gamma_p=gp)
    b, p, m, s, E, L = P['b'], P['p'], P['m'], P['s'], P['E'], P['L']
    if s < 2 or P['o'] < 0:
        return None
    n = build_n(P)
    n2, n3 = n * n, n * n * n
    l2, l3 = ndig(n2, k), ndig(n3, k)
    res = {'k': k, 'j': j, 'al': al, 'gp': gp, 'inIb': l2 + l3 == b, 'ln': ndig(n, k) == L}
    mask = b - 1
    def dig(x, y):
        return (x >> (k * y)) & mask
    p2, p3 = p * p, p ** 3
    A = [p * P['H'][i] + p2 * P['T'][i] + (1 if i == 0 else 0) - (1 if i == s else 0) for i in range(s + 1)]
    A2 = conv(A, A, p3); A3 = conv(A2, A, p3)
    A2 = [x % p2 for x in A2]
    B3 = pow(b, m, p3); B2 = pow(b, m, p2)
    W = []; w = 0
    for t in range(3 * s + 1):
        w = (B3 * w + A3[t]) % p3; W.append(w)
    Wq = []; w = 0
    for t in range(2 * s + 1):
        w = (B2 * w + A2[t]) % p2; Wq.append(w)
    res['W3s=0'] = W[3 * s] == 0
    # Lemma 2.2 closed forms
    v0, v2, v1c = P['v0'], P['v2'], P['v1c']
    a, c = P['a'], P['c']; Ds = P['Ds']; h, z = P['h'], P['z']; V = P['V']
    d = (-a - c + 2 - 3 * s + m * V + 3 * (h + z) ** 2 + 3 * (s - 1) * Ds * Ds) % p
    U = [1 + p * v0, (p - 2) + p * v1c, 1 + p * v2]; w0 = [a, d, c]; lam = [-2, 1, 1]
    bad22 = 0
    for t in range(3 * s):
        aa, i = divmod(t, s)
        if W[t] != (U[aa] + p2 * ((w0[aa] + lam[aa] * i) % p)) % p3:
            bad22 += 1
    res['L2.2 mismatches'] = bad22
    st = (m + 2 * P['J'] * p) // 3
    y10 = (2 * z + (s - 1) * st + m - 1) % p
    bad23 = 0
    for t in range(2 * s):
        hh, i = divmod(t, s)
        exp = (1 + p * ((2 * h + i * st) % p)) if hh == 0 else ((p - 1) + p * ((y10 - i * st) % p))
        if Wq[t] != exp:
            bad23 += 1
    res['L2.3 mismatches'] = bad23
    # Lemma 2.4
    if P['odd']:
        S = (V * V * pow(3, -1, p) - 3 * s - 1) % p
    else:
        S = (V * V // 3 - 3 * s - 1) % p
    res['L2.4'] = (a + c + d) % p == S
    rho, rho2 = P['rho'], P['rho2']
    X2 = set(range(m - 9, m)); X1 = X2 | {(m - 1 - rho - dd) % m for dd in range(9)}
    X0 = X1 | {(m - 1 - rho2 - dd) % m for dd in range(9)}
    X = [X0, X1, X2]
    Y1 = set(range(m - 6, m)); Y0 = Y1 | {(m - 1 - rho - dd) % m for dd in range(6)}; Y = [Y0, Y1]
    Sset, Cset = set(), set()
    mis3 = mis2 = 0; mis41 = 0; used3 = used2 = 0
    minmarg = None
    phi = [lambda r: r * v0 + r * (r - 1) // 2, lambda r: r * P['w1'] + (p - 2) * (r * (r - 1) // 2),
           lambda r: r * v2 + r * (r - 1) // 2]
    theta = [lambda r: p - v0 - r, lambda r: p - v1c + 2 * r - 1, lambda r: p - v2 - r]
    for t in range(3 * s):
        aa, i = divmod(t, s)
        for r in range(m):
            if r in X[aa]:
                continue
            y = 3 * E - t * m - 1 - r
            x = W[t] * pow(b, r, p3) % p3
            fd = b * x // p3
            used3 += 1
            if fd != dig(n3, y):
                mis3 += 1
            marg = (p3 - (b * x) % p3) / p3 * p
            minmarg = marg if minmarg is None else min(minmarg, marg)
            Yv = ((w0[aa] + phi[aa](r)) + lam[aa] * i) % p
            if Yv + (1 if Yv >= theta[aa](r) else 0) != fd:
                mis41 += 1
            Cset.add(fd)
    for t in range(2 * s):
        hh, i = divmod(t, s)
        for r in range(m):
            if r in Y[hh]:
                continue
            x = Wq[t] * pow(b, r, p2) % p2
            if hh == 1 and x // p == 0:
                continue
            y = 2 * E - t * m - 1 - r
            fd = b * x // p2
            used2 += 1
            if fd != dig(n2, y):
                mis2 += 1
            Sset.add(fd)
    G = len(Sset | Cset)
    D = len({dig(n2, y) for y in range(l2)} | {dig(n3, y) for y in range(l3)})
    res.update({'mis3': mis3, 'mis2': mis2, 'mis4.1': mis41, 'used': used3 + used2, 'G/b': round(G / b, 4),
                'D/b': round(D / b, 4), 'G<=D': G <= D, 'min p*margin3': round(minmarg, 4)})
    return res

if __name__ == '__main__':
    k = int(sys.argv[2])
    js = [int(x) for x in sys.argv[3].split(',')] if len(sys.argv) > 3 and sys.argv[3] != 'all' else members(k)
    phases = [tuple(map(int, x.split(':'))) for x in sys.argv[4].split(',')] if len(sys.argv) > 4 else [(16, 28)]
    for j in js:
        for al, gp in phases:
            r = run(k, j, al, gp)
            if r: print(r, flush=True)
