# Check B of pull request 292 (`contrib/lumen/polynomial-tests/`, claim 291)

Referee B (method B: from the recorded text and the recorded definitions, own programs, mutants). Lean not
compiled by me. `FIRST.md` was written before the contributed proof was read; the compile log
`compile-2026-12-30e/logs/Check292.log` and then `compile-2026-12-30e/REPORT.md` (section on 292) were read
after it; every statement they print is the statement I read in the sources (no difference). Files: `B/FIRST.md`,
`B/b292.py` → `B/run1.out` (run on the M4, nice 19, one process), `B/ctrl.py` → `B/ctrl.out` (ivory, milliseconds).

## Verdict

First: no error, no gap, no counterexample, no hypothesis nothing satisfies. The one difference from the recorded
text is the explicit constant one with no threshold in b, which is stronger than the record's "≪" and comes from
290, not from 292. **`discrepancy` and everything before it (27 theorems): PROVED AS STATED.** I read them line
by line as statements beside my own proof in `FIRST.md`, and every identity and both inequalities hold on all 4580
comparisons computed. **`equation_four`: PROVED AS STATED, given pull request 290's `equation_two`, `record_scale`,
`Scale.grid` and `sample_size`**, which I did not referee. It is display (4) of C4.37 §2.4 for the record's parameters, with the
torus mean taken as a limit of Riemann sums (identified with the normalised integral on paper only) and with
constant one and no threshold in b, a STRONGER form than the record's "≪, for b sufficiently large", whose whole
strength comes from 290. No error, no gap, no counterexample; no factor for the number of intervals or of modes.

## (a) Is `equation_four` display (4)? Mine (from `FIRST.md`) beside the Lean (as `Check292.log` prints it)

