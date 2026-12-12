"""X5 at bases 64 and 65: how unevenly the model odds per unit of work are spread over work units.

Model: the middle-out shape (f0, k) = (4, 10). A top is n div b^f0, certified by the digits of n^2 and n^3 at
positions >= k that are constant over the top; a bottom is n mod b^k, certified by the low k digits of n^2, n^3.
Given a surviving top (certificate S, |S| = K, distinct) the expected number of nice n per n under it is
    w(S) = F(S) * G(K + 2k),   G(c) = (b-c)!/b^(b-c),   F(S) = P(bottom distinct and disjoint from S).
Work per surviving top is taken as constant (pairs tested per top ~ number of surviving bottoms; the chunk skip,
which removes more work from tops with more digits, is ignored: conservative for the gain).
F(S) two ways: 'unif' = F_unif(K) * P(bottom distinct) (only the count matters) and 'comp' = the first-order
composition correction prod_{v in S} (1 - phi(v)) / (1 - 2k/b), phi(v) = P(v in bottom | bottom distinct),
phi sampled from random bottoms.

Part A: units = contiguous slices of the range (they fix leading digits; the old field, or a coordinate on h).
usage: exp2.py b U ntop nbot seed [dumpfile]
"""
import sys, math, random

b, U, NT, NB, seed = (int(x) for x in sys.argv[1:6])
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


lo, hi = rng()
FB = b ** f0
BK = b ** k

# bottoms: phi(v), P(distinct)
cnt = [0] * b
nd = 0
for _ in range(NB):
    r = rnd.randrange(BK)
    ds = (digits(r * r % BK) + [0] * k)[:k] + (digits(r ** 3 % BK) + [0] * k)[:k]
    if len(set(ds)) == 2 * k:
        nd += 1
        for v in ds:
            cnt[v] += 1
phi = [c / nd for c in cnt]
pbd = nd / NB
base_phi = 2 * k / b


def G(c):
    M = b - c
    return math.factorial(M) / b ** M


def Funif(K):
    return math.comb(b - K, 2 * k) / math.comb(b, 2 * k)


units = []
span = hi - lo
Kdist = {}
for u in range(U):
    a = lo + span * u // U
    z = lo + span * (u + 1) // U
    surv = 0
    Eu = 0.0
    Ec = 0.0
    Ks = 0
    for _ in range(NT):
        n = rnd.randrange(a, z)
        T = n // FB
        x0 = max(lo, T * FB)
        x1 = min(hi, (T + 1) * FB) - 1
        c2 = lead_cert(x0 * x0, x1 * x1, k)
        c3 = lead_cert(x0 ** 3, x1 ** 3, k)
        if c2 is None or c3 is None:
            continue  # a top straddling a length change: treat as no certificate (rare)
        S = c2 + c3
        K = len(S)
        if len(set(S)) != K:
            continue
        surv += 1
        Ks += K
        Kdist[K] = Kdist.get(K, 0) + 1
        wu = Funif(K) * G(K + 2 * k)
        corr = 1.0
        for v in S:
            corr *= (1 - phi[v]) / (1 - base_phi)
        Eu += wu
        Ec += wu * corr
    units.append((u, surv, Eu, Ec, Ks / surv if surv else 0))

print(f"base {b} range [{lo},{hi}) span {span:.4g}  shape (f0,k)=({f0},{k})  units {U}  tops/unit {NT}  bottoms {NB}")
print(f"P(bottom distinct) {pbd:.4f}; phi(v) min {min(phi):.3f} max {max(phi):.3f} (uniform {base_phi:.3f})")
print("phi by digit:", " ".join(f"{p:.2f}" for p in phi))
tot = sum(Kdist.values())
print("K among surviving tops:", {K: round(c / tot, 4) for K, c in sorted(Kdist.items())})


def lorenz(idx):
    W = sum(x[1] for x in units)
    E = sum(x[idx] for x in units)
    order = sorted([x for x in units if x[1] > 0], key=lambda x: -(x[idx] / x[1]))
    res = []
    for frac in (0.1, 0.3, 0.5):
        cw, ce = 0, 0.0
        for x in order:
            if cw + x[1] > frac * W:
                ce += (frac * W - cw) / x[1] * x[idx]
                break
            cw += x[1]
            ce += x[idx]
        res.append(ce / E)
    # work-weighted CV of E/W
    mu = E / W
    var = sum(x[1] * (x[idx] / x[1] - mu) ** 2 for x in units if x[1]) / W
    return res, math.sqrt(var) / mu


for idx, name in ((2, "unif"), (3, "comp")):
    res, cv = lorenz(idx)
    print(f"[{name}] odds share in best 10/30/50 % of work: {res[0]:.3f} {res[1]:.3f} {res[2]:.3f}"
          f"  (gain x{res[0]/0.1:.2f} x{res[1]/0.3:.2f} x{res[2]/0.5:.2f});  work-weighted CV of odds/work {cv:.3f}")
# odds-per-work profile along the range (deciles of position)
W = sum(x[1] for x in units)
E = sum(x[3] for x in units)
mu = E / W
prof = []
for d in range(10):
    sl = [x for x in units if x[0] * 10 // U == d]
    w = sum(x[1] for x in sl)
    e = sum(x[3] for x in sl)
    kbar = sum(x[4] * x[1] for x in sl) / w if w else 0
    prof.append(f"{d}:{(e / w / mu if w else 0):.2f}(K{kbar:.2f},s{w/(len(sl)*NT):.2f})")
print("profile along the range, decile: odds/work rel. (mean K, top survival):", " ".join(prof))

if len(sys.argv) > 6:
    import json
    json.dump({"b": b, "U": U, "units": units}, open(sys.argv[6], "w"))
