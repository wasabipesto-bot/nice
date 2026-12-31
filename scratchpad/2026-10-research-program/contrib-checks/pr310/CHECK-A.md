# Pull request 310 (`sampled-diagonal`, claim 309): referee A

Method A: every line of the six Lean modules read as statements and proofs, each step re-derived by hand, every
constant recomputed; the cited statements read in the compile reports of 30e, 31 and 31b and their logs, and in the
sources of C4.76 to C4.78 where the reports do not print them. **Lean not compiled by me.** `A/FIRST.md` written
first; my program `A/controls.py`, output `A/controls.out`.

## Verdict

**All 20 theorems PROVED AS STATED** (by reading; given a clean compile). No error, no gap, no counterexample, no
hypothesis that nothing satisfies. Every end statement is ON THE SAMPLE: **not display (6)** of C4.37, which is an
integral over t, and not a bound for any ρ_k. The hypothesis `Regular` (Lipschitz 8πD) is assumed, not proved;
it follows on paper from `Small` by Bernstein's inequality (below), and for the polynomial of C4.88 it is literally
the third conclusion of `prepared_test`. Nothing should stop the recording. Conjecture 4 is open.

| Theorem | Verdict | Stands beside (C4.37 §3, fourth paragraph) |
|---|---|---|
| `motion` | proved as stated | the displacement inside "by the gradient bound" |
| `shift_diff` | proved as stated | |A(t,z) − A(u,z)| ≪ DHβw |
| `power_change` | proved as stated | "Freezing t in its first argument … costs O(DHβw)", pointwise |
| `avg_change`, `constant_mean`, `compare_tags` | proved as stated | generic: a pointwise bound passes to a mean (empty set: 0 ≤ B); cell windows nonempty on a `Grid`; a uniform cost passes to the sample mean |
| `diagonal_change` | proved as stated | no sentence: the same cost for the diagonal (needed only by the sampled route) |
| `tagged` | proved as stated | "on each J": the frozen time is the cell's left endpoint, |t − tag| ≤ w |
| `target_tags` | proved as stated | replaces "Unfreeze …" and "Replacing Pr(J) by w/|I|": exact identity, no error |
| `on_curve` | proved as stated | "Freezing … costs O(DHβw)" for the mean, spatial point unchanged |
| `off_curve` | proved as stated | the return from the tags to the sample times (in place of unfreezing) |
| `both` | proved as stated | freezing + "Apply (4)" (as δ) + return: 2·cost + δ |
| `scaled_cost` | proved as stated | "= O(b^(−3γi))" with constant 512π, under `Scale` |
| `total_cost` | proved as stated | the sum of the errors, (1024π + 4)·b^(−3γi) |
| `cast_avg`, `swap` | proved as stated | the exchange of sums in (6), on the sample: E_j diag(t_j) = Σ_k |a_k|²ρ_k |
| `on_sample` | proved as stated | "Thus it suffices to bound …": a SAMPLED form in place of (6) |
| `response_le` | proved as stated | ρ_k ≤ 1 only (the trivial bound used for low modes) |
| `bounded_test` | proved as stated | "Use Cauchy–Schwarz to bound the squared modulus by E_t|A(t,z(t))|²" |
| `reduction` | proved as stated | Cauchy–Schwarz + the above: |E_j G·A|² ≤ S + (1024π + 4)b^(−3γi) |

Count of the sources: 9 definitions and 20 theorems, as the assignment says. Rule-5 scan of the six `.lean` files:
no hit (only `import` lines). `reproduce.sh` read (86 modules in a `mktemp` folder, `lake exe cache get` only under
`GET_CACHE=1`, then `check.py`), `check.py` read; neither run. Nothing suspicious or out of place.

## 1. Each statement, line by line (common question 1)