| Clause of (4) | Mine, from TRANSFER.md §§1, 2.4 | `equation_four` | Verdict |
|---|---|---|---|
| tests | one g_J per interval, Σ_{‖k‖∞≤2D} a_J(k)e(k·z), a_J(k) ∈ C, sup_T² ≤ 1 | `poly (2*cutoff) (A j)` over `box (2*cutoff+1)` = {‖k‖∞ ≤ 2D}; `Bounded`: ∀ j < M, ∀ z ∈ R², ‖poly‖ ≤ 1 | same (R² sup = torus sup by `periodic`); every polynomial of coordinate degree ≤ 2D is of this form (zero fill) |
| first average | (1/n_I)Σ_{t∈I} g_{J(t)}(R_*P(t) mod 1) | `observed`: Σ over `window ξ N (1/2) (1/4)` of F(`cell`)(`torus`(`curve`)), divided by its card | same; one denominator n_I |
| selector | the half-open J containing t | `cell w t` = ⌊(t − 1/2)/w⌋₊ | same for every sample of I, left ends included; always < M (`cell_eq`; tested exactly) |
| weights | Pr(J) = n_J/n_I | `weight ξ N w i` (C4.77) | same |
| mean | ∫_T² g_J = a_J(0) | `torusMean` = `limUnder` of Riemann sums; `mean_poly` = a(0,0) | same value; integral identification on paper |
| parameters | m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉, M = ⌈b^(m+3γi)/4⌉, w = 1/(4M) | `splitIndex`, `level`, `cutoff`, `cells`, `width` (290) | same (|I| = 1/4) |
| range | 0<c, 100γ<min(c,1−4c), T ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), 0 ≤ ξ < 1 | the same with T = ⌈100/γ⌉₊ (the record's example), d ≤ b/10 in ℕ, any real ξ | T: the record's example; ξ wider |
| bound | ≪_{c,γ} b^(−5γi), b sufficiently large | ≤ b^(−5γi), constant 1, every b ≥ 2 in range | explicit constant, stronger; rests on 290 |

## (b) The mean

`torusMean` is used in `discrepancy` and `equation_four` only on `poly L (A i)`, where `mean_limit` proves the
Riemann sums are eventually equal to a(0,0) (for q > 2L; q > L would do), so `limUnder` returns a(0,0)
(`mean_poly`). By hand: ∫₀¹∫₀¹ e(k₁x + k₂y) = Π (e(k_ν) − 1)/(2πik_ν) = 0 for k ≠ 0 (factor with k_ν ≠ 0), 1 at k = 0;
so a(0,0) = ∫_T² g. Not in Lean: a limit of the formalisation, of no mathematical weight.

## (c) Orthogonality, alias, Parseval (`block_zero`, `char_grid`, `ortho`, `recover`, `exact_mean`, `parseval`, `energy_le`)

Read: `char_grid` factorises the grid sum into two Fejér blocks Σ_{a<q} e(ah/q); `block_zero` (|block|·|sin πx| =
|sin πqx| with 0 < |h/q| < 1) gives 0 for 0 < |h| < q, gcd(h, q) > 1 included; differences of box points have
|h_ν| ≤ 2L < q. `recover` and `parseval` follow by expanding; `energy_le` takes q = 2L + 1 and the sup bound
at the q² grid points only. **The coefficient bound needs nothing beyond the sup bound**: Σ|a|² ≤ sup² is used,
never Σ|a| ≤ 1.

Computed (`run1.out` Part 1; Gram matrix exact by a criterion of my own: the residues h·a mod q, a < q, are uniform
on the subgroup gcd(h, q)·Z/q, whose roots of unity sum to 0 unless q | h; also at 90 digits for L ≤ 2, error ≤ 8e-88):
- L = 0 to 4, q ∈ {2L+1, 2L+2, 2L+3}: no aliased pair, and every coefficient of every family is recovered.
  Parseval and the constant coefficient are exact for every family.
- **Alias at q = 2L** (L = 1 to 4): 16, 24, 32, 40 aliased ordered pairs, among them (L, L) ~ (−L, −L). The grid
  energy of (e(L,L) + e(−L,−L))/2 is 1, while its true energy is 1/2; recovery fails.
- At q = L + 1 (L = 2 to 4; for L = 1 that is q = 2L) there are more aliases (56, 120, 208). For example the notes'
  example at L = 2, q = 3 has grid energy 1/4 against 1/2.
- **`exact_mean` holds at every q > L** (also at q = 2L and q = L + 1): room, since a single frequency |k_ν| ≤ L
  aliases to 0 only if q ≤ L.
- L = 0 (any q ≥ 1): Gram 1, exact.
- **ℓ¹ > 1 with sup ≤ 1** (rule of the claim): the notes' example iz⁻¹(1 + z + z² − z³)/√8 is bounded through
  |1 + z| + |1 − z| ≤ √8, which I checked by hand. Its ℓ¹ is √2 and Σ|a|² = 1/2, and its maximum on a 96² grid is
  0.9403. My own two-dimensional example i(1 + e(x) + e(y) − e(x + y))/√8 has the same ℓ¹ and Σ|a|², and it reaches 1.

## (d) The local step; (e) the global step

Read: `expand` (the unreduced phase, `char_curve`: e(k·(Rt², Rt³)) = `term R N ξ k.1 k.2 j`, the phase of C4.76),
`no_origin` (box minus origin = `frequencies L` of C4.79, exactly), `centered` (S_J(0) = 1 needs n_J > 0:
`window_pos` from |n_J − Nw| < 1 and Nw ≥ 2), `complex_cs` (|Σaz|² ≤ (Σ|a||z|)² ≤ Σ|a|²Σ|z|²), `local_square`
(Σ_F|a|² ≤ Σ_box|a|² ≤ 1 by `energy_le`). `collect`/`regroup`: C4.77's `cover` and `disjoint` (the M half-open
windows partition the window of I under Mw = 1/4), `cell_eq`, `poly_torus`; `weighted_cs` (|Σ r z| ≤ Σ√r·√r|z|,
then Cauchy–Schwarz with Σr = 1); `grouped_square` ends exactly in `mass M R N ξ w (frequencies L)` of C4.78 on
`frequencies L` of C4.79: the same weights, means and phase. No factor M, no factor #F. Each step is my step 1–6.

Computed (`run1.out` Part 2), with own code from the recorded definitions:
- **Exact rationals** for the samples t = (j + ξ)/N, the cuts 1/2 + iw, the counts, the weights and the phase
  arguments. The exponential is evaluated at 90 digits after exact reduction mod 1; self-check over 867,130 values:
  ||e|² − 1| ≤ 4e-89.
- **Grids:** 146 grids (147 configured; one with an empty interval was skipped, Nw < 2 there):
  - M = 1, 2, 3, 5; L = 0 to 4;
  - R = 13/2, 50, 1000/3, 997/2, 2000;
  - N = 8M to 1000M, integral and non-integral; ξ = 0, −7/5, 1/2, 64/3;
  - up to 1250 samples in I; 143 grids satisfy `Grid`, and 3 do not (R > N twice, R = 2000 > N = 600 once);
  - 24 grids have unequal counts; 33 grids with M ≥ 2 have samples exactly on left ends.
