# Clerk note 181 (2026-12-31, after round 180): pull requests 290 and 292 checked (entries C4.80, C4.81); of step (3) of target B display (2) of C4.37 for the parameters of its §1 and display (4) of its §2.4 for polynomial tests are in Lean

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is now 2026-12-31). Sources (read them whole before writing):
`contrib-checks/pr290/CHECK-A.md` (225 lines), `CHECK-B.md` (250); `contrib-checks/pr292/CHECK-A.md`
(205), `CHECK-B.md` (231); `contrib-checks/compile-2026-12-30e/REPORT.md` (166 lines; recorded by the coordinator
from the compile agent's returned text, with a note on its line 3); `contrib-checks/ASSIGNMENTS-2026-12-30e.md`;
the contributions `contrib/lumen/finite-saving/`, `contrib/lumen/polynomial-tests/` in the public working copy
(read only); the entries C4.37, C4.41, C4.77, C4.78, C4.79; `contrib/lumen/paired-heads/TRANSFER.md` §§1 to 2.4
(C4.37's text: display (2), the last paragraph of §2.3, display (4)). The findings are posted on the two pull
requests (2026-12-31). Where this note and a report differ, follow the report and say so in your hand-back. Round
180 (C4.78, C4.79, the second audit) is published; the public repository is at `b34392ff`; `PUBLIC/OPEN.md` and
`PUBLIC/publish.py` were edited by the coordinator at 23:47 UTC on 2026-12-30: read them fresh.

**What is new in kind.** Step (3) of target B, the transfer estimate of C4.37, advances by two displays, analytic
statements with no nice-number predicate in them. (1) **C4.80: display (2) of C4.37 is in Lean for the parameters
of its §1, with the constant one** (`equation_two`): the finite bound of C4.79 evaluated at the record's m, R_*,
D, the number of intervals and w, the grid conditions of C4.78 and C4.79 derived from those parameters, the
exponent arithmetic of the last paragraph of §2.3 and the absorption of the logarithm and of the constants, all
in Lean. This closes what the entries C4.74 to C4.79 left "written in the notes and the reports, not in Lean" for
display (2). (2) **C4.81: display (4) of §2.4 is in Lean for the tests the display names** (trigonometric
polynomials of degree at most 2D and sup norm at most one, chosen per interval): the reduction of the squared
difference of the two averages to the mean square of (2) on any grid (`discrepancy`), and with C4.80 the bound
b^(−5γi) (`equation_four`). **Limits that must stand beside every sentence on them:** (a) C4.80 is "given C4.79"
and C4.81's end statement "given C4.80" wherever a dependence is stated; `discrepancy` and what precedes it do
not depend on C4.80; (b) **the range of both end statements begins at b ≥ 500,010 and i ≥ 50,001** (it is forced
by 100γ < min(c, 1 − 4c) and ⌈100/γ⌉ ≤ i ≤ d ≤ b/10); the smallest admissible R_* is about 10^227,966: no bound
has content at a reachable size and nothing was tested on a grid of the record's size; "constant one, no further
threshold in the base" means exactly that the hypotheses printed suffice, not that a base in any computed range
is covered; (c) **the mean in (4) is defined in Lean as a limit of Riemann sums and proved equal to the constant
coefficient; that this is the normalised integral over the torus is on paper** (one line, checked by both
referees), not in Lean; (d) the tests are trigonometric polynomials only; (e) the two strip estimates of §2.4
(claimed, issue 293), (1) and (5) of C4.37, its thresholds and the transfer estimate are NOT in Lean, nor Theorem
TZ, (X), (b), (Q). Conjecture 4 is OPEN and nothing here bears on it.

**After this round.** Claimed: issue 293 (the two boundary-strip probabilities of C4.37 §2.4, in Lean;
acknowledged by the coordinator at 23:44 UTC on 2026-12-30; open). Under check: nothing. In work here: nothing.

## Entry C4.80 (above C4.79): Conjecture 4, display (2) of C4.37 in Lean for the parameters of its §1, with the constant one: for integers b ≥ 2, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d) and any real shift, with m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉ and I cut into ⌈b^(m+3γi)/4⌉ equal half-open intervals, Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² ≤ b^(−10γi). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 290 (`contrib/lumen/finite-saving/`: NOTES.md, six Lean modules `FSGrid`, `FSRoots`,
  `FSTerms`, `FSFinite`, `FSBase`, `FSRecord`, two scripts), merged `eb830564` on 2026-12-30, for claim 289 (target
  B step (3)); checks `contrib-checks/pr290/CHECK-A.md` (225 lines), `CHECK-B.md` (250) (files `A/`,
  `B/`); compile `contrib-checks/compile-2026-12-30e/REPORT.md` (recorded by the coordinator from the compile
  agent's returned text, with a note on its line 3). 42 public theorems, namespace `Lumen.Saving`, all on the
  three standard axioms; no `sorry`. It imports `DEBound` of C4.79 (imported, not copied) and one Mathlib module
  on real powers.
- **Statement** (the compile report's section on 290, "In ordinary mathematics"): `width`, `Scale`, `splitIndex`,
  `level`, `cutoff`, `cells`, `Scale.short`, `Scale.size`, `Scale.grid`, `upper_le`, `finite_saving`,
  `depth_bound`, `large_level`, `sample_size`, `cells_le`, `record_scale`, `record_depth`, `joint`,
  `equation_two`, as printed there, with every hypothesis as printed. Three levels: `finite_saving` (for a
  `Scale` X ≥ 1, G ≥ 16, X³G³⁶ ≤ R, D = ⌈XG⌉, M = ⌈XG³/4⌉ with depth(M) ≤ G and R ≤ N: the mass with M intervals
  over 0 < |k|∞ ≤ 2D is at most G^(−10)); `joint` (b ≥ 2, c, γ ≥ 0, 36γ ≤ 1 − 4c, γi ≥ 4, i ≤ d ≤ b,
  N ≥ b^((1−c+6γ)d): the mass is at most b^(−10γi)); `equation_two` (the hypotheses of the title).
- **What it replaces**: display (2) of C4.37 with the last paragraph of its §2.3 (the substitution of the
  parameters of §1 into the three terms, "each exponent is less than −20γ", the logarithm and the constants
  absorbed), and the derivation of the grid conditions of C4.78 and C4.79 from those parameters, which the
  entries C4.74 to C4.79 left in writing.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated, **given C4.79** (`twice_cutoff`) and through it C4.72 to C4.78 (A, by
  reading and re-derivation; B, by its own derivation written first, the same route with the same three numerators, and holding on every case computed in exact arithmetic); no error, no gap, no counterexample, no hypothesis that nothing
  satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i)
  **`equation_two` against display (2), parameter by parameter** (A's table; B's own derivation beside it): c, γ
  and 100γ < min(c, 1 − 4c) the same (c < 1/4 follows); T = ⌈100/γ⌉, the record's own example ("Take for example");
  d ≤ b/10 in natural division, the same for natural d; N real with d (not i) in the exponent; m the natural
  floor, which is the floor since c ≥ 0; R_* = b^(i−m) with a natural subtraction that truncates nothing (m ≤ i);
  D the ceiling of a real power; ⌈b^(m+3γi)/4⌉ intervals with w = 1/(4M), which is what equal intervals of
  |I| = 1/4 give; the left side the `mass` of C4.78 on `frequencies (2·cutoff)` of C4.79 with the arguments in the
  right slots (intervals, R, N, shift, width, set), the object both referees of C4.79 identified with the left
  side of (2); the shift any real (wider); z_* and Z of §1 not used by (2). Nothing the record assumes for (2) is
  missing and nothing extra is assumed. (ii) **the constant one and no further threshold in the base are right**
  (both): the range itself forces a large base: 100γ < min(c, 1 − 4c) ≤ 1/5 gives γ < 1/500, so i ≥ 50,001 and
  b ≥ 10·⌈100/γ⌉ ≥ 500,010 (attained at c = 1/5, γ = 100/50001, i = d = 50001); the room is γi ≥ 100, so
  G = b^(γi) ≥ b^100, while every numerical constant (at most 10^12) needs only G ≥ 16; `joint` needs b ≥ 144
  (γ ≤ 1/36, γi ≥ 4); at b = 2 both ranges are empty. (iii) **`Scale` and its lemmas**, each re-derived: D ≤ 2XG;
  XG³ ≤ 4M ≤ 4XG³; 48Dw ≤ 1 (96 = 48·2); 8M ≤ R, and from it every field of `Grid` of C4.78; `finite_saving` is
  `twice_cutoff` of C4.79 with exactly its hypotheses, followed by `upper_le`. (iv) **the three terms**: the
  coefficients 87220224·X³G^18, 10616832·X⁴G^16, 94319769600·X²G^14 exact; 227136 = 32448 + 194688; each at most
  10^12 ≤ 16^10; at X = 1, G = 16 the ratios of the three terms to 1/(3G^10) are 3.5·10^−16, 3.9·10^−63,
  6.6·10^−3 (A; the third term binds); B: 246 finite cases (both ceilings at and 10^−12 either side of integers, X = 1, G = 16, R = N = X³G³⁶, M = 2^G − 1 with depth = G), no failure, worst ratios 5.0·10^−16, 4.6·10^−63, 7.035·10^−3 (the third term uses under 0.71 % of its share; Lean's chain allows about 0.086); and 14 cases in the record's range computed exactly (integers and rationals, real powers through integer roots and powers of both sides, π enclosed: the smallest `joint`, b = i = d = 144, c = 0, γ = 1/36; equality 36γ = 1 − 4c; non-integral ci and γi; the smallest `equation_two`, b = 500010; D and M up to about 405,000 bits), all hold, the third ratio at most 3.4·10^−77 there. (v) **from the base to `Scale`**: X = b^m, G = b^(γi);
  4m + 36γi ≤ i from 36γ ≤ 1 − 4c; `sample_size` uses 6γi ≥ 24 and i ≤ d; `cells_le` uses c + 3γ ≤ 1. (vi) **the
  logarithm**: depth(M) ≤ bi + 1 ≤ b³ ≤ G for every b ≥ 2 with i ≤ b, not only asymptotically (crude: the true
  depth is about i·log₂ b; it costs one factor G in the first term); for a `Scale` with X much larger than G the
  depth hypothesis of `finite_saving` can fail, which the record's parameters never reach. (vii) **hypotheses
  stronger than needed** (room, not defects; A, and the compile report): `equation_two` never uses c > 0 or
  100γ < c; it uses 100γ < 1 − 4c only as 36γ ≤ 1 − 4c, ⌈100/γ⌉ ≤ i only as γi ≥ 4, d ≤ b/10 only as d ≤ b;
  N ≥ b^((1−c+6γ)i) would suffice; B adds G ≥ 16 (about 8.75 suffices through C4.79), depth(M) ≤ G, the coefficient 36 (34 at G = 16) and i ≤ b in `joint`. (viii) **the exponents beside the record's three** (A's table): the majorant of
  C4.79 at the record's parameters has exactly the record's exponents 4c − 1 + 7γ, (17c − 6)/3 + 17γ/3,
  (8c − 2)/3 + 4γ; Lean's proof bounds are looser in the first (the logarithm charged as one G) and the second
  (by (c + γ)/3); all stay below −20γ; the third term's condition is exactly 4c + 36γ ≤ 1. (ix) **size and
  content**: the statement is empty where its range is (b < 10·⌈100/γ⌉; `joint` for b < 144); the smallest
  admissible R_* is about 10^310 for `joint` and about 10^227,966 for `equation_two`: **no content at any
  reachable size**, and nothing was or can be tested on a grid of the record's size; what the computations test
  is the majorant and every lemma and chain in exact arithmetic. (x) **mutants** (B; "fails" means that the majorant of C4.79 exceeds the target or a hypothesis of `twice_cutoff` fails; the mass itself is never computed): G ≥ 16 is set by `reserve` (through C4.79 the finite statement holds on the grid from G = 35/4); X³G^k ≤ R holds at G = 16 for k = 34 and fails at k = 33; depth(M) ≤ G is needed in kind, not in size (an exact failure only at X = 2^k with k ≥ 97,024,294,930,753,712); M or D at the wrong power of G breaks 48Dw ≤ 1 up to G = 48; the exponent 10 can rise to 12 at G = 16 and to 62 at b = 500010 (matching −188γ/3) and fails beyond; with i ≤ b dropped the depth exceeds G at b = 2, i = 1000 while the majorant still holds, and the route fails at b = 2 with i about 3.88·10^17, so some bound on i in terms of b is needed; 35 in place of 36 and N with i in place of d cannot fail (room). (xi) **against the recorded
  text** (neither an error): the constant one in place of ≪; no threshold beyond the range in place of "b
  sufficiently large"; the shift wider; `joint` wider; only the record's example T (any larger T is included, a
  smaller fixed T is not); the logarithm 1 + log(1/w) replaced by depth(M) ≤ b³ ≤ G. (xii) **the contributed
  controls**: A reproduced the five record cases with its own code and the 40 finite tests in kind; B reproduced the 40 finite points, the 23 depth tests and the five record examples with its own code. (xiii) **all rules of claim 289 met** (both). (xiv) **dependence**: of C4.79
  `twice_cutoff` and the definitions `upper`, `depth`, `frequencies`; of C4.78 `Grid`, `mass` and the cube-root
  lemmas; C4.72 to C4.77 only through these; without C4.79 the arithmetic lemmas stand and `finite_saving`,
  `joint`, `equation_two` fall. (xv) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: display (4) as part of this entry; (1), (5); the strip estimates of §2.4; the transfer
  estimate; a threshold of (1); that the bound has content at a reachable size; anything on conjecture 4 beyond
  "open".
- **Rule slips** (log line only): as the last section of each report states them (B: one listing of its folder on the M4 before its run was due; three short runs in the foreground under a time limit).

## Entry C4.81 (above C4.80): Conjecture 4, display (4) of C4.37 §2.4 in Lean for trigonometric polynomial tests: on any grid of C4.78 and for any shift, for complex trigonometric polynomials g_J, one per interval, with frequencies in the closed box |k|∞ ≤ L and modulus at most one, the squared difference between the grid mean of g_{J(t)}(R t², R t³ mod 1) over the samples of I and Σ_J Pr(J)·a_J(0, 0) is at most the weighted mean square of C4.78 and C4.79 over 0 < |k|∞ ≤ L, with no factor for the number of intervals or of modes; with C4.80 at the parameters of C4.37 §1 the difference is at most b^(−5γi), constant one. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 292 (`contrib/lumen/polynomial-tests/`: NOTES.md, six Lean modules `PTOrtho`,
  `PTParseval`, `PTLocal`, `PTWeights`, `PTGrid`, `PTTest`, two scripts), merged `ed6574e5` on 2026-12-30, for claim
  291 (target B step (3)); checks `contrib-checks/pr292/CHECK-A.md` (205 lines), `CHECK-B.md` (231) (files `A/`,
  `B/`); compile `contrib-checks/compile-2026-12-30e/REPORT.md`. 29 public theorems, namespace `Lumen.PolyTest`,
  all on the three standard axioms; no `sorry`. It imports `FSRecord` of C4.80 (imported, not copied).
