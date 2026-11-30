# A look-elsewhere p-value for the length-b two-missing deficit (512 against 582)

Script `posthoc.py` (input `L8/data/models.csv`: per-base observed counts and E = E_M2_1 × DS, bases 12–50);
output `posthoc.log`. numpy `default_rng(202611305)`, 10⁶ simulations per setting.

## Statistic, fixed before simulating

- **The inspected bins** (`L8/RESULTS.md` tables): pooled d = 1…6; four base groups (12–24, 25–34, 35–44, 45–50)
  at d = 1…4; live (R_b > 0) and dead (R_b = 0) at d = 1…4. 30 bins in all, nested. d = 0 is left out: an event
  there is a nice number, not a fit residual.
- **Per bin:** z = sign(O − E) · sqrt(2[O ln(O/E) − (O − E)]) / sqrt(1 + s²E). This is the signed Poisson deviance, which is close
  to normal even at E ≈ 1. The variance is inflated from E to E + (sE)² for a model error of relative size s, so
  the bins with 10⁶–10⁹ events cannot dominate. Primary s = 0.5 %, the middle of the known 0.2–0.6 %.
- **Global:** max |z| over the 30 bins. It is two-sided, because an excess would have been flagged as readily. A
  deficit-only version (min z) is given too.
- **The anomaly's own value:** pooled d = 2, O = 512, E = 581.5, ratio 0.880, **z = −2.92**.

## Null simulated

- A model error g_d ~ N(0, s²) common to every base at depth d (multiplicative), so nested bins share it.
- Then O_{base,d} ~ Poisson(E_{base,d} · e^{g_d}), independently, and the 30 bins re-aggregated.
- Variant: an extra independent 1.1 % error per (base, d), the per-cell excess scatter measured at length b. The
  statistic's variance then carries the matching term.

## Result

| s | per-base extra | P(max \|z\| ≥ 2.92) | P(min z ≤ −2.92) | P(max \|z\| ≥ observed max) |
|---|---|---|---|---|
| **0.5 %** | 0 | **0.068** | 0.033 | 0.028 |
| 0.5 % | 1.1 % | 0.076 | 0.036 | 0.031 |
| 0.2 % | 0 | 0.071 | 0.034 | 0.028 |
| 0.6 % | 0 | 0.068 | 0.032 | 0.028 |
| 1.0 % | 0 | 0.075 | 0.035 | 0.030 |

Monte Carlo SE ±0.0003.

- **Look-elsewhere-aware p ≈ 0.07 two-sided (0.033 for "some bin this low"), against a nominal 0.0035 for the
  d = 2 bin alone.** The search over 30 bins costs a factor of about 20.
- **The largest residual in the real data is not the pooled bin.** It is "live d = 2": 356 against 420.8 (0.846),
  z = −3.23. Taking the observed maximum as the threshold gives p = 0.028.
- Robust to the allowance: s from 0.2 % to 1 % and the per-base variant move p by under 0.01. At these z every
  near-tail bin is Poisson-dominated.

## Caveats

- **The per-base table was inspected too.** RESULTS also shows per-base ratios at b − 2…b − 4. Adding those bins
  to the search could only raise p; it is left out because the brief lists the pooled, group and live/dead views.
- **August.** The d = 2 bin was first flagged in August on about 70 % of these same data. This p treats today's
  table as the search. Counting that earlier look as a separate search would not lower p.
- **Small bins.** The deviance z for bins with E ≈ 1 is only approximately normal, but the simulation uses the same
  statistic on both sides, so p is exact for the stated statistic.