- **`motion`** (t, u ∈ [0, 1], |t − u| ≤ w, h ∈ range H, any β, z): move β t h − move β u h =
  (2hβ(t − u), 3hβ(t + u)(t − u)); ℓ¹ norm ≤ 2h|β|w + 3h|β|·2·w = 8h|β|w ≤ 8H|β|w (|t + u| ≤ 2 from [0, 1]; h ≤ H).
  Re-derived. β of any sign (only |β| enters). Room: h ≤ H − 1, and on the sample t, tag ∈ [1/2, 3/4) so
  |t + u| < 3/2 and 8 could be 6.5.
- **`shift_diff`**: A(t,z) − A(u,z) = H⁻¹Σ_{h<H}[F(z + move t h) − F(z + move u h)]; each term ≤ 8πD·8H|β|w by
  `Regular`; `Translate.mean_bound` (0 < H, each ‖g_h‖ ≤ B ⇒ ‖H⁻¹Σg_h‖ ≤ B) gives **64πDH|β|w**. Re-derived.
- **`power_change`**: ||A_t|² − |A_u|²| = (|A_t| + |A_u|)·||A_t| − |A_u|| ≤ (2 + 2)·64πDH|β|w = **256πDH|β|w** =
  `cost`, with `Translate.small` (|A| ≤ 2 for 0 < H and `Small F`). Re-derived; the factor 4 = 2 + 2 is the sup.
- **`diagonal_change`**: `grid_mean` (q = 2D + 1 > 2D) writes diag(t) = q⁻²Σ_nodes |A(t, node)|² exactly, at both
  times on the SAME nodes; `avg_change` with `power_change` at each node gives |diag(t) − diag(u)| ≤ cost.
  **No sum of errors over the frequencies**: confirmed (one pointwise bound averaged over q² points).
- **`tagged`**: on a `Grid`, a sample j lies (by `Intervals.cover`) in some cell window [start w i, start w i + w)
  (`mem_window`: closed left, open right), `cell_eq` gives cell w t = i, so tag = start w i = 1/2 + iw ≤ t < tag + w.
  Hence t ∈ [1/2, 3/4) ⊂ [0, 1], tag ∈ [1/2, 3/4), 0 ≤ t − tag < w. A point on a left endpoint has tag = t.
- **`constant_mean`**: the local mean of a constant over the i-th cell window is the constant, because
  `window_pos` (on a `Grid`, Nw ≥ 2) makes every cell window nonempty: no empty cell under `Grid`.
- **`target_tags`**: `regroup` (observed = grouped for families 1-periodic in z) applied to the family constant in z,
  i ↦ v(start w i): observed = (Σ_j v(start w (cell w t_j)))/#W = `empirical` of v∘tag (definitionally: the same
  window, the same complex division by its count), grouped = Σ_i weight_i·localMean_i(const) = Σ_i weight_i·v(start w i)
  = `target`. **Exact, with the actual counts**: weight_i = #(cell window i)/#W (`Intervals.weight`); valid for unequal
  counts. My check: |weighted − tagged mean| ≤ 1.3·10⁻⁵⁹ on all 50 control cases (30 with unequal counts).
- **`compare_tags`**: for each sample, `tagged` gives t, tag ∈ [0, 1], |t − tag| ≤ w, then `avg_change`.
- **`on_curve`**: v(t, u) = |A(u, torus(curve R t))|²: **only the first argument moves; the spatial point is that of
  the ORIGINAL time** in every term. The tagged side is `observed R N ξ w (j ↦ powerTest H β F (start w j))`, whose
  term is |A(start w (cell w t), torus(curve R t))|² = v(t, tag t) (definitional). Bound cost.
- **`off_curve`**: `target_tags` turns the target of the tagged diagonal into E_j diag(tag t_j); `compare_tags` with
  `diagonal_change` returns to E_j diag(t_j). Bound cost.
- **`both`**: triangle inequality over on_curve, the hypothesis δ (the observed/target discrepancy), off_curve:
  **2·cost + δ**. Small and Regular for `poly D a` on both sides.
