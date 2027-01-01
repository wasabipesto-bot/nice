# Pull request 328 (`continuous-time`, claim 327), referee B

Method B: foundations first (`B/FIRST.md`, written from TRANSFER.md §3, C4.37, C4.89, C4.90 and the recorded Lean
statements before any proof of the contribution was read), then own programs in `B/` (exact rationals; Decimal at
50 digits or double precision where stated), then the six modules read line by line. Lean not compiled by me.
Conjecture 4 is OPEN; nothing here bears on it.

## Verdict

**PROVED AS STATED**: all 19 theorems and 3 definitions, given the recorded statements listed under "Dependence"
exactly as their Lean sources state them. No error, no gap, no counterexample, no hypothesis that nothing
satisfies. My own derivation (FIRST.md §§2–4) has the same steps, the same per-step bounds (16/N, 4/(Nw), 16/(Nw);
B(w/2) twice) and the same constant 512π + 1. Every case computed holds; every mutant that can fail fails; the
others are reported as room. The end statements have no content at a reachable size: (512π + 1)·b^(−3γi) ≤
(512π + 1)·b^(−300) ≈ 10^(−1706.49) at the smallest admissible point b = 500,010, i ≥ 50,001.

**Recordable statement.** Under exactly the hypotheses of `on_sample` of C4.90 (b ≥ 2, c, γ > 0, 100γ <
min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, N ≥ b^((1−c+6γ)d), H ≥ 1, H|β| ≤ b^(−γi), |F| ≤ 2 and the ASSUMED
Lipschitz bound |F(z) − F(v)| ≤ 8πD‖z − v‖₁ for F = Σ_(|k|∞≤D) a_k e(k·z), D = ⌈b^(⌊ci⌋+γi)⌉), for every real ξ:
|E_j|A(t_j, Z_j)|² − Σ_k |a_k|²·4∫_[1/2,3/4) |p_k(t)|² dt| ≤ (512π + 1)·b^(−3γi) (Lebesgue integral, sample of
[1/2, 3/4)); and |E_j G(t_j)A(t_j, Z_j)|² ≤ S + (512π + 1)·b^(−3γi) for every G with |G| ≤ 1 on the sample.
For a trigonometric polynomial with the two regularity hypotheses; not the record's convolution; the right side of
(6) only.

## 1. The 19 theorems (question 1)

Each: "confirmed" = by my own derivation (FIRST.md) and on every case computed, given the recorded statements
it uses; the proof read line by line agrees step for step.
- `CTWeights` (**confirmed**). `cell_error` (every j ∈ ℕ, not only j < M): |n_j − Nw| < 1 and |n − N/4| < 1 by
  `window_card`, |n_j − 4wn| ≤ 1 + 4w ≤ 2, n ≥ N/8 by `full_count`, so ≤ 2/n ≤ 16/N: my §2 exactly.
  `weight_error`: M·16/N = 4/(Nw) from Mw = 1/4. `replace_weights`: ×4. Tested (`B/counts.py`, exact rationals): 106,110 cases (15 values of M up to 40,
  393 values of N from 1 to 799.99, integral and not, 18 shifts each, negative, large and 81,386 exact boundary
  hits; cells j < M + 3, so also beyond the window; 87,758 with unequal counts, 18,272 with an empty cell, 794
  with an empty window): 0 failures of |n_j − Nw| < 1, |n − N/4| < 1, Σ_(j<M) n_j = n and of the three bounds
  (v chosen adversarially, v_j = 4·sign). Largest ratio to the bound on Grid cases: 0.344 (`cell_error`), 0.144
  (the other two). **Room**: 33,480 of the cases violate Nw ≥ 2 and none fails: by FIRST §2 the three bounds hold
  for every N, w > 0 with Mw = 1/4 (for Nw < 2 the two sums are ≤ 2 < 4/(Nw) and ≤ 8 < 16/(Nw) trivially; for
  `cell_error` n ≥ N/8 when N ≥ 8, and 16/N > 2 otherwise); Grid's 0 < R and R/N ≤ 1 are unused here.
- `CTMid` (**confirmed**). `center` = start + w/2; `center_dist`: t in the CLOSED cell of index j < M, both in
  [0, 1], distance ≤ w/2 (equality at both ends). `freeze`: each sample point goes to its cell by `cover` and
  `cell_eq`, then `power_change` at distance w/2 with the spatial point Z_j unchanged: cost B(w/2).
  `diagonal_abs`: E(t) = grid mean of |A(t, ·)|² at q = 2D + 1 ≤ 4. Every one of 3,964,240 sample points is within w/2 of the centre of its natural-floor cell, the cell
  index is < M (0 failures, exact); 64,857 points at exactly w/2 (left boundary hits).
