#!/usr/bin/env python3
"""REP.2 modeller: the L8 odds model (low-3 exact x top digit from the real numbers x digit-sum class),
generalised to a length class T: the n whose n^2||n^3 has exactly T base-b digits.

  python3 model.py check     T = b with the L8 stored ranges (bases.json) and with length_range; vs L8 models.csv
  python3 model.py predict   T = b-1, b, b+1 over bases 12-36 -> model_all.csv (every K)

Only the leading digit and the three lowest digits of each power of real n are read (plus the lengths, which
define the class). See NOTES.md section 0 for how the factors combine."""
import csv, json, math, random, sys, time
from math import comb
import numpy as np

REP = "/home/claude/projects/nice/scratchpad/2026-10-research-program/REP"
L8 = "/home/claude/projects/nice/scratchpad/2026-10-research-program/L8"
SAMPLES = 1_000_000
ENUM_MAX = 2_000_000
SEED0 = 20261130

# ---- class ranges (copied from REP/exposure.py, which prints on import)
def ndig(x, b):
    d = 0
    while x: x //= b; d += 1
    return d
def iroot(x, r):
    lo, hi = 0, 1
    while hi ** r <= x: hi *= 2
    while lo < hi:
        m = (lo + hi + 1) // 2
        if m ** r <= x: lo = m
        else: hi = m - 1
    return lo
def length_range(b, T):
    pts = sorted(set([iroot(b**j - 1, 2) + 1 for j in range(1, T + 2)] + [iroot(b**j - 1, 3) + 1 for j in range(1, T + 2)]))
    out = []
    for a, c in zip(pts, pts[1:]):
        if a < c and ndig(a * a, b) + ndig(a ** 3, b) == T: out.append((a, c))
    return out
def merged_range(b, T):
    rs = length_range(b, T)
    if not rs: return None
    for (a, c), (a2, c2) in zip(rs, rs[1:]):
        assert c == a2, (b, T, rs)           # D2+D3 is monotone in n, so the class is one interval
    return rs[0][0], rs[-1][1]

# ---- pieces
def occ_vec(b, m, u):
    """P(total distinct = k), k = 0..b, with u symbols present and m further iid uniform digits (exact ints)."""
    out = [0.0] * (b + 1)
    den = b ** m
    for j in range(0, min(m, b - u) + 1):
        s = sum((-1) ** i * comb(j, i) * (u + j - i) ** m for i in range(j + 1))
        out[u + j] = comb(b - u, j) * s / den
    return np.array(out)

