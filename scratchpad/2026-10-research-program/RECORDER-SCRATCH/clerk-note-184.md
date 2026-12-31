# Clerk note 184 (2026-12-31, after round 183): pull requests 310 and 312 checked (entries C4.90 and C4.91); on a route that stays on the SAMPLE (not the record's passage to an integral over t) two further parts of C4.37 §3 are in Lean: the first Cauchy–Schwarz step with the cost of freezing the time and the return to the sample, ending in a sampled form of display (6), and a bound for the sampled response at one frequency; display (6) itself, the record's parameters in these hypotheses, the translation of the sample, (5) and (1) are not

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2026-12-31). Sources (read them whole before writing):
`contrib-checks/pr310/CHECK-A.md` (250 lines), `CHECK-B.md` (250); `contrib-checks/pr312/CHECK-A.md` (249),
`CHECK-B.md` (239); `contrib-checks/compile-2026-12-31c/REPORT.md` (208 lines; recorded by the coordinator from the
compile agent's returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2026-12-31c.md`; the
contributions `contrib/lumen/sampled-diagonal/` and `contrib/lumen/high-lags/` in the public working copy (read
only); the entries C4.37, C4.41, C4.72, C4.73, C4.74, C4.76, C4.80, C4.81, C4.85, C4.88, C4.89;
`contrib/lumen/paired-heads/TRANSFER.md` §1 and §3 whole (C4.37's text: the six paragraphs of §3 and display (6)).
The findings are posted on the two pull requests (2026-12-31). Where this note and a report differ, follow the
report and say so in your hand-back. Round 183 (C4.86 to C4.89) is published; the public repository is at
`db01f3ee`; `PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by the coordinator at 17:47 UTC on 2026-12-31
(1(e), target B step (3), the exclusion line): read them fresh. `JOURNAL.md` has a head entry "2026-12-31: daily
cycle 52" with bullets written by the coordinator and by you (rounds 182, 183).

**What is new in kind.** Two entries, both analytic statements with no nice-number predicate in them, and both on
a route that the record does NOT take: every mean in them is a mean over the SAMPLE points t_j = (j + ξ)/N of
[1/2, 3/4), where the record's fourth paragraph passes to continuous measure and display (6) is an integral over
t. (1) **C4.90: the fourth paragraph of §3 on the sample.** For a trigonometric polynomial F of degree at most D
with |F| ≤ 2 and an ASSUMED Lipschitz bound 8πD in the ℓ¹ norm: the cost 256π·D·H·|β|·w of moving the time
argument of the translation average A within a cell (pointwise for |A|², and for its spatial mean through the
grid mean of C4.89, with no sum of errors over the frequencies); the exact identity that the count-weighted
target of C4.81 at the cells' left endpoints is the sample mean of the tagged values; with `frozen` of C4.89 at
those left endpoints, under the hypotheses of display (2) and H·|β| ≤ b^(−γi): |E_j|A(t_j, Z_j)|² − Σ_k|a_k|²ρ_k|
≤ (1024π + 4)·b^(−3γi), ρ_k the sample mean of |p_k(t_j)|² (`on_sample`); and the first Cauchy–Schwarz step on
the sample, |E_j G(t_j)A(t_j, Z_j)|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) for every G with |G| ≤ 1 on the sample
(`reduction`). (2) **C4.91: a bound for one ρ_k.** For N ≥ 8, β > 0, K = max(|u|, |v|) > 0, H ≥ 1 and the step
condition 16HβK ≤ N: ρ ≤ 1/H + 832/√(HβK) (`estimate`), and ρ ≤ 833a when a > 0, aH ≥ 1, a²HβK ≥ 1 (`saving`);
at one lag |Σ_{j∈W} e(T(2ut_j + 3vt_j²))| ≤ 208·#W/√(TK) (`single`), by the first-derivative estimate of C4.72
when 10|v| < K and the second-derivative estimate of C4.73 otherwise, and the lag identity of C4.74.

**Limits that must stand beside every sentence on them:** (a) **on the sample, not display (6)**: the end
statements of C4.90 have the SAMPLE means ρ_k; display (6) of the record has integral means over I. They bypass
the record's unfreezing with continuous measure, the replacement of Pr(J) by w/|I| (the record's O(1/(Nw)) term
never arises) and the integral over t; the record's sixth-paragraph change of variables applies to an integral
and does NOT apply to ρ_k as written. Neither entry is display (6), and neither replaces a sentence of the
record: they are offered as a different route for the fourth and the sixth paragraph. (b) **C4.90 gives no
decay**: for ρ_k it has only ρ_k ≤ 1 (`response_le`); `spectrum` is not bounded in it. (c) **`Regular` is a
hypothesis** of C4.90 (|F(z) − F(v)| ≤ 8πD·‖z − v‖₁); for the digit polynomial of C4.88 it is literally the third
conclusion of `prepared_test` and `Small` the second (both referees, by unfolding the definition; no Lean
statement in the pull request joins them; claimed, issue 313); on paper it follows from `Small` by Bernstein's
inequality with the constant 4πD (both referees; not in Lean). (d) **the hypotheses of C4.91 are not verified in
Lean at the record's parameters**: N ≥ 8, β > 0, 16HβK ≤ N for every K up to D, aH ≥ 1 and a²HβK ≥ 1 for
K > b^(m/3) at β = R_*/N, H = ⌊b^(−γi)/β⌋, a = b^(−γi) hold ON PAPER (both referees and the coordinator, outside
the verdicts); likewise H ≥ 1 and H·β ≤ b^(−γi) for C4.90. That check and the assembly are claimed (issue 313).
The step condition 16HβK ≤ N is a condition the record does not have. (e) **that ρ of C4.91 is `response` of
C4.90 at k = (u, v)** is compiled only as the notes' optional example (`Example312.lean`, ours, one frequency,
under the hypotheses of `saving`; it sums nothing over k); the modules of 312 import nothing of 310. (f) **NOT in
either**: the sum over the frequencies with a bound (the high modes with Σ|a_k|² ≤ 4, the low modes with C4.87 or
C4.88), the translation of the sample with its end loss and Taylor error (third paragraph), (5), (1), the
thresholds, the transfer estimate; nor Theorem TZ, (X), (b), (Q). F in C4.90 is ANY trigonometric polynomial
with the two hypotheses, not the record's convolution. (g) **size**: the generic statements of C4.90 and all of
C4.91 name no parameter of the record; `on_sample` and `reduction` begin at b ≥ 500,010 and i ≥ 50,001
(`total_cost` alone at b ≥ 2, i ≥ 50,001): **no content at any reachable size**; C4.91's `estimate` is below the
trivial bound one only from N > 16·832² = 11,075,584 and `saving` only from N ≥ 16·833². Conjecture 4 is OPEN and
nothing here bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.91, C4.90, then C4.89.

**After this round.** Claimed: issue 313 (the check of the record's parameters and the assembly of a sampled form
of display (6) of C4.37 §3 for the translated digit polynomial, in Lean; acknowledged by the coordinator at 17:43
UTC on 2026-12-31; open). Under check: nothing. In work here: nothing.


## Entry C4.90 (above C4.89): Conjecture 4, the first Cauchy–Schwarz step, the cost of freezing the time and the return to the sample for the translation average of C4.37 §3, ending in a sampled form of display (6), in Lean: for a trigonometric polynomial F = Σ_{|k|∞≤D} a_k·e(k·z) with |F| ≤ 2 and the ASSUMED bound |F(z) − F(v)| ≤ 8πD·‖z − v‖₁, an integer H ≥ 1 and real β, moving the time argument of A(·, z) within [0, 1] by at most w changes |A|² and its spatial mean Σ_k|a_k|²|p_k|² by at most 256π·D·H·|β|·w; on any grid of C4.78 the count-weighted target of C4.81 at the cells' left endpoints equals the sample mean of the tagged values exactly; and under the hypotheses of display (2) with D = ⌈b^(m+γi)⌉ and H·|β| ≤ b^(−γi): |E_j|A(t_j, Z_j)|² − Σ_k|a_k|²ρ_k| ≤ (1024π + 4)·b^(−3γi) with ρ_k the SAMPLE mean of |p_k(t_j)|², and |E_j G(t_j)·A(t_j, Z_j)|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) for every G with |G| ≤ 1 on the sample. Given C4.89, C4.81 and C4.80. On the SAMPLE: NOT display (6), which is an integral over t; no bound for any ρ_k beyond ρ_k ≤ 1; the Lipschitz bound is a hypothesis. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 310 (`contrib/lumen/sampled-diagonal/`: NOTES.md, six Lean modules `STMove`,
  `STLocal`, `STCell`, `STBoth`, `STScale`, `STRecord`, two scripts), merged `ec94dcae` on 2026-12-31, for claim
  309 (target B step (3)); checks `contrib-checks/pr310/CHECK-A.md` (250 lines), `CHECK-B.md` (250) (files `A/`,
  `B/`);
  compile `contrib-checks/compile-2026-12-31c/REPORT.md` (recorded by the coordinator from the compile agent's
  returned text, with a note on its line 3). 20 public theorems and 9 definitions, namespace `Lumen.Sampled`, all
  on the three standard axioms; no `sorry`. It imports `TSFrozen` of C4.89 (imported, not copied).
- **Statement** (the compile report's section on 310): the definitions `Regular`, `cost`, `empirical`, `tag`,
  `atCurve`, `atMean`, `realAvg`, `response`, `spectrum` and the theorems `motion`, `shift_diff`, `power_change`,
  `avg_change`, `diagonal_change`, `tagged`, `constant_mean`, `target_tags`, `compare_tags`, `on_curve`,
  `off_curve`, `both`, `scaled_cost`, `total_cost`, `cast_avg`, `swap`, `on_sample`, `response_le`,
  `bounded_test`, `reduction`, as printed there, with every hypothesis as printed (`shift_diff`: 0 < H, `Regular`,
  t, u ∈ [0, 1], |t − u| ≤ w; `power_change`, `diagonal_change`: also `Small`; `tagged`, `target_tags`,
  `compare_tags`: a `Grid`; `on_curve`, `off_curve`, `both`: a `Grid`, 0 < H, `Small`, `Regular`; `scaled_cost`:
  `Scale` and H·|β| ≤ G⁻¹; `total_cost`: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i, H·|β| ≤
  b^(−γi), and no d; `on_sample`, `reduction`: the hypotheses of `frozen` (those of `equation_two` with d ≤ b/10 in
  natural division, 0 < H, `Small (poly D a)`) and H·|β| ≤ b^(−γi), `Regular D (poly D a)`, D = `cutoff b i c γ`;
  `bounded_test`: |G| ≤ 1 on the sample points only, no other hypothesis).
- **What it stands beside** (both referees, sentence by sentence): the fourth paragraph of C4.37 §3. "Use
  Cauchy–Schwarz to bound the squared modulus by E_t|A(t, z(t))|²": `bounded_test` (the same sample mean on both
  sides, any G with |G| ≤ 1 on the sample), used in `reduction`. "Freezing t in its first argument on each J costs
  O(DHβw) = O(b^(−3γi)) by the gradient bound": `shift_diff`, `power_change`, `on_curve`, `scaled_cost`, with the
  constant 256π, the gradient bound ASSUMED (`Regular`); only the first argument moves, the spatial point is that
  of the original time in every term; the frozen time is the left endpoint of the half-open cell (`tagged`).
  "Apply (4)": `frozen` of C4.89 at those left endpoints; this entry supplies the tie between τ_s and its cell
  that `frozen` lacked. "Unfreeze t with continuous uniform measure on each J at the same cost. Replacing Pr(J) by
  w/|I| costs O(1/(Nw))": NOT done; in their place `target_tags` (an exact identity with the actual counts, no
  error term) and `off_curve` (the return from the tags to the sample times, at the same cost, through
  `diagonal_change`). Display (6): NOT reached; `swap` gives the sampled Σ_k|a_k|²ρ_k. It replaces no sentence of
  the record.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: all 20 theorems proved as stated, **given C4.89** (`frozen`, `grid_mean`, `mean_bound`,
  `small`, `pulse_bound` and the definitions), **C4.81** (`regroup`, `window_pos`, `weighted_cs`, `record_grid`,
  `cell_eq` and the definitions) **and C4.80** (`Scale` with `freq` and `lower`, `record_scale`, `cutoff`,
  `cells`, `width`, `level`); no error, no gap, no counterexample, no hypothesis that nothing satisfies (A, by
  reading every line and re-deriving each step and constant; B, from its own derivation written first and its own
  program).
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the
  constants** (re-derived by both): the displacement between the two translations is at most 8H|β|w in the ℓ¹
  norm (8 = 2 + 3·2 from |t + u| ≤ 2 on [0, 1]); A moves by at most 8πD·8 = 64π·DH|β|w; |A|² by (2 + 2)·64π =
  256π·DH|β|w (`cost`); with D ≤ 2XG, X·G³ ≤ 4M and H|β| ≤ G⁻¹ the cost is at most 512π·G⁻³ (`scaled_cost`);
  the total 2·512π + 4 (the 4 is the bound of `frozen`, 4b^(−5γi) ≤ 4b^(−3γi)) = 1024π + 4 ≈ 3220.99. No missing
  power of H, of D or of the number of frequencies. (ii) **the diagonal moves at the same cost with no sum over
  the frequencies** (`diagonal_change`): `grid_mean` of C4.89 at q = 2D + 1 writes the diagonal as a mean of
  |A(t, node)|² over the same nodes at both times, and `avg_change` averages one pointwise bound. (iii) **the
  tag** is 1/2 + ⌊(t − 1/2)/w⌋₊·w, the left endpoint of the half-open cell; a sample point on a left endpoint has
  tag = t; 0 ≤ t − tag < w. (iv) **`target_tags` is exact with the actual counts** (unequal counts included);
  under `Grid` (N·w ≥ 2) no cell is empty (`window_pos`, `constant_mean`). (v) **measured** (take the figures of
  each report): A: largest ratio of the pointwise change of |A|² to DH|β|w 9.35 and of the diagonal 2.76,
  against 256π ≈ 804.2; `target_tags` and `swap` to 10^(−59) on 50 cases (30 with unequal counts); B (exact
  rationals, complex values at 80 digits): 400 configurations and 4,217 sample points (232 with unequal cell
  counts, 98 with an empty cell, 24 with an empty window, 168 points on a left endpoint, 83 with H = 0, 116 with
  β < 0), 0 failures; `target_tags` exact in rationals in all 376 non-empty samples; residuals `swap` ≤ 2·10^(−89),
  `grid_mean` ≤ 2.0·10^(−87); the chain |raw − spectral| ≤ |frozen − target| + 2·cost in 376 of 376;
  `bounded_test` with seven multipliers (one aligned with A, one depending on the spatial point) 0 failures of
  2,632; in a search of 3,000 trials per mode the largest change/(D·H·|β|·w) is 83.97 (|A|², polynomial F),
  160.87 (|A|², a general F meeting `Regular` and `Small`), 42.50 (the diagonal); B's own upper bounds 52π and
  104π; `motion`'s 8 is sharp on [0, 1] up to (H − 1)/H, and an exact linear F reaches 0.499 of 64π. **Mutants**
  (B): fail as they must: the cost without H (ratio up to 21,280), without D (up to 5,107), the spatial point
  moved with the time (520 of 4,217 points), |G| ≤ 2 (919 of 2,632), tags used on one side only (the identity off
  by up to 1.80), a grid of order q = 2D for the diagonal (off by up to 2.0); hold (room, not passes): a constant
  down to about 27π (polynomials) or 52π (general F), equal weights 1/M in the chain (the exact identity fails
  with them), the tag at the right end or the centre used on both sides (the left endpoint is not needed). (vi) **hypotheses stronger than needed** (room, not defects): 0 < H in the
  generic statements (at H = 0 each holds trivially; only `frozen` needs it); t, u ∈ [0, 1] in `motion` (on the
  sample the constant 8 could be 6.5); `on_sample` inherits through `frozen` the hypotheses c > 0, 100γ < c and
  d ≤ b/10 recorded as unused at C4.80; `Regular` follows from `Small` on paper (Bernstein, 4πD, half the assumed
  constant). (vii) **`prepared_test` of C4.88 meets both hypotheses literally** (the same D = `cutoff`, the same
  ℓ¹ norm, the same 8π; a := `coeff`): by unfolding `Regular`, on paper; no Lean here joins them (claimed, issue
  313). (viii) **the record's choice, on paper, outside the verdicts**: β = R_*/N ≤ b^(−5γi) (§1), so
  H = ⌊b^(−γi)/β⌋ ≥ 1 and H·β ≤ b^(−γi). (ix) **range**: `on_sample`, `reduction` need b ≥ 500,010 and
  i ≥ 50,001; their bound is at most (1024π + 4)·b^(−300), about 10^(−1706) at b = 500,010: **no content at a
  reachable size**; `total_cost` takes no d (b ≥ 2, i ≥ 50,001). (x) **the rules of claim 309**: all met (both);
  "kill rules before proof" cannot be checked. (xi) **the contributed controls**: re-derived by A with exact
  rationals (50 cases, 30 with unequal counts, 80 exact left-endpoint hits, 10 strict cases, largest equal-weight
  error 0.0070171995), by B at 80 digits case for case (the same four counts and the same gap); both: the control
  is in double precision on small grids with R = 11 and tests the generic statements, not the record's sizes. (xii) **dependence**: A's section (j), B's the same list: of
  C4.89 `move`, `meanShift`, `powerTest`, `diagonal`, `pulse`, `mean_bound`, `small`, `pulse_bound`, `grid_mean`,
  `frozen`; of C4.81 `poly`, `nodes`, `quadrature`, `torus`, `curve`, `cell`, `cell_eq`, `observed`, `target`,
  `regroup`, `grouped`, `localMean`, `window_pos`, `weighted_cs`, `record_grid`; of C4.80 `Scale`, `record_scale`,
  `cutoff`, `cells`, `width`, `level`; of C4.85 the definition `Small`; of C4.77 `start`, `weight`, `cover`; of
  C4.76 `window`, `sample`, `mem_window`; of C4.78 `Grid`, `box`; nothing of C4.86 to C4.88. If `frozen` were
  withdrawn only `on_sample` and `reduction` would fall. (xiii) not checked by either: the Lean proofs beyond
  reading; anything at the record's sizes.
- **Must not state**: display (6), or (6) in Lean; the unfreezing in continuous measure or the replacement of
  Pr(J) by w/|I|; a bound for any ρ_k beyond ρ_k ≤ 1 as part of this entry (C4.91 has one, under its own
  hypotheses); a bound for Σ_k|a_k|²ρ_k; that the Lipschitz bound is proved here (it is a hypothesis; C4.88 has it
  for the digit polynomial, C4.85 behind it); that the digit polynomial of C4.88 is joined to this entry in Lean;
  the translation of the sample (third paragraph); the record's convolution F; (5), (1), the transfer estimate, a
  threshold; a bound with content at a reachable size; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.91 (above C4.90): Conjecture 4, a bound for the sampled response at one frequency, offered in place of the per-mode estimate of the sixth paragraph of C4.37 §3, in Lean: for real N ≥ 8, any real ξ, integers u, v with K = max(|u|, |v|) > 0, real β > 0 and an integer H ≥ 1 with 16HβK ≤ N, the mean over the sample points t_j = (j + ξ)/N of [1/2, 3/4) of |H^(−1)·Σ_{h<H} e(hβ(2ut_j + 3vt_j²))|² is at most 1/H + 832/√(HβK), and at most 833a when a > 0, aH ≥ 1 and a²HβK ≥ 1; at one lag, |Σ_j e(T(2ut_j + 3vt_j²))| ≤ 208·#W/√(TK) for T > 0 and 16TK ≤ N. Given C4.72, C4.73, C4.74 and C4.76. On the SAMPLE and under a step condition the record does not have: NOT the sixth paragraph, NOT display (6), no sum over frequencies; its hypotheses at the record's parameters are checked on paper only. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 312 (`contrib/lumen/high-lags/`: NOTES.md, seven Lean modules `HLShape`, `HLStrip`,
  `HLCurve`, `HLWindow`, `HLSingle`, `HLTotal`, `HLResponse`, two scripts), merged `2925bb17` on 2026-12-31, for
  claim 311 (target B step (3)); checks `contrib-checks/pr312/CHECK-A.md` (249 lines), `CHECK-B.md` (239) (files
  `A/`, `B/`); compile `contrib-checks/compile-2026-12-31c/REPORT.md`. 16 public theorems and 4 definitions (`W` an
  abbreviation), namespace `Lumen.HighLag`, all on the three standard axioms; no `sorry`. It imports `NVWindow`
  of C4.76, `SDGrid` of C4.73 and `FJSums` of C4.74 (imported, not copied); nothing of C4.77 to C4.90.
- **Statement** (the compile report's section on 312): the definitions `rate`, `signal`, `W`, `response` and the
  theorems `derivative`, `curvature`, `ordered`, `limits`, `rate_bound`, `strip`, `shallow`, `curved`, `length`,
  `reindex`, `single`, `moment_bound`, `lag_sum`, `mean_square`, `estimate`, `saving`, as printed there, with
  every hypothesis as printed (`single`: 8 ≤ N, 0 < T, 0 < K, 16TK ≤ N, max(|u|, |v|) = K, any ξ; `estimate`:
  8 ≤ N, 0 < β, 0 < K, 0 < H, 16HβK ≤ N, max(|u|, |v|) = K, any ξ; `saving`: also 0 < a, 1 ≤ aH, 1 ≤ a²HβK;
  `lag_sum`, `mean_square`: generic, for any finite set and any real phases with the lag bounds as a hypothesis).
- **What it stands beside** (both referees): the sixth paragraph of C4.37 §3, which bounds the INTEGRAL mean of
  |p_k|² over I at each high frequency by removing a set of length O(a) and changing variables. This entry bounds
  the SAMPLE mean ρ, by the exact lag identity of C4.74 (`total`) and, at every lag ℓ, a bound for the quadratic
  phase ℓβ(2ut + 3vt²) in the index: the first-derivative estimate of C4.72 when 10|v| < K (the derivative of the
  phase stays in a strip between consecutive integers with margin TK/N), the second-derivative estimate of C4.73
  (`small_span`, μ = TK/(4N²)) when K ≤ 10|v| (a stationary point inside the window is allowed). No continuous
  average and no change of variables appear. Shape against the record: its (1 + βK′)/(aβK′H) needs a²H ≳ 1 and
  a²HβK′ ≳ 1; `saving` needs aH ≥ 1 (weaker) and a²HβK ≥ 1 (the same). It replaces no sentence of the record;
  it is offered, on the sampled route that starts at `swap` of C4.90, in place of "each integral average is
  O(b^(−γi))".
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: all 16 theorems proved as stated, **given C4.72** (`first_derivative`, `unit_wave`, the
  definitions `wave`, `speed`, `bend`, `point`, `between`), **C4.73** (`small_span`, `speed_deriv`, `grid`),
  **C4.74** (`total`, `reciprocal_sum`, `block`, `moment`) **and C4.76** (`window`, `sample`, `mem_window`,
  `window_card`); no error, no gap, no counterexample, no hypothesis that nothing satisfies (A, by reading every
  line and re-deriving each step; B, from its own derivation written first, which reached the same constants, and
  its own program).
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the
  constants** (re-derived by both): 13 is the constant of `small_span` of C4.73; 26 = 2·13 because
  √μ = √(TK)/(2N); 208 = 8·26 from N ≤ 8·#W (`length`, N ≥ 8); 832 = 4·208, a factor 2 from the lag identity and
  a factor 2 from Σ_{ℓ<H} ℓ^(−1/2) ≤ 2√H; 833 = 832 + 1. (ii) **the two cases**: 10|v| < K forces |u| = K and
  |2u + 6vt| ≥ 1.4K on [0, 1], with |rate| ≤ 1/2 from 16TK ≤ N (`rate_bound`): the strip with z = 0 or −1;
  K ≤ 10|v| gives |g′| = 6T|v|/N² ≥ μ and the range of g within [−1/2, 1/2]. For TK ≤ 1 the trivial bound serves
  (`single`). (iii) **every lag 1 ≤ ℓ < H meets the step condition** because 16ℓβK ≤ 16HβK ≤ N (`moment_bound`).
  (iv) **the step condition is needed in kind**: the notes' alias control (N = 2²⁰, (u, v) = (1, 0), ξ = 0,
  β = N/2, H = 8) has ρ = 1 exactly while the bound without the condition would be 17/32; it violates 16HβK ≤ N
  (both, reproduced exactly). (v) **the notes' example**, re-derived by both with their own code: N = 2²⁵, H = 4,
  β = 2¹⁹/9, (u, v) = (−9, 5): 16HβK = N with equality, #W = 2²³, the bound 1/4 + 13√2/32 = 0.8245242597,
  measured ρ = 0.2489231466; measured |M_ℓ|·√(ℓβK)/#W about 2.19 against 208 (A). **Measured on a grid** (B, own
  program, phases reduced modulo one exactly): 6,952 `single` cases and 26,136 `estimate` cases, N from 8 to 2¹⁶
  (non-integral values included), six ξ, 22 pairs (u, v), H from 1 to 16, equality in the step condition
  included, 5,104 of them also at 50 digits: no violation; largest ratios 2.896 against 208 (`single`), 3.001
  against 208 (one lag), 4.141 against 832 (`estimate`); the lag identity against the direct mean to 4.4·10^(−16).
  (vi) **mutants** (B): fail as they must: the alias; the factor 16 replaced by 2 (`single` fails exactly at
  N = 2¹⁷, (±1, 0)) and by 1 (`estimate` fails exactly at N = 2²², H = 2, β = N/2, (1, 0): ρ = 1 > 0.90625); K
  replaced by min(|u|, |v|) (exact: |S|/#W = 0.7071 > 0.5745); a linear phase ((3, −2), exact); the term 1/H
  dropped (H = 1); `saving` with aHβK ≥ 1 in place of a²HβK ≥ 1 (ρ = 0.008839 > 833a = 0.006355 at N = 2²²,
  H = 2¹⁷, β = 5/27, (−9, 5)); hold (room): the factor 16 replaced by 8 or 4, N just below 8, the transition
  10|v| = K on both sides. (vii) **hypotheses stronger than needed** (room, not defects): the factor 16 (the strip
  case needs about 3.6, A; 4 holds in every case B ran); the bound 8K of `limits` on [0, 1] where the sample lies
  in [1/2, 3/4) (6.5K); the threshold 10 (any value from 3 to 24, A); N ≥ 8 (used only for #W ≥ N/8; B: the end
  statements hold for every N > 0); 16HβK ≤ N where 16(H − 1)βK ≤ N would serve (A); β > 0: for β < 0 the bound
  holds with |β| by conjugation, but the Lean form must exclude it (the square root of a negative number is 0 in
  Lean; B: the literal reading fails in 16 of 44 cases). Needed, not room (B): K > 0, the step condition in
  kind, K as the maximum. (viii) **sizes**: `single` beats the trivial bound only for TK > 208² = 43,264; `estimate` is below one
  only if HβK > (832H/(H − 1))², which with the step condition needs N > 16·832² = 11,075,584; `saving` only from
  N ≥ 16·833² = 11,102,224 (B: at H = 2, N > 44,302,336). (ix) **the record's parameters, on paper, outside the verdicts** (both referees and the
  coordinator): N ≥ 8; β > 0; H ≥ 1; 16HβK ≤ 32b^m ≤ N for every K ≤ D; aH ≥ 1; a²HβK > b^(m/3−3γi)/2 ≥ 1 for
  K > b^(m/3) (with Hβ ≥ b^(−γi)/2 and m ≥ 100γi − 1): so on paper ρ_k ≤ 833·b^(−γi) for b^(m/3) < |k|∞ ≤ D.
  None of this is in Lean (claimed, issue 313). (x) **ρ is `response` of C4.90 at k = (u, v)**: the definitions
  agree term by term (β·slope = speed by `ring`, the same window, real division); compiled as the notes' optional
  example (`Example312.lean`, ours: `Lumen.Sampled.response H N ξ β (u, v) ≤ 833·a` under the hypotheses of
  `saving`); it sums nothing over k. (xi) **the rules of claim 311**: all met; the O(a) rule in a wider form
  (a²HβK ≥ 1 in place of HβK ≥ a^(−3)); "no scale restriction beyond the record" met on paper only (the step
  condition is new and holds at the record's parameters on paper). (xii) **the contributed controls**: the large
  example and the alias control reproduced number by number (both); the counts 576 small cases and 432 left hits
  confirmed by hand (B); its double-precision maximum difference not reproduced.
  (xiii) **dependence**: A's section 5 and B's section 9 (what would stand if a cited statement were withdrawn;
  where the two lists differ in a detail, state only what both have). (xiv) not checked
  by either: the Lean proofs beyond reading; anything at the record's sizes.
- **Must not state**: that the sixth paragraph, the integral in (6), display (6), the high-mode SUM, the
  unfreezing, (5) or (1) is in Lean; that the record's parameters meet the hypotheses in Lean; that the step
  condition is the record's; a bound for negative β; that a bound has content at a reachable size of the record's
  range; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.89**: its `frozen` is used at the cells' left endpoints by C4.90, which adds the cost of freezing the
  time, the return to the sample times and the first Cauchy–Schwarz step, ending in a sampled form of display (6);
  its `grid_mean` carries the cost to the diagonal; display (6) as an integral is still not in Lean.
- At **C4.88**: the second and third conclusions of `prepared_test` are, by unfolding one definition, the two
  hypotheses on the polynomial of C4.90 (`Small`, `Regular`); no Lean statement joins them (claimed, issue 313).
- At **C4.81**: its `regroup` with a family constant in z gives the exact identity `target_tags` of C4.90, and
  its `weighted_cs` the Cauchy–Schwarz step there.
- At **C4.76**, **C4.74**, **C4.73** and **C4.72** (one sentence each, the same content cut to the entry): the
  window count (`window_card`), the lag identity (`total`, `reciprocal_sum`), the second-derivative estimate
  (`small_span`) and the first-derivative estimate (`first_derivative`) are used by C4.91 for a bound of the
  sampled response at one frequency.
- At **C4.37**: on a route that stays on the sample (not its passage to an integral over t) two further parts of
  its §3 are in Lean: the first Cauchy–Schwarz step, the cost of freezing and the return to the sample, ending in
  |E_j G·A|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) with sampled ρ_k (C4.90, the Lipschitz bound a hypothesis), and
  ρ ≤ 1/H + 832/√(HβK) at one frequency under the step condition 16HβK ≤ N (C4.91); the check of its parameters
  in these hypotheses and the assembly are claimed (issue 313); display (6) as an integral, its unfreezing, the
  translation of the sample, (5), (1), the identification of the Riemann-sum mean with the normalised integral
  and the thresholds are not in Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), §2 of C4.37 and the cost of the stability
  requirement of §4 are in Lean (C4.72 to C4.83), and for §3 a finite alternative construction with its Fourier
  form, its low-frequency estimate and the translation average (C4.84 to C4.89) and, on the sample, the fourth
  paragraph and a bound for one sampled response (C4.90, C4.91); the estimate itself is not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at 17:47 UTC on 2026-12-31: read it fresh): the stamp; **1(e)**
  begins "Claimed: issue 313 (the check of the record's parameters and the assembly of a sampled form of display
  (6) of C4.37 §3 for the translated digit polynomial, in Lean; part of step (3) of target B). Under check:
  nothing. In work here: nothing." (the sentence "Under check: pull requests 310 and 312 (… claims 309 and 311)."
  goes); "Pull requests 46 to 312 are checked and recorded"; "every claim up to issue 311 was delivered and is
  closed". The list of contributed results gets two bullets in the form of the last ones (C4.90:
  `contrib/lumen/sampled-diagonal/`; C4.91: `contrib/lumen/high-lags/`), each with its dependence, its limits
  from (a) to (g) above (for C4.90: on the sample, not display (6); the Lipschitz bound a hypothesis; no bound
  for ρ_k beyond one; given C4.89, C4.81 and C4.80; the range of its end statements as C4.82; for C4.91: on the
  sample, under the step condition 16HβK ≤ N which the record does not have; its hypotheses at the record's
  parameters on paper only; given C4.72 to C4.74 and C4.76; no limit of range in its statements, below the
  trivial bound only from N > 16·832²) and "conjecture 4 is decided by nothing here"; in the C4.89 bullet nothing
  changes unless a sentence there says the freezing step is open or under check with no reference to the sampled
  route: then make it true in place (the record's own freezing with continuous unfreezing is still not proved;
  on the sample it is C4.90).
  **Target B, in place** (its length as now, at most four lines more): "eighteen entries on C4.37 (C4.72 to
  C4.89)" becomes "twenty entries on C4.37 (C4.72 to C4.91)" in every place the count stands (target B, item 1 of
  the numbered list, the two long sentences on (Q), and wherever else you find it; the twenty-two steps of C4.36
  are unchanged). "Left, in order", step (3), in place of the present text from "under check, on a route that
  stays on the sample" to "(the sampled route would not need them);": on a route that stays on the sample (not
  the record's passage to an integral over t): the first Cauchy–Schwarz step, the cost of freezing the time at
  the cells' left endpoints and the return to the sample, ending in a sampled form of display (6) with the error
  (1024π + 4)·b^(−3γi) (C4.90, given C4.89, C4.81 and C4.80; the Lipschitz bound of the polynomial a hypothesis,
  no bound for the sampled responses), and the bound 1/H + 832/√(HβK) for the sampled response at one frequency
  under the step condition 16HβK ≤ N (C4.91, given C4.72 to C4.74 and C4.76; its hypotheses at the record's
  parameters on paper only); claimed: the check of the record's parameters and the assembly of the sampled form
  (issue 313); **open and unclaimed, in the order of §3** (check each item against the text of §3 as you write
  it, and word it from the "must not state" lists of the two entries, no more): the translation of the sample
  with its end loss and Taylor error (third paragraph), and the assembly of (5) from the smoothing bound, that
  translation and the bound for the translated average; then (1) of C4.37; the record's own unfreezing with
  continuous measure, the replacement of Pr(J) by w/|I| and display (6) as an integral are not proved (the
  sampled route does not need them). The rest of target B (also open: the identification of the Riemann-sum mean
  with the normalised integral, the thresholds, the assembly, the constants, "Conjecture 4 is decided by nothing
  here") stays. Targets A, B and C stay at the top of section 2, in that order. Search for every other sentence
  that says the cost of freezing, the first Cauchy–Schwarz step or the high-mode estimate is open, claimed or
  under check, and make it true in place (the high-mode SUM and the record's integral form stay open; one sampled
  response is bounded).
- `PUBLIC/README.md`: the conjecture-4 section, in the two places that count what is in Lean of C4.37: "eighteen
  entries on C4.37, C4.72 to C4.89" becomes "twenty entries on C4.37, C4.72 to C4.91"; nothing is added to the
  parenthesis of the first place; clauses only; "Last update" by `date -u`; row 4 of the 12-line table unchanged;
  12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line `"contrib-checks/pr310/",
  "contrib-checks/pr312/",` (keep the comment line); the IDs C4.90, C4.91. Nothing else.
  (`contrib-checks/compile-2026-12-31c/` is not excluded by anything: it goes out with this publish.)
- LEDGER (`| DAN12 |` row: last clause true: issue 313 claimed and open, nothing under check, nothing in work
  here; of step (3) of target B §2 of C4.37 and the cost of the stability requirement of §4 in Lean, for §3 a
  finite alternative construction with its Fourier form, its low-frequency estimate, the parent cancellation and
  the translation average in Lean and, on the sample, the fourth paragraph and a bound for one sampled response;
  display (6) as an integral, the translation of the sample, (5), (1) and the thresholds not), JOURNAL (one
  bullet, dated and timed by `date -u`, under the head entry "2026-12-31: daily cycle 52", after the bullets
  already there; no new head entry), the document of record.

## Slips of the coordinator's assignment (log line; one clause in the JOURNAL bullet)

`ASSIGNMENTS-2026-12-31c.md` cites `Lumen.NearVertex.grid` (it is `Lumen.Second.grid`), `Lumen.KL.speed_deriv`
(it is `Lumen.Second.speed_deriv`) and `Lumen.Second.between`/`point` (they are `Lumen.KL.between`/`point`, of
C4.72), describes `Scale` loosely (the structure holds equalities with ceilings; D ≤ 2XG and X·G³ ≤ 4M are
derived, `Scale.freq`, `Scale.lower`), and gives for `total_cost` the range of the end statements (it takes no d:
b ≥ 2, i ≥ 50,001). None touches the contributions; the compile report and both A reports name them. The
assignment file is published as it is and is not edited.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name; no name of another project and no name of a hold file other
  than the compile's own.
- Level words for the two entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text", and in each the words "on the sample" and "not display (6)". Every sentence
  on C4.90's `on_sample` or `reduction` says "given C4.89, C4.81 and C4.80" wherever a dependence is stated and
  calls the Lipschitz bound a hypothesis; every sentence on C4.91 says "given C4.72 to C4.74 and C4.76" wherever
  a dependence is stated and names the step condition 16HβK ≤ N. No sentence says that display (6), the sixth
  paragraph, the unfreezing, the freezing step of the record as written (with continuous unfreezing), the
  high-mode sum, a bound for Σ_k|a_k|²ρ_k, the transfer estimate, (1), (5) or a threshold is in Lean, that the
  record's parameters meet the hypotheses of C4.91 in Lean (on paper), that the digit polynomial of C4.88 is
  joined to C4.90 in Lean (on paper, by unfolding), that the mean of (4) or of (6) is an integral in Lean, or that
  a bound has content at a reachable size of the record's range. No sentence says that the chain, Theorem TZ,
  (X), (b), (Q) or the transfer is in Lean. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional,
  asymptotic, read here only".
- Lean's letters, once in each entry: in C4.90 F is any trigonometric polynomial `poly D a` with `Small` (|F| ≤ 2)
  and `Regular` (the assumed Lipschitz bound 8πD in the ℓ¹ norm), not the record's convolution; D the record's D
  (`cutoff`), H the number of translates, β the step (any real; the record's R_*/N), w the cell width, `tag w t`
  the left endpoint of the half-open cell of t, `cost` = 256π·D·H·|β|·w, `empirical` and `realAvg` the mean over
  the sample points of [1/2, 3/4), `atCurve` |A(t, Z(t))|² with Z(t) the reduced curve point, `atMean` the
  diagonal Σ|a_k|²|p_k(t)|², `response` ρ_k the sample mean of |p_k(t_j)|², `spectrum` Σ_{|k|∞≤D}|a_k|²ρ_k, G any
  function with |G| ≤ 1 on the sample (the record's G). In C4.91 T is the step at one lag (ℓβ), K = max(|u|, |v|)
  the record's K′ = |k|∞ for k = (u, v), `signal` the phase T(2ut + 3vt²) as a function of the index, `rate` its
  derivative in the index, `W` the index window of [1/2, 3/4), `response` the sample mean ρ, a any positive real
  (the record's a = b^(−γi)).
- Before-copies in `RECORDER-SCRATCH/before-2026-12-31/` with the suffix `.r184`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