- **`scaled_cost`** (`Scale X G R D M`, H|β| ≤ G⁻¹): `Scale.freq` D ≤ 2XG, `Scale.lower` XG³ ≤ 4M so width M =
  1/(4M) ≤ 1/(XG³); cost ≤ 256π·2XG·G⁻¹·(XG³)⁻¹ = **512π·G⁻³**. Exact; D ≤ 2XG is ⌈XG⌉ ≤ XG + 1 ≤ 2XG (XG ≥ 1).
- **`total_cost`**: `record_scale` (b ≥ 2, 0 ≤ c ≤ 1, 36γ ≤ 1 − 4c, γi ≥ 4, all from the hypotheses: γi ≥ 100 from
  ⌈100/γ⌉ ≤ i, c < 1/4 from 100γ < 1 − 4c) with X = b^m, G = b^(γi); b^(−γi) = G⁻¹; cost ≤ 512π·b^(−3γi);
  4b^(−5γi) ≤ 4b^(−3γi) (b ≥ 1, γi ≥ 0); total ≤ **(1024π + 4)·b^(−3γi)**. Re-derived; 1024π + 4 = 3220.9909.
- **`cast_avg`, `swap`**: real mean cast to ℂ; (1/n)Σ_jΣ_k |a_k|²|p_k(t_j)|² = Σ_{k∈box(D+1)} |a_k|²·(1/n)Σ_j|p_k|²
  (finite exchange, `box (D+1)` = |k|∞ ≤ D as in C4.89's `diagonal`); n = 0 gives 0 = 0. My check: |spectral −
  restored| ≤ 10⁻⁵⁹ on all 50 cases.
- **`on_sample`**: `record_grid` gives `Grid (cells) (level) N (width cells)`; `frozen` with τ = start(width cells),
  i.e. **the left endpoints**, gives δ = 4b^(−5γi) for exactly the observed/target pair `both` needs (same M, R =
  level, w, ξ, β, H); then `total_cost`; unfold, `cast_avg`, `swap`. Hypotheses: those of `frozen` (H₂, 0 < H, `Small`)
  plus `Regular` and H|β| ≤ b^(−γi). Re-derived.
- **`response_le`**: |p_k| ≤ 1 (`pulse_bound`, 0 < H) so ρ_k ≤ 1; empty window: 0 ≤ 1.
- **`bounded_test`**: `weighted_cs` with weights 1/#W: |E_j G·V|² ≤ E_j|G·V|² ≤ E_j|V|², **the same sample mean on
  both sides** (window ξ N (1/2) (1/4), divided by its count); |G| ≤ 1 only on the sample; empty window: 0 ≤ 0.
- **`reduction`**: `bounded_test` with V(t) = A(t, torus(curve R t)), then the upper half of `on_sample`.

## 2. The record's objects (common question 2)

`meanShift` is C4.37's A(t, z) = H⁻¹Σ_{h<H}F(z + hβP′(t)), P′ = (2t, 3t²), + sign; `torus(curve R t)` with R =
`level` = b^(i−m) = R_* is z(t) = R_*P(t) mod 1 (F is 1-periodic, so the reduction changes nothing); the sample is the
record's grid t = (j + ξ)/N in [1/2, 3/4) with the uniform mean; the cells are the record's half-open J of length
w = 1/(4M), M = ⌈b^(m+3γi)/4⌉ (C4.80); D = ⌈b^(m+γi)⌉. **Different**: F is any `poly D a` with |F| ≤ 2 and the
assumed Lipschitz bound, not the record's convolution; H, β are free (H ≥ 1, H|β| ≤ b^(−γi), β of any sign) instead
of β = R_*/N, H = ⌊b^(−γi)/β⌋; the end weights ρ_k are SAMPLE means, the record's are integrals over I.

## 3. Hypotheses (common question 3)

`on_sample`/`reduction` (Lean order): 2 ≤ b; 0 < c; 0 < γ; 100γ < min(c, 1 − 4c); ⌈100/γ⌉₊ ≤ i; i ≤ d; d ≤ b/10
(natural division); b^((1−c+6γ)d) ≤ N; 0 < H; H·|β| ≤ b^(−(γi)); `Small (poly D a)`; `Regular D (poly D a)` with D =
`cutoff b i c γ`; any ξ (and for `reduction` any G : ℝ → ℂ with ‖G(t_j)‖ ≤ 1 on the window). They hold together
(e.g. β = 0, a = 0). **Stronger than needed (room)**: 0 < H in `shift_diff`, `power_change`, `diagonal_change`,
`on_curve`, `off_curve`, `both`, `response_le` (at H = 0 Lean's A = 0, p_k = 0, cost = 0 and each holds; only `frozen`
needs it); t, u ∈ [0, 1] in `motion` (|t + u| ≤ 2 suffices); the constant 8 (6.5 on the sample) and so 256π (my
controls: largest measured ratio of the pointwise |A|² change to DH|β|w is 9.35, of the diagonal change 2.76,
against 256π = 804.2); `Grid` in `tagged`/`compare_tags` (only N, w > 0, Mw = 1/4 are used; `target_tags` also uses
Nw ≥ 2 through `window_pos`); through `frozen`/`equation_four` the unused hypotheses recorded at C4.80 (c > 0,
100γ < c) and d ≤ b/10, which `total_cost` and `record_grid` do not take. **`Regular` is implied by `Small` on paper**:
for fixed z₂, F(·, z₂) is a trigonometric polynomial of degree ≤ D bounded by 2, so by Bernstein's inequality
|∂₁F| ≤ 2πD·2 = 4πD, likewise ∂₂F, hence |F(z) − F(v)| ≤ 4πD‖z − v‖₁: half the assumed constant. Not in Lean; a
hypothesis there. The record's choices meet the hypotheses: see (i).

## 4. Constants (common question 4)

Displacement 8 = 2 + 3·2; Lipschitz of A: 8πD·8 = **64π**·DH|β|w; square: 4·64π = **256π**; scale: 256π·2 = **512π**
Y⁻³ (D ≤ 2XY, 4M ≥ XY³, H|β| ≤ Y⁻¹, X = b^m, Y = b^(γi)); total 2·512π + 4 = **1024π + 4** (the 4 of `frozen` is
sup|A|² = 4, sharp per C4.89, and is bounded by 4Y⁻³ using Y ≥ 1). Every factor re-derived by hand; no missing power
of H, D or of the number of frequencies.

## 5. Rules of claim 309 (common question 5)

1. Bound O(DH|β|w) on top of 308's discrepancy: **met** (2·256πDH|β|w + δ, `both`).
2. O(b^(−3γi)) at the record's scales when H|β| ≤ b^(−γi): **met** (`total_cost`).
3. Keep the actual interval masses: **met** (`target` with sample shares; `target_tags` exact).
4. Leave a discrete one-frequency average for the high modes: **met** (`response`, `spectrum`).
5. Kill tests (nonuniform occupancies, negative shift, exact boundaries, complex data, H = 1, several nonzero moves;
   both replacements against direct evaluation; weighted diagonal against a sum over the original sample; an
   equal-mass control that changes the result): **met** in `check.py` (read; reproduced by me, §6), in double precision.
6. Stop if a frequency-count loss, extra powers of H or D, a change of the spatial argument, or a continuous mean in
   place of the sampled one: **none occurs** (`diagonal_change` via the grid mean; cost linear in D and H; Z_j fixed
   in `on_curve`; all means sampled).
7. Keep the initial shift (translation of the sample) and the estimates of the remaining average separate: **met**
   (neither is in the pull request). "Kill rules before proof": the order of work cannot be checked by me.

## 6. Contributed controls (common question 6)

Reproduced with my own program (`A/controls.py`; times, tags, counts and phases exact rationals; exponentials at 60
digits after exact reduction mod 1, error per evaluation < 10⁻⁵⁵; β taken as the decimal value, the script's binary
floats differ by < 10⁻¹⁶): **50 cases, 30 with unequal counts, 80 exact left-endpoint hits, 10 with both changes
nonzero and 0 < cost < 1, largest equal-weight error 0.0070171995** (notes: 0.0070172); equal-weight error ≤ 4·10⁻⁶⁰
whenever the counts are equal; grid mean at q = 2D + 1 against the diagonal ≤ 1.2·10⁻⁵⁹; every pointwise and mean
inequality holds. Number by number: all reproduced. The controls use R = 11 and Σ|a_k| ≤ 2 (which gives `Small` and a
Lipschitz constant 4πD): they test the generic statements, not the record's sizes.

## 7. Differences from the recorded text (common question 7)

- F generic polynomial with ASSUMED Lipschitz bound, not the record's convolution: **narrower** in object (the record's
  ‖∇F‖ ≪ D is a hypothesis here, with constant 8πD in ℓ¹).
