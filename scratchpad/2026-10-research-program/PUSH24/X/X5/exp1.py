"""X5 exact experiment at small bases.

Every n in the base's range is visited. Per n:
  C(n) = certified edge digits: the leading digits of n^2 and n^3 that are constant over the n's top block
         (top = n div b^f0; positions >= k only) plus the low k digits of n^2 and n^3 (from n mod b^k);
  size = number of certified positions, u = number of distinct values among them;
  D(n) = number of distinct digit values in n^2 and n^3 (b means nice).
Model (uniform middle given the edges): the other b - size digits iid uniform.
  p_nice(n)  = [admissible] * [u == size] * (b-1) * M!/b^M,  M = b - size
  q_m(n)     = P(D >= b - m | C(n))  (occupancy DP), over all n (the proxy)
Work per n = [top certificate distinct] * [bottom certificate distinct] (the pairs the join tests).

Units: 'lead' = contiguous equal slices of the range (the old field); 'mid' = value of the middle digit(s) of n
(the middle-out coordinate's analogue: digits fixed in the middle, everything else free).

usage: exp1.py b f0 k m nlead middigits(comma list, low-end positions)
"""
import sys, math, random

b, f0, k, m, nlead = (int(x) for x in sys.argv[1:6])
middig = [int(x) for x in sys.argv[6].split(",")]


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