def residue_counts(lo, hi, m):
    """Exact number of n in [lo, hi) with n = r (mod m), r = 0..m-1."""
    r = np.arange(m, dtype=np.int64)
    return (-((r - hi) // m)) - (-((r - lo) // m))      # ceil((hi-r)/m) - ceil((lo-r)/m)

def low3_u_dist(b, lo, hi):
    m = b ** 3
    w = residue_counts(lo, hi, m).astype(float)
    r = np.arange(m, dtype=np.int64)
    r2 = r * r % m; r3 = r2 * r % m
    D = np.stack([(x // b ** i) % b for x in (r2, r3) for i in range(3)], axis=1)
    D.sort(axis=1)
    u = 1 + (np.diff(D, axis=1) != 0).sum(axis=1)
    h = np.bincount(u, weights=w, minlength=7)
    return h / h.sum()

def ds_joint(b, T):
    """P(K = k, S = c mod b-1) for T iid uniform digits over b symbols (EGF DP over symbols)."""
    q = b - 1
    A = np.zeros((T + 1, b + 1, q)); A[0, 0, 0] = 1.0
    inv_fact = [1.0 / math.factorial(c) for c in range(T + 1)]
    for s in range(b):
        B = A.copy()
        for c in range(1, T + 1):
            sh = (s * c) % q
            B[c:, 1:, :] += np.roll(A[:T + 1 - c, :b, :], sh, axis=2) * inv_fact[c]
        A = B
    return A[T] * (math.factorial(T) / b ** T)

def class_weights(b, lo, hi):
    q = b - 1
    w = residue_counts(lo, hi, q).astype(float)
    r = np.arange(q, dtype=np.int64)
    c = (r * r % q + r * r % q * r % q) % q
    out = np.bincount(c, weights=w, minlength=q)
    return out / out.sum()

def lead_u_dist(b, lo, hi, D2, D3, seed):
    """Distinct values among the fixed positions {0,1,2, D-1} of each power, from real n."""
    if hi - lo <= ENUM_MAX:
        ns = range(lo, hi); how = "all"
    else:
        rng = random.Random(seed)
        ns = [rng.randrange(lo, hi) for _ in range(SAMPLES)]; how = f"sample seed={seed}"
    b3 = b ** 3; bb = b * b
    p2, p3 = b ** (D2 - 1), b ** (D3 - 1)
    pos2 = sorted({0, 1, 2, D2 - 1} & set(range(D2))); pos3 = sorted({0, 1, 2, D3 - 1} & set(range(D3)))
    f = len(pos2) + len(pos3)
    assert D2 >= 4 and D3 >= 4, (b, D2, D3)   # then the fixed sets are {0,1,2,D-1}, all distinct positions
    h = np.zeros(f + 1); n_used = 0
    for n in ns:
        n2 = n * n; n3 = n2 * n
        l2 = n2 % b3; l3 = n3 % b3
        s = {l2 % b, l2 // b % b, l2 // bb, l3 % b, l3 // b % b, l3 // bb, n2 // p2, n3 // p3}
        h[len(s)] += 1; n_used += 1
    return h / h.sum(), f, n_used, how

def model_class(b, T, lo, hi, seed):
    D2, D3 = ndig(lo * lo, b), ndig(lo ** 3, b)
    assert ndig((hi - 1) ** 2, b) == D2 and ndig((hi - 1) ** 3, b) == D3 and D2 + D3 == T, (b, T, lo, hi)
    N = hi - lo
    m0 = occ_vec(b, T, 0)
    pu1 = low3_u_dist(b, lo, hi)
    m1 = sum(p * occ_vec(b, T - 6, u) for u, p in enumerate(pu1) if p > 0)
    pu2, f, nused, how = lead_u_dist(b, lo, hi, D2, D3, seed)
    m2 = sum(p * occ_vec(b, T - f, u) for u, p in enumerate(pu2) if p > 0)
    P = ds_joint(b, T)
    Pk = P.sum(axis=1); Pc = P.sum(axis=0)
    assert np.allclose(Pk[max(0, b - 8):], m0[max(0, b - 8):], rtol=1e-9, atol=1e-300), (b, T)
    w = class_weights(b, lo, hi)
    ds = np.array([(w * P[k] / Pc).sum() / Pk[k] if Pk[k] > 0 else np.nan for k in range(b + 1)])
    return dict(b=b, T=T, lo=lo, hi=hi, N=N, D2=D2, D3=D3, f=f, nused=nused, how=how,
                E_M0=N * m0, E_M1=N * m1, E_M2=N * m2, DS=ds)

BASES = [b for b in range(12, 37)]

def seed_for(b, T):
    return SEED0 * 1000 + b * 10 + (T - b + 1)

def predict():
    rows = []
    for b in BASES:
        for T in (b - 1, b, b + 1):
            r = merged_range(b, T)
            if r is None:
                print(f"b{b} T={T}: no n", flush=True); continue
            t0 = time.time()
            res = model_class(b, T, *r, seed_for(b, T))
            for k in range(b + 1):
                E_lead = res["E_M2"][k] * res["DS"][k]; E_nolead = res["E_M1"][k] * res["DS"][k]
                rows.append(dict(base=b, T=T, K=k, u=b - k, v=T - k, N=res["N"], E_lead=E_lead, E_nolead=E_nolead,
                                 E_M0=res["E_M0"][k], DS=res["DS"][k], D2=res["D2"], D3=res["D3"], f=res["f"],
                                 lead_n=res["nused"], lead_how=res["how"], lo=res["lo"], hi=res["hi"]))
            print(f"b{b} T={T} [{res['lo']},{res['hi']}) N={res['N']:.3e} D2={res['D2']} D3={res['D3']} "
                  f"lead: {res['how']} ({time.time()-t0:.1f}s)", flush=True)
    with open(f"{REP}/model/model_all.csv", "w", newline="") as fh:
        wr = csv.DictWriter(fh, fieldnames=list(rows[0].keys())); wr.writeheader()
        for r in rows:
            wr.writerow({k: (repr(float(v)) if isinstance(v, (float, np.floating)) else v) for k, v in r.items()})

def check():
    """T = b: the L8 stored range (what L8 modelled) vs L8/data/models.csv; and length_range for the record."""
    bases = {r["id"]: r for r in json.load(open(f"{L8}/data/bases.json"))}
    ref = {}
    for r in csv.DictReader(open(f"{L8}/data/models.csv")):
        ref[(int(r["base"]), int(r["d"]))] = r
    out = []
    for b in BASES:
        if b not in bases or not bases[b]["distribution"]: continue
        lo, hi = int(bases[b]["range_start"]), int(bases[b]["range_end"])
        lr = merged_range(b, b)
        res = model_class(b, b, lo, hi, seed_for(b, b) + 7)
        for d in (2, 3, 4):
            k = b - d; R = ref[(b, d)]
            out.append(dict(base=b, d=d, N_stored=hi - lo, N_class=(lr[1] - lr[0]) if lr else 0,
                            mine_lead=res["E_M2"][k] * res["DS"][k], l8_lead=float(R["E_M2_1"]) * float(R["DS"]),
                            mine_nolead=res["E_M1"][k] * res["DS"][k], l8_nolead=float(R["E_M1_3"]) * float(R["DS"]),
                            obs=int(R["obs"])))
        print(f"b{b} done", flush=True)
    with open(f"{REP}/model/check_Tb.csv", "w", newline="") as fh:
        wr = csv.DictWriter(fh, fieldnames=list(out[0].keys())); wr.writeheader(); wr.writerows(out)
    print("pooled 12-36:")
    for d in (2, 3, 4):
        s = {k: sum(r[k] for r in out if r["d"] == d) for k in ("mine_lead", "l8_lead", "mine_nolead", "l8_nolead", "obs")}
        print(f" d={d}: lead mine {s['mine_lead']:.2f} L8 {s['l8_lead']:.2f} ratio {s['mine_lead']/s['l8_lead']:.5f} | "
              f"nolead mine {s['mine_nolead']:.2f} L8 {s['l8_nolead']:.2f} ratio {s['mine_nolead']/s['l8_nolead']:.5f} | obs {s['obs']}")
    worst = max(out, key=lambda r: abs(r["mine_lead"] / r["l8_lead"] - 1))
    worst2 = max(out, key=lambda r: abs(r["mine_nolead"] / r["l8_nolead"] - 1))
    print("worst per-base lead:", worst["base"], worst["d"], worst["mine_lead"] / worst["l8_lead"])
    print("worst per-base nolead:", worst2["base"], worst2["d"], worst2["mine_nolead"] / worst2["l8_nolead"])

if __name__ == "__main__":
    {"check": check, "predict": predict}[sys.argv[1]]()