- H, β free (β any sign): **wider**. The record's H ≥ 1 and Hβ ≤ b^(−γi): hypotheses here (paper check in (i)).
- Freezing at the left endpoint of the half-open cell: one admissible choice of the record's t_J: **explicit**.
- Unfreezing with continuous measure, Pr(J) → w/|I|, the integral over I: **not done; bypassed** by `target_tags` and
  `off_curve`; the record's O(1/(Nw)) term does not occur at all.
- End weights ρ_k are sample means, (6) has integral means: **different object** (not error, not narrower).
- Constants: 256π, 512π, 1024π + 4 in place of O(·): **explicit constant**.

## 8. What the record may state, and must not (common question 8)

**May state:** "For any trigonometric polynomial F = Σ_{|k|∞≤D} a_k e(k·z) with |F| ≤ 2 and the ASSUMED bound
|F(z) − F(v)| ≤ 8πD‖z − v‖₁, an integer H ≥ 1 and real β: moving the time argument of A(·, z) within [0, 1] by at
most w changes |A|² and its spatial mean Σ|a_k|²|p_k|² by at most 256π·D·H·|β|·w; on any grid of C4.78 the
count-weighted target of C4.81 at the cells' left endpoints equals the sample mean of the tagged values exactly; and
under the hypotheses of `equation_two`, D = ⌈b^(m+γi)⌉ and H|β| ≤ b^(−γi): |E_j|A(t_j, Z_j)|² − Σ_k |a_k|²ρ_k| ≤
(1024π + 4)·b^(−3γi), ρ_k the sample mean of |p_k(t_j)|², and |E_j G(t_j)A(t_j, Z_j)|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·
b^(−3γi) for every G with |G| ≤ 1 on the sample (proved in Lean, contributed; given C4.89 (`frozen`, `grid_mean`),
C4.81 and C4.80; a SAMPLED replacement of the first Cauchy–Schwarz step, the freezing and the return of C4.37 §3's
fourth paragraph; nothing about conjecture 4)." **Must not state:** display (6) or (6) in Lean; the unfreezing in continuous measure or the replacement of Pr(J) by
w/|I|; a bound for any ρ_k beyond ρ_k ≤ 1 (no decay is proved here); the translation of the sample (third paragraph:
end loss, Taylor error, the change of G); the record's convolution F; (5), (1), the transfer estimate, a threshold; a
bound with content at a reachable size; anything on conjecture 4 beyond "open".

