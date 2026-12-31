# Assignments, 2026-12-30, fifth batch (pull requests 290 and 292; merged 23:43 UTC on 2026-12-30, public repository at `ed6574e5`; written 23:46 UTC on 2026-12-30)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to three other referees share the M4 in this batch: the busy count decides, not
this sentence. The compile report of this batch is `contrib-checks/compile-2026-12-30e/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 290 | `finite-saving` | `NOTES.md` (144), six Lean modules (416 lines: `FSGrid` 82, `FSRoots` 56, `FSTerms` 69, `FSFinite` 67, `FSBase` 88, `FSRecord` 54), `check.py` (100), `reproduce.sh` (72) | `contrib-checks/pr290/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr290-a/`, `-b/` |
| 292 | `polynomial-tests` | `NOTES.md` (136), six Lean modules (413 lines: `PTOrtho` 90, `PTParseval` 82, `PTLocal` 75, `PTWeights` 49, `PTGrid` 74, `PTTest` 43), `check.py` (112), `reproduce.sh` (71) | `contrib-checks/pr292/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr292-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-30c.md` (its lines 21 to 77,
with the nine common questions at its end) and the same section of `contrib-checks/ASSIGNMENTS-2026-12-30d.md`
(its list of C4.74 to C4.77) are in force: the nine questions are answered by both referees for every pull
request, each in a section of its own. Recorded since (entries in `EXPERIMENTS.md`, each refereed twice and
compiled here; every referee of this batch reads the entries C4.78 and C4.79 and the two sections of
`contrib-checks/compile-2026-12-30d/REPORT.md`, which print the statements, before the Lean of this batch):

- **C4.78** (pull request 286, `contrib/lumen/shell-energy/`, namespace `Lumen.ShellEnergy`): `mass m R N ξ w S` =
  Σ_{i<m} Σ_{(u,v)∈S} P_i|S_i(u, v)|² with the weights and means of C4.77; `Grid m R N w` (R, N, w > 0, mw = 1/4,
  Nw ≥ 2, R ≤ N); `short_shell`: the bound for one shell of frequencies under 24Kw ≤ 1. Given C4.75 and C4.77.
- **C4.79** (pull request 288, `contrib/lumen/dyadic-energy/`, namespace `Lumen.DyadicEnergy`): `frequencies L` =
  the integer pairs with 0 < max(|u|, |v|) ≤ L; `depth`; `upper`; `twice_cutoff`: under `Grid` and 48Dw ≤ 1, for
  any shift, mass over `frequencies (2D)` is at most `upper m (2D) R w`, that is
  4D·[(32448 + 194688·depth(m))/(w²R) + 6912·(2D)^(5/3)/(wR²) + 61406100·π²/(wR^(2/3))]. Given C4.78. Both of its
  referees found that the left side of `twice_cutoff` is exactly the left side of display (2) of C4.37 (the same
  set of frequencies, weights, means and phase).

**Neither is the transfer estimate, and display (2) is not recorded as in Lean.** After C4.79 the record says of
C4.37: the right side of (2) (the derivation of the hypotheses from the record's parameters, the substitution and
the exponent arithmetic), (1), (4), (5), the strip estimates of §2.4 and every threshold in the base are written
and not in Lean. This batch is offered for (2) itself and for (4).

**The two pull requests of this batch are merged and NOT refereed and NOT recorded.** 290 imports `DEBound` of
C4.79 (and through it C4.72 to C4.78) and `Mathlib.Analysis.SpecialFunctions.Pow.Real`. 292 imports `FSRecord` of
290 (and through it all of 290). Each referee has ONE pull request. A referee of 292 does not referee 290: they say
exactly which statements and definitions of it 292 uses, with which hypotheses, and which statements of 292 would
stand if 290 were withdrawn. Every referee says the same for C4.72 to C4.79.

**The recorded text** for both is `contrib/lumen/paired-heads/TRANSFER.md` in the public working copy (C4.37): §1
(the statement: b, I, t = (j + ξ)/N, the condition 100γ < min(c, 1 − 4c), T, T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), "Take
for example T = ⌈100/γ⌉"; the step parameters m = ⌊ci⌋, r = i − m, R_* = b^r, β = R_*/N, D = ⌈b^(m+γi)⌉, the
partition of I into ⌈|I|·b^(m+3γi)⌉ equal half-open intervals of length w), §2 (display (2)), §2.3 (its last
paragraph: the three exponents and "Each is less than −20γ"), §2.4 (display (4) and its one-sentence proof). Read
§§1 to 2.4 whole, and the entry C4.37 of `EXPERIMENTS.md` with its dated pointers. In `FIRST.md`, from that text
alone and before reading a contributed proof: what the display your pull request is offered for says, with its
quantifiers, its parameters and its implied constant ("≪": which quantities may the constant depend on, and for
which b is it asserted), and what a Lean statement must contain to be that display.

## Pull request 290, `finite-saving` (claim 289; target B step (3): display (2) of C4.37 from the parameters of §1)

End statements (namespace `Lumen.Saving`): `finite_saving`, `joint`, `equation_two`, with `Scale` (and its
lemmas `freq`, `lower`, `count`, `short`, `size`, `grid`), `upper_le`, `first`, `second`, `third`, `depth_bound`,
`record_scale`, `record_depth`, `sample_size`, `cells_le`, `large_level`, `saving_eq` behind them. `width M` =
1/(4M); `Scale X G R D M`: 1 ≤ X, 16 ≤ G, X³G^36 ≤ R, D = ⌈XG⌉, M = ⌈XG³/4⌉; `splitIndex c i` = ⌊ci⌋ (natural
floor); `level b i c` = b^(i − ⌊ci⌋) (natural subtraction); `cutoff b i c γ` = ⌈b^(⌊ci⌋ + γi)⌉; `cells b i c γ` =
⌈b^(⌊ci⌋ + 3γi)/4⌉ (real powers). `finite_saving`: for a `Scale` with depth(M) ≤ G and R ≤ N, any shift: mass M R N
ξ (width M) (frequencies (2D)) ≤ 1/G^10. `joint`: b ≥ 2, c, γ ≥ 0, 36γ ≤ 1 − 4c, 4 ≤ γi, i ≤ d ≤ b, b^((1−c+6γ)d) ≤ N:
the mass at cells, level, width(cells), frequencies(2·cutoff) is at most b^(−10γi). `equation_two`: b ≥ 2, c, γ > 0,
100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, any real ξ: the same bound.
**The pull request says: display (2) with constant one and no further threshold in the base.**

Points beyond the nine:
- (a) **Is `equation_two` display (2) for the parameters of §1?** Parameter by parameter, Lean beside the record:
  m, r and R_* (`splitIndex`, `level`: the natural floor for c ≥ 0, the natural subtraction and why it loses
  nothing), D (`cutoff`: the ceiling of a real power), the number of intervals and w (`cells`, `width`: |I| = 1/4;
  is w = |I|/⌈|I|·b^(m+3γi)⌉ what the record's partition gives), N (a real number at least b^((1−c+6γ)d), d and not
  i in the exponent), the range T ≤ i ≤ d ≤ b/10 with T = ⌈100/γ⌉ (Lean's natural `b/10` against the record's
  real b/10; `⌈·⌉₊`), the shift (any real, the record has 0 ≤ ξ < 1), the condition on c and γ. Is anything the
  record assumes for (2) missing from the Lean hypotheses, or anything assumed in Lean that the record's range
  does not give? The record asserts (2) "for b sufficiently large" with an implied constant depending on c and γ:
  the Lean has neither. **Is "constant one, every b ≥ 2 in the range" believable?** Say where the room comes from
  (γi ≥ 100 in `equation_two`, γi ≥ 4 in `joint`) and try the smallest admissible cases by exact arithmetic on the
  majorant (not on the grids, which cannot be enumerated): b = 2 with the range empty or not, the smallest i, the
  equality cases 36γ = 1 − 4c of `joint`.
- (b) **The left side.** `mass (cells) (level) N ξ (width (cells)) (frequencies (2·cutoff))` against the left side of
  (2): the same object that the referees of C4.79 identified, now with the record's parameters put in: check the
  argument order of `mass` against its definition as Lean prints it (which argument is the number of intervals,
  which R, which the width), and that 2·cutoff is the inclusive cutoff 2D.
- (c) **`Scale` and `finite_saving`.** Each lemma of `Scale` re-derived: D ≤ 2XG, XG³ ≤ 4M ≤ 4XG³ (which is used
  where: the notes write U = 4M), 48·D·width ≤ 1 (from G² ≥ 96: where does 96 come from), 8M ≤ R, the `Grid`
  (R, N, w > 0, Mw = 1/4, Nw ≥ 2, R ≤ N). `finite_saving` is then `twice_cutoff` of C4.79 with exactly its
  hypotheses, followed by `upper_le`.
- (d) **The three terms** (`first`, `second`, `third`, `upper_le`): each term of `upper` of C4.79, with its factor
  4D, bounded by 1/(3G^10): re-derive the three numerators of the notes' table (87220224·X³G^18,
  10616832·X⁴G^16, 94319769600·X²G^14: each coefficient from the constants of C4.79, the bounds on D and U, and
  π ≤ 4), the denominators (R ≥ X³G^36, R² ≥ X⁶G^72, (∛R)² ≥ X²G^24: `root_large`), `sixth`
  ((∛(2D))⁵ ≤ (2D)², needs 2D ≥ 1), `depth_cost` (32448 + 194688h ≤ 227136G under h ≤ G), `reserve` (10^12 ≤ G^10
  at G ≥ 16) and `spare`. In exact rational arithmetic (B): the majorant at X = 1, G = 16, R = X³G^36, on both sides
  of integral ceiling arguments, and the worst ratio of each term to 1/(3G^10) over a grid of (X, G).
- (e) **From the base to the `Scale`** (`record_scale`, `large_level`, `large_G`, `cutoff_eq`, `cells_eq`): X =
  b^m, G = b^(γi) (a real power): X³G^36 ≤ R from 4m + 36γi ≤ i; 16 ≤ G from γi ≥ 4 and b ≥ 2; the two ceilings
  equal to those of `Scale` (real-power identities: b^(m + γi) = b^m·b^(γi), and the cube). `sample_size`: R ≤ N
  from i − m < (1 − c)i + 1 ≤ (1 − c + 6γ)d: check the last step (it needs 6γd ≥ 1, from which hypothesis; and
  d ≥ i).
- (f) **The logarithm** (`cells_le`, `depth_bound`, `record_depth`): M ≤ b^i (from m + 3γi ≤ i: which hypothesis),
  depth(M) ≤ bi + 1 ≤ b³ ≤ G: each step, with i ≤ b (from i ≤ d ≤ b) and G ≥ b⁴; the record "absorbs the logarithm"
  asymptotically: is this absorption valid for every b ≥ 2 as stated?
- (g) **`equation_two` from `joint`**: 100γ < 1 − 4c gives 36γ ≤ 1 − 4c; ⌈100/γ⌉ ≤ i gives γi ≥ 100 ≥ 4; d ≤ b/10
  (natural division) gives d ≤ b; nothing else is used: which hypotheses of `equation_two` are stronger than
  needed (say so as room, not as a defect), and is c > 0 or 100γ < c used at all.
- (h) **Against the record's §2.3 last paragraph**: the record's three exponents (4c − 1 + 7γ, (17c − 6)/3 + 17γ/3,
  (8c − 2)/3 + 4γ, each below −20γ) beside what the Lean's three bounds give in the same terms; a difference in an
  exponent is to be named, whichever way it goes.
- (i) **Size and content.** The statement is non-trivial only where b^(−10γi) is below the trivial bound (the
  number of frequencies): with γi ≥ 100 that is always: so is the statement vacuous anywhere (an empty range of
  i, d at small b: for which b is the range non-empty), and what are the smallest sizes of R_*, N and the grid at
  which it applies? Nothing here can be tested on an actual grid: say what your computations do test.
- **The claim's rules** (issue 289): "Check both ceilings with integral values and values on either side of
  integers, the smallest allowed scales, X much larger than G, the largest allowed interval count, equality in
  scale inequalities and the full inclusive frequency range. Derive the width and sampling tests, keep all three
  positive terms with their constants, verify fractional powers by positive root identities and independently
  test the resulting inequalities with exact arithmetic or enclosing intervals. Stop or narrow if the hypotheses
  exclude the intended large-base regime, the log cannot be absorbed, or any term loses the target exponent. No
  claim of the rest of the transfer or of a conjecture result."
- **Mutants for B**: G ≥ 16 lowered (find the least G at which each of the three term bounds and `reserve` still
  holds); X³G^36 ≤ R replaced by X³G^35 ≤ R and by X³G^30 ≤ R; depth(M) ≤ G dropped (how large may the depth be);
  M = ⌈XG³/4⌉ replaced by ⌈XG²/4⌉ (which condition fails); D = ⌈XG⌉ replaced by ⌈XG²⌉; the exponent 10 replaced
  by 11 and by 18 (where does the first term stop); 36γ ≤ 1 − 4c replaced by 35γ ≤ 1 − 4c; i ≤ b dropped in
  `depth_bound` (a case where depth(M) > G); N ≥ b^((1−c+6γ)i) with i in place of d (still enough: say so). Report
  room where a mutant cannot fail.

## Pull request 292, `polynomial-tests` (claim 291; target B step (3): display (4) of C4.37 §2.4)

End statements (namespace `Lumen.PolyTest`): `ortho`, `recover`, `exact_mean`, `mean_limit`, `parseval`,
`energy_le`, `local_square`, `collect`, `regroup`, `grouped_square`, `mean_poly`, `discrepancy`, `record_grid`,
`equation_four`. `character k z` = e(k·z); `poly L a z` = Σ over the closed box |k|∞ ≤ L of a(k)·e(k·z);
`quadrature q f` = the mean of f over the q² points (a/q, b/q), 0 ≤ a, b < q; `torusMean f` = the limit of
`quadrature q f` as q grows (Lean's `limUnder`); `curve R t` = (Rt², Rt³); `torus` = the pair of fractional parts;
`cell w t` = ⌊(t − 1/2)/w⌋ (natural floor); `observed R N ξ w F` = the mean over the samples of I of
F(cell)(torus(curve)); `localMean`; `target M N ξ w u` = Σ_{i<M} P_i·u_i; `Bounded M L A`: for every i < M and
every real z, |poly L (A i) z| ≤ 1. `discrepancy`: on a `Grid`, for `Bounded` A and any shift,
|observed − target(torusMean)|² ≤ mass M R N ξ w (frequencies L). `equation_four`: under the hypotheses of
`equation_two` and `Bounded (cells) (2·cutoff) A`: |observed − target| ≤ b^(−5γi). **The pull request says:
display (4) with constant one; the mean is defined by Riemann sums, its equality with the normalised integral is
on paper.**

Points beyond the nine:
- (a) **Is `equation_four` display (4)?** Clause by clause: "any family of trigonometric polynomials g_J of
  coordinate degree at most 2D and sup norm at most one" against `poly (2·cutoff) (A j)` with `Bounded` (complex
  coefficients; one polynomial per interval; the sup over all real z, which by periodicity is the torus sup; is
  every trigonometric polynomial of coordinate degree ≤ 2D of this form); E_t g_{J(t)}(z(t)) against `observed`
  (the selector `cell`: does it give the index of the half-open interval that contains t for every sample of I,
  left boundaries included, and is it always below M; fractional parts against "mod 1"; one denominator, the count
  of all samples of I); Σ_J Pr(J)·∫g_J against `target` (Pr(J) = `weight`, the share of J in the samples of I); the
  right side b^(−5γi) with constant one against "≪ b^(−5γi)".
- (b) **The mean.** `torusMean` is a limit of Riemann sums taken with Lean's `limUnder`, which returns a value
  whether or not the limit exists: the statement is meaningful only because `mean_limit` proves convergence for
  every `poly L a` (to a(0, 0)); check that `equation_four` and `discrepancy` use `torusMean` only on such
  polynomials. That a(0, 0) equals the normalised integral of the polynomial over the torus is ordinary
  mathematics and is NOT in Lean: say so as a limit of the formalisation, and check it by hand (orthogonality of
  characters on the torus).
- (c) **Orthogonality and Parseval on the grid** (`block_zero`, `char_grid`, `ortho`, `recover`, `exact_mean`,
  `parseval`, `energy_le`): for q > 2L the characters with |k|∞ ≤ L are orthogonal on the q × q grid (differences
  have coordinates of size at most 2L < q); the sharpness: at q = 2L the corners (L, L) and (−L, −L) alias (B: show
  it on a small case); Σ_k |a(k)|² = the grid mean of |poly|² ≤ 1 under the sup bound: **the coefficient bound
  needs nothing beyond the sup bound**. L = 0. Negative and zero coordinates.
- (d) **The local step** (`expand`, `no_origin`, `centered`, `complex_cs`, `local_square`): on each interval the
  local mean minus the constant coefficient equals Σ over 0 < |k|∞ ≤ L of a(k)·S_J(k) with exactly the means S_J(k)
  of (2) (the unreduced phase for integer frequencies: `char_curve`); Cauchy–Schwarz with Σ|a(k)|² ≤ 1: the
  squared error is at most Σ_k |S_J(k)|²; `window_pos` (no empty interval on a `Grid`).
- (e) **The global step** (`cell_eq`, `collect`, `regroup`, `weighted_cs`, `grouped_square`): the mean over all
  samples of I equals Σ_J P_J·(the local mean over J) exactly (the half-open windows partition the samples; the
  floor selector agrees with the window index); the second Cauchy–Schwarz with ΣP_J = 1; **no factor for the
  number of intervals or of modes**. Is the result `mass` of C4.78 exactly, on `frequencies L` of C4.79?
- (f) **`equation_four` from `discrepancy` and `equation_two`**: `record_grid` (the `Grid` at the record's
  parameters, through `record_scale` and `sample_size` of 290); the square root: |·|² ≤ b^(−10γi) gives
  |·| ≤ b^(−5γi) (the real-power identity). Which statements of 290 are used; what of 292 stands if 290 is
  withdrawn (`discrepancy` and everything before it) and what falls (`record_grid`, `equation_four`).
- (g) **Against the record's one-sentence proof** ("expand, remove the constant coefficient and apply Parseval and
  Cauchy–Schwarz first within each J and then across J"): step by step; anything the record leaves implicit that
  the Lean had to add (the grid quadrature in place of the integral, the selector, the fractional parts).
- (h) **Small direct comparisons** (B, own code, exact rational positions, sums at high precision): on small
  shifted grids with a few intervals, for test families that include the zero polynomial, constants, pure phases
  on each axis and at corners, complex coefficients, different polynomials on different intervals, unequal counts:
  |observed − target|² against the mass, and the two intermediate inequalities; a family whose coefficient
  absolute sum exceeds one while its sup norm is at most one (the notes give one: check it).
- **The claim's rules** (issue 291): "Require both signs, both axes, opposite corner frequencies, the zero mode,
  constant and empty nonconstant tests, complex coefficients, distinct interval tests, and unequal sample counts
  with arbitrary shift. Check the sharp grid size for difference frequencies, including a deliberate alias at the
  smaller grid size. Keep the actual normalized interval averages and whole-grid weights. Compare small explicit
  polynomial tests with direct sums. Stop or narrow if an orthogonality premise excludes the stated degree, the
  coefficients need an extra assumption beyond the sup bound, the weighted inequality loses a factor in the number
  of modes or intervals, or the integral identification fails. No claim of the strip estimates, (5), the full
  transfer or a conjecture result."
- **Mutants for B**: the grid size q = 2L in `ortho` (the alias); the sup bound replaced by a bound at the grid
  points only (does `energy_le` survive: with which grid); `Bounded` required for one interval only; the weights
  P_J replaced by 1/M (unequal counts: show a case where the target changes); the mean over each interval's own
  count against the whole-sample count in `observed`; the origin kept in the frequency sum (the constant
  polynomial then violates the bound: show it); the selector with a ceiling in place of the floor (a sample on a
  left boundary); the square root with exponent −10γi in place of −5γi. Report room where a mutant cannot fail.

## The compile (report `contrib-checks/compile-2026-12-30e/REPORT.md`)

The twelve contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by
the agent that made it, in its separate folder `sep264/` where the modules of C4.72 to C4.79 were built (88 modules
there after the last batch, 126 in the common folder; count both and say so if a number differs). READ the two
`reproduce.sh` (do not run them or any contributed script; each offers `lake exe cache get` under a variable:
never that; that of pull request 292 extracts another pull request with git: not needed, the folders are merged).
The scan of the brief's rule 5 over the twelve files first, and a check that no new module name collides with one
already built in either folder. 290 imports `Mathlib.Analysis.SpecialFunctions.Pow.Real`: it must be among the
Mathlib modules already built in our copy (check that its compiled file exists before the first compile; if it
does not, stop and hand back: nothing of Mathlib is built or fetched). One file at a time under
`flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten minutes, each
in a call of its own. Imported built modules (`DEBound` and whatever else the files import): source hashes
compared with the working copy. Order: `FSGrid`, `FSRoots`, `FSTerms`, `FSFinite`, `FSBase`, `FSRecord`; then
`PTOrtho`, `PTParseval`, `PTLocal`, `PTWeights`, `PTGrid`, `PTTest` (read the import lines first and correct the
order if they require it; say so); then `Check290.lean`, `Check292.lean`: `#check` and `#print axioms` of every
public theorem (42 and 29 by a count of the sources: count them yourself and say so if a number differs) and
`#print` of every definition and structure. Hold file `~/research/keep-up.compile-2026-12-30e` first thing; at the end
remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank
lines, one section per pull request: exit code, warnings, wall time per file; versions; sha256 of every file;
axioms (one line if all are subsets of the three standard ones, every exception by name); **in full as Lean prints
them, and then in ordinary mathematics: for 290 `width`, `Scale`, `splitIndex`, `level`, `cutoff`, `cells`,
`Scale.short`, `Scale.size`, `Scale.grid`, `upper_le`, `finite_saving`, `depth_bound`, `large_level`,
`sample_size`, `cells_le`, `record_scale`, `record_depth`, `joint`, `equation_two`; for 292 `character`, `nodes`,
`point`, `poly`, `quadrature`, `torusMean`, `curve`, `localMean`, `cell`, `torus`, `observed`, `target`, `grouped`,
`Bounded`, `ortho`, `exact_mean`, `mean_limit`, `parseval`, `energy_le`, `local_square`, `regroup`,
`grouped_square`, `mean_poly`, `discrepancy`, `record_grid`, `equation_four`**; every other public declaration in
one line; differences from the notes' own accounts. In the ordinary-mathematics lines check every index range,
every floor, ceiling and natural subtraction, every denominator and every normalisation against the Lean printout
before writing it. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other
agent's files or work on that machine. If the harness declines the write of the report, the report is returned as
text and not written another way.