- **Membership:** my membership test is the record's half-open intervals. On every grid it equals C4.76's
  `window` (Ico ⌈Nx − ξ⌉ ⌈N(x + w) − ξ⌉), the windows partition I, and the floor selector gives the interval index
  (< M) for every sample, the left-end samples included.
- **Tests on each grid:**
  - families rotated over the intervals (different polynomials on different intervals);
  - each family alone on every interval;
  - the family list: zero; constants (3/5 − 4i/5) and 1; pure unimodular phases at (±L, 0), (0, ±L), all four
    corners, (1, 0) and (0, −1); the corner cosine; the anti-corner pair with complex coefficients; a complex
    mixture with the zero mode; the two ℓ¹ > 1 tests;
  - adversarial tests: per interval, the aligned monomial at the largest |S_J(k)|, the aligned cosine, and the
    best common monomial.
- **Results: 4580 comparisons, 0 failures.**
  - Largest identity error, over the local identity (local mean − a(0) = Σ_F a(k)S_J(k)) and the regrouping
    (observed = Σ_J P_J·local mean), is 6.2e-89.
  - Both intermediate inequalities hold everywhere: |err_J|² ≤ (Σ_F|a|²)Σ_F|S_J|² ≤ Σ_F|S_J|², and
    |Δ|² ≤ Σ P_J|err_J|² ≤ mass.
  - The same holds on the 3 grids outside `Grid`. R > 0 and R ≤ N are not used by `discrepancy` (room).
- **Largest |Δ|²/mass = 0.4986**: R = 50, N = 2357/3, ξ = 0, M = 1, L = 1, the best common monomial. The inequality
  is never close to equality. Since S_J(−k) = conj S_J(k), the mass counts every |S_J(k)|² twice, and a monomial
  test reaches at most 1/2. I did not prove 1/2 for every test (not needed).

## (f) `equation_four` from `discrepancy` and 290; what stands without 290

`record_grid`: from the hypotheses, γi ≥ 100 ≥ 4, 36γ ≤ 1 − 4c, c ≤ 1; then 290's `record_scale` (b ≥ 2, 0 ≤ c ≤ 1,
36γ ≤ 1 − 4c, 4 ≤ γi) and `Scale.grid` (R ≤ N) with `sample_size` (b ≥ 2, 0 ≤ c ≤ 1, γ ≥ 0, 4 ≤ γi, i ≤ d,
b^((1−c+6γ)d) ≤ N) give `Grid (cells) (level) N (width cells)`. Then `discrepancy` at L = 2·cutoff and 290's
`equation_two` (all its hypotheses are those of `equation_four`, same order) give ‖Δ‖² ≤ b^(−10γi) =
(b^(−5γi))² (`rpow_mul_natCast`), and the square root (`pow_le_pow_iff_left₀`, both sides ≥ 0). Correct.
**Of 290, 292 uses exactly:** the definitions `width`, `splitIndex`, `level`, `cutoff`, `cells`, the structure
`Scale` (through `Scale.grid`), and the theorems `record_scale`, `Scale.grid`, `sample_size`, `equation_two`, all in
`PTTest` only. **Without 290:** `ortho` … `discrepancy` (27 of the 29 theorems) use no name of 290 (checked by
search); they stand, but the file `PTOrtho` imports `FSRecord` and opens `Lumen.Saving`, so it would need the import
changed to `DEBound` (which provides every other name used, through its imports) to compile; `record_grid` and
`equation_four` fall. With C4.79 alone, `discrepancy` + `twice_cutoff` give |Δ|² ≤ `upper m (2D) R w` on any `Grid`
with 48Dw ≤ 1 (my composition, not stated in Lean).

## (g) Against the record's one-sentence proof

"Expand" = `expand`; "remove the constant coefficient" = `centered`; "Parseval" = `parseval`/`energy_le`, done on
the (2L+1)² grid instead of the torus integral (explicit, added); "Cauchy–Schwarz within each J" = `complex_cs`;
"then across J" = `weighted_cs` with ΣP = 1. Left implicit in the record and added in Lean: the regrouping of the
grid mean (`collect`, `regroup`), the floor selector and its agreement with the windows (`cell_eq`), the fractional
parts (`poly_torus`), non-empty windows (`window_pos`), the mean as Riemann sums. No step differs.