- **Statement** (the compile report's section on 292, "In ordinary mathematics"; e(x) = e^(2πix); a_J(0, 0) the
  constant coefficient of g_J; P_J = `weight`, the share of J in the samples of I; S_J(k) = `average`, the mean
  over J's own samples): `poly`, `quadrature`, `torusMean`, `curve`, `cell`, `torus`, `observed`, `target`,
  `Bounded`, `ortho`, `recover`, `exact_mean`, `mean_limit`, `mean_poly`, `parseval`, `energy_le`, `local_square`,
  `regroup`, `grouped_square`, `discrepancy`, `record_grid`, `equation_four`, as printed there, with every
  hypothesis as printed (`discrepancy`: `Grid M R N w`, `Bounded M L A`, any real shift; `equation_four`: the
  hypotheses of `equation_two` of C4.80 and `Bounded (cells) (2·cutoff) A`).
- **What it replaces**: display (4) of C4.37 §2.4 with its one-sentence proof ("expand, remove the constant
  coefficient, Parseval, Cauchy–Schwarz within each J and then across J"), for the family of tests the display
  names: trigonometric polynomials of degree at most 2D and sup norm at most one, chosen separately on each
  interval.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: `discrepancy` and the 26 theorems before it proved as stated; `record_grid` and
  `equation_four` proved as stated **given C4.80** (`equation_two`, `record_scale`, `Scale.grid`, `sample_size`)
  (A, by reading and re-derivation; B, by its own proof written first and holding on every case computed); no
  error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i)
  **`equation_four` against display (4), clause by clause** (both, the same table): the tests (one polynomial per
  interval, complex coefficients on the closed box |k|∞ ≤ 2D, modulus ≤ 1 at every real point, which is the torus
  sup by periodicity; every polynomial of coordinate degree ≤ 2D is of this form); the first average (one
  denominator, the count of all samples of I); the selector ⌊(t − 1/2)/w⌋, equal to the index of the half-open
  interval for every sample, left ends included, and always below M; the fractional parts ("mod 1", removed by
  integrality of the frequencies); the weights Pr(J) = #J/#I (C4.77), not 1/M; the parameters m, R_*, D, the
  ⌈b^(m+3γi)/4⌉ intervals and w of §1 through C4.80's definitions; the range with T = ⌈100/γ⌉, the record's own
  example; the shift any real (wider); the right side b^(−5γi) with the constant one for every b ≥ 2 in the range,
  stronger than the record's "≪, for b sufficiently large", **the whole of that strength being C4.80's**. (ii)
  **the mean**: `torusMean` is Lean's `limUnder` of the lower-left Riemann sums over the q × q grid, which returns
  a value whether or not the limit exists; its meaning comes from `exact_mean` (the sums equal a(0, 0) for every
  q > 2L), `mean_limit` and `mean_poly` (torusMean(poly) = a(0, 0), unconditionally); it is applied only to the
  polynomials; **that a(0, 0) is the normalised integral over the torus is NOT in Lean** (both checked it by hand:
  ∫e(k·z) = 1 at k = 0 and 0 otherwise). (iii) **orthogonality and Parseval on the grid**: `ortho` for q > 2L;
  **sharp**: the Gram matrix is q²·I at q = 2L + 1 and 2L + 2 (A: exactly in the cyclotomic integers, L up to 4;
  B: by its own criterion, L up to 4, q up to 2L + 3); at q = 2L frequencies alias (A: 8L + 8 ordered pairs, the
  opposite corners and also opposite edges; the notes name the corners only: an understatement, not an error; B:
  16, 24, 32, 40 pairs for L = 1 to 4), and the half-sum of two opposite corners shows grid energy 1 against the
  true 1/2. (iv) **the coefficient bound needs nothing beyond the sup bound** (both): `energy_le` takes q = 2L + 1
  and uses |g| ≤ 1 at the (2L + 1)² grid points only, Σ|a(k)|² ≤ 1, never Σ|a(k)| ≤ 1; the notes' example with
  coefficient sum √2 and sup below one checked by both (B: a two-dimensional one of its own that reaches sup 1).
  (v) **the local step**: local mean − a(0, 0) = Σ_{0<|k|∞≤L} a(k)·S_J(k) exactly, with the S_J(k) of display (2);
  it needs non-empty windows (`window_pos`, from Nw ≥ 2); one Cauchy–Schwarz with Σ|a|² ≤ 1. (vi) **the global
  step**: `regroup` is an exact identity (the windows of C4.77 partition the samples of I); one weighted
  Cauchy–Schwarz with ΣPr(J) = 1; the result is exactly `mass` of C4.78 on `frequencies L` of C4.79, **no factor
  for the number of intervals or of modes**. (vii) **from `discrepancy` to `equation_four`**: `record_grid` gives
  the `Grid` from C4.80's `record_scale`, `Scale.grid`, `sample_size`; the left side of C4.80's `equation_two` is
  literally the right side of `discrepancy` at L = 2·cutoff; the last step is the square root. (viii) **measured,
  own programs**: A: 552 direct comparisons at 60 digits (the contributed 528 configurations rebuilt, and 24 of its
  own), observed computed directly (fractional parts, floor selector, one denominator) equal to the regrouped form
  within 10^−59, largest ratio of the squared difference to the mass 0.126; B: 146 shifted grids (M = 1, 2, 3, 5;
  L = 0 to 4; up to 1250 samples; 24 with unequal counts, 33 with samples exactly on left ends, 3 outside the
  `Grid` conditions), exact rationals for samples, cuts, counts and weights, exponentials at 90 digits, **4580
  comparisons, 0 failures**, identities within 6.2·10^−89, both intermediate inequalities everywhere, **largest
  ratio 0.4986** (R = 50, N = 2357/3, M = 1, L = 1, one monomial): the inequality is never close to equality at
  what was computed (S_J(−k) is the conjugate of S_J(k), so the mass counts each term twice; B did not prove 1/2
  for every test). **Display (4) cannot be tested at the record's sizes**: the computations test the identities
  and inequalities of `discrepancy` on small grids, not the size b^(−5γi). (ix) **mutants** that fail, from B's
  table: the grid q = 2L; the sup bound only at the points of the q = 2L grid; `Bounded` for one interval only (81
  of 83 grids); weights 1/M or an unweighted mean of local means (6 of the 24 grids with unequal counts, those
  with L = 0; elsewhere room); the origin kept in the error (84 of 84 grids with mass below one); the selectors
  ⌈x⌉ − 1 and ⌈x⌉ (on left ends; A: 20 boundary samples); the square root dropped (22 of 48 grids). (x) **room**
  (neither an error): `exact_mean` holds for every q > L; `discrepancy` does not use R > 0 or R ≤ N of `Grid`.
  (xi) **against the record's one-sentence proof** (both): the same proof step for step; added in Lean what the
  record leaves implicit: the regrouping of the grid mean over the partition, the selector, the fractional parts,
  the non-empty windows, Parseval on a finite grid in place of the torus, the mean as a(0, 0). (xii) **the
  contributed controls** reproduced exactly by both (528 comparisons, 176 with unequal counts, 164 where weights
  1/M would change the target; the aliases at q = 2L). (xiii) **all rules of claim 291 met** (both). (xiv)
  **dependence**: of C4.80 the definitions `splitIndex`, `level`, `cutoff`, `cells`, `width`, `Scale` and the
  theorems `record_scale`, `Scale.grid`, `sample_size`, `equation_two`, all in the last module only; of C4.72
  `wave`, `wave_add`, `wave_int`, `phase`; of C4.74 `Fejer.block`, `chord_block`, `cross`; of C4.76 `sample`,
  `term`, `window`, `average`, `mem_window`, `window_card`; of C4.77 `start`, `weight`, `cover`, `disjoint`,
  `weight_sum`, `weight_nonneg`; of C4.78 `box`, `mem_box`, `height`, `Grid`, `mass`; of C4.79 `frequencies`,
  `mem_frequencies`, `nonzero`; nothing of C4.73 or C4.75 directly; no bound of C4.73 to C4.79 except through
  `equation_two` (the compile report's line "everything up to `discrepancy` uses C4.76 to C4.79 only" omits the
  direct uses of C4.72 and C4.74: a slip of that report, noted by B; follow the referees). **Without C4.80**:
  `discrepancy` and the 26 theorems before it stand in content (the first module's import line would have to
  name `DEBound` for them to compile); `record_grid` and `equation_four` fall. (xv) not checked by either: the
  Lean proofs beyond their statements; anything at the record's sizes.
- **Must not state**: display (4) independently of C4.80; that the mean of (4) is an integral in Lean; the two
  strip estimates of §2.4 (claimed, issue 293); the passage from polynomial tests to other tests; (1), (5); the
  transfer estimate; a threshold; content at a reachable size (the range of `equation_four` begins at b ≥ 500,010
  and i ≥ 50,001); anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them (none reported).

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.79**: its `twice_cutoff`, `upper` and `depth` are evaluated at the record's parameters in C4.80, which
  gives the right side of display (2) under the hypotheses printed there.
- At **C4.77** (after its pointer to C4.78): its weights and its partition of I are the weights and the selector of
  the two averages of C4.81.
- At **C4.37**: its display (2), for the parameters of its §1, is in Lean with the constant one (C4.80, given C4.79),
  and its display (4) for trigonometric polynomial tests of degree at most 2D and sup norm at most one, chosen per
  interval, with the mean of each test defined by Riemann sums (C4.81, given C4.80); the two strip estimates of its
  §2.4 are claimed (issue 293); (1), (5), the identification of that mean with the normalised integral and the
  thresholds are not in Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), the resonance count of C4.37 §2.2, its §2.3 up to
  display (2) and display (4) of its §2.4 for polynomial tests are in Lean (C4.72 to C4.81); the estimate itself is
  not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at 23:47 UTC on 2026-12-30: read it fresh): the stamp; **1(e)**
  begins "Claimed: issue 293 (the two boundary-strip probabilities of C4.37 §2.4, in Lean; part of step (3) of
  target B). Under check: nothing. In work here: nothing." (the sentence "Under check, merged and not yet refereed
  or recorded: … `contrib-checks/ASSIGNMENTS-2026-12-30e.md`." goes); "Pull requests 46 to 292 are checked and
  recorded"; "every claim up to issue 291 was delivered and is closed" stays. The list of contributed results
  gets two bullets in the form of the last ones (C4.80: `contrib/lumen/finite-saving/`; C4.81:
  `contrib/lumen/polynomial-tests/`), each with its dependence ("given C4.79"; "given C4.80"), its limits (for
  C4.80: its hypotheses force i ≥ ⌈100/γ⌉ and b ≥ 10i, so no base in any computed range satisfies them; for
  C4.81: polynomial tests only; the mean defined by Riemann sums, its equality with the normalised integral on
  paper) and "conjecture 4 is decided by nothing here"; in the C4.79 bullet the words "(delivered in pull request
  290, under check)" become "(that is C4.80)".
  **Target B, in place** (its length as now, at most three lines more): "eight entries on C4.37 §2 (C4.72 to
  C4.79)" becomes "ten entries on C4.37 §2 (C4.72 to C4.81)" in every place the count stands (target B, item 1 of
  the numbered list, the two long sentences on (Q), and wherever else you find it; the twenty-two steps of C4.36
  are unchanged). "Left, in order", step (3), in place of the present text from "delivered in pull requests 290
  and 292, under check, not recorded:" to "its thresholds;": … (C4.79), display (2) itself for the parameters of
  §1 with the constant one (C4.80) and display (4) of §2.4 for trigonometric polynomial tests of degree at most 2D
  and sup norm at most one chosen per interval, the mean of a test defined by Riemann sums (C4.81), each under
  displayed finite hypotheses; claimed: the two strip estimates of §2.4 (issue 293); open: (1) and (5) of C4.37,
  the identification of the Riemann-sum mean with the normalised integral (written in the notes, not in Lean),
  the passage from polynomial tests to the tests the later sections use, and its thresholds (word the open parts
  from the "must not state" lists of the two entries, no more). The rest of target B (the assembly, the constants,
  "Conjecture 4 is decided by nothing here") stays. Search for every other sentence that says display (2), its
  saving, the passage from the record's real parameters or display (4) is open, claimed or under check, and make
  it true in place.
