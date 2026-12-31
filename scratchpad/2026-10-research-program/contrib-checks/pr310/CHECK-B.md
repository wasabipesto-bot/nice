# Pull request 310 (`sampled-diagonal`, claim 309): check B

Referee B, method B: my own derivation first (`B/FIRST.md`, written before the contributed argument was read), then
my own programs (`B/ref.py`, outputs `B/*.out`). Lean not compiled by me. Contributed scripts read, not run. The
scan of rule 5 over the six modules: no hit.

## Verdict

**PROVED AS STATED (method B): each of the 20 theorems holds on every case computed; no error, no gap, no
counterexample, no hypothesis that nothing satisfies.** Every pointwise bound has room (measured below). The end
statements are a SAMPLED replacement for the fourth paragraph of C4.37 §3, not display (6): no unfreezing with
continuous measure, no replacement of Pr(J) by w/|I|, no integral over t, and no bound for the sampled responses
ρ_k (`response_le` is only ρ_k ≤ 1). `on_sample` and `reduction` have content only from b ≥ 500,010, i ≥ 50,001.
Conjecture 4 is open; nothing here decides it.

## 1. Proved as stated? (the end statements, my own programs)

Programs: Python standard library, on the M4. Times, shifts, cells, tags, counts, steps β and coefficients are exact
rationals; complex values in decimal arithmetic at 80 digits (e(x) by exact reduction of the rational x modulo 1 and
Taylor series), every single value correct to 10^(−60) (stated error); the exact identities are tested twice: with
arbitrary rational cell values (exact equality) and with the diagonal values (residual printed). Families: F with
Σ|a_k| ≤ 2 (then |F| ≤ 2 and |F(z) − F(v)| ≤ 4πD·|z − v|₁, so `Small` and `Regular D` hold), D = 0, 1, 2, complex
Gaussian-rational coefficients, among them the extremal pair ±(D, D) and a single character of modulus 2.

Main suite (`B/suite.out`, 65 kB, the M4 run of 2026-12-31): 400 configurations, 4,217 sample points: N ∈ {1, 3,
9/2, 37/2, 40, 52, 56, 60, 193/3, 64, 100}, ξ ∈ {0, −1/3, 1/7, −2, 5/2, 99/100}, M ∈ {1, 2, 3, 4, 5, 7} cells,
H ∈ {0, 1, 2, 3, 5, 8}, β ∈ {0, 31/100, −17/100, 7/100, 1/20000, 3/7, −2/9, 1/2}, R ∈ {1, 7/3, 11, 1000}, 11 families. Among them: 232 with unequal cell counts, 98 with an EMPTY cell (outside `Grid`),
24 with an empty window, 84 with a one-point window, 168 sample points exactly on a left endpoint, 83 with H = 0,
73 with D = 0, 50 with β = 0, 116 with β < 0. Lean's half-open cells and windows rebuilt from `window`, `cover` and
`cell_eq` (asserted on every point). Results: **0 failures** of every bound and identity:
- `tagged`: 0 ≤ t − tag < w, t, tag ∈ [0, 1], on all 4,217 points.
- `target_tags`: exact equality with arbitrary rational cell values in all 376 non-empty samples (empty cells
  included); with the diagonal values, residual ≤ 3·10^(−89).
- `power_change`, `diagonal_change` at (t_j, tag(t_j)): 0 of 4,217 above `cost`; largest change/(D·H·|β|·w) 51.99
  (power) and 18.35 (diagonal), against 256π = 804.25; no nonzero change where cost = 0 (H = 0, β = 0 or D = 0).
- `grid_mean` (q = 2D + 1; 752 checks): residual ≤ 2.0·10^(−87). `swap`: residual ≤ 2·10^(−89). `response_le`:
  ρ_k ≤ 1 everywhere for H > 0.
- The chain |raw − spectral| ≤ |frozen − target| + 2·cost (target count-weighted, frozen at the left endpoints, Z_j
  of the original time): 376 of 376.
- `bounded_test` with seven multipliers of time (1, 0, e(t²), e(−7t), Gaussian-rational |G| ≤ 1, the aligned G =
  conj(A)/|A| which gives (E|A|)², and G = e(Z₁ − 2Z₂) which depends on the spatial point): 0 of 2,632.
- Degenerate: H = 0 and the empty window give 0 on every side; D = 0 and β = 0 give zero change; a one-point window
  and a one-point cell satisfy every identity.

