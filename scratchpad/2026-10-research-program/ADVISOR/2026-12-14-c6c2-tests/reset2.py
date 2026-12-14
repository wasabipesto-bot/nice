# The c6c2 answer-2 construction (sections 5-8): synchronisation target -3, column slopes (-2, 1, 1),
# block length m = mu*2^j (no divisor of p), all admissible k (3 | p allowed). Head c*p^2*b^(L-3).
# Usage: reset2.py k [j|auto] [test|export|check]
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t3_fast import coeffs_A3, prefixes
from c6lib_local import iroot5, nlen, digits

def nint(num, den):
    return (2 * num + den) // (2 * den)

def build2(k, j=None, ph=(9, 12, 180)):
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    mu, gamma = (5, 9) if k % 2 else (15, 3)
    js = [x for x in range(1, k) if (p - gamma * 2 ** (k - x)) % 5 == 0 and p - gamma * 2 ** (k - x) > 0]
    if j is None:
        j = next(x for x in range(k // 4, k // 4 + 4) if x in js)
    assert j in js, (j, js)
    m = mu * 2 ** j; F = (p - gamma * 2 ** (k - j)) // 5
    s = F // m; E = s * m; V = F - E
    assert s >= 2
    if k % 2:
        J = next(x for x in (1, 2) if (x * p - m) % 3 == 0)
    else:
        J = 1; assert m % 3 == 0 and V % 3 == 0, (m, V)
    Ds = (J * p - m) // 3
    if k % 2:
        v0 = nint(p + s + 6 * V, 12)
    else:
        v0 = 3 * nint(p + s + 6 * V, 36)
    v2 = v0 - V; v1 = -v0 - v2
    if k % 2:
        i3 = pow(3, -1, p); h = v0 * i3 % p; z = (-(v2 + m) * i3) % p
    else:
        assert v0 % 3 == 0 and (v2 + m) % 3 == 0
        h = (v0 // 3) % (p // 3); z = (-(v2 + m) // 3) % (p // 3)
    H = [h] + [Ds] * (s - 1) + [z]
    if os.environ.get('C6C2_PH'):
        ph = tuple(int(x) for x in os.environ['C6C2_PH'].split(',')) + (180,)
    a = nint(ph[0] * p, ph[2]); c = nint(ph[1] * p, ph[2])
    if os.environ.get('C6C2_DA'):
        a = (a + int(os.environ['C6C2_DA']) * p // 360) % p; c = (c + int(os.environ['C6C2_DC']) * p // 360) % p
    return dict(k=k, b=b, p=p, L=L, m=m, j=j, js=js, s=s, E=E, V=V, F=F, J=J, D=Ds, v=(v0, v1, v2), h=h, z=z, H=H, a=a, c=c)

def solve2(C):
    p, s, m, b, k = C['p'], C['s'], C['m'], C['b'], C['k']; M = p ** 3; B = pow(b, m, M)
    T = [0] * (s + 1)
    W = prefixes(coeffs_A3(C, T), B, M, 3 * s)
    f = [(W[i] // (p * p)) % p for i in range(s)]
    C['f_mod3_steps_ok'] = all(((f[i + 1] - f[i]) % 3) == C['J'] % 3 for i in range(s - 1)) if p % 3 == 0 else None
    a = C['a']
    if p % 3 == 0:
        a += (f[0] - a) % 3     # a = f0 mod 3
        a %= p; C['a'] = a
    Q = []
    for i in range(s):
        x = (a - 2 * i - f[i]) % p
        if p % 3 == 0:
            assert x % 3 == 0, ("mod-3 compatibility fails at i", i)
            Q.append(x // 3)
        else:
            Q.append(x * pow(3, -1, p) % p)
    T[0] = Q[0]
    for i in range(1, s): T[i] = (Q[i] - Q[i - 1]) % p
    W = prefixes(coeffs_A3(C, T), B, M, 3 * s)
    c0 = (W[2 * s] // (p * p)) % p
    c = C['c']
    if p % 3 == 0:
        c += (c0 - c) % 3; c %= p; C['c'] = c
        T[s] = ((c0 - c) % p) // 3
    else:
        T[s] = ((c0 - c) * pow(3, -1, p)) % p
    W = prefixes(coeffs_A3(C, T), B, M, 3 * s)
    C['T'] = T; C['W'] = W
    M2 = p * p; B2 = pow(b, m, M2)
    c2 = [0] * (2 * s + 1)
    for e, v in {0: 1, s: -2, 2 * s: 1}.items(): c2[e] += v
    for e, v in {0: 1, s: -1}.items():
        for jj in range(s + 1): c2[e + jj] += 2 * p * v * C['H'][jj]
    C['W2'] = prefixes([x % M2 for x in c2], B2, M2, 2 * s)
    return C

def testA(C):
    p, s, E = C['p'], C['s'], C['E']; M = p ** 3
    g = sum(C['H'])
    S = (E * E + 3 * E * g + 3 * g * g) % p
    v0, v1, v2 = C['v']; a, c = C['a'], C['c']
    bad = 0
    for t, w in enumerate(C['W']):
        th, i = divmod(t, s)
        want = [(1 + p * v0 + p * p * (a - 2 * i)), (-2 + p * v1 + p * p * (S - a - c + i)), (1 + p * v2 + p * p * (c + i))][th] % M
        if w != want: bad += 1
    return bad, S

def make_n(C):
    k, b, p, E, s, m, L = C['k'], C['b'], C['p'], C['E'], C['s'], C['m'], C['L']
    e = {1: 1, 3: 2, 2: 3}[k % 4]
    cst = iroot5(b ** e)
    bE = 1 << (k * E)
    n = (cst * p * p << (k * (L - 3))) + (bE - 1) // p
    for jj in range(s + 1):
        n += (C['H'][jj] + p * C['T'][jj]) << (k * (E - jj * m))
    return n

if __name__ == "__main__":
    k = int(sys.argv[1]); j = None if len(sys.argv) < 3 or sys.argv[2] == 'auto' else int(sys.argv[2])
    mode = sys.argv[3] if len(sys.argv) > 3 else 'test'
    C = solve2(build2(k, j)); bad, S = testA(C)
    p = C['p']
    if mode == 'export':
        print(k, C['m'], C['s'], C['E'], C['L'], C['V'])
        print(" ".join(str(w) for w in C['W'])); print(" ".join(str(w) for w in C['W2']))
        sys.exit(0)
    print(f"k={k} j={C['j']} (allowed {C['js']}) m={C['m']} s={C['s']} E/L={C['E']/C['L']:.4f} V={C['V']} J={C['J']} "
          f"TestA' mismatches {bad}/{3*C['s']}; f-steps mod 3 ok: {C['f_mod3_steps_ok']}; "
          f"12v0-p parity {(12*C['v'][0]-p)%2}; outer increment diff check (m*F) mod p = {(C['m']*C['F'])%p - p}")
    if mode == 'check':
        n = make_n(C); k_ = k
        inIb = nlen(n * n, k) + nlen(n ** 3, k) == C['b']
        D = len(set(digits(n * n, k)) | set(digits(n ** 3, k)))
        print(f"   n in I_b: {inIb}; exact D/b = {D / C['b']:.4f}")