- `PUBLIC/README.md`: the conjecture-4 section, in the two places that count or list what is in Lean of C4.37:
  "eight entries on C4.37 §2, C4.72 to C4.79" becomes "ten entries on C4.37 §2, C4.72 to C4.81", and in the
  parenthesis of the first place "summed over one shell and over the dyadic shells up to a cutoff, under displayed
  finite hypotheses" becomes "summed over one shell and over the dyadic shells up to a cutoff, its display (2) for
  the parameters of its §1 and its display (4) for polynomial tests, under displayed finite hypotheses"; clauses
  only; "Last update" by `date -u`; row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line `"contrib-checks/pr290/",
  "contrib-checks/pr292/",` (keep the comment line); the IDs C4.80, C4.81. Nothing else.
  (`contrib-checks/compile-2026-12-30e/` is not excluded by anything: it goes out with this publish.)
- LEDGER (`| DAN12 |` row: last clause true: issue 293 claimed and open, nothing under check, nothing in work
  here; of step (3) of target B the resonance count, §2.3 up to display (2) and display (4) for polynomial tests in
  Lean, the strip estimates, (1), (5) and the thresholds not), JOURNAL (one bullet, dated and timed by `date -u`,
  under the newest head entry that exists, "2026-12-30: daily cycle 51"; no new head entry), the document of
  record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words for the two entries: "proved in Lean, contributed, compiled here unmodified; statements audited twice
  against the recorded text". Every sentence on C4.80 and C4.81 calls them displays (2) and (4) of C4.37 under
  displayed finite hypotheses, C4.80 "given C4.79" and C4.81 "given C4.80" wherever a dependence is stated, and
  does not say that the transfer estimate, (1), (5), the strip estimates or a threshold is in Lean, that the mean
  of (4) is an integral in Lean, or that a bound has content at a reachable size. No sentence says that the chain,
  Theorem TZ, (X), (b), (Q) or the transfer is in Lean. Conjecture 4 is OPEN; for C4.55 only "on paper,
  conditional, asymptotic, read here only".
- Lean's letters, once in each entry: in C4.80 `splitIndex` is the record's m, `level` its R_*, `cutoff` its D,
  `cells` the number of intervals (the record's ⌈|I|·b^(m+3γi)⌉ with |I| = 1/4), `width` its w; G = b^(γi) and
  X = b^m are the notes' letters, not the record's. In C4.81 L is the degree bound (2D at the end), M the number
  of intervals.
- Before-copies in `RECORDER-SCRATCH/before-2026-12-30/` with the suffix `.r181`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
