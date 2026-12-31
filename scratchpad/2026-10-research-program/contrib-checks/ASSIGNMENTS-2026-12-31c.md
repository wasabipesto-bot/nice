# Assignments, 2026-12-31, third batch (pull requests 310 and 312; merged 17:43 UTC on 2026-12-31, public repository at `2925bb17`; written 17:46 UTC on 2026-12-31)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2026-12-31b.md`
(its lines 3 to 9, with the parts of `ASSIGNMENTS-2026-12-29b.md` it names: machines and rules, formalisations,
the two referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts") is in force word for
word.** Read it first. Up to three other referees share the M4 in this batch: the busy count decides, not this
sentence. The compile report of this batch is `contrib-checks/compile-2026-12-31c/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 310 | `sampled-diagonal` | `NOTES.md` (151), six Lean modules (330 lines: `STMove` 42, `STLocal` 46, `STCell` 51, `STBoth` 47, `STScale` 45, `STRecord` 99), `check.py` (87), `reproduce.sh` (72) | `contrib-checks/pr310/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr310-a/`, `-b/` |
| 312 | `high-lags` | `NOTES.md` (174), seven Lean modules (357 lines: `HLShape` 55, `HLStrip` 64, `HLCurve` 37, `HLWindow` 62, `HLSingle` 52, `HLTotal` 53, `HLResponse` 34), `check.py` (95), `reproduce.sh` (53) | `contrib-checks/pr312/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr312-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.** Where this file names a case as "failing" or "holding", that is
the coordinator's expectation and may be wrong: find out and say which it is.

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-31b.md` (its lines 21 to 95,
with the sections of earlier files it names, the nine common questions, the range paragraph, the recorded text
and the common objects) is in force: the nine questions are answered by both referees for each pull request,
each in a section of its own. Recorded since (entries in `EXPERIMENTS.md`, each refereed twice and compiled
here; every referee of this batch reads the entries C4.81 and C4.85 to C4.89 and the sections of
`contrib-checks/compile-2026-12-31/REPORT.md` and `contrib-checks/compile-2026-12-31b/REPORT.md` that print the
statements, before the Lean of this batch):

- **C4.86** (pull request 302, `contrib/lumen/smoother-spectrum/`, namespace `Lumen.Spectrum`): the finite node
  sum of C4.85 is `poly D (coeff q D f)`, the coefficients being triangular factors times the SAMPLED coefficients
  of the node values; Σ|coeff|² ≤ 4 for 0 < D ≤ q and |f| ≤ 2. Not the record's F̂.
- **C4.87** (304, `parent-cancellation`, `Lumen.Parent`): the low sum of those coefficients, under the
  HYPOTHESIS `Centered`, is at most (4πT/P)²·(node mean square); 64π²·b^(2−4m/3) on the digit mesh.
- **C4.88** (306, `digit-centering`, `Lumen.DigitCenter`): `Centered` for the Lean difference test (the record's
  f on paper); `prepared_test`: under the hypotheses of `equation_two`, for F = `poly D a` with a = `coeff` for
  that test, D = `cutoff b i c γ`: F is the node sum of C4.85, |F| ≤ 2, the Lipschitz bound 8πD, a(0, 0) = 0,
  Σ|a|² ≤ 1, the low sum at radius ⌊b^(m/3)⌋ at most 16π²·b^(−10γi), and the smoothing bound of C4.85.
- **C4.89** (308, `translation-square`, `Lumen.Translate`): `move`, `meanShift` (A(t, z)), `slope`, `pulse`
  (p_k(t)), `diagonal` (Σ|a_k|²|p_k(t)|²), `powerTest` (|A|²); `grid_mean`: the mean of |A(t, ·)|² over a grid of
  order q > 2D is the diagonal; `frozen`: display (4) applied to |A(τ_s, ·)|²/4 with ANY reals τ_s, bound
  4·b^(−5γi). **`frozen` is not the freezing step.**

**None of this is the transfer estimate, and conjecture 4 is open.** After C4.89 the record says of C4.37 §3:
for a finite smoothing construction that is NOT the record's convolution, in Lean are the three estimates of the
first two paragraphs (C4.84, C4.85), the Fourier form and the energy bound (C4.86), the low-frequency estimate
under cancellation and that cancellation for the difference test (C4.87, C4.88), and, for any trigonometric
polynomial bounded by two, the translation average, its square and display (4) at arbitrary frozen times (C4.89).
Written and NOT in Lean: the translation of the sample with its end loss and Taylor error (third paragraph), the
first Cauchy–Schwarz step, the cost of freezing, the unfreezing and the replacement of Pr(J) by w/|I| (fourth
paragraph), display (6), the high-mode estimate (sixth paragraph), the assembly of (5), then (1); the
identification of the Riemann-sum mean with the normalised integral; every threshold.

**This batch is offered for the fourth and the sixth paragraph, by a route that differs from the record's.**
The record passes from the sample to an integral over t (display (6) is an integral over I: "Unfreeze t with
continuous uniform measure on each J", "Replacing Pr(J) by w/|I|") and bounds that integral at the high modes by
a change of variables. The two pull requests stay on the SAMPLE: 310 ends with Σ_k |a_k|²·ρ_k, where ρ_k is the
mean over the sample points t_j of |p_k(t_j)|² (a sum, not an integral), and 312 bounds ρ_k on the sample by
exponential-sum estimates. **Display (6) itself is therefore not what is offered**; what is offered is a sampled
statement in its place. Both referees of each pull request say plainly: what of the record's fourth, fifth and
sixth paragraphs the sampled statements replace, what they bypass (the continuous unfreezing, the weights
w/|I|, the integral, the change of variables), and which obligations they create that the record does not have
(for 312: the step condition 16HβK ≤ N and the conditions on a). Whether the sampled statements, the low-mode
bound of C4.88 and the hypotheses at the record's parameters fit together into (5) for the translated average is
claimed separately (issue 313) and is NOT part of either pull request: do not referee it; a paper check of
whether the record's parameters of §1 meet the hypotheses is asked below and is reported outside the verdicts.

**The two pull requests are merged and NOT refereed and NOT recorded.** 310 imports `TSFrozen` of C4.89 (and
through it C4.72 to C4.85); it uses nothing of C4.86 to C4.88 in its modules (its notes compare its two
hypotheses on F with `prepared_test` of C4.88 on paper). 312 imports `NVWindow` (C4.76), `SDGrid` (C4.73) and
`FJSums` (C4.74) and nothing later; its notes end with an optional example that joins its `saving` with the
`response` of 310: the compile agent compiles it; it is not part of the modules. Each referee has ONE pull
request. Every referee says exactly which statements and definitions of C4.72 to C4.89 their pull request uses,
with which hypotheses, and which of its statements would stand if each were withdrawn.

**The range.** `on_sample`, `reduction`, `total_cost` of 310 name the record's parameters: their range begins at
b ≥ 500,010 and i ≥ 50,001: say so, with the size of the bound at the smallest admissible point. The other
statements of 310 and all of 312 name no record parameter: say for each from which sizes it holds, and from
which sizes its bound is below the trivial one (for a response: below one).

## Pull request 310, `sampled-diagonal` (claim 309; target B step (3): the first Cauchy–Schwarz step, the cost of freezing the time and the return to the sample, ending in a sampled form of display (6))

Public declarations (namespace `Lumen.Sampled`; 20 theorems and 9 definitions by a count of the sources: count
them yourself): definitions `Regular`, `cost`, `empirical`, `tag`, `atCurve`, `atMean`, `realAvg`, `response`,
`spectrum`; theorems `motion`, `shift_diff` (`STMove`); `power_change`, `avg_change`, `diagonal_change`
(`STLocal`); `tagged`, `constant_mean`, `target_tags`, `compare_tags` (`STCell`); `on_curve`, `off_curve`, `both`
(`STBoth`); `scaled_cost`, `total_cost` (`STScale`); `cast_avg`, `swap`, `on_sample`, `response_le`,
`bounded_test`, `reduction` (`STRecord`). As the sources read: `Regular D F`: |F(z) − F(v)| ≤ 8πD(|z₁ − v₁| +
|z₂ − v₂|) for all real pairs; `cost D H β w` = 256π·D·H·|β|·w; `empirical N ξ f` = the mean of f(t_j) over the
window of [1/2, 3/4) (Lean's division by the count); `tag w t` = the left endpoint of the cell of t;
`response H N ξ β k` = the sample mean of |pulse H β t k|²; `spectrum D H N ξ β a` = Σ over `box (D + 1)` of
|a k|²·response. **The pull request says:** under the hypotheses of `frozen` of C4.89, H ≥ 1, H|β| ≤ b^(−γi),
|F| ≤ 2 and the Lipschitz bound 8πD for F = `poly D a`, D = `cutoff b i c γ`: (`on_sample`) |E_j |A(t_j, Z_j)|²
− spectrum| ≤ (1024π + 4)·b^(−3γi), and (`reduction`) |E_j G(t_j)·A(t_j, Z_j)|² ≤ spectrum + (1024π + 4)·b^(−3γi)
for every G with |G(t_j)| ≤ 1 on the sample.

Points beyond the nine:
- (a) **Against §3's fourth paragraph and display (6), sentence by sentence.** "Use Cauchy–Schwarz to bound the
  squared modulus by E_t|A(t, z(t))|²": `bounded_test` (for which G; is the mean the same sample mean on both
  sides). "Freezing t in its first argument on each J costs O(DHβw) = O(b^(−3γi)) by the gradient bound":
  `shift_diff`, `power_change`, `on_curve`, `scaled_cost` (the constant; which gradient bound: `Regular` is a
  HYPOTHESIS here). "Apply (4)": `frozen` of C4.89 at the left endpoints. "Unfreeze t with continuous uniform
  measure on each J at the same cost. Replacing Pr(J) by w/|I| costs O(1/(Nw))": NOT done; instead
  `target_tags` (the count-weighted target of C4.81 equals the sample mean of the tagged diagonal, exactly) and
  `off_curve` (back to the sample times at the same cost). Display (6): NOT reached; `swap` gives the SAMPLED
  sum Σ_k |a_k|²·ρ_k. **Say what the end statements are and are not**: a bound of the sample mean of
  |A(t_j, Z_j)|² by a sampled spectral sum plus O(b^(−3γi)); not (6); not a bound for that sum (no decay of any
  ρ_k is proved here; `response_le` is only ρ_k ≤ 1); not the translation of the sample (third paragraph); not
  (5).
- (b) **`motion`, `shift_diff`**: the displacement between the two translations at fixed z; |t + u| ≤ 2 on
  [0, 1] (the sample lies in [1/2, 3/4): how much room); the constants 8 and 64π; β of any sign; h < H.
- (c) **`power_change`, `avg_change`, `diagonal_change`**: ||A(t, z)|² − |A(u, z)|²| ≤ (|A(t, z)| + |A(u, z)|)·
  |A(t, z) − A(u, z)|, at most 4·64π·DH|β|w; the diagonal changes by at most the same through `grid_mean` of
  C4.89 at q = 2D + 1 (no sum of errors over the frequencies: check); the empty set in `avg_change`.
- (d) **`empirical`, `tag`, `tagged`, `constant_mean`, `target_tags`, `compare_tags`**: `window`, `sample`,
  `start`, `cell`, `cell_eq`, `cover`, `regroup`, `grouped`, `localMean`, `target`, `observed` and the structure
  `Grid` as Lean prints them (the compile report); the tag is the left endpoint of the HALF-OPEN cell that holds
  t; |t − tag| ≤ w; a sample point exactly on a left endpoint; cells with unequal counts; an empty cell (can a
  cell be empty under `Grid`: `window_pos`).
- (e) **`on_curve`, `off_curve`, `both`**: the spatial point `torus (curve R t)` is the one of the ORIGINAL time
  in every term (only the first argument of A moves); `observed` of C4.81 with the family
  s ↦ `powerTest H β F (start w s)`; the sum 2·cost + δ.
- (f) **`scaled_cost`, `total_cost`**: the structure `Scale` of C4.80 as printed (D ≤ 2XG, X·G³ ≤ 4M or as it
  reads); cost ≤ 512π·b^(−3γi); 2·cost + 4·b^(−5γi) ≤ (1024π + 4)·b^(−3γi).
- (g) **`cast_avg`, `swap`, `on_sample`, `response_le`, `bounded_test`, `reduction`**: the exchange of the two
  finite sums; `box (D + 1)`; `pulse` of C4.89; the hypotheses of `on_sample` against those of `frozen`; G is a
  function of time only and need not be a digit test; H = 0 and an empty window in each statement.
- (h) **Applicability to the polynomial of C4.88** (on paper in the notes; no Lean joins them; claimed, issue
  313): compare `Small (poly D a)` and `Regular D (poly D a)` with conclusions 1 to 3 of `prepared_test` as the
  compile report of the last batch prints them: the same D, the same norm on the plane, the same constant; say
  whether the two hypotheses follow literally or need a step, and which.
- (i) **The record's choice** H = ⌊b^(−γi)/β⌋, β = R_*/N (on paper; outside the verdicts): do H ≥ 1 and
  H|β| ≤ b^(−γi) follow from §1 of the record, and from which of its statements.
- (j) **Dependence.** Which statements of C4.77 to C4.81, C4.85 and C4.89 are used; nothing of C4.86 to C4.88.
- **The claim's rules** (issue 309): read them in the issue and say for each rule whether it is met.
- **Mutants for B** (exact rationals for times, cells and counts; the complex values at 50 digits or more): equal
  weights 1/M in the target on a sample with unequal counts (the notes' control: the tagged mean changes by up
  to 0.0070172); the tag at the right endpoint or at the centre of the cell; the spatial point moved with the
  time (Z at the tag); `cost` without the factor H, without the factor D, or with a constant below 256π (find
  the largest measured ratio of each change to D·H·|β|·w and compare with 256π); |G| ≤ 1 replaced by |G| ≤ 2 in
  `bounded_test`; G replaced by a function of the spatial point as well (is `bounded_test` still the statement
  used); H = 0; a window with one point. Say for each whether it fails or holds (room).

## Pull request 312, `high-lags` (claim 311; target B step (3): a bound for the sampled response at one frequency, offered in place of the high-mode paragraph of §3)

Public declarations (namespace `Lumen.HighLag`; 16 theorems and 4 definitions by a count of the sources: count
them yourself): definitions `rate`, `signal`, `W`, `response`; theorems `derivative`, `curvature`, `ordered`,
`limits` (`HLShape`); `rate_bound`, `strip`, `shallow` (`HLStrip`); `curved` (`HLCurve`); `length`, `reindex`
(`HLWindow`); `single`, `moment_bound` (`HLSingle`); `lag_sum`, `mean_square` (`HLTotal`); `estimate`, `saving`
(`HLResponse`). **The pull request says:** for real N ≥ 8, any real ξ, integers u, v with K = max(|u|, |v|) > 0
and P(t) = 2ut + 3vt²: (`single`) for T > 0 with 16TK ≤ N, |Σ_{j∈W} e(T·P(t_j))| ≤ 208·#W/√(TK); (`estimate`)
for an integer H ≥ 1 and β > 0 with 16HβK ≤ N, the sample mean ρ of |H^(−1)Σ_{h<H} e(hβP(t_j))|² is at most
1/H + 832/√(HβK); (`saving`) ρ ≤ 833a when a > 0, aH ≥ 1 and a²HβK ≥ 1.

Points beyond the nine:
- (a) **Against §3's sixth paragraph.** The record: "For K′ = |k|∞ > b^(m/3) set a = b^(−γi). The part of I
  where |(k·P′)′(t)| < aK′ has length O(a) … change variables … Each integral average is therefore
  O(a + (1 + βK′)/(aβK′H)) = O(b^(−γi)). Here Hβ ≥ b^(−γi)/2 and m ≥ 100γi − 1." That is a bound for an INTEGRAL
  over I; `estimate` and `saving` bound the mean over the SAMPLE, by another method (the lag identity `total` of
  C4.74, and at each lag the sums of C4.72 and C4.73 applied to the quadratic phase). Say: is ρ of `estimate`
  the response of 310 (the two definitions as printed; the notes' optional example; the compile report says
  whether it compiles); what `saving` gives at a = b^(−γi); which of its hypotheses are NOT proved here for the
  record's parameters (N ≥ 8, β > 0, 16HβK ≤ N for every K ≤ D, aH ≥ 1, a²HβK ≥ 1 for K > b^(m/3)): check each
  on paper from §1 and §3 of the record and report it outside the verdicts (it is claimed, issue 313). NOT here:
  the sum over frequencies, the low modes, (6), (5), the translation of the sample.
- (b) **`derivative`, `curvature`, `ordered`, `limits`**: `speed`, `bend`, `grid`, `wave` as Lean prints them;
  with t = (x + ξ)/N the derivative in x is g(x) = T(2u + 6vt)/N and g′ = 6Tv/N²; g monotone one way or the
  other on any set; |2u + 6vt| ≤ 8K and |6vt| ≤ 6|v| on [0, 1].
- (c) **`rate_bound`, `strip`, `shallow`** (the case 10|v| < K): |g| ≤ 1/2 from 16TK ≤ N; |u| = K; g keeps the
  sign of u and |g| ≥ TK/N (how much room: |2u + 6vt| ≥ 2K − 6|v|); z = 0 or −1; `first_derivative` of C4.72 as
  printed, each of its hypotheses discharged (the closed span, continuity, the monotone derivative, 0 < δ ≤ 1/2,
  the unit step); 2/(πδ) against 26N/√(TK) for TK ≥ 1.
- (d) **`curved`** (the case 10|v| ≥ K, equality included): |g′| ≥ TK/(4N²) = μ and μ ≤ 1/4; the range of g has
  diameter at most one; `small_span` of C4.73 as printed (13/√μ), each hypothesis discharged; a stationary point
  inside the window; v of either sign.
- (e) **`length`, `reindex`**: `window_card` of C4.76 as printed; #W ≥ N/8 > 0 for N ≥ 8 (N = 8 exactly;
  non-integral N); the bijection with consecutive integers from ⌈N/2 − ξ⌉; `between l 1 n` and `point` of C4.73
  as printed; every point of the span maps into [0, 1].
- (f) **`single`, `moment_bound`**: 26N ≤ 208·#W; the trivial bound when TK ≤ 1; every lag 1 ≤ ℓ < H meets
  16ℓβK ≤ N; `moment` of C4.74 as printed.
- (g) **`lag_sum`, `mean_square`, `estimate`, `saving`**: `total` and `reciprocal_sum` of C4.74 as printed
  (Σ_j |Σ_{h<H} e(h·f_j)|² = #s·H + 2Σ_{1≤ℓ<H}(H − ℓ)·Re M_ℓ; Σ_{1≤ℓ<H} ℓ^(−1/2) ≤ 2√H); the weights H − ℓ ≤ H;
  1/H + 4C/√(HL); 832 = 4·208; H = 1; `response` with Lean's division.
- (h) **Size.** From which H, β, K is the bound of `estimate` below one (the notes: H > 1 and
  HβK > (832/(1 − 1/H))²); re-derive the notes' example N = 2²⁵, H = 4, β = 2¹⁹/9, (u, v) = (−9, 5) (bound
  0.8245…, measured response 0.2489…) with your own code or by hand, without running the contributed script; at
  the record's sizes.
- (i) **The optional example** at the end of the notes: read it; what it adds (that `Lumen.Sampled.response` of
  310 at k = (u, v) is the ρ of `saving`); it is not part of the modules.
- (j) **Dependence.** Which statements of C4.72, C4.73, C4.74 and C4.76 are used, each with its hypotheses;
  nothing of C4.77 to C4.89 and nothing of 310.
- **The claim's rules** (issue 311): read them in the issue and say for each rule whether it is met.
- **Mutants for B** (exact rational times and exact phase reduction; sums at 50 digits or more where roots of
  unity do not suffice): the notes' alias control (u = 1, v = 0, ξ = 0, β = N/2, N = 2²⁰, H = 8: the phase is an
  integer at every sample point and the response is one): reproduce it exactly and say which hypothesis it
  violates; the factor 16 in the step condition replaced by 8, 4, 2, 1 (search for a case that breaks
  `single` or `estimate`); the largest measured |Σ|·√(TK)/#W over your cases against 208, and the largest
  measured (ρ − 1/H)·√(HβK) against 832; K replaced by min(|u|, |v|); the phase 2ut + 3vt² replaced by a linear
  one; the transition 10|v| = K on both sides; N just below 8; `saving` with a²HβK ≥ 1 replaced by aHβK ≥ 1; the
  term 1/H dropped; negative β (the statement excludes it: does it fail or is it only unproved). Say for each
  whether it fails or holds (room).

## The compile (report `contrib-checks/compile-2026-12-31c/REPORT.md`)

The thirteen contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
in the separate folder `sep264/` where the modules of C4.72 to C4.89 were built (145 modules there after the last
batch, 126 in the common folder: count both and say so if a number differs). READ the two `reproduce.sh` (do not
run them or any contributed script; each offers `lake exe cache get` under a variable: never that). The scan of
the brief's rule 5 over the thirteen files first, and a check that no new module name collides with one already
built in either folder. Read the import lines first; if a file imports a Mathlib module, its compiled file must
already exist in our copy (if it does not, stop and hand back: nothing of Mathlib is built or fetched). One file
at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under
ten minutes, each in a call of its own. Imported built modules (`TSFrozen`, `NVWindow`, `SDGrid`, `FJSums` and
whatever else the files import): source hashes compared with the working copy. Order: `STMove`, `STLocal`,
`STCell`, `STBoth`, `STScale`, `STRecord` (310); `HLShape`, `HLStrip`, `HLCurve`, `HLWindow`, `HLSingle`,
`HLTotal`, `HLResponse` (312) (correct the order if the import lines require it; say so); then `Check310.lean`
and `Check312.lean`: `#check` and `#print axioms` of every public theorem (20 and 16 by a count of the sources:
count them yourself and say so if a number differs) and `#print` of every definition, and besides `#print` or
`#check` of the cited declarations: for 310 `Lumen.Translate.frozen`, `grid_mean`, `pulse`, `diagonal`,
`powerTest`, `meanShift`, `small`, `mean_bound`, `pulse_bound`; `Lumen.PolyTest.observed`, `target`, `regroup`,
`grouped`, `localMean`, `weighted_cs`; the structures `Grid` and `Scale` with `record_grid`, `record_scale`,
`cutoff`, `cells`, `width`, `level`; `start`, `cell`, `cell_eq`, `cover`, `window`, `sample`, `mem_window`,
`window_pos`, `curve`, `torus` (each with the namespace Lean reports); for 312 `Lumen.KL.first_derivative`,
`wave`, `speed`, `bend`, `speed_deriv`, `unit_wave`; `Lumen.Second.small_span`, `between`, `point`;
`Lumen.Fejer.block`, `moment`, `total`, `reciprocal_sum`; `Lumen.NearVertex.grid`, `window`, `sample`,
`mem_window`, `window_card`. Then `Example312.lean`: the Lean block at the end of
`contrib/lumen/high-lags/NOTES.md` (between its ```lean line and the closing fence), copied unchanged into a file
of yours and compiled with warnings as errors (it imports `STRecord` and `HLResponse`): exit code and warnings in
the report. Hold file `~/research/keep-up.compile-2026-12-31c` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines, one
section per pull request: exit code, warnings, wall time per file (one line per file: exit code, warnings,
seconds, first 16 hex digits of the sha256, the full hashes going to the hash lists); versions; axioms (one line
if all are subsets of the three standard ones, every exception by name); **in ordinary mathematics, and in full
as Lean prints them for those marked with a star: for 310 `Regular`\*, `cost`\*, `empirical`\*, `tag`\*,
`atCurve`\*, `atMean`\*, `realAvg`\*, `response`\*, `spectrum`\*, `motion`, `shift_diff`\*, `power_change`\*,
`avg_change`, `diagonal_change`\*, `tagged`\*, `constant_mean`, `target_tags`\*, `compare_tags`\*, `on_curve`\*,
`off_curve`\*, `both`\*, `scaled_cost`, `total_cost`\*, `cast_avg`, `swap`\*, `on_sample`\*, `response_le`,
`bounded_test`\*, `reduction`\*; for 312 `rate`\*, `signal`\*, `W`\*, `response`\*, `derivative`, `curvature`,
`ordered`, `limits`, `rate_bound`\*, `strip`\*, `shallow`\*, `curved`\*, `length`\*, `reindex`\*, `single`\*,
`moment_bound`\*, `lag_sum`\*, `mean_square`\*, `estimate`\*, `saving`\***; the cited declarations in ordinary
mathematics, one line each; differences from the notes' own accounts. The full printouts of all are in the logs
`Check310.log` and `Check312.log` in any case: say in the report which are only there. In the
ordinary-mathematics lines check every index range, every floor, ceiling and natural subtraction, every
denominator and every normalisation against the Lean printout before writing it. Names that occur in more than
one namespace (`response`, `small`, `window`, `sample`, `grid`, `point`): print the namespace wherever you
mention one. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other
agent's files or work on that machine. If the harness declines the write of the report, the report is returned as
text and not written another way.
