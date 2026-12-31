# Pull request 292 (`polynomial-tests`, claim 291): check by referee A

Written 2026-12-30, 23:58 UTC (`date -u`). Method A: the six Lean modules read in full, every statement set beside
C4.37 §1, §2 and §2.4 (`paired-heads/TRANSFER.md`), every step re-derived by hand; own exact / 60-digit checks in
`pr292/A/check_a.py` (output `pr292/A/out_check_a.txt`, run on the M4, 1 s). `FIRST.md` was written before any
contributed proof was read. **Lean not compiled by me.** The compile report `compile-2026-12-30e/REPORT.md` did not
exist when this was written; its logs did: all twelve modules exit 0 with warnings as errors, and
`logs/Check292.log` prints `equation_four`, `record_grid`, `grouped_square` and the definitions exactly as I read
them from the sources (sha256 of the six sources identical to the working copy); every printed axiom list is
`[propext, Classical.choice, Quot.sound]`.

## Verdict

**PROVED AS STATED, given pull request 290.** `discrepancy` (and everything before it) is proved as stated with no
input from 290. `equation_four` is display (4) of C4.37 §2.4 clause by clause, with constant one, **given
`equation_two` of pull request 290** (not refereed by me, not recorded) and with one limit of the formalisation:
the mean `torusMean` is the limit of the lower-left Riemann sums (`limUnder`), proved equal to the constant
coefficient a(0,0) for every polynomial it is applied to; that a(0,0) is the normalised torus integral is ordinary
mathematics (orthogonality of characters on [0,1)², one line) and is **not in Lean**. No error, no gap, no
counterexample, no hypothesis that nothing satisfies. Conjecture 4 stays open; nothing here decides it.

## Scan (brief rule 5)

None of `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque` in the six files. 29 theorems and 14 definitions (13 `def`,
`Bounded` included; no structure): 29 as the assignment says. `reproduce.sh`: `git archive` of 290 if absent and
`lake exe cache get` under `GET_CACHE`; nothing outside computing. `check.py`: floats and fractions only. Nothing
suspicious.

## (a) Is `equation_four` display (4)? Clause by clause

Printed: for naturals b, i, d, reals N, c, γ and A : ℕ → ℤ×ℤ → ℂ: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1−4c),
⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, `Bounded (cells) (2·cutoff) A`, then for
every real ξ: ‖observed − target(torusMean)‖ ≤ b^(−5γi).

