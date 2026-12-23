"""General (exchangeable) end tests: ends' image exactly E, |E| = eL <= lam L; best Z at rate .85 per window cap.
Uses surj_fine.best (saddle-point R_end, smallest feasible q).  Grid n = 200 in lam and e/lam."""
import sys; sys.path.insert(0, '.')
from surj_fine import best
for rate in (.85, .867):
    for cap in (1/3, .36, .40, .45, .50, .60, .80, .999):
        s = best(rate, cap, n=200)
        print(f"rate {rate} cap {cap:.4f}: general ends best Z={s[0]:.6f} (lam={s[1]:.4f}, e={s[2]:.4f}, q={s[3]:.4f})", flush=True)