| Statement | Result (method B) |
|---|---|
| `motion`, `shift_diff` | hold; exact ratios 0.998 of 8 and 0.499 of 64π on [0, 1] (§9 (b)) |
| `power_change`, `diagonal_change`, `avg_change` | hold on all points; largest ratios in §4 |
| `tagged`, `constant_mean`, `target_tags`, `compare_tags` | hold; `target_tags` exact in rationals |
| `on_curve`, `off_curve`, `both` | hold (pointwise bounds and the chain) |
| `scaled_cost`, `total_cost` | re-derived on paper (§9 (f)); no small instance (Scale needs G ≥ 16, X³G³⁶ ≤ R) |
| `cast_avg`, `swap`, `response_le`, `bounded_test` | hold |
| `on_sample`, `reduction` | the generic chain behind them holds; their own sizes cannot be enumerated |

What the computations do NOT test: the record's sizes (b ≥ 500,010, i ≥ 50,001, D = ⌈b^(m+γi)⌉), hence not `frozen`
itself (recorded, C4.89), not `total_cost` at an instance, not the Lean proofs (read, not compiled by me). They
test every identity and every pointwise bound that the end statements chain, on small exact samples.

## 2. The objects against the record

Lean prints (`compile-2026-12-31c/logs/Check310.log`, read once after my own reading; the report `REPORT.md`, present later and read once, prints the same; both agree
with my reading on every statement and definition): `meanShift` =
H^(−1)Σ_{h<H}F(z + hβ(2t, 3t²)), the record's A with the + sign and P′ = (2t, 3t²); `pulse` = H^(−1)·Fejer.block
H (β·slope), slope = 2k₁t + 3k₂t², the record's p_k; `box (D + 1)` = [−D, D]², the record's |k|∞ ≤ D; the sample
`window ξ N (1/2) (1/4)` = the integers j with (j + ξ)/N ∈ [1/2, 3/4), any real ξ (the record: 0 ≤ ξ < 1); the
spatial point `torus (curve R t)` with R = `level` = b^(i−m) = R_*, the record's z(t); `empirical`, `realAvg` the
uniform sample mean with Lean's division (0 on an empty sample; the record's sample is not empty: `window_pos`);
`tag w t` = `start w (cell w t)` = 1/2 + ⌊(t − 1/2)/w⌋·w, the left end of the HALF-OPEN cell [1/2 + sw, 1/2 + (s+1)w)
that holds t (`cell_eq` with `mem_window`), so 0 ≤ t − tag < w; `target` = Σ_{s<M} P_s·u_s with P_s = `weight` =
(count of cell s)/(count of I), the actual shares. `cost` = 256π·D·H·|β|·w with |β|: β of either sign.

## 3. Hypotheses (as printed), whether they hold together, the record's choice

- `motion`: t, u ∈ [0, 1], |t − u| ≤ w, h < H. `shift_diff`: H > 0, `Regular D F`, the same. `power_change`: and
  `Small F`. `diagonal_change`, `off_curve`, `both`: `Small`, `Regular` for F = `poly D a`. `tagged`,
  `constant_mean`, `target_tags`, `compare_tags`, `on_curve`: `Grid M R N w` (R, N, w > 0, Mw = 1/4, Nw ≥ 2,
  R/N ≤ 1). `scaled_cost`: `Scale X G R D M` and H|β| ≤ 1/G. `total_cost`: b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c),
  ⌈100/γ⌉ ≤ i, H|β| ≤ b^(−γi). `on_sample`, `reduction`: the eight hypotheses of `equation_two` (H₂), H > 0,
  H|β| ≤ b^(−γi), `Small (poly D a)`, `Regular D (poly D a)` with D = `cutoff`, any real ξ; `reduction` also
  |G(t_j)| ≤ 1 on the sample. `bounded_test`, `swap`, `cast_avg`, `avg_change`: none beyond the data.
- They hold together: a = 0, or any a with Σ|a_k| ≤ 2 (Bernstein-type bound by the triangle inequality), β = 0.
- **Stronger than needed (room, no defect):** (i) H > 0 in `shift_diff`, `power_change`, `diagonal_change`,
  `on_curve`, `off_curve`, `both`, `on_sample`, `reduction`, `response_le`: at H = 0 Lean's division makes A,
  p_k, the diagonal and the spectrum 0 and every conclusion holds trivially (my H = 0 cases: every side 0).
  (ii) `Regular D (poly D a)` is implied by `Small (poly D a)` on paper: Bernstein's inequality in each variable
  gives |∂_jF| ≤ 2π·D·2, so |F(z) − F(v)| ≤ 4πD·|z − v|₁, half the assumed 8πD; Lean has no Bernstein here, so the
  hypothesis is kept, and C4.88 supplies it (§9). (iii) t, u ∈ [0, 1]: the sample lies in [1/2, 3/4) (§4). (iv)
  `on_sample` carries i ≤ d, d ≤ b/10 and the bound on N only for `frozen`; `total_cost` does not need them.