## Uses of C4.72 to C4.79 (each a definition or statement used directly)

C4.72: `wave`, `wave_add`, `wave_int`, `phase` (through `term`). C4.73: none directly. C4.74: `Fejer.block`,
`chord_block`, `cross`. C4.75: none directly. C4.76: `sample`, `term`, `window`, `average`, `window_card`,
`mem_window`. C4.77: `start`, `weight`, `cover`, `disjoint`, `weight_sum`, `weight_nonneg`. C4.78: `box`,
`mem_box`, `height`, `Grid`, `mass`. C4.79: `frequencies`, `mem_frequencies`, `nonzero`. All with the hypotheses
printed. Of `Grid`, the steps up to `discrepancy` use N > 0, w > 0, Mw = 1/4 and Nw ≥ 2; R > 0 and R ≤ N are
carried but unused. The compile report's line "everything up to `discrepancy` uses C4.76 to C4.79 only" omits
the direct uses of C4.72 (`wave`) and C4.74 (`Fejer.block`, `chord_block`, `cross`): this is a slip of that
report, not of 292.

## Mutants (B; `run1.out`, "Mutants" and Part 1)

| Mutant | Result |
|---|---|
| q = 2L in `ortho` / `parseval` | FAILS: the alias above (L = 1 to 4) |
| `exact_mean` at q = 2L, q = L + 1 | cannot fail: room (q > L suffices) |
| sup bound only at the points of the q = 2L + 1 grid | cannot fail: `energy_le` uses only those points (room) |
| sup bound only at the points of the q = 2L grid | FAILS: 10(e(L,L) − e(−L,−L)) vanishes there, and Σ|a|² = 200 |
| `Bounded` for one interval only (another gets 100× an aligned phase) | FAILS on 81 of 83 grids with M ≥ 2, L ≥ 1 |
| weights 1/M in `target` (alternating constants ±1) | FAILS on 6 of the 24 grids with unequal counts, never with equal counts |
| `observed` as the unweighted mean of the local means | FAILS on the same 6 grids |
| origin kept in the error (constant 1 against the mass over F) | FAILS on all 84 grids with mass < 1 |
| selector ⌈x⌉ − 1 (differs from the floor exactly at left ends) | FAILS on 4 of the 33 grids with left-end samples |
| selector ⌈x⌉ | FAILS on 5 of 33; it also leaves the range (index M) on all 33 |
| square root with −10γi (\|Δ\| ≤ mass in place of \|Δ\|² ≤ mass) | FAILS on 22 of the 48 grids with 0 < mass < 1 |

The six failures of the weights mutants are on the grids with L = 0 and uneven counts, where the mass is 0. Where
the mass is larger than the change of the target, these mutants cannot fail: that is room, not a pass.

## The nine questions

1. **Proved as stated?** Yes for all 29 theorems, `record_grid` and `equation_four` given 290. On every case
   computed (above) the hypotheses are exact rationals and the sums are evaluated at 90 digits with error ≤ 1e-87.
   No error, gap or counterexample.
2. **The record's object?** Yes, as set out in table (a):
   - the phase is e(R_*(ut² + vt³)) with the 2π convention;
   - the grid is (j + ξ)/N on [1/2, 3/4), with any real shift;
   - the half-open partition into M = ⌈b^(m+3γi)/4⌉ intervals of length w = 1/(4M);
   - the frequencies 0 < max(|u|, |v|) ≤ 2D, closed;
   - the means are over each J's own count, the weights are shares of the whole grid, and the first average has
     one denominator n_I.
   Condition (3) does not enter.
3. **Hypotheses (as printed):**
   - `discrepancy`: `Grid M R N w`, `Bounded M L A`, ξ ∈ R. They hold together (my grids).
   - `equation_four`: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10 (ℕ),
     b^((1−c+6γ)d) ≤ N, `Bounded (cells) (2·cutoff) A`, ξ ∈ R. These are §1's (sentence "Fix 0 < c < 1/4 …
     T ≤ d ≤ b/10 and N ≥ b^((1−c+6γ)d)", with "Take for example T = ⌈100/γ⌉"), and the test family is §2.4's.
     The range is non-empty only for large b: γ < 1/500 forces i > 50,000 and b ≥ 10i.