- `CTIntegral` (**confirmed**). `adjacent`: uniform f = 4Σ_(j<M)∫ over [start j, start (j+1)] (start 0 = 1/2,
  start M = 3/4 from Mw = 1/4), for continuous f. `midpoint`: each cell costs ≤ wB, ΣwB = B/4, ×4: my §3 exactly.
  Tested (`B/midpoint.py`, exact rationals on continuous piecewise-linear f, exact modulus):
  420 random cases, 0 failures, largest error/B 0.523; a linear f gives 0.
- `CTDiagonal` (**confirmed**). `continuous_pulse`, `continuous_diagonal` (finite sums of continuous functions),
  `exchange` (integrability on Icc, restricted to Ico, then `integral_finsetSum`), `unfreeze` (`midpoint` with
  B = cost(w/2) from `diagonal_change`), `from_target` (weights first with |E| ≤ 4, then unfreeze):
  16/(Nw) + B(w/2). Tested (`B/numeric.py`, §4): unfreeze and exchange hold in every case.
- `CTScale` (**confirmed**). `absorb`: 64MG⁵ ≤ G²·XG³·G⁵ = XG^10 ≤ X³G^36 ≤ R ≤ N (uses M ≤ XG³, G² ≥ 64),
  so 16/(N·width M) = 64M/N ≤ G^(−5). `combined`: 5G^(−5) ≤ G^(−3) (G² ≥ 256) and `scaled_cost`. `total`:
  `record_scale` (c ≤ 1, 36γ ≤ 1 − 4c, γi ≥ 4 from the record's hypotheses), `sample_size` for R ≤ N, exponents
  rewritten to b^(−5γi), b^(−3γi). Tested (`B/constant.py`, π bracketed to 10^(−55) by Machin with alternating remainders):
  36 exact Scale points (X up to 1000, G from 16 to 1000, N = R, H|β| = 1/G): 0 failures, largest lhs/rhs 0.514;
  512π + 1 ∈ [1609.495438637974, 1609.495438637974] (12 decimals).
- `CTRecord` (**confirmed**). `comparison` (any Grid, any δ bounding the frozen comparison at the centres):
  B(w/2) + δ + 16/(Nw) + B(w/2) = B(w) + δ + 16/(Nw). `time_mean`: `record_grid`, `frozen` at τ = center (δ =
  4b^(−5γi)), `total`. `reduction`: `bounded_test` on the same sample, then the upper half of `time_mean`.
  Tested on 232 configurations (§4 and below): 0 failures.

## 2. The object (question 2)

- **Sample and cells**: the same `window ξ N (1/2) (1/4)` (integers with ⌈N/2 − ξ⌉ ≤ j < ⌈3N/4 − ξ⌉, t_j =
  (j + ξ)/N), the same `cell w t` = ⌊(t − 1/2)/w⌋₊ inside `observed`, the same M = `cells`, w = `width M` = 1/(4M),
  R = `level`, D = `cutoff` as `frozen` and `on_sample`; `time_mean` feeds `frozen` with τ = `center w`
  (1/2 + jw + w/2), and `comparison` takes exactly the `observed`/`target` pair that `frozen` bounds (the types
  agree symbol for symbol). Weights `weight ξ N w j` = n_j/n: the actual shares, as in `frozen`'s target.
- **Phase and 2π**: `pulse` = H^(−1)Σ_(h<H) e(hβ(2k₁t + 3k₂t²)), e(x) = exp(2πix) (C4.89's `slope`, `wave`); the
  record's p_k with P′ = (2t, 3t²), sign +.
- **Frequencies**: `box (D+1)` = [−D, D]² (all k, zero included), the record's Σ_k |F̂(k)|² with F̂(k) = a_k.
- **The integral** (`uniform f` = 4·∫ over `Set.Ico (1/2) (3/4)`, Mathlib Bochner integral for `volume`
  restricted): the factor 4 = 1/|I|; half-open or closed makes no difference (`adjacent` converts Ico → Ioc →
  interval integral); integrability proved (continuity of each |p_k|², `continuous_pulse` by `fun_prop`, then
  `integrableOn_Icc`), not assumed. `timeSpectrum` = Σ_k |a_k|²·uniform(|p_k|²) is (6)'s right side; `exchange`
  proves uniform(E) = timeSpectrum (finite sum and integral). (6)'s LEFT side (the spatial integral of |A|²) is
  not in this pull request.

## 3. Hypotheses (question 3)

`time_mean`, `reduction`: `2 ≤ b`, `0 < c`, `0 < γ`, `100γ < min c (1 − 4c)`, `⌈100/γ⌉₊ ≤ i`, `i ≤ d`,
`d ≤ b/10` (natural division), `b^((1−c+6γ)d) ≤ N`, `0 < H`, `H·|β| ≤ b^(−(γ·i))`, `Small (poly D a)`,
`Regular D (poly D a)`, any ξ; `reduction` adds G with ‖G(t_j)‖ ≤ 1 on the window. Word for word those of
`on_sample` (no extra scale hypothesis). They hold together (the record's choice: C4.92 `step_size` gives H ≥ 1
and H·β ≤ b^(−γi) for H = ⌊b^(−γi)/β⌋ in Lean; C4.88 `prepared_test` gives `Small` and `Regular` for the prepared
polynomial; the range starts at b ≥ 500,010, i ≥ 50,001: γ < 1/500 forces i > 50,000 and d ≤ ⌊b/10⌋). `d ≤ b/10`
is used only through `frozen`. Generic lemmas: `Grid M R N w` (0 < R, 0 < N, 0 < w, Mw = 1/4, Nw ≥ 2, R/N ≤ 1),
`0 < H`, `Small`, `Regular`; `absorb`/`combined` a `Scale X G R D M` and R ≤ N (at the record's parameters from
`sample_size`, C4.80: it needs no d ≤ b/10).

## 4. Constants and mutants (question 4)

- **Counts** (FIRST §2): |n_s − 4wn| < 1 + 4w ≤ 2, n > N/4 − 1 ≥ N/8: 16/N; Σ ≤ 16M/N = 4/(Nw); ×4:
  16/(Nw). As printed. **Midpoint** (FIRST §3): B at w/2 per cell ×w ×M ×4 = B. As printed. Two midpoint costs
  B(w/2) + B(w/2) = B(w) (B linear in r), against C4.90's left endpoints 2B(w).
- **Constant**: B(w) ≤ 512πY^(−3) (`scaled_cost`), 16/(Nw) = 64M/N ≤ Y^(−5) (N ≥ R ≥ X³Y^36), 4Y^(−5) + Y^(−5) ≤
  Y^(−3) (Y² ≥ 256 ≥ 5): (512π + 1)Y^(−3) ≈ 1609.4954·Y^(−3) against C4.90's (1024π + 4) ≈ 3220.9909 (ratio
  0.49969): half because the centre halves each freezing distance and the unfreezing takes the other half in place
  of C4.90's return to the sample times; +1 in place of +4 because 4Y^(−5) is absorbed with the counts rather than
  bounded by 4Y^(−3). At X = 1, G = 16 the real cost is exactly half of 512πG^(−3) (D = XG, w = 1/(XG³)).
- **Mutants** (must fail; `B/*.out`): (a) *equal weights in place of 4w*: 4w = 1/M IS the equal weight, so this
  mutant is literally no change and cannot fail (reported as room, not a pass); read as *equal weights in place of
  the actual shares n_s/n* (i.e. `replace_weights` with error 0): fails in 14 of 160 small cases (the contributed
  N = 28 example off by 1.299·10^(−3)). (b) *factor four dropped* (S/4 for S): the comparison inequality fails in 9
  of 160 small cases and 24 of 72 larger ones (N = 4000, 12001/3); in all 72 larger cases the sample mean is nearer
  S than S/4 (relative distance to S at most 0.149, all of it inside δ, the frozen comparison term); at small N
  16/(Nw) ≤ 8 swamps it. (c) *left endpoint for the midpoint*: `midpoint` with B at w/2 fails on a staircase with
  ramps w/2 apart (error 1.4989·B, all M ≤ 10); with B at w it holds (420 of 420); on the actual diagonal at small
  sizes it never fails (0 of 160, 0 of 72: room); my bookkeeping gives 1024π + 1 for left endpoints. (d) *Nw just
  below 2*: nothing fails (room, see `cell_error`; `full_count` needs it, the bounds do not). (e) *H|β| just above
  b^(−γi)*: at the record's sizes untestable; on the finite `combined` nothing fails until H|β| ≈ 2.0012/G (X = 1,
  G = 16 and 1000; X = 3, G = 16): room. (f) extra: Y just below √5 fails 5Y^(−5) ≤ Y^(−3); N = R·16^(−28) fails
  `absorb` (counts·G⁵ = 16) while N = R·16^(−20) passes: R ≤ N has room of about 16^27 at G = 16.

