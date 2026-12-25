# summ.py (C4-M2): one table line per (b, s) from runS.out (mode 1) and runH.out (mode 0, hard-shape statistics)
import re, sys
rows = {}
hard = {}
pend = None
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'  hard shapes .*: (\d+); largest max_c kub/\(6D\) among them ([\d.]+) at h=(\d+) al=(\d+) be=(\d+) \(kub=(\d+), g=(\d+)\)', line)
        if m: pend = m.groups(); continue
        m = re.match(r'b=(\d+) s=(\d+) B=(\d+) Pmax=(\d+): shapes with g>=6D (\d+); shapes with max kub>=6D (\d+); verified blocks (\d+); largest max_c kub/\(6D\) ([\d.]+) at h=(\d+) al=(\d+) be=(\d+)', line)
        if m:
            k = (int(m.group(1)), int(m.group(2)), int(m.group(4)))
            rows[k] = m.groups()
            if pend: hard[k] = pend
            pend = None
for k in sorted(rows):
    r = rows[k]; h = hard.get(k)
    hs = f"hard shapes {h[0]}, max ratio {h[1]} (h={h[2]}, al={h[3]}, be={h[4]}, kub={h[5]})" if h else "hard: not computed (mode 1 run)"
    print(f"b={k[0]} s={k[1]} B={r[2]} Pmax={k[2]}: shapes g>=6D {r[4]}, kub>=6D {r[5]}, blocks {r[6]}, max ratio {r[7]} (h={r[8]}, al={r[9]}, be={r[10]}); {hs}")