4. **Constants:** the step from (2) to (4) has constant 1, the square root of (2)'s constant. Each Cauchy–Schwarz
   step has constant 1 and is tested by mutants that fail (table). The constant 1 of (2) is 290's.
5. **Rules of claim 291**, one by one:
   - both signs, both axes, opposite corners, the zero mode, constant and empty nonconstant tests, complex
     coefficients, distinct interval tests, unequal counts with arbitrary shift: met (Part 2 families and grids);
   - the sharp grid size and a deliberate alias at q = 2L: met (Part 1);
   - the actual normalised interval averages and whole-grid weights: met (`localMean`, `weight`);
   - small explicit tests compared with direct sums: met (my direct sum uses fractional parts and the floor
     selector, independently of the expansion);
   - stop conditions:
     - no orthogonality premise restricts the degree (q is free, q = 2L + 1);
     - nothing beyond the sup bound is needed;
     - no factor M or #F appears;
     - the integral identification holds by hand (∫e(k·x) = δ_{k,0}) but is not in Lean;
   - no claim of the strip estimates, (5), the transfer or a conjecture result: met.
6. **Contributed controls** (`check.py`, read, not run): its counts 528 comparisons, 176 uneven and 164 changed
   by equal weights are reproduced exactly by `ctrl.py` (own code, exact counts). Its three aliases at q = 2L for
   L = 1 to 3, and "apparent energy one instead of 1/2", are reproduced in Part 1. Its own arithmetic is in
   double precision with tolerance 1e-10; mine is at 90 digits.
7. **Differences from the recorded text:**
   - constant 1 and every b ≥ 2 in the range in place of "≪, b sufficiently large": explicit constant, stronger;
     it rests on 290;
   - ξ any real in place of 0 ≤ ξ < 1: wider;
   - T fixed to ⌈100/γ⌉, the record's example: narrower only if the record is read with a smaller T;
   - the mean as a limit of Riemann sums: explicit constant-free formalisation, its identification with the
     integral on paper;
   - Parseval on the (2L + 1)² grid instead of the torus integral: explicit.
   None is an error.
8. **The record may state:** see the last section. It must not state: (4) in Lean independently of pull request
   290; anything about the strip estimates of §2.4, (5), (1), the transfer estimate, or conjecture 4.
9. **Stop?** Nothing in 292. `equation_four` must not be recorded as proved in Lean unless 290's `equation_two`,
   `record_scale`, `Scale.grid` and `sample_size` are recorded. If 290 is withdrawn, `discrepancy` and the 26
   theorems before it stand mathematically, but the files need their import changed to compile.

## Sentence the record may state

"Conjecture 4, display (4) of C4.37 §2.4 in Lean: on any `Grid` (R, N, w > 0, Mw = 1/4, Nw ≥ 2, R ≤ N) and for
any shift, for trigonometric polynomials g_i (i < M) with complex coefficients on the closed box |k|∞ ≤ L and
|g_i| ≤ 1 on R², the squared difference is at most the weighted mean square Σ_i P_i Σ_{0<|k|∞≤L}|S_i(k)|² of
C4.78/C4.79 (`discrepancy`, no factor M or #modes). The difference is between the grid mean over I = [1/2, 3/4)
of g_{J(t)}(R t², R t³ mod 1) and Σ_i P_i·a_i(0). With pull request 290's `equation_two` at the parameters of
§1, the difference is at most b^(−5γi), with constant one (`equation_four`). The mean is a limit of Riemann
sums, and its equality with the normalised integral is on paper. This is a step of C4.37 §2.4: not its strip
estimates, not (1) or (5), not the transfer estimate; nothing about conjecture 4, which stays OPEN."

## Not checked; rule breaches

- Lean was not compiled by me.
- Pull request 290 was not refereed: only the names and hypotheses 292 takes from it were checked against its
  sources.
- The bound 1/2 on the ratio for all tests was not proved.
- Display (4) cannot be tested at the record's sizes: what I computed tests the identities and inequalities of
  `discrepancy` on small grids, not the size b^(−5γi).
- Rule breaches: none known. Nothing of mine is running on ivory or on the M4. The empty `run1.err` was deleted
  there, and `b292.py`, `run1.out`, `run1.pid` and `run1.marker` remain in my M4 folder.
