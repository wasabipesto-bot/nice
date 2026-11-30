# REP.2 held-out test, declared before any count is seen (2026-11-30, written ~05:55 UTC)

Predictions: `predictions.csv`, frozen 2026-11-30T05:48:49Z, sha256
`94e72ef2a6e1a2fc3f9721960ce5509a3ed483736d7eb0793a4bdf9d1a9ace47` (`FROZEN.txt`). The modeller has not read
`REP/count/` and has counted no distinct digits of real n at length b ± 1.

## Definitions

- Class T: the n with len(n²) + len(n³) = T in base b (`REP/exposure.py` `length_range`). K = distinct digits of
  n²‖n³; cell (u, v) = (b − K, T − K). Bases 12–36 (20 bases have a b − 1 class, 20 a b + 1 class).
- Observed O = the count's number of n in the cell. Expected E = sum over bases of `E_lead` (headline model,
  low-3 × top digit × digit sum). If the count's N for a base differs from `predictions.csv` N, scale that base's
  E by N_count / N first. Ratio r = O / E. Report `E_nolead` ratios alongside, not as the test.
- σ(r) = sqrt(1/E + m²), with m = 0.01 the model allowance (below). Use O-independent σ (from E) so the rule
  does not depend on the outcome.

## Primary cells (pooled over bases 12–36)

| cell | length | what it shares with the (2, 2) anomaly | E_lead | E_nolead | Poisson SE of r | σ(r) with m | 1 vs 0.88 |
|---|---|---|---|---|---|---|---|
| A = (3, 2) | b − 1 | two excess copies | 1004.86 | 1030.34 | 0.0315 | 0.0331 | 3.6 σ |
| B = (2, 3) | b + 1 | two missing symbols | 2133.83 | 2195.97 | 0.0216 | 0.0238 | 5.0 σ |

(By base group: A 247.3 at 12–24, 757.6 at 25–36; B 573.7 and 1560.2.)

**Classify each cell** (z₁ = (r − 1)/σ, z₈₈ = (r − 0.88)/σ):
- **deficit**: |z₈₈| ≤ 2 and z₁ < −2. A: 0.814 ≤ r < 0.934. B: 0.832 ≤ r ≤ 0.928.
- **no deficit**: |z₁| ≤ 2 and z₈₈ > 2. A: 0.946 < r ≤ 1.066. B: 0.952 ≤ r ≤ 1.048.
- **inconclusive**: within 2σ of both 1 and 0.88. A: 0.934 ≤ r ≤ 0.946. B: none (the hypotheses are 5σ apart).
- **partial**: more than 2σ from 1 and from 0.88 on the inside. B: 0.928 < r < 0.952 is both "> 2σ below 1"
  and "> 2σ above 0.88"; call it a partial deficit and quote r with its interval.
- **other**: below 0.88 − 2σ or above 1 + 2σ (A: r < 0.814 or r > 1.066; B: r < 0.832 or r > 1.048). This is
  outside both readings and means the model is off in the new class, not a transfer of the anomaly.

**Read the pair:**

| A (3, 2) at b − 1 | B (2, 3) at b + 1 | conclusion |
|---|---|---|
| no deficit | deficit | **the deficit follows two missing symbols** |
| deficit | no deficit | **it follows two excess copies** |
| deficit | deficit | **both** (a property of being two steps from a perfect string in either direction, or a general near-tail deficit) |
| no deficit | no deficit | **neither**: no transferable deficit at about the ±6 % (2σ of B) / ±7 % (A) level; the (2, 2) anomaly is specific to length b or a fluctuation |
| anything else | | report r, its interval and the class; no headline |

## Model validity gate (apply first)

The model's error at length b: pooled over bases 12–36, the cells with at least 1,000 events (d = 3, 4, 5, 6) have
O / E_lead = 0.9997, 1.0016, 0.9962, 0.9960; over bases 12–50, 0.9945, 0.9985, 0.9980, 0.9980. So the pooled
error is at most 0.6 %. Per-base cells with ≥ 1,000 events scatter by 1.1 % rms beyond Poisson (46 cells, bases
12–36; median |r − 1| 0.7 %, worst 4.7 %). A primary cell pools ~20 bases, so its model error is about
sqrt(0.6² + (1.1/√8)² + 0.2² sampling) ≈ 0.75 %; m = 1 % allows a little for the untested transfer to T ≠ b.

Check the well-populated cells at the new lengths before reading A and B:

| cell | length | E_lead |
|---|---|---|
| (4, 3) | b − 1 | 26,938.6 |
| (5, 4) | b − 1 | 468,516 |
| (3, 4) | b + 1 | 59,253.3 |
| (4, 5) | b + 1 | 1,058,055 |

If all four have |r − 1| ≤ 2 % the model transfers and the table above applies as written. If any is off by more
than 2 %, the model itself is wrong at that length: say so, and read A and B relative to their deeper neighbour
(A / (4, 3), B / (3, 4)) as the anomaly-transfer statistic, with σ from both cells' E and m = 1 %.

## Secondary cells (report; no decision attached)

- **(2, 1) at b − 1** (two missing, one excess): E 22.85. **(1, 2) at b + 1** (one missing, two excess): E 46.50.
  These are the other carriers of "two missing" and "two excess"; too small to decide (0.6 σ and 0.8 σ between 1
  and 0.88), but they should lean the same way as B and A respectively if a transfer is real. Report with exact
  Poisson (Garwood) intervals.
- **(1, 0) at b − 1** E 0.25 and **(0, 1) at b + 1** E 0.49 (all bases, including K rows below 0.01). Report the
  counts; any event here is listed by n.
- The four gate cells above, and (6, 5), (5, 6): ratios r, as a check of the model at depth.
- A and B split by base group (12–24, 25–36), and A and B with E_nolead.
- For context only: the length-b (2, 2) cell over the same bases 12–36 was 205 against 243.7 (0.84).
