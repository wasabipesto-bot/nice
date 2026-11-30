"""Look-elsewhere p-value for the L8 d = 2 deficit (512 vs 582) under the headline model E_M2_1 x DS.

Inspected bins (L8/RESULTS.md tables): pooled bases 12-50 at d = 1..6; four base groups (12-24, 25-34, 35-44,
45-50) at d = 1..4; live (R_b > 0) / dead (R_b = 0) at d = 1..4. 30 bins. d = 0 is not a fit bin (a d = 0 event is
a nice number) and is left out.

Statistic per bin: z = sign(O - E) sqrt(2 [O ln(O/E) - (O - E)]) / sqrt(1 + s^2 E)   (signed Poisson deviance,
variance inflated from E to E + (sE)^2 for a model error of relative size s). Global statistic: max |z| over
the inspected bins (two-sided: an excess would have been flagged as readily as a deficit); also min z (deficits).

Null: per-depth common model error g_d ~ N(0, s^2) (multiplicative, exp(g_d), shared by every base at that depth,
so nested bins share it), then O_{base,d} ~ Poisson(E_{base,d} exp(g_d)) independently. Variant: independent
error per (base, d) of relative size s_base = 1.1 % (the T = b per-cell excess scatter) on top; the statistic's
variance then also carries s_base^2 sum_i E_i^2 over the bases in the bin."""
import csv, math, sys
import numpy as np

SEED = 20261130_5
rows = [r for r in csv.DictReader(open("/home/claude/projects/nice/scratchpad/2026-10-research-program/L8/data/models.csv"))
        if int(r["base"]) >= 12]
bases = sorted({int(r["base"]) for r in rows})
D = list(range(1, 7))
E = np.zeros((len(bases), len(D))); O = np.zeros_like(E); R = {}
for r in rows:
    b, d = int(r["base"]), int(r["d"])
    R[b] = int(r["R_b"])
    if d in D:
        i, j = bases.index(b), D.index(d)
        E[i, j] = float(r["E_M2_1"]) * float(r["DS"]); O[i, j] = int(r["obs"])
groups = {"12-24": (12, 24), "25-34": (25, 34), "35-44": (35, 44), "45-50": (45, 50)}
bins = []   # (label, base mask, depth index)
for d in D: bins.append((f"pooled d={d}", np.ones(len(bases), bool), D.index(d)))
for g, (lo, hi) in groups.items():
    m = np.array([lo <= b <= hi for b in bases])
    for d in range(1, 5): bins.append((f"{g} d={d}", m, D.index(d)))
for lab, live in (("live", True), ("dead", False)):
    m = np.array([(R[b] > 0) == live for b in bases])
    for d in range(1, 5): bins.append((f"{lab} d={d}", m, D.index(d)))
M = np.stack([np.outer(mask, np.eye(len(D))[j]).ravel() for _, mask, j in bins], axis=1)   # (bases*D, bins)
Eb = E.ravel() @ M; Ob = O.ravel() @ M

SQ = (E.ravel() ** 2) @ M          # sum of E_i^2 over the bases in each bin
def zstat(Ob, Eb, s, s_base=0.0, SQb=None):
    Ob = np.asarray(Ob, float); Eb = np.asarray(Eb, float)
    extra = s * s * Eb * Eb + (s_base * s_base * (SQ if SQb is None else SQb))
    t = np.where(Ob > 0, Ob * np.log(np.where(Ob > 0, Ob, 1) / Eb), 0.0) - (Ob - Eb)
    return np.sign(Ob - Eb) * np.sqrt(np.maximum(2 * t, 0)) / np.sqrt(1 + extra / Eb)

def simulate(s, s_base, nsim, rng, chunk=50_000):
    mx = np.empty(nsim); mn = np.empty(nsim); done = 0
    while done < nsim:
        k = min(chunk, nsim - done)
        g = rng.normal(0, s, size=(k, 1, len(D)))
        mu = E[None] * np.exp(g)
        if s_base: mu = mu * np.exp(rng.normal(0, s_base, size=mu.shape))
        X = rng.poisson(mu).reshape(k, -1).astype(float)
        z = zstat(X @ M, Eb[None], s, s_base)
        mx[done:done + k] = np.abs(z).max(axis=1); mn[done:done + k] = z.min(axis=1); done += k
    return mx, mn

NSIM = int(sys.argv[1]) if len(sys.argv) > 1 else 1_000_000
rng = np.random.default_rng(SEED)
print(f"seed {SEED}, nsim {NSIM}, {len(bins)} bins, bases {bases[0]}-{bases[-1]} ({len(bases)})")
for s in (0.005, 0.002, 0.006, 0.010):
    z = zstat(Ob, Eb, s)
    i2 = [l for l, _, _ in bins].index("pooled d=2"); z2 = z[i2]
    imax = int(np.argmax(np.abs(z)))
    print(f"\ns = {s:.3f}: anomaly pooled d=2 O={Ob[i2]:.0f} E={Eb[i2]:.1f} z={z2:+.3f}; observed max |z| = {abs(z[imax]):.3f} at '{bins[imax][0]}'")
    if s == 0.005:
        for (l, _, _), o, e, zz in zip(bins, Ob, Eb, z):
            print(f"   {l:14s} O {o:>14.0f} E {e:16.2f} ratio {o/e:7.4f} z {zz:+7.3f}")
    for s_base in (0.0, 0.011):
        z = zstat(Ob, Eb, s, s_base); z2 = z[i2]; imax = int(np.argmax(np.abs(z)))
        mx, mn = simulate(s, s_base, NSIM, rng)
        p_two = (mx >= abs(z2)).mean(); p_low = (mn <= z2).mean(); p_obsmax = (mx >= abs(z[imax])).mean()
        se = math.sqrt(p_two * (1 - p_two) / NSIM)
        print(f"   per-base extra {s_base:.3f}: P(max|z| >= {abs(z2):.3f}) = {p_two:.4f} (+-{se:.4f}); "
              f"P(min z <= {z2:.3f}) = {p_low:.4f}; P(max|z| >= observed max {abs(z[imax]):.3f} '{bins[imax][0]}') = {p_obsmax:.4f}")
nominal = math.erfc(abs(zstat(Ob, Eb, 0.005)[[l for l, _, _ in bins].index('pooled d=2')]) / math.sqrt(2))
print(f"\nnominal two-sided p of the d=2 bin alone (normal on z, s=0.005): {nominal:.4f}")
