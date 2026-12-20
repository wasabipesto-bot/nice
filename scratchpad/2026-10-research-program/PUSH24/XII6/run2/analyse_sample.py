"""run2: cost ratio c12x / bridge from sample.log (lines: b t_bridge t_c12x_cmp t_c12x_lean, CPU s on the M4).
First 48 lines = random sample (seed 20261220); the rest = the nine test bases.  Usage: python3 -I analyse_sample.py sample.log"""
import sys, math
rows = []
for ln in open(sys.argv[1]):
    p = ln.split()
    if len(p) == 4 and p[0].isdigit():
        rows.append((int(p[0]), float(p[1]), float(p[2]), float(p[3])))
rnd, test = rows[:48], rows[48:]
def fit(pts):  # least-squares slope of log t on log b
    xs = [math.log(b) for b, t in pts]; ys = [math.log(t) for b, t in pts]
    mx, my = sum(xs) / len(xs), sum(ys) / len(ys)
    return sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs)
names = ["bridge", "c12x-cmp", "c12x-lean"]
print("random sample: %d bases, %d with b = 0 mod 5 (need 0)" % (len(rnd), sum(1 for r in rnd if r[0] % 5 == 0)))
for i, nm in enumerate(names):
    k = sum(r[1 + i] for r in rnd) / sum(r[0] for r in rnd)
    print("  %-10s k = %.3e CPU-s per unit b (sum t / sum b); exponent of t in b: %.2f" % (nm, k, fit([(r[0], r[1 + i]) for r in rnd])))
# stratified by need = 5L - b (b mod 5: 0 -> 0, 4 -> 1, 3 -> 2, 2 -> 3), each class weight 1/4 of the bases
cls = {}
for r in rnd:
    cls.setdefault({0: 0, 4: 1, 3: 2, 2: 3}[r[0] % 5], []).append(r)
print("  by need (bases, k_bridge, ratio cmp, ratio lean):")
kb = {}; kc = {}; kl = {}
for n in sorted(cls):
    rs = cls[n]; sb = sum(r[0] for r in rs)
    kb[n] = sum(r[1] for r in rs) / sb; kc[n] = sum(r[2] for r in rs) / sb; kl[n] = sum(r[3] for r in rs) / sb
    print("    need %d: %2d bases, k_bridge %.3e, cmp/bridge %.2f, lean/bridge %.2f" % (n, len(rs), kb[n], kc[n] / kb[n], kl[n] / kb[n]))
Kb = sum(kb.values()) / 4; Kc = sum(kc.values()) / 4; Kl = sum(kl.values()) / 4
print("stratified ratio (each need class 1/4 of the bases): cmp/bridge %.3f, lean/bridge %.3f" % (Kc / Kb, Kl / Kb))
print("raw ratio of sums: cmp/bridge %.3f, lean/bridge %.3f" % (sum(r[2] for r in rnd) / sum(r[1] for r in rnd), sum(r[3] for r in rnd) / sum(r[1] for r in rnd)))
SB = 1.02e14  # sum of b over the run's 12,000,000 bases (README of the first package)
print("bridge on one M4 core for the whole range: %.0f core-hours (k_strat %.3e x sum b 1.02e14)" % (Kb * SB / 3600, Kb))
for nm, K in (("cmp", Kc), ("lean", Kl)):
    r = K / Kb
    print("c12x-%s: x%.3f of the first run: planned 7,300 (5,100-9,500) -> %.0f (%.0f-%.0f) cluster core-hours" % (nm, r, 7300 * r, 5100 * r, 9500 * r))
print("test bases (b, bridge, cmp, lean, cmp/bridge):")
for r in test:
    print("  %9d %6.2f %6.2f %6.2f  %.2f" % (r[0], r[1], r[2], r[3], r[2] / r[1]))
