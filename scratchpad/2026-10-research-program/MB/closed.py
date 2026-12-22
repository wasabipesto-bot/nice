"""Closed-form bounds of PROOF.md Theorems 3 and 4 evaluated against every exact LP value (AGENDA/round2/out and MB/out_lp).
Th.3: M(b,D) >= exp(-(D-1)[0.5 ln(b/(D-1)) + ln 15.17]) / 6.28   for 2 <= D <= b/4 + 1
Th.4: M(b,D) <= 2e sqrt(b+1) (2ek/b)^(k/2), k = 2 floor((D-1)/4) >= 2."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from checks import lp_values
for (b, D), v in sorted(lp_values().items()):
    v = float(v); s = f'b={b} D={D}: LP {v:.4e}'
    if 2 <= D and D - 1 <= b / 4:
        k = D - 1
        lo = math.exp(-k * (0.5 * math.log(b / k) + math.log(15.17))) / 6.28
        assert lo <= v; s += f'  Th3 lower {lo:.3e}'
    k = 2 * ((D - 1) // 4)
    if k >= 2:
        hi = 2 * math.e * math.sqrt(b + 1) * (2 * math.e * k / b) ** (k / 2)
        assert v <= hi; s += f'  Th4 upper {hi:.3e}'
    print(s)
