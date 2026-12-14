# Test of the c6c2 answer-1 construction ("synchronized cube rows", sections 2-8):
# n = G*b^E + R_E + sum_{j=0..s} (H_j + p*T_j) * b^(E - j*m), m | p, E = s*m.
# Formulas from the answer; T solved numerically from the exact prefix residues mod p^3.
from math import isqrt

def build(k, m, s=None, sqrt_coef=(2, 5), a_choice=None, aph=(7, 45), cph=(17, 90), mid=(41, 90)):
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    assert p % m == 0 and p % 3 != 0
    P = p // m; N = m // 5
    import os as _os
    if s is None and _os.environ.get('C6C2_MODE') == 'zero':
        # answer 2, section 4: s = max j with j*m <= F, F - j*m even; phases a = 7.5, c = 9, middle 21 (units p/45)
        F = N * P; s = F // m
        if (F - s * m) % 2: s -= 1
        aph, cph, mid = (15, 90), (9, 45), (21, 45)
    if s is None:
        tgt = N * P - isqrt(p * sqrt_coef[0] // sqrt_coef[1])
        s = tgt // m
        import os as _os
        if _os.environ.get('C6C2_PARITY') == 'fix':
            # middle-third column shift is -(s + delta), delta = 6*v0 - (p + s + 3V): require it odd
            while True:
                V_ = N * P - s * m; v0_ = (p + s + 3 * V_ + 3) // 6; dl = 6 * v0_ - (p + s + 3 * V_)
                if (s + dl) % 2 == 1: break
                s -= 1
        else:
            while (N * P - s * m) % 2 == 0:   # NP - sm odd (V odd), as in the answer
                s -= 1
    E = s * m; V = N * P - E
    v0 = (p + s + 3 * V + 3) // 6      # nearest integer to (p+s+3V)/6
    v2 = v0 - V; v1 = -v0 - v2
    i3 = pow(3, -1, p)
    h = v0 * i3 % p; z = -(v2 + m) * i3 % p; D = -m * i3 % p
    H = [h] + [D] * (s - 1) + [z]
    S = (E * E + E * V + V * V) * i3 % p
    a0 = (aph[0] * p + aph[1] // 2) // aph[1]; c = (cph[0] * p + cph[1] // 2) // cph[1]
    # choose a in {a0, a0 + p/6} so that S - a - c is closest (mod p/3) to mid*p
    target = mid[0] * p // mid[1]
    best = None
    for a in (a0, a0 + (p + 3) // 6):
        dd = (S - a - c) % p
        P3 = p / 3
        diff = (dd - target) % P3; diff = min(diff, P3 - diff)
        if best is None or diff < best[0]: best = (diff, a)
    a = best[1] if a_choice is None else a_choice
    import os as _os
    if _os.environ.get('C6C2_DA'):
        a = (a + int(_os.environ['C6C2_DA']) * p // 360) % p; c = (c + int(_os.environ['C6C2_DC']) * p // 360) % p
    return dict(k=k, b=b, p=p, L=L, m=m, s=s, E=E, V=V, v=(v0, v1, v2), h=h, z=z, D=D, H=H, S=S, a=a, c=c, P=P, N=N)

def cube_prefix(A, s, B, M):
    # coefficients of A(X)^3 (deg 3s) mod M, A given as list of length s+1; return prefix residues W_t, t=0..3s-1
    # A^3 via two convolutions mod M (O(s^2)); fine for s up to a few thousand
    A2 = conv(A, A, M); A3 = conv(A2, A, M)
    W = []; w = 0
    for t in range(3 * s):
        w = (w * B + A3[t]) % M
        W.append(w)
    return W, A3

def conv(x, y, M):
    # sparse-aware convolution: A has structure (few distinct values) but do generic with run-length trick
    n = len(x) + len(y) - 1
    out = [0] * n
    # prefix sums of y to exploit long constant runs in x
    for i, xi in enumerate(x):
        if xi == 0: continue
        for j, yj in enumerate(y):
            out[i + j] += xi * yj
    return [o % M for o in out]

def solve_T(C):
    k, p, s, m = C['k'], C['p'], C['s'], C['m']; b = C['b']
    M = p ** 3; B = pow(b, m, M)
    def Acoef(T):
        A = [(p * C['H'][j] + p * p * T[j]) % M for j in range(s + 1)]
        A[0] = (A[0] + 1) % M; A[s] = (A[s] - 1) % M
        return A
    T = [0] * (s + 1)
    W, _ = prefix_fast(Acoef(T), s, B, M)
    i3 = pow(3, -1, p)
    w0 = [(W[i] // (p * p)) % p for i in range(s)]
    Q = [((C['a'] + i - w0[i]) * i3) % p for i in range(s)]
    T[0] = Q[0]
    for i in range(1, s): T[i] = (Q[i] - Q[i - 1]) % p
    W, _ = prefix_fast(Acoef(T), s, B, M)
    c0 = (W[2 * s] // (p * p)) % p
    T[s] = ((c0 - C['c']) * i3) % p
    W, A3 = prefix_fast(Acoef(T), s, B, M)
    C['T'] = T; C['W'] = W
    return C

def prefix_fast(A, s, B, M):
    # A^3 coefficients via polynomial multiplication using Python big-int Kronecker substitution (fast, exact)
    sh = (3 * M.bit_length() + 2 * (s + 1).bit_length() + 8)
    def tobig(c): return sum(ci << (sh * i) for i, ci in enumerate(c))
    def frombig(x, n):
        mask = (1 << sh) - 1
        return [((x >> (sh * i)) & mask) for i in range(n)]
    X = tobig(A); A2 = frombig(X * X, 2 * s + 1); A2 = [c % M for c in A2]
    A3 = frombig(tobig(A2) * X, 3 * s + 1); A3 = [c % M for c in A3]
    W = []; w = 0
    for t in range(3 * s):
        w = (w * B + A3[t]) % M
        W.append(w)
    return W, A3

def make_n(C, e=None, cfac=None):
    k, b, p, E, s, m, L = C['k'], C['b'], C['p'], C['E'], C['s'], C['m'], C['L']
    if e is None: e = {1: 1, 3: 2, 2: 3}[k % 4]
    from c6lib_local import iroot5
    c = iroot5(b ** e) if cfac is None else cfac
    G = (b ** (L - 1 - E) * c) // (p * p) * p * p
    bE = 1 << (k * E)
    n = G * bE + (bE - 1) // p
    acc = 0
    for j in range(s + 1):
        acc += (C['H'][j] + p * C['T'][j]) << (k * (E - j * m))
    return n + acc, G

def make_n2(C, e=None, cfac=None):
    # corrected head: c'*p^2 at position L-3 (c' small), so every cross term has small coefficients
    k, b, p, E, s, m, L = C['k'], C['b'], C['p'], C['E'], C['s'], C['m'], C['L']
    if e is None: e = {1: 1, 3: 2, 2: 3}[k % 4]
    from c6lib_local import iroot5
    c = iroot5(b ** e) if cfac is None else cfac
    bE = 1 << (k * E)
    n = (c * p * p << (k * (L - 3))) + (bE - 1) // p
    for j in range(s + 1):
        n += (C['H'][j] + p * C['T'][j]) << (k * (E - j * m))
    return n, c