## 5. The rules of claim 327 (question 5), one by one

Quoted: "Stop or narrow if I need alignment of the endpoints, integer N, a special shift, an extra scale
hypothesis, a loss in the O(1/(Nw)) or O(DH|β|w) rates, or a factor counting frequencies. Require actual Mathlib
integration in t with the 4 normalization. Test unequal and exactly equal counts, endpoint inclusions, nonintegral
scales, constant and varying diagonals and a wrong-weight control."
- No alignment of endpoints: met (no relation between ξ, N and the cells; `cell_error` holds for every real ξ).
- No integer N: met (N real; my enumeration uses 233 non-integral N).
- No special shift: met (ξ arbitrary real; my shifts include negative, large and boundary-hitting ones).
- No extra scale hypothesis: met (the hypotheses of `time_mean` are those of `on_sample` word for word).
- No loss in the rates: met: weights 16/(Nw) (the record's O(1/(Nw)) with constant 4·sup|E| = 16); freezing and
  unfreezing B(w/2) each, B(r) = 256πDH|β|r, total B(w) = O(DH|β|w).
- No factor counting frequencies: met (`diagonal_change` through one spatial grid of order 2D + 1; `diagonal_abs`
  |E| ≤ 4 through the same grid; no #box anywhere).
- Actual Mathlib integration with the 4: met (`uniform`, §2).
- The tests: present in `check.py` (read): equal counts (N = 24 → (2,2,2)), unequal (N = 28 → (3,2,2), 483 of 720),
  endpoint inclusions (shifts frac(N/2), frac(3N/4)), non-integral N (N = 8m + 5i/3), constant diagonals (H = 1;
  β = 0), varying diagonal (H = 2 axis; mixed modes), a wrong-weight control (N = 28). Met.
- "Kill rules before proof" (the issue says fixed before proof): cannot be checked by me.

## 6. The contributed controls (question 6)

`check.py` read, not run; reproduced with own code (`B/controls.py`, `controls.out`): 720 cases, 483 unequal
count vectors, 0 failures of the three bounds (their numbers); N = 24 → (2, 2, 2), N = 28 → (3, 2, 2); the axis
control H = 2, k = (1, 0) at β = −1.25, 0.5, 1.75 against the closed form 1/2 + 2(sin 3x/4 − sin x/2)/x, x = 4πβ:
own Gauss–Legendre to 3·10^(−16), the 4096-midpoint rule within 8.3·10^(−9) (their tolerance 4·10^(−8));
constant diagonals give exactly 1; mixed modes (their four coefficients, H = 3, β = −0.375): S = 0.311485142903962,
the 5×5 spatial grid mean integrated in time agrees to 1.7·10^(−16), the 256-midpoint rule within 6.6·10^(−8)
(their 2·10^(−6)); wrong weights on N = 28: 1.299·10^(−3) (theirs: > 10^(−5)); the four omitted: 1/4 for 1.
The controls test the generic statements in double precision on small grids, not the record's sizes.

## 7. Differences from the recorded text (question 7)

- "Unfreeze t with continuous uniform measure on each J at the same cost": **explicit constant**: B(w/2) via
  midpoints (`unfreeze`), the freezing also at B(w/2) (`freeze`); the record freezes at an unspecified point of J.
- "Replacing Pr(J) by w/|I| costs O(1/(Nw)) in total by counting grid points": **explicit constant** 16/(Nw)
  (`replace_weights` with |E| ≤ 4); done BEFORE the unfreezing (the record's order is the other; same total).
- "(1/|I|)∫_I … dt" of (6): **narrower**: only the right side, Σ_k|F̂(k)|²·(1/|I|)∫_I|p_k|²; the spatial
  integral and the equality of the two sides of (6) are not here (claimed for 332).
- F: **narrower**: any trigonometric polynomial of degree ≤ D with |F| ≤ 2 and the ASSUMED gradient bound
  (`Regular`), not the record's convolution F = f ∗ (F_D ⊗ F_D); the record's ‖∇F‖ ≪ D is a hypothesis here.
- The error: **explicit constant** (512π + 1)·b^(−3γi) for the record's O(b^(−3γi)) + O(1/(Nw)); the record
  does not separate the terms; here 16/(Nw) ≤ b^(−5γi) is proved from N ≥ R ≥ X³Y^36.
- No error found.

## 8. What the record may state (question 8)

May state: "In Lean (pull request 328, given C4.89, C4.90 and the scales of C4.76 to C4.81), for any
trigonometric polynomial F of degree at most D = ⌈b^(m+γi)⌉ with |F| ≤ 2 and the assumed Lipschitz bound 8πD in the
ℓ¹ norm, under the hypotheses of display (2) with H ≥ 1 and H|β| ≤ b^(−γi): the sample mean of |A(t_j, Z_j)|²
differs from Σ_k|a_k|²·4∫_[1/2,3/4)|p_k(t)|²dt (the right side of (6), Lebesgue integral) by at most
(512π + 1)·b^(−3γi), and |E_j G·A|² is at most that integral plus the same error for every |G| ≤ 1 on the sample:
the unfreezing with continuous measure and the replacement of Pr(J) by w/|I| of C4.37 §3 are in Lean for this F."
Must not state: (6) as an identity of integrals (its left side is not here); any bound for the integrals
4∫|p_k|² (no decay, not even ≤ 1 is stated here; 330); the record's convolution F; the Lipschitz bound as proved;
(5), (1), a threshold; content at a reachable size; anything on conjecture 4 beyond "open".

## 9. Anything that should stop the recording

Nothing. The end statements have no content at a reachable size (range from b = 500,010): that is a limit to
state, not a stop. The compile report (`compile-2027-01-01b/REPORT.md`, section on 328, read after my computations
and the verdicts above): 19 theorems, 3 definitions, three standard axioms, exit 0 without warnings; its printouts
of `timeSpectrum`, `time_mean`, `reduction`, `uniform` and the one-line statements agree with my reading; no
difference.

## Dependence (which recorded statements are used, and what would fall)

Imports: `STRecord` (C4.90) only, and `Mathlib.Analysis.SpecialFunctions.Integrals.Basic`; nothing copied.
Read from the six sources (every identifier listed), with the hypotheses used:
- **C4.89** (`Lumen.Translate`): `frozen` (all its hypotheses, H > 0, `Small`, τ = `center w`) in `time_mean`;
  `grid_mean` (q = 2D + 1 > 2D) and `small`, `power_norm` in `diagonal_abs`; definitions `meanShift`, `powerTest`,
  `diagonal`, `pulse`, `slope`, `Freq`. Without `frozen`: `time_mean`, `reduction` fall; without `grid_mean`:
  `diagonal_abs`, `from_target`, `comparison`, `time_mean`, `reduction` fall.
- **C4.90** (`Lumen.Sampled`): `power_change` (0 < H, `Small`, `Regular`, t, u ∈ [0, 1], |t − u| ≤ w/2) in
  `freeze`; `diagonal_change` (same) in `unfreeze`; `avg_change` in `freeze`, `diagonal_abs`; `scaled_cost`
  (Scale, H|β| ≤ G⁻¹) in `combined`; `cast_avg` in `comparison`; `bounded_test` in `reduction`; definitions
  `Regular`, `cost`, `empirical`, `realAvg`, `atCurve`. **Not used: `on_sample`, `total_cost`, `spectrum`,
  `response`, `reduction` of C4.90, `tag`, `target_tags`** (328 re-does the comparison with midpoint tags from
  `frozen` directly). Without `power_change`: `freeze` and everything after it in `CTRecord` fall; without
  `diagonal_change`: `unfreeze`, `from_target`, `comparison`, `time_mean`, `reduction`; without `scaled_cost`:
  `combined`, `total`, `time_mean`, `reduction`; without `bounded_test`: `reduction` only.
- **C4.81** (`Lumen.PolyTest`): `record_grid` (in `time_mean`), `cell_eq` (in `freeze`), `observed`, `target`,
  `poly`, `torus`, `curve`, `nodes`, `point`, `quadrature`. **C4.80** (`Lumen.Saving`): `record_scale`,
  `sample_size` (in `total`), `Scale` with `count`, `count_pos`, `x_pos`, `g_pos`, `one_le_g`, fields `hg`, `hr`,
  `hx` (in `absorb`, `combined`), `width`, `cutoff`, `cells`, `level`. **C4.77** (`Lumen.Intervals`): `start`,
  `weight`, `cover` (in `freeze`), `step_le` (in `center_dist`), `full_count` (N/8 ≤ n, needs Nw ≥ 2; in
  `cell_error`). **C4.76** (`Lumen.NearVertex`): `window`, `sample`, `mem_window`, `window_card` (|#window − Nw| <
  1 for N, w > 0; in `cell_error`). **C4.78**: `Grid`, `box`. **C4.85**: `Small`. C4.72/C4.74: `wave`, `block`
  (inside `pulse`, unfolded for continuity). The generic weight and quadrature lemmas (`cell_error`,
  `weight_error`, `replace_weights`, `center_dist`, `adjacent`, `midpoint`, `continuous_*`, `exchange`) use
  theorems of C4.76 to C4.78 and Mathlib only (of C4.89 only definitions): they stand without C4.89's and
  C4.90's theorems.

## The chain on small polynomials (numerical; outside the record's hypotheses)

`B/numeric.py`, written from the definitions: complex rational coefficients with Σ|a_k| ≤ 2 (so `Small`, and
`Regular` with 4πD ≤ 8πD), D = 0, 1, 2, H = 1, 2, 3, β ∈ {0, 1/7, −3/10, 1} (larger run: 0, 1/50, −1/3), M = 1 to 5,
N integral and not (24, 28, 8M, 8M + 1/7, (40M + 3)/3, 97; larger run 4000 and 12001/3, M = 2, 4), shifts
0, 1/3, 2/5, −7/11, 1/2, R up to 997 (capped at N). Sample means exact in t, Z (Fractions reduced mod 1), values in
Decimal at 50 digits (larger run 30) with own e(x); S by own composite Gauss–Legendre (12 nodes, 8/16 then 16/32
cells), halving difference at most 3.6·10^(−25) (6.0·10^(−39) in the larger run); tolerance 10^(−45) (10^(−25)).
These cases test conventions, normalisations and the generic inequalities, NOT the record's bound.
- 160 small cases (1,637 sample points, 55 with unequal counts) and 72 larger ones (72,000 points): 0 failures of
  `freeze` (|raw − observed at centres| ≤ B(w/2); largest ratio 0.0024), of the weight step (≤ 16/(Nw); 0.0046),
  of `unfreeze` (≤ B(w/2); 0.0007 where the bound is above rounding level), of `comparison` (0.694 largest), of
  |E| ≤ 4; E(t) equals the spatial grid mean at q = 2D + 1 in 12 of 12; at q = 2D the alias control gives 4 for 2.
- **The failed first small run** (`B/numeric_small_run1.err`, home path masked, kept beside the new outputs): a
  TypeError, Decimal minus float, in my harness: with dense = False my coefficient generator could draw an EMPTY
  polynomial, whose E was the integer 0 and whose equal-weight sum 0/M became a float. A fault of my program, not
  of any statement. Fixed (never an empty or zero polynomial; sums start at Decimal 0) and rerun on the M4 (busy
  count 0). The rerun (`numeric_small_run2.out`) passed but printed a largest `unfreeze` ratio 1.5 that came from
  cases where both sides are at rounding level (β = 0, bound = quadrature difference ≈ 10^(−60)); a third run
  (`numeric_small.out`) takes ratios only where the bound exceeds 10^(−40): 0.0007. Failure counts were 0 in all
  completed runs. The larger run's printed ratio 3.0 for `unfreeze` is the same rounding-level artefact
  (its failure count, at tolerance 10^(−25), is 0).

## What the contribution is and is not

Is: the unfreezing with continuous measure and the replacement of Pr(J) by w/|I| of C4.37 §3, in Lean, ending at
the TIME integral of the diagonal with the 4 = 1/|I| normalisation, for a polynomial F with the two regularity
hypotheses; with a generic midpoint rule and exact count bounds. Is not: the spatial integral or (6) as an
identity (332); a bound for any continuous response (330); the record's convolution; `Regular` proved; (5), (1),
a threshold; content at a reachable size. **Range**: the end statements from b ≥ 500,010, i ≥ 50,001, bound ≤
10^(−1706.49) there; `total` needs no d ≤ b/10; the generic lemmas hold for every Grid (the weight bounds, by my
derivation, for every N, w > 0 with Mw = 1/4) and are below the trivial bounds once N > 16, resp. Nw > 2.

## My rule slips

- I read the clock three times while drafting before the due time (idle clock readings; no look at the run
  before the coordinator's message). The run's marker file `DONE` (empty, mine) was removed on the M4 with the
  empty error files and the empty log; `run.pid` (6 bytes, mine) is left there with the outputs.
- `B/controls.py` ran on ivory (about a second, load 0.14, niced, under the 1.5 GB cap). No other slip.
