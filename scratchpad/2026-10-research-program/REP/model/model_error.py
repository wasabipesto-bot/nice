"""Model error at T = b, from L8/data/models.csv (obs = API counts, E = E_M2_1 x DS and E_M1_3 x DS)."""
import csv, math
rows = [r for r in csv.DictReader(open("/home/claude/projects/nice/scratchpad/2026-10-research-program/L8/data/models.csv")) if int(r["base"]) >= 12]
for lab, hi in (("12-36", 36), ("12-50", 50)):
    print(f"== bases {lab}")
    for col in ("E_M2_1", "E_M1_3"):
        print(f" model {col} x DS")
        for d in range(0, 7):
            rr = [r for r in rows if int(r["d"]) == d and int(r["base"]) <= hi]
            O = sum(int(r["obs"]) for r in rr); E = sum(float(r[col]) * float(r["DS"]) for r in rr)
            print(f"  d={d} pooled obs {O:>14d} E {E:16.2f} ratio {O/E:.5f} poisson-sd {1/math.sqrt(max(E,1e-9)):.5f}")
        # per-base cells with >= 1000 events: excess relative scatter
        cells = [(int(r["obs"]), float(r[col]) * float(r["DS"])) for r in rows if int(r["base"]) <= hi and int(r["obs"]) >= 1000]
        devs = [(o / e - 1) for o, e in cells]
        ex = [((o - e) ** 2 - e) / e ** 2 for o, e in cells]     # unbiased estimate of sigma_model^2 per cell
        s2 = sum(ex) / len(ex)
        print(f"  per-base cells >=1000 events: n={len(cells)} median |ratio-1| {sorted(abs(x) for x in devs)[len(devs)//2]:.4f} "
              f"max |ratio-1| {max(abs(x) for x in devs):.4f}  excess rms sigma_model {math.sqrt(max(s2,0)):.4f}")
