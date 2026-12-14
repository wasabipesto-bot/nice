"""Referee B's own library (written without reading lib8.py / check.py beyond their headers).
Exact digit oracle for n^p, n = [a]^u [c]^v in base b, from the definition (no margin argument);
class digits by brute force from the definition; Theorem 2's Phi from its statement."""
import math


def terms(p, a, c, u, v, b):
    """(m n)^p = sum Z_e b^e as a dict e -> Z (expanded independently: multiply the polynomial out)."""
    L = u + v
    base = {L: a, v: c - a, 0: -c}
    out = {0: 1}
    for _ in range(p):
        nxt = {}
        for e1, z1 in out.items():
            for e2, z2 in base.items():
                nxt[e1 + e2] = nxt.get(e1 + e2, 0) + z1 * z2
        out = nxt
    return {e: z for e, z in out.items() if z != 0}


class Word:
    def __init__(self, a, c, u, v, b):
        self.a, self.c, self.u, self.v, self.b = a, c, u, v, b
        self.m = b - 1
        self.T = {p: sorted(terms(p, a, c, u, v, b).items()) for p in (2, 3)}
        self.mp = {p: self.m ** p for p in (2, 3)}

    def digit(self, p, k, D=6):
        """digit of n^p at position k: floor(N / b^k) mod b, N = (sum Z b^e)/m^p, exactly.
        Terms with e > k enter through pow(b, ., m^p); terms with k+1-e <= D exactly; the rest through a bound,
        with an exact fallback when the bound leaves the digit ambiguous."""
        b, mp = self.b, self.mp[p]
        r = 0; A_lo = 0; T = 0; far = []
        P = b ** D
        for e, z in self.T[p]:
            if e > k:
                r += z * pow(b, e - k - 1, mp)
            else:
                g = k + 1 - e
                if g <= D: A_lo += z * b ** (D - g)
                else: T += abs(z); far.append((e, z))
        r %= mp
        N = mp * P
        A = r * P + A_lo
        if T:
            T = T // b + 1           # |sum_far z b^(D-g)| <= sum |z| / b
            lo, hi = A - T, A + T
            if lo // N == hi // N and (b * (lo % N)) // N == (b * (hi % N)) // N:
                return (b * (A % N)) // N
            # exact fallback
            D2 = k + 1
            P2 = b ** D2
            A2 = r * P2 + sum(z * b ** (D2 - (k + 1 - e)) for e, z in self.T[p] if e <= k)
            N2 = mp * P2
            return (b * (A2 % N2)) // N2
        return (b * (A % N)) // N

    def bigdigits(self, p):
        n = (self.a * (self.b ** self.L_() - self.b ** self.v) + self.c * (self.b ** self.v - 1)) // self.m
        x = n ** p; out = []
        while x: x, d = divmod(x, self.b); out.append(d)
        return out

    def L_(self): return self.u + self.v


def classes_brute(G, m):
    """K_G(m) from the definition in the brief, by brute force over 1 <= x < m."""
    out = []
    if G == 3:
        g, mod, ok = 3, 3 * m, lambda x3: x3 in (9 % (3 * m), (-9) % (3 * m))
        q = 1
    elif G == 8:
        g, mod, q = 4, 4 * m, 1
        S = {t % (4 * m) for t in (8, -8, 24, -24)}; ok = lambda x3: x3 in S
    elif G == 9:
        g, mod, q = 9, 9 * m, 2
        S = {t % (9 * m) for t in (27, -27)}; ok = lambda x3: x3 in S
    else:
        raise ValueError
    step = 3 if g in (3, 9) else 2
    for x in range(step, m, step):
        if math.gcd(x * x, m) != g: continue
        if ok(q * pow(x, 3, mod) % mod): out.append(x)
    return out


def tau_of(G, m, x):
    q = 2 if G == 9 else 1
    mod = {3: 3 * m, 8: 4 * m, 9: 9 * m}[G]
    r = q * pow(x, 3, mod) % mod
    return r if 2 * r < mod else r - mod


def F(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0


def DT(T, num, den):
    """Fejer kernel D_T(num/den), num/den reduced mod 1 exactly first"""
    num %= den
    if num == 0: return 1.0
    z = num / den
    s = math.sin(math.pi * z)
    return (math.sin(math.pi * T * z) / (T * s)) ** 2


def segments(a, c, u, v):
    """designated segments (lo, X) for the orientation of (u, v), X = sum of Y_f over f > lo computed from the
    expansion (not from the table of the proof); also returns the table's X for comparison."""
    L = u + v
    Y = dict(terms(3, a, c, u, v, 0 or 2))  # exponents only depend on u, v; b irrelevant for Z
    if u >= v: los = [v, L + v, 2 * L]
    else: los = [v, 2 * v, L + 2 * v]
    res = []
    for lo in los:
        X = sum(z for e, z in Y.items() if e > lo)
        res.append((lo, X))
    return res


def Phi(G, M, a, c, u, v, X):
    """Theorem 2's right side for a segment with cube X (w = min(u, v))."""
    m = G * M; b = m + 1
    w, W = min(u, v), max(u, v)
    T1 = (w - 3) // 2; T2 = (W - 3) // 2; n2 = (T2 + 1) // 2
    d = math.gcd(X, m)
    res = 2 * sum(F(j * M / b) * DT(T1, j * X, G * m) for j in range(1, 2 * G))
    return res + math.sqrt(m / d) / T1 * (b / n2 - 0.5) + 3 * math.pi ** 2 / (4 * b ** 3)