- **The record's choice (point (i), on paper, outside the verdicts).** H = ⌊b^(−γi)/β⌋ with β = R_*/N > 0. H ≥ 1
  iff β ≤ b^(−γi). §1 asserts β ≤ b^(−5γi); it follows from §1's own hypotheses: N ≥ b^((1−c+6γ)d), d ≥ i,
  1 − c + 6γ > 0 and m = ⌊ci⌋ ≥ ci − 1 give β = b^(i−m)/N ≤ b^(i−m−(1−c+6γ)i) = b^(ci−m−6γi) ≤ b^(1−6γi) ≤
  b^(−5γi) since γi ≥ 100 (from T = ⌈100/γ⌉ ≤ i). H|β| = Hβ ≤ b^(−γi) is the floor inequality ⌊x⌋ ≤ x. Both
  hypotheses therefore follow from §1 (the sentence "Then β ≤ b^(−5γi)" and the parameter display) and §3 (the
  definition of H). Not in Lean.

## 4. Constants (mutants that must fail; ratios measured against D·H·|β|·w)

Search (`B/search.out`): 3,000 random trials per mode, t ∈ [1/2, 3/4) rational, |t − u| = w ∈ {1/40, 1/400,
1/4000}, H up to 32, D up to 5, seven families with Σ|a| = 2 ('poly': degree D; 'general': frequencies ±(2D, 2D),
which satisfy `Small` and `Regular D` but are not of degree D); maximum in double precision, recomputed at 80 digits:

| change / (D·H·|β|·w) | largest measured | my upper bound | against 256π = 804.2 |
|---|---|---|---|
| |A|², polynomial of degree D | 83.97 = 26.73π | 52π (Bernstein 4πD, 2 + 3|t+u| < 6.5, (H−1)/2) | room ≥ 9.5 |
| |A|², general F (`Regular`, `Small`) | 160.87 = 51.21π | 104π | room ≥ 5.0 |
| diagonal, polynomial | 41.18 = 13.11π | 52π | room ≥ 19 |
| diagonal, general | 42.50 = 13.53π | 104π | room ≥ 18 |

Mutants: **`cost` without H** fails (change/(D|β|w) up to 21,280 = 6,774π for polynomials, H = 256); **without D**
fails (change/(H|β|w) up to 5,107 = 1,626π, D = 64; 2,636 for the diagonal); **a constant below 256π**: holds down
to about 27π (polynomials) or 52π (general F) on every case measured: room, not a pass (256π = 4·64π spends a factor
2 on (H − 1)/2 ≤ H, 8/6.5 on |t + u| ≤ 2, and 2 on Bernstein). **Equal weights 1/M in the target** (unequal
counts): the target moves by up to 0.577 (exact difference in 232 of 232 uneven samples) but the chain with the
equal-weight target never failed in 376 samples: room, not a pass; the exact identity `target_tags` fails with it.
**Tag at the right endpoint or the centre**, used consistently on both sides (frozen and target): every bound and
the identity hold (residual ≤ 4·10^(−89)): the left endpoint is not needed. Used INCONSISTENTLY (target at left
endpoints, tags shifted): the identity fails by up to 1.80 (right) and 1.49 (centre). **Z moved with the time**
(spatial point at the tag): fails at 520 of 4,217 points, ratio up to 8.5·10^5 (R = 1000). **|G| ≤ 2** in
`bounded_test`: fails at 919 of 2,632. **G depending on the spatial point**: holds (it is a function of time on the
sample; `bounded_test` is still the statement used). **H = 0**: holds trivially (all 0). **One-point window**: holds.
**Grid of order q = 2D** for the diagonal: fails by up to 2.0 (the alias of C4.89).

## 5. The rules of claim 309 (read in the issue, read only)

