# PR 326, `integral-mean` (claim 325): referee A

Method A: the Lean sources (four modules, 193 lines) and `NOTES.md` read line by line, every step re-derived by
hand, each named statement set beside §2.4 of C4.37 (`contrib/lumen/paired-heads/TRANSFER.md`) and beside
`PolyTest.equation_four` of C4.81. Lean not compiled by me. Own exact programs in `pr326/A/` (`modes.py`,
`modes.out`); `FIRST.md` written before the proofs were read. No computation off ivory was needed (one run of
under a second, niced).

## Verdict

**PROVED AS STATED, all 15 theorems, given the recorded statements listed under "Uses" (reading; the compile is
the compile agent's).** No error, no gap, no counterexample, no hypothesis that nothing satisfies, and no
difference between `integral_four` and `equation_four` other than the target: `torusMean g_s` replaced by the
Bochner integral of g_s over [0,1)². Rule-5 scan of the four files: clean (no `#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
`opaque`). Nothing suspicious in `check.py` or `reproduce.sh` (the latter offers `lake exe cache get` under
`GET_CACHE=1` and a `mktemp` build folder; both read only). Declarations counted: 15 theorems, 3 definitions
(`mode`, `square`, `mean`), as the notes and the assignment say; namespace `Lumen.IntegralMean`, as stated.

## 1. Each statement (question 1)

Definitions: `mode k x` = `wave (k*x)` = e(kx); `square` = `Set.Ico 0 1 ×ˢ Set.Ico 0 1` = [0,1)²;
`mean f` = `∫ z in square, f z` (Bochner integral for `volume.restrict square`, `volume` on ℝ × ℝ being the
product of Lebesgue measures, the instance that `Measure.volume_eq_prod` unfolds). No division by the area.

IMWave (2 theorems; uses `KL.wave`, `wave_int`):
- `frequency`: e(kx) = exp((2πk)i·x), the form `integral_exp_mul_complex` needs. Algebra of casts. Proved.
- `mode_integral`: ∫_[0,1) e(kx) dx = [k = 0], every integer k. Ico → Ioc (no atoms) → interval integral on
  [0, 1]; k = 0: ∫ 1 = 1; k ≠ 0: (exp(2πik) − exp(0))/(2πik) with 2πik ≠ 0 (π > 0, k ≠ 0, i ≠ 0) and
  exp(2πik) = 1 by `wave_int k`, any sign of k. Re-derived. Proved.
IMSquare (6 theorems):
- `area`: volume([0,1)²) = 1·1 = 1 (`Measure.prod_prod`). Proved. Used by nothing else; it documents that the
  unnormalised integral is the normalised one.
- `mode_pair`: mean(e(k·z)) = [k = (0,0)] for every k ∈ ℤ². e(k₁z₁ + k₂z₂) = e(k₁z₁)e(k₂z₂) (`wave_add`),
  Fubini for a product of one-variable functions on a product set (`setIntegral_prod_mul`, no integrability
  hypothesis in that lemma), then [k₁ = 0]·[k₂ = 0]; the four sign cases closed by `simp`. Re-derived: a mode
  with one zero coordinate integrates to 0 through the other factor; negative coordinates as above. Proved.
- `square_integrable`: continuous f is integrable on [0,1)² (continuous on the compact [0,1]², integrable
  there, restricted to the subset). Proved; integrability is PROVED, not assumed.
- `character_continuous`, `poly_integrable`: e(k·z) continuous (`fun_prop`); a finite sum of constant multiples
  of characters is continuous, hence integrable on the square. Proved, every L and every complex a.
- `poly_mean`: mean(poly L a) = a(0,0), every L, every a : ℤ × ℤ → ℂ. Linearity over the finite box with each
  summand integrable (`integral_finsetSum`, `integral_const_mul`), `mode_pair`, (0,0) ∈ box(L+1) (`zero_in`).
  Proved. No boundedness of a, no restriction on L.
IMGrid (4 theorems; uses C4.81's `char_grid`, `block_zero`, `coords`, `char_zero`, `zero_in`, `mem_box`):
- `grid_sum`: L < q, p ∈ box(L+1) = [−L, L]² ⇒ Σ over the q² nodes of e(p·node) = q² if p = (0,0), else 0.
  p = 0: q·q ones. p ≠ 0: `char_grid` writes the sum as block_q(p₁/q)·block_q(p₂/q), block_q(x) =
  Σ_{a<q} e(ax) (Fejer.block, unnormalised); if p₁ = 0 then p₂ ≠ 0 and |p₂| ≤ L < q kills the second factor,
  else |p₁| ≤ L < q kills the first (`block_zero`: a ≠ 0, |a| < q). Both branches re-derived; negatives fine.
- `grid_exact`: L < q ⇒ quadrature q (poly L a) = mean (poly L a), every a. Sum exchange, `grid_sum`,
  a(0,0)q²/q² (q > 0 from L < q). Proved. This needs q > L only; C4.81's `exact_mean` needed q > 2L.
- `aliases`: q > 0 ⇒ quadrature q (e((q,0)·z)) = 1 and its mean = 0. On the node (j₁/q, j₂/q) the phase is
  q·j₁/q = j₁ ∈ ℤ, so every node value is 1, mean of ones is 1; the integral is 0 by `mode_pair` as q ≠ 0. Proved.
- `sharp`: q > 0 ⇒ ((∀ a, quadrature q (poly L a) = mean (poly L a)) ↔ L < q). See point (b). Proved.
IMRecord (3 theorems):
- `grid_limit`: quadrature q (poly L a) → mean(poly L a) as q → ∞ (equal for all q > L, `grid_exact`). Proved.
- `identification`: torusMean (poly L a) = ∫_{[0,1)²} poly L a, every L, a (uniqueness of limits in ℂ:
  `Tendsto.limUnder_eq`). Proved.
- `integral_four`: see point (c). Proved given `equation_four`.
Generic lemmas grouped: all of IMWave, IMSquare, IMGrid and `grid_limit`, `identification` name no record
parameter and hold for every L ≥ 0, every complex coefficient family, every q in the stated range.

## Point (a): the integral, `mean`, and `torusMean`

Measure: Lebesgue on ℝ² (product of the two Lebesgue measures), restricted to [0,1)²; area one proved (`area`),
so the unnormalised integral is the normalised one. The integrand is the function on ℝ²; since every character
has integer frequencies it is 1-periodic in each variable and [0,1)² is one fundamental domain, so this is the
record's "∫ g_J(z) dz" over the two-torus with area-one Haar measure (the record gives no normalisation; area one
is the only reading under which (4) holds for g = 1). Half-open versus closed square: no difference in value
(the boundary has measure zero); my mutant below shows the half-open convention matters for the GRID, not for the
integral. Integrability proved (`square_integrable`, `poly_integrable`). If a function were not integrable,
Lean's `mean` would be 0: this never enters, as `mean` is applied in the end statements only to polynomials.
`torusMean f` = `Filter.atTop.limUnder (fun q => quadrature q f)` (C4.81, as its compile report prints it):
`limUnder` is defined through `Classical.epsilon`, so when the grid means do not converge it is an unspecified
complex number about which nothing can be proved. Convergence IS proved here for every polynomial of every
degree (`grid_limit`; also C4.81's `mean_limit`), indeed the quadratures are constant for q > L, and ℂ is
Hausdorff, so `identification` holds for every L and every a. The integral is NOT defined by the same limit
(claim rule 1): it is Mathlib's Bochner integral, evaluated by integrating characters.

## Point (b): `sharp`

Statement: for fixed L and fixed q with 0 < q, [for ALL a : ℤ × ℤ → ℂ, quadrature q (poly L a) = mean (poly L a)]
iff L < q. The quantifier ranges over all coefficient families, so `sharp` is a statement about the class of
degree-≤ L polynomials, not about one g (for one g equality may hold at smaller q, e.g. a with a_k = 0 on all
aliasing modes). (⇐) is `grid_exact`. (⇒) by contradiction: q ≤ L puts p = (q, 0) in box(L+1) (height q ≤ L <
L + 1), the indicator family a = [k = p] gives poly L a = e(p·z) (the sum over the box has the single term p),
and `aliases` gives 1 = 0. Edges, each re-derived and computed exactly (`modes.out`, parts 1 and 2):
- L = 0: box = {(0,0)}, every q ≥ 1 exact, and 0 < q: both sides true.
- q = 1: grid mean = value at the origin; for L ≥ 1 the mode (1, 0) has value 1 and integral 0: both sides false.
- One zero coordinate (p₁ = 0 or p₂ = 0) and negative coordinates: handled by the two branches of `grid_sum`;
  exact check of all k ∈ [−10, 10]², q ≤ 10 (4,410 cases): grid mean exactly 1 iff q | k₁ and q | k₂, else exactly
  0, by divisibility of Σ c_r x^r − V by the cyclotomic polynomial Φ_q (no floating point); e.g. q = 3,
  k = (0, −3) and (−3, 6): 1; q = 4, k = (0, −1): 0.
- Cutoff for L = 0…8, q = 1…10: all modes of the box exact exactly when q > L; mixtures with Gaussian-integer
  coefficients (three per pair): equal to a₀ iff q > L, no exception.
- q = 0 (excluded by `hq`): Lean's quadrature is 0/0 = 0 and the integral is a(0,0), so the left side is false,
  and L < 0 is false: the equivalence would also hold there; the hypothesis is harmless, not needed for truth.

## Point (c): `integral_four` against `equation_four`, hypothesis for hypothesis

| | `PolyTest.equation_four` (C4.81) | `IntegralMean.integral_four` |
|---|---|---|
| hypotheses | 2 ≤ b; 0 < c; 0 < γ; 100γ < min c (1 − 4c); ⌈100/γ⌉₊ ≤ i; i ≤ d; d ≤ b/10 (ℕ); b^((1−c+6γ)d) ≤ N; `Bounded (cells b i c γ) (2·cutoff b i c γ) A`; any real ξ | the same ten, same order, same names |
| left term | `observed (level b i c) N ξ (width (cells …)) (fun j => poly (2·cutoff) (A j))` | identical |
| weights | `target (cells …) N ξ (width (cells …))`: p_s = #window(start s)/#window(1/2, 1/4) | identical |
| target value | `torusMean (poly (2·cutoff) (A j))` | `∫ z in Ico 0 1 ×ˢ Ico 0 1, poly (2·cutoff) (A j) z` |
| error | ≤ b^(−5γi) | ≤ b^(−5γi) |

The proof is `simpa only [identification] using equation_four …` with the same arguments: a rewrite under
`target`'s binder, nothing else. The degree is L = 2D with D = `cutoff b i c γ` = ⌈b^(m+γi)⌉, exactly C4.81's
(the record's "coordinate degree at most 2D"); `Bounded` is |poly| ≤ 1 at every real point (the torus sup by
periodicity); A is implicit in both. The notes' display (m, R, D, M = ⌈b^(m+3γi)/4⌉, w = 1/(4M), d ≤ ⌊b/10⌋,
J(t) = ⌊(t − 1/2)/w⌋, p_s = Pr(J(t) = s)) matches the definitions `splitIndex`, `level`, `cutoff`, `cells`,
`width`, `cell`, `weight` of C4.80, C4.81, C4.77. Against §2.4's display (4): the same as C4.81's table (tests
one per interval, complex coefficients on the closed box, modulus ≤ 1; one denominator; weights #J/#I, not
1/M or |J|/|I|; shift any real, wider; constant one, C4.80's), the one change being that the integral now stands
where the record writes it. Weighting convention checked exactly (`modes.out`, part 4): for N = 21, ξ = 1/3,
M = 3 the counts are (1, 2, 2), #I = 5 (the notes' example, first weight 1/5, not 1/3); on four samples, with
constant tests, observed = Σ p_s a_s exactly, and Σ a_s/M differs in three of the four.

## Point (d): Mathlib lemmas, as the source names them

`integral_exp_mul_complex`, `integral_Ico_eq_integral_Ioc`, `intervalIntegral.integral_of_le` (IMWave);
`Measure.volume_eq_prod`, `Measure.prod_prod`, `setIntegral_prod_mul`, `ContinuousOn.integrableOn_compact`,
`isCompact_Icc`, `integral_finsetSum`, `integral_const_mul`, `continuous_finsetSum` (IMSquare);
`Filter.Tendsto.limUnder_eq`, `tendsto_const_nhds`, `Filter.eventually_gt_atTop` (IMRecord). Not checked by me.

## Point (e) and question 8: what it is not

Not a general Riemann-sum theorem (only trigonometric polynomials; my mutant: the indicator of ℚ × ℚ has grid
means 1 at every q, hence torusMean 1, integral 0). No continuous time, no replacement of the weights p_s by
lengths, not (6), not (5), not (1), no threshold, no content at a reachable size; the finite smoother is not
identified with the record's convolution; claim 333 (C4.94's identification) untouched. Conjecture 4 is OPEN and
nothing here decides it or bears on it.

## Question 2: is the object the record's object

Yes: the same e(x) = exp(2πix), the same grid and shift, the same box (closed, |k|∞ ≤ 2D), the same weights and
first average as C4.81; the integral is the area-one integral over one period (above). `sharp` and `grid_exact`
have no sentence in the record (they are additions: the record never uses a finite grid for the mean).

## Question 3: hypotheses and range

Those of `equation_four`, listed above; they hold together (C4.80's range). From 100γ < c and 100γ < 1 − 4c <
1 − 400γ: γ < 1/500; i ≥ ⌈100/γ⌉ ≥ 50,001; d ≤ ⌊b/10⌋ forces b ≥ 10i ≥ 500,010. At the smallest point the bound
b^(−5γi) ≤ b^(−500) ≤ 500,010^(−500) < 10^(−2849): non-trivial wherever the statement applies, but that range begins
beyond any computation. The generic lemmas hold at every size: `mode_integral`, `mode_pair` for every k;
`poly_mean`, `poly_integrable`, `grid_limit`, `identification` for every L; `grid_sum`, `grid_exact` for q > L;
`aliases` for q ≥ 1; `sharp` for q ≥ 1 (and, by the remark above, it would be true at q = 0 as well).

## Question 4: constants

No new constant. The error b^(−5γi) with constant one is inherited unchanged; the grid mean's normalisation is
1/q² (C4.81's `quadrature`), and 1/q would give q for the constant test (detected for q ≥ 2, invisible at q = 1).

## Question 5: the rules of claim 325, one by one

- "Stop or narrow if the integral must be redefined by the same limit": met (Bochner integral).
- "if I lose frequencies": met (every k of the closed box; `mode_pair` for every k ∈ ℤ²).
- "or introduce extra assumptions on the coefficients": met (`poly_mean`, `identification` for every a;
  `integral_four` has only `Bounded`, as `equation_four`).
- "if the bound or cell weights change": met (same `target`, same error).
- "if a required Mathlib dependency cannot be verified on the pinned version": not verifiable by me; it is the
  compile's question (our Mathlib, not the notes' v4.36.0 pin).
- Checks promised (zero, axis, negative, mixed modes, high-mode aliasing, complex coefficients, wrong
  normalisation control): all present in `check.py` and all reproduced by my exact code (below).
- "A Lean equality between `torusMean` on every trigonometric polynomial there and the ordinary unit-square
  integral, and a version of equation_four with the integral ... and unchanged error": delivered.

## Question 6: the contributed `check.py` (read, not run)

Reproduced number by number: 3,528 mode-grid pairs (q ≤ 8, 441 modes); 680 non-constant aliases (by hand: Σ over
q = 1…8 of (2⌊10/q⌋ + 1)² − 1 = 440 + 120 + 48 + 24 + 24 + 8 + 8 + 8 = 680; my run on q ≤ 10 gives 696 = 680 + 8 + 8);
88 grid/degree pairs (8 × 11) matching q > L; 7 wrong normalisations (q = 2…8); counts (1, 2, 2). Remarks: it
uses floating point with tolerance 10^(−11) (mine is exact); its integral check evaluates (e(k) − 1)/(2πik),
which is ≈ 0 only because e(k) = 1 for integer k, so it adds nothing to the Lean proof; its normalisation
control multiplies the correct mean by q and is arithmetic, not a test of code.

## Question 7: differences from the recorded text

- Integral over [0,1)² ⊂ ℝ² in place of the torus: same value (periodicity; area one). Not an error.
- Shift any real ξ (record 0 ≤ ξ < 1): wider (inherited). Constant one for every b in range: explicit constant
  (C4.80's). Tests: trigonometric polynomials, as the record's (4) says: same.
- `grid_exact` at q > L, against C4.81's q > 2L: wider. `sharp`: an addition without a counterpart in the record.

## Mutants (exact, `modes.out` part 3)

- q = L in `sharp` (i.e. "L ≤ q"): FAILS: (L, 0) in the box, grid mean 1, integral 0, for L = 1…8.
- Closed square: the integral CANNOT fail (boundary measure zero): room, not a pass. Its grid analogue (nodes
  u, v ∈ {0,…,q}) FAILS: mode (1, 0) has mean 1/(q + 1) ≠ 0 for q ≥ 2 (1 at q = 1).
- Division by q in place of q²: FAILS for every q ≥ 2 (constant test gives q); cannot fail at q = 1.
- Mode (q, q): grid mean 1 for q = 1…10; in the box iff q ≤ L: a second witness for (⇒), none for q > L. Consistent.
- `torusMean` of a function whose grid means do not converge: f = [reduced denominator of z₁ even]: quadratures
  0 at odd q, (q − 1)/q at q = 2^n; no limit, so `limUnder` is an unspecified value and nothing can be proved about
  it. And f = indicator of ℚ × ℚ: the limit exists (1) and differs from the integral (0).

## Uses: recorded statements and what would fall with each

- C4.72 (`Lumen.KL`): `wave`, `wave_add`, `wave_int` (no hypotheses): everything uses them.
- C4.74 (`Lumen.Fejer.block`, definition, via C4.81's `char_grid`, `block_zero`).
- C4.78 (`Lumen.ShellEnergy`): `box`, `height`, `mem_box` (`sharp`, through `coords`, `zero_in`).
- C4.81 (`Lumen.PolyTest`): definitions `character`, `nodes`, `point`, `poly`, `quadrature`, `torusMean`,
  `observed`, `target`, `Bounded`; theorems `char_zero`, `zero_in`, `coords` (p ∈ box(L+1)), `char_grid` (no
  hypothesis), `block_zero` (a ≠ 0, |a| < q), `equation_four` (the ten hypotheses above). Not used: `mean_poly`,
  `mean_limit`, `exact_mean`, `discrepancy` directly.
- C4.80 (`Lumen.Saving`): `cells`, `level`, `cutoff`, `width` (definitions), and `equation_two` through
  `equation_four`; C4.76 to C4.79 through `equation_four`.
If `equation_four` (or C4.80's `equation_two` under it) were withdrawn, only `integral_four` falls. If
`char_grid` or `block_zero` were withdrawn, `grid_sum`, `grid_exact`, `sharp`, `grid_limit` and (as proved)
`identification` fall; `identification` could be re-proved from C4.81's `mean_poly` and this `poly_mean`.
`mode_integral`, `frequency`, `area`, `mode_pair`, the three continuity/integrability lemmas and `poly_mean`
stand on C4.72 and the definitions `character`, `poly`, `box`, `zero_in` alone.

## The sentence the record may state (question 8)

"In Lean (C4.81's `torusMean`, a limit of grid means, identified): for every trigonometric polynomial g of
coordinate degree at most L with arbitrary complex coefficients, torusMean g = ∫_{[0,1)²} g = a_(0,0), the
integral being the Lebesgue (Bochner) integral over the unit square, integrability proved; for q ≥ 1 the q × q
grid mean equals that integral for every such g iff q > L; and display (4) of C4.37 §2.4 holds for polynomial
tests with the integral in place of `torusMean`, under exactly the hypotheses of `equation_four`, error b^(−5γi),
given C4.81 (and through it C4.80)." Must not state: a Riemann-sum theorem beyond polynomials; (6), (5), (1);
content at a reachable size (range from b ≥ 500,010, i ≥ 50,001); anything on conjecture 4 beyond "open".

## Question 9: anything that should stop the recording

Nothing.

## The compile's printout (read after the verdicts above were written)

`compile-2027-01-01b/REPORT.md` did not exist when this report was written; `logs/Check326.log` did (exit 0,
warnings as errors). Its statements of the 3 definitions and 15 theorems, and of `torusMean`, `observed`,
`target`, `quadrature`, `character`, `Bounded`, `poly`, `wave`, `equation_four`, `block_zero`, `wave_int`, agree
with my reading word for word (in particular `integral_four` and `equation_four` print with the same ten
hypotheses and differ only in the target term); every theorem depends on [propext, Classical.choice, Quot.sound]
only. Whether the imported C4.81 sources are those recorded (hashes) is for the compile report.

## Rule breaches of my own

None. One Python run on ivory (niced, under 20 s, under a second in fact); the M4 not used; no file outside
`pr326/A/` and this report.
