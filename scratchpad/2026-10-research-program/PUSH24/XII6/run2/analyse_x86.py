"""run2 v1: x86 cost ratio from v1/timing_x86.log (b, bridge, c12x run, c12x fast chkstep 16; user CPU s on eventeo).
First 48 rows = random sample; stratified by b mod 5 (each class 1/4 of the bases).  python3 -I analyse_x86.py v1/timing_x86.log"""
import sys
rows = [tuple(float(x) for x in l.split()) for l in open(sys.argv[1]) if l[0].isdigit()]
rnd, test = rows[:48], rows[48:]
cls = {}
for r in rnd: cls.setdefault({0: 0, 4: 1, 3: 2, 2: 3}[int(r[0]) % 5], []).append(r)
kb = {}; kr = {}; kf = {}
for n in sorted(cls):
    rs = cls[n]; sb = sum(r[0] for r in rs)
    kb[n] = sum(r[1] for r in rs) / sb; kr[n] = sum(r[2] for r in rs) / sb; kf[n] = sum(r[3] for r in rs) / sb
    print("need %d: %2d bases, k_bridge %.3e, run/bridge %.3f, fast16/bridge %.3f, run/fast16 %.3f" % (n, len(rs), kb[n], kr[n] / kb[n], kf[n] / kb[n], kr[n] / kf[n]))
Kb, Kr, Kf = (sum(d.values()) / 4 for d in (kb, kr, kf))
print("stratified: run/bridge %.3f, fast16/bridge %.3f; high-side check on every digit adds %.1f%% to the total" % (Kr / Kb, Kf / Kb, 100 * (Kr / Kf - 1)))
print("bridge k on eventeo %.3e s per unit b -> %.0f eventeo core-hours for the range" % (Kb, Kb * 1.02e14 / 3600))
for nm, K in (("run (v1, production)", Kr), ("fast16", Kf)):
    r = K / Kb
    print("%s: x%.3f -> planned 7,300 (5,100-9,500) -> %.0f (%.0f-%.0f) cluster core-hours" % (nm, r, 7300 * r, 5100 * r, 9500 * r))
print("test bases (b, bridge, run, fast16, run/bridge):")
for r in test: print("  %9d %7.2f %7.2f %7.2f %.2f" % (r[0], r[1], r[2], r[3], r[2] / r[1]))