- Nonuniform cell occupancies: met (the control has unequal counts; so has my suite).
- A negative shift: met (ξ = −1/3, −2 in the control).
- Exact interval boundaries: met (left-endpoint hits counted and required nonzero).
- Complex data, H = 1, several nonzero moves: met (β = 31/100, 7/100, −17/100, 5·10^(−5), and 0).
- Compare both replacements against direct evaluation: met (pointwise for |A|² and the diagonal).
- Check the weighted diagonal against a sum over the original sample: met (`target_tags`, `swap`).
- A control where equal cell masses change the result: met (0.0070172, reproduced in §6).
- Stop or narrow on a frequency-count loss, extra powers of H or D, a change of the spatial argument, or a
  continuous mean substituted: met (cost linear in D and H, no frequency count, z(t_j) fixed, sample means only).
- Keep the initial shift and the estimates on the remaining time average separate: met (neither is in the pull
  request; the translation of the sample and any bound for ρ_k are absent).
- "Kill rules before proof or serious computation": the order of work cannot be checked from the files.
- The control is in double precision with tolerance 2·10^(−9) on small grids with R = 11: a numerical control, not
  exact arithmetic; it does not test the record's sizes (it says so).

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code at 80 digits (`B/contrib.out`), case for case on the contributed list (R = 11, the
same N, ξ, M, H, β and coefficients): 50 cases, 30 with unequal counts, 80 exact left-endpoint hits, 10 with both
changes nonzero and 0 < cost < 1, largest equal-weight gap 0.0070171995 (the notes: 0.0070172). All four numbers
agree. Its residuals in double precision were not reproduced number by number (mine are at 80 digits).

## 7. Differences from the recorded text

- **Narrower / different route**: the fourth paragraph is replaced on the SAMPLE: freezing at the left endpoints
  (`on_curve`, cost 256π·DH|β|w, the record's O(DHβw) with an explicit constant), "Apply (4)" by `frozen` of C4.89
  at τ_s = `start w s`, and instead of "Unfreeze t with continuous uniform measure on each J" and "Replacing Pr(J) by
  w/|I| costs O(1/(Nw))": the exact identity `target_tags` (count-weighted target = sample mean of the tagged
  diagonal) and `off_curve` (back to the sample times, the same cost). No O(1/(Nw)) term arises.
- **Different end object**: `swap` gives Σ_{|k|∞≤D}|a_k|²·ρ_k with ρ_k = E_j|p_k(t_j)|² (a sample mean); display (6)
  has (1/|I|)∫_I|p_k(t)|²dt and F̂(k). The obligation moves: the high-mode bound of the sixth paragraph must now be
  proved for ρ_k on the sample (claimed by 312, not refereed here); the change of variables of the record does not
  apply as written to a sum.
