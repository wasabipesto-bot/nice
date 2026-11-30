# REP.2 modeller: notes

## 0. Declared before computing (written 2026-11-30 05:45 UTC by file time, before any code was run)

**How the factors combine at T ≠ b.** Exactly as at T = b: E(K = k) = N × P_struct(K = k) × DS_T(k), a product.

- P_struct: the fixed positions of n²‖n³ (the three lowest digits of each power; for the lead model also the top
  digit of each power) hold u distinct values with the distribution P(u) taken from the real numbers; the other
  T − f digits are iid uniform over the b symbols, so P_struct(K = k) = Σ_u P(u) · Occ(k | u present, T − f draws).
- DS_T(k) = Σ_c w_c · P_T(k | S ≡ c) / P_T(k): P_T is the exact law of (K, digit sum mod b − 1) for T iid uniform
  digits; w_c is the share of the real n in the class with n² + n³ ≡ c (mod b − 1).
- Why a product: it is what the earlier work did (and what the project's λ does at k = b), so the T = b check
  tests exactly the same model, and a held-out test must apply the *same* model to the new classes, not a
  re-fitted one. The interaction term is second order: DS_T is within a few per cent of 1 at every cell that
  matters (at T ≠ b there is no pandigital target, so the digit-sum constraint is weaker still, except at the
  edge cell (1, 0) of length b − 1, where the residue pins the missing symbol mod b − 1 and DS can be far from 1;
  that cell has E ≈ 0.1 and is not part of the test).
- Fixed positions when a power is short: positions {0, 1, 2} and, for the lead model, the top position D − 1 of
  each power of D digits, intersected with [0, D); a position is never counted twice. f = |fixed set|.
- Low-digit and class weights: exact counts of each residue n mod b³ and n mod b − 1 over the real range (this is
  the same as enumerating the actual n for short ranges and as uniform residues up to O(b³/N) for long ones).
- Leading digits: every n when the class holds ≤ 2·10⁶ numbers, otherwise 10⁶ uniform samples (Python `random`,
  seed recorded per base and class); for those n the low three digits of each power are taken from the same n,
  as `L8/models.py` does for M2_1.
- E_lead = M2_1 × DS (headline), E_nolead = M1_3 × DS.

## 1. What was built

- `model.py`: the L8 model with the length as a parameter. `check` runs T = b on the L8 stored ranges and compares
  with `L8/data/models.csv` (→ `check_Tb.csv`). `predict` runs T = b − 1, b, b + 1 for bases 12–36 on the
  `length_range` classes (→ `model_all.csv`, every K, plus E_M0 and DS; `predict.log` has ranges, D2/D3, seeds).
- `freeze.py` → `predictions.csv` (T = b ± 1, K ≤ T, K ≥ 1, E_lead or E_nolead ≥ 0.01; 711 rows), made read-only;
  `FROZEN.txt` has the time (05:48:49Z) and sha256.
- `pooled.py` (pooled cell sums), `model_error.py` (model error at length b), `posthoc.py` → `posthoc.log`.
- Each class is one interval (D2 + D3 is monotone in n), with one (D2, D3); D2, D3 ≥ 4 everywhere, so the eight
  fixed positions are distinct. No n at T = b − 1 for b = 12, 17, 22, 27, 32 and at T = b + 1 for b = 15, 20, 25,
  30, 35; none at T = b for b ≡ 1 (mod 5). 20 bases in each class.

## 2. The check at T = b (item 2): passed

| d | E_lead mine | L8 E_M2_1 × DS | ratio | E_nolead mine | L8 E_M1_3 × DS | ratio |
|---|---|---|---|---|---|---|
| 2 | 243.71 | 243.68 | 1.0001 | 251.21 | 251.21 | 1.0000 |
| 3 | 7,891.2 | 7,888.5 | 1.0003 | 8,063.23 | 8,063.23 | 1.0000 |
| 4 | 164,662.9 | 164,575.8 | 1.0005 | 167,439.18 | 167,439.21 | 1.0000 |

Pooled over the 20 bases 12–36 with data. Per base the worst cell is 1.0026 (b34, d = 2, lead); without the lead
digit the worst is 1 − 5·10⁻⁶. The lead-model differences are the 10⁶-sample noise (different seeds). The class
from `length_range` is the stored range plus one n at 14 of the 20 bases (the known range_end off-by-one).

## 3. Results in brief

| cell | length | E_lead | E_nolead | uniform-digit E (exposure.py) |
|---|---|---|---|---|
| (3, 2) | b − 1 | 1004.86 | 1030.34 | 1196.03 |
| (2, 3) | b + 1 | 2133.83 | 2195.97 | 2502.79 |
| (2, 1) | b − 1 | 22.85 | 23.80 | 28.56 |
| (1, 2) | b + 1 | 46.50 | 47.80 | 55.76 |

Post-hoc p for the length-b anomaly: 0.068 two-sided over the 30 inspected bins (0.033 deficit-only). The nominal
p is 0.0035. See `POSTHOC.md`. The test is declared in `TEST.md`.

## 4. What surprised me, and caveats

- **The structure factors cut the exposures by 15–16 %** below the uniform-digit sizing: the low-three-digit
  factor and the leading digit, as at length b. The two hypotheses are now 3.6 σ apart in A and 5.0 σ in B, with
  a 1 % model allowance, not the 4–6 σ of the REP.1 sizing.
- **The deficit is strong inside the test's own bases.** Over bases 12–36 the length-b (2, 2) cell is 205 against
  243.7 (0.84), stronger than the 0.88 over 12–50.
- **DS barely matters at the test cells:** 0.995–1.008 at (3, 2), 0.999–1.005 at (2, 3). It reaches 0.93–1.20
  only at the edge cells (1, 0) and (0, 1), where the residue pins the missing or doubled symbol mod b − 1. So
  the product rule is not what decides A or B.
- **Short classes are partly described rather than modelled.** At bases 12–19 the eight fixed positions are 8 of
  11–20 digits, and they are taken from the actual n, as in L8. Bases 12–24 carry about a quarter of A's and B's
  expectation.
- **The largest length-b residual is the live subset at d = 2** (0.846, z −3.2), not the pooled bin.
- Nothing under `REP/count/` was read. No distinct-digit count of a real n at length b ± 1 was computed, and only
  the lead digit and the low three digits of each power were taken from real n. No tool or permission was denied.
