# C4FW: the deep-suffix identities at a pinned-size base (own code).
# b = 7000 = 7 * 1000, rootLen L = floor((b+3)/5) = 1400, s = L/2 = 700, B = b^s.
# Pinned-style lists, written out from Statements.lean: joinWindow = digits L .. L+s-1 of n^3,
# low words = lowDigits of n^2 and n^3 (digits 0 .. s-1), n = x*B + y.
# Family: dl = 214, k = s - dl, y = Q^k eta, eta < p^s Q^dl, p not dividing eta, x = h + p^(2s) Q^(2dl) t.
# Zone L = window positions 0 .. s-3dl-1 = 0 .. 57.  Random instances; not exhaustive.
import random
p, Q = 7, 1000
b = p * Q; L = (b + 3) // 5; s = L // 2; B = b**s
dl = 214; k = s - dl
assert L == 2*s and 3*dl < s and 2*k >= s and Q**dl >= p**(2*s - 3*dl)
M = p**(2*s) * Q**(2*dl); top = p**s * Q**dl

def digits_from(n, lo, cnt):
    n //= b**lo; out = []
    for _ in range(cnt):
        n, r = divmod(n, b); out.append(r)
    return out

def window(x, y, upto=None):
    n = x * B + y
    return digits_from(n**3, L, s if upto is None else upto)

def lows(y):
    return digits_from(y**2, 0, s) + digits_from(y**3, 0, s)

def setdigit(v, depth, z):
    d = (v // p**depth) % p
    return v + (z - d) * p**depth

def crt(a, m, c, n):
    return (a + m * ((c - a) * pow(m, -1, n) % n)) % (m * n)

rng = random.Random(1229)
def rand_eta(bound):
    while True:
        e = rng.randrange(bound)
        if e % p: return e

res = []
# T1: independence of t, and the closed form floor(Q^(s-3dl) zeta^3 / p^(2s)) mod B
for _ in range(2):
    eta = rand_eta(top); h = rng.randrange(M); y = Q**k * eta
    w1 = window(h + M*rng.randrange(1, 9), y); w2 = window(h + M*rng.randrange(10, 99), y)
    zeta = eta + p**s * Q**dl * h
    wf = digits_from((Q**(s - 3*dl) * zeta**3 // p**(2*s)) % B, 0, s)
    res.append(('T1', w1 == w2 == wf))
# T4: low words equal those of Q^s eta', eta' = Q^(-dl) eta mod p^s
eta = rand_eta(top)
res.append(('T4', lows(Q**k * eta) == lows(Q**s * (pow(Q, -dl, p**s) * eta % p**s))))
# T2: zone L lockstep at positions 0, 1, 29, 57; M1 mutant at position 0
x = rng.randrange(M) + M
for i in [0, 1, 29, 57]:
    e0 = rand_eta(p**(3*s - 3*dl)); vals = []; base = None; ok = True
    for z in range(p):
        ez = setdigit(e0, 2*s + i, z); yz = Q**k * ez
        assert ez < top and ez % p
        w = window(x, yz, i + 1)
        if base is None: base = (w[:i], lows(yz))
        elif (w[:i], lows(yz)) != base: ok = False
        vals.append(w[i])
    res.append((f'T2 i={i}', ok and len(set(vals)) == p and len({v % Q for v in vals}) == 1))
    if i == 0:
        mv = [window(x, Q**k * setdigit(e0, 2*s + 1, z), 1)[0] for z in range(p)]
        res.append(('M1 (must be False)', len(set(mv)) == p and len({v % Q for v in mv}) == 1))
# T3: zone T, p-coordinate digit of h at depth 2s-3dl+j moves window digit s-3dl+j inside its bin
eta = rand_eta(top); y = Q**k * eta; h = rng.randrange(M)
hp, hq = h % p**(2*s), h % Q**(2*dl)
for j in [0, 1, 3*dl - 1]:
    i = s - 3*dl + j; vals = []; base = None; ok = True
    for z in range(p):
        hz = crt(setdigit(hp, 2*s - 3*dl + j, z) % p**(2*s), p**(2*s), hq, Q**(2*dl))
        w = window(hz + M, y, i + 1)
        if base is None: base = w[:i]
        elif w[:i] != base: ok = False
        vals.append(w[i])
    res.append((f'T3 i={i}', ok and len(set(vals)) == p and len({v % Q for v in vals}) == 1))
for name, v in res:
    print(name, v)