- **Explicit constant**: (1024π + 4)·b^(−3γi) in place of O(b^(−3γi)) + O(b^(−5γi)).
- **Wider**: any real β (the record β = R_*/N > 0), any H ≥ 1 with H|β| ≤ b^(−γi) (the record's H a floor), any real
  ξ, any F = `poly D a` with |F| ≤ 2 and the 8πD Lipschitz bound (not the record's convolution), any G with
  |G(t_j)| ≤ 1 on the sample (the record: G a digit test; not needed).
- **Not here** (each stays written, not in Lean): the translation of the sample with its end loss and Taylor error
  (third paragraph), the passage from E_t G(t)f(z(t)) to E_t G(t)A(t, z(t)); display (6) as an integral; the fifth
  and sixth paragraphs; (5); (1); the identification of the Riemann-sum mean with the integral; thresholds.

## 8. What the record may state, and must not

**May state** (given a clean compile, `frozen` of C4.89 given C4.81): in Lean, for any trigonometric polynomial F =
Σ_{|k|∞≤D} a_k e(k·z) with |F| ≤ 2 and |F(z) − F(v)| ≤ 8πD·|z − v|₁ (assumed), any integer H ≥ 1 and real β:
moving the time argument of A(t, z) = H^(−1)Σ_{h<H}F(z + hβ(2t, 3t²)) by at most w within [0, 1] changes |A|² and
its spatial mean Σ|a_k|²|p_k(t)|² by at most 256π·D·H·|β|·w; the count-weighted target of display (4) at the
left endpoints equals the sample mean of the tagged values exactly; and under the hypotheses of `equation_two`,
with D = ⌈b^(m+γi)⌉ and H|β| ≤ b^(−γi), |E_j|A(t_j, z(t_j))|² − Σ_k|a_k|²ρ_k| ≤ (1024π + 4)·b^(−3γi), ρ_k the sample
mean of |p_k(t_j)|², and |E_j G(t_j)A(t_j, z(t_j))|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) for every |G| ≤ 1 on the
sample: the first Cauchy–Schwarz step, the cost of freezing and a return to the sample in place of the unfreezing
of C4.37 §3, ending in a sampled form of display (6). Range: from b ≥ 500,010, i ≥ 50,001; nothing about
conjecture 4.
**Must not state**: display (6) (an integral) in Lean; the unfreezing with continuous measure or the replacement of
Pr(J) by w/|I|; any bound for ρ_k or for the spectral sum; the translation of the sample, its end loss or Taylor
error; the fifth or sixth paragraph; (5), (1), the transfer estimate, a threshold; anything about the record's
convolution F (the hypotheses on F are assumed; for the finite smoother they come from C4.88 on paper only, issue
313); a bound with content at a reachable size; anything on conjecture 4 beyond "open".

## 9. Points (a) to (j)

- **(a) Sentence by sentence.** "Cauchy–Schwarz … by E_t|A(t, z(t))|²": `bounded_test` (G of time with
  |G(t_j)| ≤ 1 on the sample, V any function of time; the SAME sample mean, the same window and count, on both
  sides; V(t) = A(t, z(t)) is a function of time, so a G that depends on z(t) as well is still covered).
  "Freezing t in its first argument on each J costs O(DHβw) = O(b^(−3γi)) by the gradient bound": `shift_diff`,
  `power_change`, `on_curve` (only the first argument moves, z(t_j) fixed), `scaled_cost`, `total_cost` (512π·b^(−3γi)
  for one cost); the gradient bound is the HYPOTHESIS `Regular`. "Apply (4)": `frozen` of C4.89 at τ_s = left
  endpoints. "Unfreeze … continuous uniform measure" and "Replacing Pr(J) by w/|I|": NOT done; replaced by
  `target_tags` and `off_curve`. Display (6): NOT reached; `swap` gives the sampled Σ|a_k|²ρ_k. The end statements
  are: |E_j|A(t_j, Z_j)|² − Σ_k|a_k|²ρ_k| ≤ (1024π + 4)b^(−3γi), and |E_j G A|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)b^(−3γi).
  They are not (6), not a bound for Σ|a_k|²ρ_k, not the translation of the sample, not (5).
- **(b) `motion`, `shift_diff`**: displacement hβ(t − u)(2, 3(t + u)), ℓ¹ size h|β||t − u|(2 + 3|t + u|) ≤
  8H|β|w for t, u ∈ [0, 1], h < H; the 8 is sharp up to (H − 1)/H on [0, 1] (exact: 0.998 at H = 1000, t = 1);
  on the sample (|t + u| < 3/2) the factor is 6.5, ratio 0.808. 64π = 8πD·8: exact linear F(z) = 8πD(z₁ + z₂)
  (`Regular` with equality direction) reaches 0.499 of 64π on [0, 1] and 0.404 on the sample: the (H − 1)/2
  average of h gives the factor 1/2 that the proof spends. β of any sign: |β| throughout; h < H used as h ≤ H.