- **Parameters** (290's definitions, used not refereed): m = `splitIndex` = ⌊ci⌋₊ (= ⌊ci⌋ since c > 0); R_* =
  `level` = b^(i−m) (natural power, m ≤ i); D = `cutoff` = ⌈b^(m+γi)⌉₊; the number of intervals `cells` =
  ⌈b^(m+3γi)/4⌉₊ = ⌈|I|·b^(m+3γi)⌉; w = `width` = 1/(4M) = |I|/M: the record's partition of I into equal half-open
  intervals, J_i = [1/2 + iw, 1/2 + (i+1)w) (`start`). d ≤ ⌊b/10⌋ ⇔ d ≤ b/10 for integer d. T = ⌈100/γ⌉ is the
  record's own "take for example". c < 1/4 follows from 100γ < 1 − 4c.
- **The family**: one polynomial `poly (2D) (A j)` per interval index j < M, complex coefficients on the closed box
  max(|k₁|,|k₂|) ≤ 2D (`box (L+1)` = Icc(−L, L)², origin, both signs, both axes included; coefficients outside
  ignored). Every trigonometric polynomial of coordinate degree ≤ 2D is of this form (collect terms, fill zeros);
  total degree ≤ 2D is a subset. `Bounded`: |poly| ≤ 1 at every z ∈ ℝ², = the torus sup by periodicity
  (`periodic`). A j for j ≥ M is unconstrained and never used (the selector is < M, the target sums over j < M).
- **`observed`** = (1/#I)·Σ_{j ∈ window(1/2, 1/4)} F(cell(t_j))(torus(curve R t_j)), t_j = (j+ξ)/N: one
  denominator, the count of all samples of I (`mem_window`: j is in the window iff 1/2 ≤ t_j < 3/4, exactly, via
  the ceilings). **The selector** `cell w t` = ⌊(t − 1/2)/w⌋₊: for a sample of J_i, (t−1/2)/w ∈ [i, i+1), so the
  floor is i, left endpoints included (`cell_eq`, re-derived; the natural floor is never applied to a negative,
  since t ≥ 1/2); by `Intervals.cover` every sample of I lies in some J_i with i < M, so the selector is always
  below M. **Fractional parts**: `torus` = (fract, fract) = "mod 1"; `poly_torus` removes them (integer
  frequencies). The phase is R_*(k₁t² + k₂t³) with e(x) = exp(2πix) (`char_curve`: = C4.76's `term`).
- **`target`** = Σ_{j<M} `weight`(j)·torusMean(g_j); `weight` = #J_j / #I (C4.77): Pr(J), the share of J in the
  samples of I, not 1/M.
- **Right side**: b^(−5γi) with constant one, every b ≥ 2 in the range, against "≪ b^(−5γi) for b sufficiently
  large": stronger, given `equation_two`; the room is 290's (γi ≥ 100), not this pull request's.
- **Shift**: any real (record 0 ≤ ξ < 1): wider.

## (b) The mean

`torusMean f = limUnder atTop (q ↦ quadrature q f)`, `quadrature q f` = q^(−2)·Σ_{0≤a,b<q} f(a/q, b/q). `limUnder`
returns a value whether or not the limit exists, so the meaning comes from `mean_limit`: for every L and a, the
sums equal a(0,0) for every q > 2L (`exact_mean`), hence converge to it; `mean_poly`: torusMean(poly L a) = a(0,0)
(ℂ is Hausdorff, atTop on ℕ is non-trivial). `equation_four` and `discrepancy` apply `torusMean` only to
`poly (·) (A j)`, and `discrepancy` rewrites every occurrence by `mean_poly` (unconditional in L and a). By hand:
∫_{[0,1)²} e(k·z)dz = 1 if k = 0, else 0 (a nonzero coordinate integrates e(k_r x) over a full period), so
∫ poly L a = a(0,0) = torusMean. The notes' Riemann-sum argument is correct but unnecessary. **Not in Lean**: that
identification; say so in the record.

## (c) Orthogonality and Parseval on the grid

`block_zero`: for 0 < |a| < q, Σ_{x<q} e(xa/q) = 0 (sin(πa/q) ≠ 0 and the chord identity of C4.74). `char_grid`:
the grid sum of a character is the product of two such blocks. `ortho`: for q > 2L and p, k in the box,
Σ char_p·conj(char_k) = q²·[p = k]; each coordinate difference has |·| ≤ 2L < q, so a nonzero one kills the
product. **Sharp**: exact computation in Z[ζ_q] (reduction modulo Φ_q, part 1): Gram = q²I at q = 2L+1 and 2L+2
for L = 0..4; at q = 2L (L = 1..4) 8L+8 ordered pairs alias: the corners (L,L) ~ (−L,−L) and also (±L, y) ~ (∓L, y),
(x, ±L) ~ (x, ∓L) (the notes name the corners only: an understatement, not an error). `recover`: Σ_grid poly·conj
char_k = q²a(k); `exact_mean`; `parseval`: Σ_grid |poly|² = q²Σ_box|a|² (conj-expansion then `recover`).
`energy_le`: q = 2L+1 > 2L always (also L = 0, q = 1), and Σ_grid |poly|² ≤ q² from |poly| ≤ 1 **at the
(2L+1)² grid points only**: so Σ|a(k)|² ≤ 1 needs nothing beyond the sup bound (it needs less). For the record's
degree 2D the grid size is 4D+1 (the notes say so). Part 2 (60 digits): recovery, mean and Parseval at q = 2L+1,
2L+3 for Gaussian-rational coefficients, largest deviation 1.4·10^−56; at q = 2L the half-sums of opposite
corners and of opposite edges show grid energy 1 against the true 1/2. Part 3: the notes' i z^(−1)(1+z+z²−z³)/√8:
|1+z+z²−z³|² = 4 + 2cos θ − 2cos 3θ (autocorrelation (4, 1, 0, −1), exact), maximum 4 + 16/(3√3) < 8
((16/(3√3))² = 256/27 < 16), so sup|g|² ≈ 0.8849 ≤ 1, coefficient absolute sum √2 > 1, energy 1/2: correct.

## (d) The local step

`expand`: localMean(poly L a) = Σ_{k ∈ box} a(k)·`average`(k) (sum exchange; `char_curve`, the unreduced phase).
`centered`: `average`(0,0) = 1 needs a nonempty window: `window_pos` from |#window − Nw| < 1 (C4.76 `window_card`)
and Nw ≥ 2, so #window > 1; `no_origin`: box(L+1) minus the origin = `frequencies L` (C4.79). So localMean −
a(0,0) = Σ_{0<|k|∞≤L} a(k)S_J(k), S_J(k) = `average` = the mean over J's own samples of e(R(k₁t² + k₂t³)): exactly
the S_J(k) of (2). `complex_cs`: |Σ a z|² ≤ (Σ|a||z|)² ≤ Σ|a|²·Σ|z|² ≤ Σ|z|² when Σ|a|² ≤ 1; applied with
Σ_{k≠0}|a|² ≤ Σ_box|a|² ≤ 1 (`energy_le`; drops |a(0,0)|², room). `local_square` follows. Re-derived.

## (e) The global step

`collect`: the window of I is the disjoint union of the M windows (C4.77 `cover`, `disjoint`, which use mw = 1/4);
on window i the selector is i (`cell_eq`) and the fractional parts drop (`poly_torus`). `regroup`: dividing by #I
and writing 1/#I = (#J_i/#I)·(1/#J_i) (#J_i ≠ 0) gives observed = Σ_i weight_i·localMean_i = `grouped`, exactly.
`weighted_cs`: |Σ r_i z_i|² ≤ (Σ √r_i·√r_i|z_i|)² ≤ (Σ r_i)(Σ r_i|z_i|²) = Σ r_i|z_i|² for r ≥ 0, Σr = 1 (C4.77
`weight_sum`, `weight_nonneg`). `grouped_square`: ‖grouped − Σ weight·a_i(0,0)‖² ≤ Σ_i weight_i Σ_{k ∈
frequencies L} |S_i(k)|² = `mass M R N ξ w (frequencies L)` of C4.78 (its definition, same argument order: m = M,
R, N, ξ, w, S), on the set of C4.79. **No factor for the number of intervals or of modes.** `discrepancy` = this
with `regroup` and `mean_poly`. Part 4 (exact, 32 grids including the contributor's 24 and own ones with M up to
10): the floor selector equals the window index on every sample, the windows partition the samples of I, every
window nonempty, weights sum to 1 exactly; 20 samples lie exactly on a left boundary, and there (only there) the
mutant ⌈y⌉ − 1 selects the wrong interval. Part 5 (60 digits; error per exponential < 10^−55): on the
contributor's 528 configurations rebuilt from its published parameters and families, and 24 own cases (integer
and fractional R, L ≤ 4, M ≤ 7, random complex coefficients normalised by their absolute sum, different
polynomials per interval): observed computed directly (fractional parts, floor selector, one denominator) equals
the regrouped form within 10^−59; the expansion identity within 10^−59; |local error|² ≤ local sum and
|observed − target|² ≤ mass everywhere (equality only at L = 0 or zero tests, to 10^−119); largest ratio
|observed − target|²/mass 0.126.

## (f) `record_grid`, `equation_four`; what of 290 is used

`record_grid`: from ⌈100/γ⌉₊ ≤ i, 100 ≤ γi ≥ 4; from 100γ < 1 − 4c and γ > 0, 36γ ≤ 1 − 4c; hence c ≤ 1; then
290's `record_scale` (2 ≤ b, 0 ≤ c, c ≤ 1, 36γ ≤ 1−4c, 4 ≤ γi) gives `Scale (b^m) (b^(γi)) (level) (cutoff)
(cells)`, and `Scale.grid` with R ≤ N from 290's `sample_size` (2 ≤ b, 0 ≤ c, c ≤ 1, 0 ≤ γ, 4 ≤ γi, i ≤ d, hN)
gives C4.78's `Grid (cells) (level) N (width cells)`. `equation_four`: `discrepancy` at that Grid with L =
2·cutoff, then 290's `equation_two` (all its hypotheses, which are exactly those of `equation_four` minus
`Bounded`): ‖·‖² ≤ b^(−10γi) = (b^(−5γi))² (`rpow_mul_natCast`, (−5γi)·2 = −10γi, b ≥ 0), and both sides are
nonnegative, so ‖·‖ ≤ b^(−5γi). The left side of `equation_two` is literally the right side of `discrepancy` at
these arguments (mass (cells) (level) N ξ (width cells) (frequencies (2·cutoff))). **Of 290 used**: the
definitions `splitIndex`, `level`, `cutoff`, `cells`, `width`, `Scale`; the theorems `record_scale`, `Scale.grid`,
`sample_size`, `equation_two` (and through it everything of 290). **Without 290**: everything through
`discrepancy` stands (it uses no statement of 290; only the import line would change to `DEBound`); `record_grid`
falls with `record_scale`/`sample_size`, `equation_four` with `equation_two`.

**Of C4.72 to C4.79 used** (by name in the sources): C4.72 `KL.wave`, `wave_add`, `wave_int`, `phase`; C4.73
nothing; C4.74 `Fejer.block`, `chord_block`, `cross`; C4.75 nothing; C4.76 `sample`, `term`, `window`, `average`,
`mem_window`, `window_card`; C4.77 `start`, `weight`, `Intervals.cover`, `Intervals.disjoint`, `weight_sum`,
`weight_nonneg`; C4.78 `box`, `mem_box`, `height`, `Grid`, `mass`; C4.79 `frequencies`, `mem_frequencies`,
`nonzero`. No bound of C4.73 to C4.79 (`short_shell`, `twice_cutoff`) is used by 292 directly; they enter only
through `equation_two`.

## (g) Against the record's one-sentence proof

"Expand": `expand` and `collect`/`regroup`; the record leaves implicit the regrouping of the global mean over the
partition, the selector and the fractional parts (the Lean adds `cell_eq`, `poly_torus`). "Remove the constant
coefficient": `centered`, which needs nonempty windows (Nw ≥ 2) and identifies ∫g_J with a(0,0) (Lean: via
`torusMean`; the integral is on paper). "Parseval": on the (2L+1)-grid (`parseval`, `energy_le`) instead of
L²(T²): only the coefficient bound is used, and it follows from the sup bound alone. "Cauchy–Schwarz within J":
`complex_cs`; "across J": `weighted_cs` with ΣPr(J) = 1. The square root at the end is implicit in the record.
Step for step the same proof; nothing changed in substance.

## The nine common questions

1. **Proved as stated?** Yes by reading every statement and following every proof step (given 290 for the last
   two statements); confirmed by the compile logs (exit 0, standard axioms). No error, gap or counterexample.
2. **The record's object?** Yes: e(x) = exp(2πix); grid (j+ξ)/N on [1/2, 3/4); the record's partition and
   Pr(J); S_J(k) the mean over J's own samples with the unreduced phase R_*(k₁t² + k₂t³); the closed max-norm box of
   radius 2D for the tests and its punctured version in the mass; each average normalised as in the record.
   (Vertex conditions and (3) do not enter here.)
3. **Hypotheses** (as printed above). They hold together, e.g. c = 1/5, γ = 1/1000, i = d = 100000, b = 10^6,
   N = b^((1−c+6γ)d). The record's §1 gives each for large b: b integer ≥ 2; "0 < c < 1/4, γ > 0, 100γ <
   min(c, 1−4c)"; "T ≤ d ≤ b/10" and "T ≤ i ≤ d" with "T = ⌈100/γ⌉"; "N ≥ b^((1−c+6γ)d)"; §2.4 "sup norm at most
   one" for `Bounded`. Since min(c, 1−4c) ≤ 1/5, γ < 1/500, so i ≥ 50001 and b ≥ 500010: the range is empty below
   that, and the grids (N ≥ b^((1−c+6γ)d)) cannot be enumerated anywhere in it.
4. **Constants**: the only ones are q = 2L+1, the weight sum 1 and the exponent −5γi = (−10γi)/2; re-derived.
5. **Rules of claim 291**: signs, axes, opposite corners, zero mode, constant and empty tests, complex
   coefficients, distinct interval tests, unequal counts with arbitrary shift: covered by the universal statement
   and tested (check.py; my part 5: 176 unequal-count cases, 164 where 1/M weights change the target) — met. Sharp
   grid size with a deliberate alias at q = 2L — met (`ortho` at q > 2L; aliases shown, also on the edges). Actual
   normalised interval averages and whole-grid weights — met. Small explicit tests against direct sums — met.
   Stop conditions: orthogonality never excludes the degree (q = 2L+1 exists for every L); no coefficient
   assumption beyond the sup bound; no factor in modes or intervals; the integral identification holds (on paper,
   not in Lean). No claim of strips, (5), the transfer or a conjecture result — met.
6. **Contributed controls** (read, not run): reproduced with own code from its published parameters and
   families: radii 0–3, two valid quadratures each, three aliases at q = 2L (energy 1 in place of 1/2); 528
   comparisons, 176 with unequal counts, 164 changed by equal weights: the same three numbers. Not vacuous; its
   tolerance 10^−10 in floats, mine 60 digits.
7. **Differences from the recorded text**: constant one and no threshold in b (explicit constant; stronger,
   given 290); shift any real (wider); T fixed to the record's example ⌈100/γ⌉ (the same); the mean a Riemann-sum
   limit equal to a(0,0), its equality with ∫ on paper (narrower as a formalisation, not an error); Parseval on a
   finite grid (a different route, same content); the notes' alias description lists corners only
   (understatement, not an error).
8. **The record may state**: "Display (4) of C4.37 §2.4 is proved in Lean with constant one, given display (2)
   as `equation_two` of pull request 290: for b ≥ 2, c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤
   b/10, N ≥ b^((1−c+6γ)d), any real shift, with m, R_*, D, the ⌈b^(m+3γi)/4⌉ intervals and w of §1, and for any
   family of complex trigonometric polynomials, one per interval, with frequencies in the closed box |k|∞ ≤ 2D
   and modulus at most one everywhere, the grid mean of g_{J(t)}(z(t)) over the samples of I differs from
   Σ_J Pr(J)·a_J(0, 0) by at most b^(−5γi); the mean is defined in Lean as the limit of uniform Riemann sums and
   proved equal to the constant coefficient, its equality with the normalised torus integral is on paper; the
   reduction to the mean square of (2) on any `Grid` (`discrepancy`, every cutoff L) does not depend on 290."
   **Must not state**: (4) without 290's `equation_two` (whose referees decide (2)); (2) itself as checked here;
   that ∫ = torusMean is in Lean; the strip estimates of §2.4, (5), (1), the transfer estimate; any content at a
   reachable size (the range starts at b ≥ 500010, i ≥ 50001); anything on conjecture 4 beyond "open".
9. **Anything that should stop the recording**: nothing in 292 itself. Its last two statements must not be
   recorded unless `equation_two` of 290 is recorded; if 290 fails, record `discrepancy` (and the lemmas before
   it) only.

## What I recomputed, what I did not

Recomputed: every step of (b) to (f) by hand; parts 1 to 5 of `check_a.py` (exact cyclotomic orthogonality and
aliasing; 60-digit recovery and Parseval; the notes' example exactly; the selector and partition exactly; 552
direct comparisons). Not checked by me: 290's statements (not refereed here: `equation_two`'s constant one and
range rest on its referees); the Lean proofs' acceptance (the compile's logs; the report not yet written when I
read them); issue 291's text beyond the rules quoted in the assignment.

## Rule breaches of my own

None. Nothing computed on ivory; one process on the M4 (busy count 0 before it, read in its own call), finished in
about one second; its empty error file deleted there; output copied here.
