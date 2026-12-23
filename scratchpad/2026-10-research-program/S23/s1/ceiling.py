# Value ceiling of the search: per-base odds (lam) and model cost from the program's cost-probability curve.
import json, math, sys
d = json.load(open(sys.argv[1]))
rows = sorted({r['base']: r for r in d['curve']}.values(), key=lambda r: r['base'])
cum = 0.0
print("base  lam        cost_usd     cost/prev  lam/cost   cum_lam_from58")
prev = None
for r in rows:
    cum += r['lam']
    ratio = (r['cost'] / prev['cost']) if prev else float('nan')
    print(f"{r['base']:4d}  {r['lam']:.3e}  {r['cost']:.3e}  {ratio:9.2f}  {r['lam']/r['cost']:.2e}  {cum:.4f}")
    prev = r