lo, hi = rng()
B2 = b * b
T = [(1 << (r % b)) | (1 << (r // b)) for r in range(B2)]


def dm(x):
    mk = 0
    while x >= B2:
        x, r = divmod(x, B2)
        mk |= T[r]
    return mk | (T[x] if x >= b else (1 << x))


def digits(x):
    d = []
    while x:
        x, r = divmod(x, b)
        d.append(r)
    return d  # low first


def lead_cert(A, B, kmin):
    """digits common to A and B from the top, positions >= kmin; returns list of digit values or None if lengths differ"""
    da, db = digits(A), digits(B)
    if len(da) != len(db):
        return []
    out = []
    for pos in range(len(da) - 1, kmin - 1, -1):
        if da[pos] != db[pos]:
            break
        out.append(da[pos])
    return out


# admissible residues mod b-1
target = (b * (b - 1) // 2) % (b - 1)
adm = [((r * r + r ** 3) % (b - 1)) == target for r in range(b - 1)]

# bottoms
BK = b ** k
bot_mask = [0] * BK
bot_ok = [False] * BK
for r in range(BK):
    ds = digits(r * r % BK) + [0] * k
    ds = ds[:k]
    dc = digits(r ** 3 % BK) + [0] * k
    dc = dc[:k]
    vals = ds + dc
    mk = 0
    for v in vals:
        mk |= 1 << v
    bot_mask[r] = mk
    bot_ok[r] = (bin(mk).count("1") == 2 * k)

# occupancy table: P(final distinct >= b - m | u distinct among certified, M free draws)
occ = {}


def qtab(u, M):
    key = (u, M)
    if key in occ:
        return occ[key]
    dist = [0.0] * (b + 1)
    dist[u] = 1.0
    for _ in range(M):
        nd = [0.0] * (b + 1)
        for c in range(b + 1):
            if dist[c]:
                nd[c] += dist[c] * c / b
                if c < b:
                    nd[c + 1] += dist[c] * (b - c) / b
        dist = nd
    val = sum(dist[b - m:])
    occ[key] = val
    return val


def pnice(size):
    M = b - size
    return (b - 1) * math.factorial(M) / b ** M


# units
nmid = b ** len(middig)
acc = {}
for kind, nu in (("lead", nlead), ("mid", nmid)):
    acc[kind] = [[0, 0.0, 0.0, 0, 0, 0] for _ in range(nu)]  # work, Enice, Eproxy, Rproxy, nice, n

span = hi - lo
FB = b ** f0
t0 = lo // FB
t1 = (hi - 1) // FB
nice_found = []
bysize = {}
for T0 in range(t0, t1 + 1):
    a = max(lo, T0 * FB)
    z = min(hi, (T0 + 1) * FB)
    if a >= z:
        continue
    c2 = lead_cert(a * a, (z - 1) ** 2, k)
    c3 = lead_cert(a ** 3, (z - 1) ** 3, k)
    tvals = c2 + c3
    tmask = 0
    for v in tvals:
        tmask |= 1 << v
    tsize = len(tvals)
    tok = bin(tmask).count("1") == tsize
    size = tsize + 2 * k
    pn = pnice(size)
    for n in range(a, z):
        r = n % BK
        bm = bot_mask[r]
        u = bin(tmask | bm).count("1")
        work = 1 if (tok and bot_ok[r]) else 0
        en = pn if (u == size and adm[n % (b - 1)]) else 0.0
        ep = qtab(u, b - size)
        D = (dm(n * n) | dm(n ** 3)).bit_count()
        rp = 1 if D >= b - m else 0
        if D == b:
            nice_found.append(n)
        ul = (n - lo) * nlead // span
        um = 0
        for p in middig:
            um = um * b + (n // b ** p) % b
        if work:
            y = bysize.setdefault(tsize, [0, 0.0, 0.0, 0])
            y[0] += 1
            y[1] += en
            y[2] += ep
            y[3] += rp
        for kind, ui in (("lead", ul), ("mid", um)):
            x = acc[kind][ui]
            x[0] += work
            x[1] += en
            x[2] += ep
            x[3] += rp
            x[4] += (D == b)
            x[5] += 1


def report(kind):
    U = [x for x in acc[kind] if x[5] > 0]
    W = sum(x[0] for x in U)
    En = sum(x[1] for x in U)
    Ep = sum(x[2] for x in U)
    Rp = sum(x[3] for x in U)
    N = sum(x[5] for x in U)
    print(f"[{kind}] units {len(U)}  n {N}  work {W}  E_nice {En:.4g}  E_proxy {Ep:.1f}  R_proxy {Rp}  ratio R/E {Rp/Ep:.3f}")
    # calibration: chi2 of realized proxy vs predicted scaled to the total
    sc = Rp / Ep
    chi = 0.0
    dof = 0
    for x in U:
        e = x[2] * sc
        if e > 0:
            chi += (x[3] - e) ** 2 / e
            dof += 1
    # dispersion of model odds per work across units (work-weighted CV), and of proxy
    def cv(idx):
        vals = [(x[idx] / x[0], x[0]) for x in U if x[0] > 0]
        tw = sum(w for _, w in vals)
        mu = sum(v * w for v, w in vals) / tw
        var = sum(w * (v - mu) ** 2 for v, w in vals) / tw
        return math.sqrt(var) / mu if mu else float("nan")
    print(f"   chi2/dof proxy {chi:.1f}/{dof - 1}   work-weighted CV of E_nice/work {cv(1):.3f}  of E_proxy/work {cv(2):.3f}  of R_proxy/work {cv(3):.3f}")
    # ordering gains: order by model stat, cumulate work share; report odds share at 10%, 30%
    def gain(stat_idx, val_idx, tot):
        order = sorted([x for x in U if x[0] > 0], key=lambda x: -(x[stat_idx] / x[0]))
        out = []
        for frac in (0.1, 0.3, 0.5):
            cum_w = 0
            cum_v = 0.0
            for x in order:
                if cum_w + x[0] > frac * W:
                    part = (frac * W - cum_w) / x[0]
                    cum_v += part * x[val_idx]
                    break
                cum_w += x[0]
                cum_v += x[val_idx]
            out.append(cum_v / tot)
        return out
    gn = gain(1, 1, En)
    gpp = gain(2, 2, Ep)
    gpr = gain(2, 3, Rp)
    gnr = gain(1, 3, Rp)
    # random-order reference for realized: shuffled orderings averaged
    print("   share of odds in best 10/30/50 % of work:")
    print("     nice  (model, ordered by model)   " + " ".join(f"{g:.3f}" for g in gn))
    print("     proxy (model, ordered by model)   " + " ".join(f"{g:.3f}" for g in gpp))
    print("     proxy (REALIZED, ordered by model)" + " ".join(f"{g:.3f}" for g in gpr))
    print("     proxy (REALIZED, ordered by nice-model)" + " ".join(f"{g:.3f}" for g in gnr))
    # zero-work units
    zw = sum(1 for x in U if x[0] == 0)
    print(f"   units with zero work: {zw}; share of raw n in them {sum(x[5] for x in U if x[0]==0)/N:.3f}")


print(f"base {b} range [{lo},{hi}) f0={f0} k={k} m={m} nlead={nlead} mid digits {middig}")
report("lead")
report("mid")
print("nice found:", nice_found)
Wt = sum(y[0] for y in bysize.values())
Et = sum(y[1] for y in bysize.values())
EPt = sum(y[2] for y in bysize.values())
RPt = sum(y[3] for y in bysize.values())
print("by top-certificate size (work = n with both certificates distinct):")
print("  tsize  work-share  nice-odds/work(rel)  proxy-model/work(rel)  proxy-realized/work(rel)  R/E  (R)")
for ts_ in sorted(bysize):
    y = bysize[ts_]
    print(f"  {ts_:5d}  {y[0]/Wt:9.4f}  {y[1]/y[0]/(Et/Wt):10.3f}  {y[2]/y[0]/(EPt/Wt):10.3f}  {y[3]/y[0]/(RPt/Wt):10.3f}  {y[3]/y[2] if y[2] else 0:.3f}  ({y[3]})")