- **(c) `power_change`, `avg_change`, `diagonal_change`**: ||A(t)|² − |A(u)|²| ≤ (|A(t)| + |A(u)|)·|A(t) − A(u)| ≤
  4·64πDH|β|w; the diagonal through `grid_mean` at q = 2D + 1 (> 2D) as the mean over q² nodes of pointwise
  differences, each bounded by `power_change`: one bound, no sum of errors over frequencies (checked: the diagonal
  is never compared frequency by frequency). `avg_change` on the empty set: 0 ≤ B (Lean's 0/0 = 0).
- **(d) cells and tags**: as in §2. A sample point exactly on a left endpoint is its own tag (both programs). Unequal
  counts: `target_tags` is exact for ANY counts (tested); under `Grid` no cell is empty: `window_card` gives
  |count − Nw| < 1 and Nw ≥ 2, so every cell has at least 2 points (`window_pos`); `constant_mean` needs this (Lean's
  0/0 otherwise), the identity itself does not.
- **(e) `on_curve`, `off_curve`, `both`**: in `on_curve` the function is v(t, u) = |A(u, torus(curve R t))|², so the
  spatial point is that of the original time in every term; `observed` of C4.81 with s ↦ `powerTest H β F
  (start w s)` evaluates the cell of t_j, i.e. the tag. `both` is the triangle inequality: 2·cost + δ.
- **(f) `scaled_cost`, `total_cost`**: `Scale` as printed (X ≥ 1, G ≥ 16, X³G³⁶ ≤ R, D = ⌈XG⌉, M = ⌈XG³/4⌉) gives
  D ≤ 2XG and XG³ ≤ 4M, so w = 1/(4M) ≤ 1/(XG³) and cost ≤ 256π·2XG·G^(−1)·(XG³)^(−1) = 512π·G^(−3); with G =
  b^(γi): 2·cost + 4b^(−5γi) ≤ 1024π·b^(−3γi) + 4b^(−3γi) (b ≥ 1, γi > 0). Re-derived; `record_scale` needs
  36γ ≤ 1 − 4c, c ≤ 1, γi ≥ 4, all from 100γ < min(c, 1 − 4c) and ⌈100/γ⌉ ≤ i.
- **(g) `cast_avg`, `swap`, `on_sample`, `response_le`, `bounded_test`, `reduction`**: the exchange
  E_j Σ_k = Σ_k E_j over the finite box and window (tested to the stated error); `on_sample` passes exactly
  `hb hc hγ hgap hi hid hdb hN hH hs` to `frozen`, with τ = `start (width (cells …))`; the Grid of `both` is
  `record_grid`. H = 0 and an empty window: every mean 0 (Lean), both sides 0; the hypotheses exclude H = 0 and the
  record's sample is not empty. G is any complex function of time, not a digit test.
- **(h) Applicability to C4.88** (on paper, issue 313, not refereed): the second and third conclusions of
  `prepared_test` as printed in `compile-2026-12-31b/REPORT.md` are `Small F` and ∀ z w, ‖F z − F w‖ ≤
  8·π·↑D·(|z.1 − w.1| + |z.2 − w.2|) with F := `poly D a`, D := `cutoff b i c γ`, a := `coeff q D f`. These are
  `Small (poly (cutoff b i c γ) a)` and, after unfolding the definition `Regular`, `Regular (cutoff b i c γ)
  (poly (cutoff b i c γ) a)` verbatim: the same D, the same ℓ¹ norm on the plane, the same constant 8π. They follow
  LITERALLY (no mathematical step; only the let-bindings and the definition unfold), under H₂, `UnitTest φ` and
  `Flat (b^m) φ`. The a there is C4.86's sampled coefficient, not the record's F̂; no Lean file joins them.
- **(i)** §3 above.
- **(j) Dependence** (from the sources and the printout): C4.89 `move`, `meanShift`, `pulse`, `slope`, `diagonal`,
  `powerTest`, `Freq`, `mean_bound` (H > 0), `small` (H > 0, `Small`), `pulse_bound` (H > 0), `grid_mean` (q = 2D + 1),
  `frozen` (H₂, H > 0, `Small`; τ = left endpoints); C4.81 `poly`, `character`, `nodes`, `quadrature`, `observed`,
  `target`, `grouped`, `localMean`, `regroup` (Grid; F constant in z), `weighted_cs` (weights 1/#W), `record_grid`
  (H₂ without d ≤ b/10), `cell`, `cell_eq`, `torus`, `curve`, `window_pos`; C4.80 `Scale` (fields and `freq`,
  `lower`, `x_pos`, `g_pos`, `width_pos`), `record_scale`, `cutoff`, `cells`, `width`, `level`; C4.78 `Grid`, `box`;
  C4.77 `start`, `weight` (in `target`), `cover`; C4.76 `window`, `sample`, `mem_window` (and `window_card` inside
  `window_pos`); C4.85 the definition `Small` only. Nothing of C4.86 to C4.88 (no such namespace is opened or
  named). If `frozen` (hence `equation_four`) were withdrawn, `on_sample` and `reduction` fall; the other 18
  statements stand; without `grid_mean`, `diagonal_change`, `off_curve`, `both` and the two end statements fall.

## 10. Stop the recording?

Nothing. Four points for the entry: (1) `Regular` is a HYPOTHESIS (implied by `Small` on paper, through
Bernstein, not in Lean); for the finite smoother it is the third conclusion of `prepared_test` (§9 (h)), joined only
on paper (issue 313). (2) The end statements are sampled: the obligation of the sixth paragraph moves to ρ_k on the
sample. (3) No content at a reachable size. (4) Lean not compiled by me; the compile report
`compile-2026-12-31c/REPORT.md` (read once, after my own reading) prints every statement and definition as I read
them: 20 theorems, 9 definitions, exit 0, the three standard axioms, no difference from my reading.

Rule breaches of my own: none. Nothing of mine runs on ivory or on the M4 (the run ended with its marker; its
folder on the M4 holds only my program, its outputs and the marker).
