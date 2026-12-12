"""X5 Part B: production's fields at bases 64/65 (coordinate (4, 8, 5): a field fixes digits 5-7 of n, every other
digit free). Per field value t: the bottoms are r = x + t*b^5 + c*b^8 (x = digits 0-4, c = digits 8-9 free).
Tops are drawn from the whole range (every field spans every leading digit; the dependence of the top
certificate's law on t is ignored). Odds per unit of work in field t, up to a constant:
    Q(t) = sum over (top, distinct bottom) pairs of [disjoint] * G(K + 2k)  /  (#tops * #distinct bottoms)
Also P(bottom distinct | t), which scales a field's work and odds alike.
usage: exp3.py b ntops nbot nfields seed  -> one line per field: t pdist Q
"""
import sys, math, random

b, NT, NB, NF, seed = (int(x) for x in sys.argv[1:6])
f0, k = 4, 10
rnd = random.Random(seed)


def ln(x):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def rng():
    a, z = 1, b ** (b // 4 + 2)
    while a < z:
        mm = (a + z) // 2
        if ln(mm * mm) + ln(mm ** 3) >= b:
            z = mm
        else:
            a = mm + 1
    lo = a
    a, z = lo, b ** (b // 4 + 2)
    while a < z:
        mm = (a + z) // 2
        if ln(mm * mm) + ln(mm ** 3) > b:
            z = mm
        else:
            a = mm + 1
    return lo, a


def digits(x):
    d = []
    while x:
        x, r = divmod(x, b)
        d.append(r)
    return d


def lead_cert(A, B, kmin):
    da, db = digits(A), digits(B)
    if len(da) != len(db):
        return None
    out = []
    for pos in range(len(da) - 1, kmin - 1, -1):
        if da[pos] != db[pos]:
            break
        out.append(da[pos])
    return out


def G(c):
    M = b - c
    return math.factorial(M) / b ** M


lo, hi = rng()
FB = b ** f0
BK = b ** k
tops = {}  # K -> list of masks
nt = 0
while nt < NT:
    n = rnd.randrange(lo, hi)
    T = n // FB
    x0, x1 = max(lo, T * FB), min(hi, (T + 1) * FB) - 1
    c2 = lead_cert(x0 * x0, x1 * x1, k)
    c3 = lead_cert(x0 ** 3, x1 ** 3, k)
    if c2 is None or c3 is None:
        continue
    S = c2 + c3
    if len(set(S)) != len(S):
        continue
    mk = 0
    for v in S:
        mk |= 1 << v
    tops.setdefault(len(S), []).append(mk)
    nt += 1

xs = [rnd.randrange(b ** 5) for _ in range(NB)]
cs = [rnd.randrange(b * b) for _ in range(NB)]
b5, b8 = b ** 5, b ** 8
special = [0, b // 2, (b // 2) * (1 + b + b * b), 1, b * b * b - 1]
trng = random.Random(999)  # same field list for every seed (split-half)
ts = special + [trng.randrange(b ** 3) for _ in range(NF - len(special))]
print(f"# base {b} tops {NT} bottoms/field {NB} fields {len(ts)} seed {seed}")
for t in ts:
    bots = []
    for x, c in zip(xs, cs):
        r = x + t * b5 + c * b8
        s2 = r * r % BK
        s3 = r * r * r % BK
        mk = 0
        cnt = 0
        for _ in range(k):
            s2, d = divmod(s2, b)
            mk |= 1 << d
            s3, e = divmod(s3, b)
            mk |= 1 << e
        if mk.bit_count() == 2 * k:
            bots.append(mk)
    E = 0.0
    for K, tl in tops.items():
        g = G(K + 2 * k)
        p = 0
        for tm in tl:
            p += sum(1 for bm in bots if not bm & tm)
        E += g * p
    Q = E / (NT * len(bots))
    print(t, len(bots) / NB, Q)