**9. Anything that should stop the recording (common question 9).** Nothing. Remarks for the entry: `Regular`
is a hypothesis (met by C4.88's polynomial through `prepared_test`; on paper implied by `Small` via Bernstein); the
range of `total_cost` is wider than the assignment's sentence (below).

## (a) Against §3's fourth paragraph and display (6)

"Use Cauchy–Schwarz to bound the squared modulus by E_t|A(t, z(t))|²" = `bounded_test` (for every G with |G| ≤ 1 on
the sample, the same sample mean both sides) used in `reduction`. "Freezing t in its first argument on each J costs
O(DHβw) = O(b^(−3γi)) by the gradient bound" = `shift_diff`, `power_change`, `on_curve`, `scaled_cost`, with constant
256π and the gradient bound **assumed** (`Regular`). "Apply (4)" = `frozen` of C4.89 at τ_s = left endpoints (this pull
request supplies the tie τ_s ∈ J_s that `frozen` lacked, via `tagged`). "Unfreeze t with continuous uniform measure
on each J at the same cost. Replacing Pr(J) by w/|I| costs O(1/(Nw))": NOT done; in their place `target_tags` (exact)
and `off_curve` (the return to the sample times, cost again 256πDH|β|w). Display (6): NOT reached; `swap` gives the
sampled Σ_k|a_k|²ρ_k. **The end statements are**: a two-sided bound of the sample mean of |A(t_j, Z_j)|² by a sampled
spectral sum ± O(b^(−3γi)) with explicit constant, and its Cauchy–Schwarz consequence. **They replace** the fourth
paragraph's chain from "Use Cauchy–Schwarz" to "it suffices to bound", with a sampled end point. **They bypass** the
continuous unfreezing, the weights w/|I| (and their O(1/(Nw)) cost), the integral over t and with it the record's
sixth-paragraph change of variables, which applies to an integral and so does NOT apply to ρ_k as written: the
high-mode step must now be done on the sample (offered separately in 312, not refereed here). **They are not** (6);
not a bound for Σ|a_k|²ρ_k (`response_le` is only ρ_k ≤ 1; with C4.88's low sum this handles the low modes in
writing, not in Lean); not the translation of the sample (third paragraph); not (5). Pull request 312
(`contrib/lumen/high-lags/`) is named only; not read, not refereed.

## (b)–(g) Points of the assignment

(b), (c), (e), (f): in §1 and §4. (d) As printed (30e report, logs, C4.76/C4.77 sources): `window` = ℤ ∩
[⌈Nx − ξ⌉, ⌈N(x + w) − ξ⌉), `sample` = (j + ξ)/N, `start w i` = 1/2 + iw, `cell w t` = ⌊(t − 1/2)/w⌋₊, `cover` (the M
cell windows partition I's window when Mw = 1/4), `Grid` (R, N, w > 0, Mw = 1/4, Nw ≥ 2, R/N ≤ 1): tag = left
endpoint of the HALF-OPEN cell, endpoint hits give tag = t, unequal counts exact, no empty cell under `Grid`.
(g) `pulse` = H⁻¹·block_H(β·slope). G is a function of time only, but j ↦ t_j is injective (N > 0) and Z_j is a
function of t_j, so any bounded function of the sample point (spatial point included) is such a G: `bounded_test`
is still the statement used. H = 0: excluded in the end statements, trivial elsewhere; an empty window: excluded
at the record's parameters (`window_pos`), both sides 0 in the generic statements.

## (h) Applicability to the polynomial of C4.88 (on paper; claimed, issue 313; not refereed as a joining)

`prepared_test` (31b report) concludes, with F := poly D a, D := cutoff b i c γ, a := coeff q D f, under H₂,
`UnitTest φ`, `Flat (b^m) φ`: (2) `Small F`; (3) ∀ z w, ‖F z − F w‖ ≤ 8π·D·(|z.1 − w.1| + |z.2 − w.2|). `Regular D F`
is by definition ∀ z v, ‖F z − F v‖ ≤ 8π·D·(|z.1 − v.1| + |z.2 − v.2|): the same D (cutoff), the same ℓ¹ norm, the
same constant. **Both hypotheses follow literally** (one unfolding of the definition `Regular`), with a := that
`coeff`; H₂ is the same list in both. No Lean in this pull request joins them.

## (i) The record's choice (paper; outside the verdicts)

β = R_*/N = b^(i−m)/N ≤ b^(i−m−(1−c+6γ)d) ≤ b^(ci−m−6γi) < b^(1−6γi) ≤ b^(−5γi) (N ≥ b^((1−c+6γ)d), d ≥ i,
1 − c + 6γ > 0, ci − m < 1, γi ≥ 100 ≥ 1): this is §1's "Then β ≤ b^(−5γi)" (asserted there, derivable from the
parameters of §1 and T = ⌈100/γ⌉). Hence b^(−γi)/β > b^(4γi) ≥ 1, so H = ⌊b^(−γi)/β⌋ ≥ 1 (§3, "≫ b^(4γi)"), and
Hβ ≤ b^(−γi) by the floor; |β| = β > 0. **Both hypotheses follow from §1 and the definition of H in §3.**

## (j) Dependence

Imports `TSFrozen` only; nothing of C4.86 to C4.88. Used: **C4.89** `move`, `meanShift`, `powerTest`, `diagonal`,
`pulse`, `mean_bound` (0 < H), `small` (0 < H, `Small`), `pulse_bound`, `grid_mean` (q = 2D + 1), `frozen` (H₂, 0 < H,
`Small`, τ = left endpoints); **C4.81** `poly`, `nodes`, `quadrature`, `torus`, `curve`, `cell`, `cell_eq`, `observed`,
`target`, `regroup` (a family constant in z), `grouped`, `localMean`, `window_pos`, `weighted_cs`, `record_grid`
(`equation_four` only inside `frozen`); **C4.80** `Scale` with `freq`, `lower`, `x_pos`, `g_pos`, `width_pos`,
`record_scale`, `cutoff`, `cells`, `width`, `level` (`equation_two` only inside `frozen`); **C4.85** `Small`;
**C4.77** `start`, `weight`, `cover`; **C4.76** `window`, `sample`, `mem_window`; **C4.78** `Grid`, `box`. If `frozen`
(or C4.80/C4.81's end statements) were withdrawn, only `on_sample` and `reduction` fall; if `grid_mean`:
`diagonal_change`, `off_curve`, `both`, `on_sample`, `reduction`; if `regroup`: `target_tags`, `off_curve`, `both`
and the two end statements; if `record_scale`: `total_cost`, `on_sample`, `reduction`. `motion`, `avg_change`,
`cast_avg`, `swap` need nothing cited beyond definitions; `shift_diff`, `power_change` need `mean_bound`, `small`
of C4.89; `tagged`, `compare_tags` need C4.76 to C4.78 and `cell_eq` of C4.81; `bounded_test` needs `weighted_cs`.

## The range

`on_sample`, `reduction`: 100γ < min(c, 1 − 4c) ≤ 1/5 forces γ < 1/500, so i ≥ ⌈100/γ⌉ ≥ 50,001, and i ≤ d ≤ ⌊b/10⌋
forces b ≥ 500,010. **`total_cost` has no d and no d ≤ b/10**: its range is b ≥ 2, i ≥ 50,001 (the assignment's
sentence is too narrow for it; harmless). Bound at the smallest admissible point (γi ≥ 100, attained when 100/γ is
an integer): (1024π + 4)·b^(−300) ≈ 10^(−1706.19) at b = 500,010 (≈ 10^(−86.80) at b = 2 for `total_cost`); below the
trivial 4 at every admissible size; no content at a reachable size. Generic statements hold at all sizes; their
bound is below the trivial 4 (both |A|² and the diagonal lie in [0, 4] under `Small`) once DH|β|w < 1/(64π);
`scaled_cost`'s 512π·G⁻³ ≤ 512π/4096 ≈ 0.39 under `Scale` (G ≥ 16); `response_le` is the trivial bound itself.

## The compile of this batch; rule breaches

Looked once after my reading, 17:56 UTC (`date -u` in the same call): `compile-2026-12-31c/logs/` empty, `REPORT.md`
absent; no comparison with Lean's printout made (my reading is from the sources and the earlier compile reports).
Breaches: none. One foreground run on the M4 (busy count 0, read in its own call), about a minute; output copied
here, its empty error file deleted there; nothing of mine left running on the M4 or ivory.
