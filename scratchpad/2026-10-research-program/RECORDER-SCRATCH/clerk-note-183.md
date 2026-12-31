# Clerk note 183 (2026-12-31, after round 182): pull requests 302, 304, 306 and 308 checked (entries C4.86 to C4.89); for the finite smoothing construction of C4.84 and C4.85 four further parts of C4.37 §3 are in Lean: its Fourier form with sampled coefficients and an energy bound, the low-frequency estimate under a cancellation hypothesis, that cancellation for the difference of a digit test and its parent average, and (for any trigonometric polynomial bounded by two) the translation average, its square and display (4) at arbitrary frozen times; the freezing step, (6), (5) and (1) are not

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2026-12-31). Sources (read them whole before writing):
`contrib-checks/pr302/CHECK-A.md` (208 lines), `CHECK-B.md` (221); `contrib-checks/pr304/CHECK-A.md` (210),
`CHECK-B.md` (247); `contrib-checks/pr306/CHECK-A.md` (250), `CHECK-B.md` (227);
`contrib-checks/pr308/CHECK-A.md` (187), `CHECK-B.md` (226); `contrib-checks/compile-2026-12-31b/REPORT.md`
(298 lines; recorded by the coordinator from the compile agent's returned text, with a note on its line 3);
`contrib-checks/ASSIGNMENTS-2026-12-31b.md`; the contributions `contrib/lumen/smoother-spectrum/`,
`contrib/lumen/parent-cancellation/`, `contrib/lumen/digit-centering/`, `contrib/lumen/translation-square/` in the
public working copy (read only); the entries C4.37, C4.41, C4.74, C4.80, C4.81, C4.84, C4.85;
`contrib/lumen/paired-heads/TRANSFER.md` §1 and §3 whole (C4.37's text: the six paragraphs of §3 and display (6)).
The findings are posted on the four pull requests (2026-12-31). Where this note and a report differ, follow the
report and say so in your hand-back. Round 182 (C4.82 to C4.85) is published; the public repository is at
`dce884fd`; `PUBLIC/OPEN.md` and `PUBLIC/publish.py` were edited by the coordinator at about 11:50 UTC on
2026-12-31 (1(e), the C4.85 bullet, target B step (3), the exclusion line): read them fresh. `JOURNAL.md` has a
head entry "2026-12-31: daily cycle 52" with bullets written by the coordinator and by you (round 182).

**What is new in kind.** Four entries, all analytic statements with no nice-number predicate in them, and all
about a construction that is NOT the record's: three about the finite node sum F of C4.85, one about any
trigonometric polynomial bounded by two. (1) **C4.86: the Fourier form of the finite smoother.** F is, at every
real point, the trigonometric polynomial Σ_{|k|∞≤D} c(k)e(k·z) with c(k) = (triangular factor)·(triangular
factor)·s_q(k), s_q the SAMPLED coefficient of the node values of f; c vanishes at the edge of the box, |c| ≤ |s_q|,
c(0) is the node mean, and for 1 ≤ D ≤ q the squares of the coefficients sum to at most the node mean square of f
(at most 4 when |f| ≤ 2). (2) **C4.87: the low-frequency estimate of the fifth paragraph of §3 for that F, under
a cancellation HYPOTHESIS**: if the samples of f sum to zero on every parent square, the low coefficients satisfy
Σ_{|k|∞≤T}|c|² ≤ (4πT/P)²·(node mean square), |c(k)| ≤ 8π|k|∞/P for |f| ≤ 2, and on the mesh of C4.85 the weighted
low sum is at most 64π²·b^(2−4m/3): a smaller total than the record's O(b^(2−2m/3)). (3) **C4.88: that
cancellation, proved for the difference of a digit test and its parent average**, with the node mean square at
most one, and one end statement (`prepared_test`) that puts together, for that f under the hypotheses of
`equation_two`, seven facts about its smoothed F. (4) **C4.89: the translation average** A(t, z) =
H^(−1)Σ_{h<H}F(z + hβ(2t, 3t²)) of any trigonometric polynomial F: its coefficients, |A|² as a polynomial of
degree 2D with its mean (the inner integral of display (6) for fixed t), and display (4) of C4.81 applied to
|A(τ_s, ·)|²/4 at ARBITRARY reals τ_s (`frozen`).

**Limits that must stand beside every sentence on them:** (a) **dependence**: C4.86 is given C4.85, C4.84 and
C4.81 (definitions and the cited theorems; none of `equation_two`, `equation_four`, C4.82, C4.83); C4.87 is "given
C4.86 and C4.81"; C4.88's `spectral` and `prepared_test` are "given C4.86 and C4.87", and three of the seven
conclusions of `prepared_test` "given C4.85 and through it C4.82 and C4.84"; C4.89's `frozen` is "given C4.81
(`equation_four`) and through it C4.80", its other statements rest on C4.81's `mean_poly`, `parseval`, `coords`
only. (b) **a different object**: the F of C4.86 to C4.88 is the finite node sum of C4.85, NOT the record's
convolution, and its coefficients are triangular factors times the SAMPLED coefficients of the node values, NOT
f̂(k) or the record's F̂(k); "smoothing does not increase any coefficient" is in Lean only as |c(k)| ≤ |s_q(k)|,
and the record's comparison with f̂ is false for the finite F (f = e(qx): c(0) = 1, f̂(0) = 0). The F of C4.89 is
ANY trigonometric polynomial of degree at most D with |F| ≤ 2: not the record's convolution, and inside the
modules not the smoother of C4.85 either (that link is only an optional example in the notes, which rests on
C4.88). **These four entries replace no sentence of the record.** (c) **C4.87's cancellation is a hypothesis**
(`Centered`: the samples of each parent sum to zero); C4.88 proves it for the Lean `differenceTest` on the meshes
that are multiples of P·b; that the Lean f (φ minus the equal-weight mean of its b² child values) is the record's
f = φ − Πφ (the area average) is ON PAPER (both referees; no Lean statement needs it), and the integral form "f
has mean zero on each parent" is not in Lean. (d) **`frozen` of C4.89 is not the freezing step**: the reals τ_s
are arbitrary (nothing ties τ_s to its cell), and the observed side has A(τ_{J(t)}, z(t)), not A(t, z(t)). NOT in
it: the first Cauchy–Schwarz step, the cost of freezing O(DHβw) (claimed, issue 309), the unfreezing, the
replacement of Pr(J) by w/|I|, the integral over t, the translation of the sample with its end loss and Taylor
error, display (6) as an integral (the mean is the Riemann-sum mean of C4.81; its equality with the integral is
on paper). (e) **size**: C4.86, C4.87 and the generic statements of C4.88 and C4.89 name no parameter of the
record and hold at every size (C4.87's total bound is below the trivial 4 from m = 7 at b = 2 and from m = 4 at
b = 10); `prepared_test` (C4.88) and `frozen` (C4.89) begin at b ≥ 500,010 and i ≥ 50,001: **no content at any
reachable size**, and nothing was or can be tested at the record's sizes. (f) NOT in Lean: display (6), the
high-mode estimate, (5), (1), the thresholds, the transfer estimate, nor Theorem TZ, (X), (b), (Q). Conjecture 4
is OPEN and nothing here bears on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.89, C4.88, C4.87, C4.86, then C4.85.

**After this round.** Claimed: issue 309 (the cost of freezing the time argument in the translation average of
C4.37 §3 and the reduction to display (6) on the sample, in Lean; acknowledged by the coordinator at 11:43 UTC on
2026-12-31; open). Under check: nothing. In work here: nothing.


## Entry C4.86 (above C4.85): Conjecture 4, the Fourier form of the finite product smoother of C4.85, in Lean: for all natural q, D and every complex f, the node sum F(z) = Σ_{0≤j,k<q} w_j(z₁)·w_k(z₂)·f(j/q, k/q) equals, at every real point, Σ_{|k|∞≤D} c(k)·e(k·z) with c(k) = ((D − |k₁|)₊/D)·((D − |k₂|)₊/D)·s_q(k) and s_q(k) = q^(−2)·Σ_nodes f(j/q)·e(−k·j/q) the sampled coefficient of the node values; c(k) = 0 for |k₁| ≥ D or |k₂| ≥ D, |c(k)| ≤ |s_q(k)|, c(0) is the node mean of f for D ≥ 1, sampling F on a grid of order r > 2D recovers c, and for 1 ≤ D ≤ q, Σ|c(k)|² ≤ q^(−2)·Σ_nodes |f|², at most 4 when |f| ≤ 2. For the finite construction, with SAMPLED coefficients, NOT the record's F̂. Contributed; compiled here; the statements audited twice

- **Source**: pull request 302 (`contrib/lumen/smoother-spectrum/`: NOTES.md, five Lean modules `SSPairs`,
  `SSLine`, `SSTensor`, `SSFormula`, `SSBounds`, two scripts), merged `aec2d7ad` on 2026-12-31, for claim 301
  (target B step (3)); checks `contrib-checks/pr302/CHECK-A.md` (208 lines), `CHECK-B.md` (221) (files `A/`,
  `B/`); compile `contrib-checks/compile-2026-12-31b/REPORT.md` (recorded by the coordinator from the compile
  agent's returned text, with a note on its line 3). 25 public theorems, namespace `Lumen.Spectrum`, all on the
  three standard axioms; no `sorry`. It imports `PSGrid` of C4.85 (imported, not copied).
- **Statement** (the compile report's section on 302, "In ordinary mathematics"): `tent`, `multiplier`,
  `sampled`, `coeff`, `multiplicity`, `block_line`, `kernel_line`, `complex_weight`, `tensor_expand`, `as_poly`,
  `contracts`, `vanishes`, `dc`, `mean`, `recovery`, `column`, `averaged_square`, `energy`, `energy_four`, as
  printed there, with every hypothesis as printed (`as_poly`, `contracts`: none; `vanishes`: D ≤ |k₁| or D ≤ |k₂|;
  `dc`, `mean`: 0 < D; `recovery`: 2D < r, k in the box; `column`: 0 < D, 2D < r; `averaged_square`, `energy`:
  0 < D ≤ q; `energy_four`: also `Small f`).
- **What it stands beside** (both referees, the same reading): of C4.37 §3, for the finite F only: `as_poly` with
  `vanishes` beside "a polynomial test in z of degree at most 2D" (F is a trigonometric polynomial of coordinate
  degree at most D − 1 at every real point, hence 1-periodic; that A and |A|² are such tests is C4.89, for a
  generic polynomial); `as_poly` supplies the coefficients that display (6) needs, as bookkeeping (the identity
  (6) is not here); `energy_four` beside "Use Σ|F̂|² ≤ 4", with the same constant, for 0 < D ≤ q (the mesh
  (2D + 1)b^m of C4.85 meets it). **`contracts` is NOT the record's "smoothing does not increase any
  coefficient"**: the record compares with f̂(k), the Lean with the sampled s_q(k), and |c(k)| ≤ |f̂(k)| is false
  for the finite F (f = e(qx): f̂(0) = 0, c(0) = 1; exact, both). Both referees: a different bookkeeping, not a
  defect, provided every later bound of §3 is stated for s_q (the low-frequency bound is: C4.87, C4.88). It
  replaces no sentence of the record. With this entry three items of the list "what the later steps of §3 need of
  F and is NOT proved here" of C4.85 are in Lean for the finite F: its polynomial form and periodicity, its
  coefficients, and the energy bound.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice. Both referees: all
  25 theorems proved as stated (A, by reading every line and re-deriving each step, with exact cyclotomic
  arithmetic; B, from its own derivation written first and its own program, exact in Q(ζ_N), inequalities at 80
  digits); no error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the pair
  count and the line**: #{(a, a′) in [0, D)²: a − a′ = n} = D − |n| with the natural subtraction (`multiplicity`;
  A: exact enumeration D = 0 to 12, n = −15 to 15); |B_D(x)|² = Σ_{|n|≤D}(D − |n|)e(nx), the terms n = ±D zero;
  divided by D the kernel, by q with x − j/q the weight. (ii) **the formula** (`tensor_expand`, `as_poly`): the
  positive character at z, the conjugate at the node, the factor 1/q²; pure algebra on finite sums: every real z
  (negative and outside the unit square included), every q, D, f; **for q < D it still holds** (the weights no
  longer have mass one, so the sup and energy bounds are lost, not the formula). A: as a Laurent identity for
  D = 1 to 4, q in {1, 2, 3, D, D + 1, 2D, 2D + 1}, five data sets: 5,065 coefficient comparisons and 30 rational
  points, 0 failures; B: D = 0 to 5, q in {0, 1, 2, D − 1, D, D + 1, 2D, 2D + 1}, 10 data families: 2,820
  comparisons (exact where the field order is at most 600; 280 of the zero tests decided numerically at 80 digits)
  and 240 comparisons at irrational points (largest difference 5.6·10^(−74)). (iii) **`dc`, `mean`**: the constant
  coefficient is the NODE mean of f, not its integral; D > 0 is needed (at D = 0, F ≡ 0). (iv) **`recovery`**:
  stated for r > 2D; for this F it holds from r = 2D (the edge coefficients vanish) and fails at r = 2D − 1, at
  the edge |k|∞ = D only (B: 12,940 coefficients for D = 1 to 4; 8, 16, 24, 32 edge points fail at r = 2D − 1; A
  the same counts); `column` holds from r = D and fails at r = D − 1. Room, not defects. (v) **the energy bound**:
  Parseval of C4.81 on the output grid r = 2D + 1, the weighted Cauchy–Schwarz inequality with the weights of
  C4.85 (nonnegative, sum one for 0 < D ≤ q) and the column mean 1/q²; B's second route by residues: Σ|c|² =
  Σ_ρ |s_q(ρ)|²·M(ρ) with M ≤ 1 for q ≥ D. **Equality** for constant node data; for the non-constant data tried the
  largest ratio to the node mean square is 0.936 (B: D = q = 5, f = 1 + e(x)/2) and 0.625 (A: D = q = 4, f = e(x));
  B's exact maximum over mean-zero data: ((D − 1)² + 1)/D² at q = D, (1 − 1/D)² for q ≥ D + 1. **D ≤ q is
  necessary**: at q = D − 1 and f = 1 the energy is 9/4, 121/81, 81/64, … > 1 (A, exact, D = 2 to 6; B the same
  values as (1 + 2/D²)²). **Why Parseval on the input grid alone does not give it**: for q ≤ 2D − 2 two
  frequencies of the box differ by q and carry the same s_q; the notes' example, exact (both): q = D = 3,
  f = e(x): s_q = 1 at six box modes (sum of squares 6 against the input mean square 1), while c(1, 0) = 2/3,
  c(−2, 0) = 1/3, all others 0, energy 5/9. (vi) **mutants** (B): one sign reversed (55 of 120 cases differ, by up
  to 1.80), the triangular factor replaced by (D + 1 − |n|)/(D + 1) (93 of 120) or by (D − |n|)/q (74 of 120;
  identical at q = D), q = D − 1 in `energy`, the sampled coefficients without the multiplier (up to 9 times the
  input at q = D), `Small` with bound 3 (energy 9 > 4), D = 0 in `mean`: each fails where it must; reversing BOTH
  signs is an identity (k ↦ −k) and is reported as a non-mutant. (vii) **hypotheses stronger than needed** (room):
  r > 2D in `recovery` and `column`; 0 < D in `averaged_square`, `energy`, `energy_four` (A: at D = 0 all three
  hold trivially); `Small` on all of ℝ² where only the node values enter (B). (viii) **a remark of referee A, on
  paper, not part of the verdict and not in Lean**: for f constant on the half-open cells of side 1/B with B
  dividing q, s_q(k) = f̂(k)·ρ(k₁)ρ(k₂) with 1 ≤ |ρ| ≤ π/2 on the box, so there |c(k)| ≤ (π²/4)·|f̂(k)|
  (double-precision check to 6·10^(−16)). (ix) **size**: no parameter of the record occurs; nothing here needs
  b ≥ 500,010; `energy_four` is below the trivial bound from D = 2. (x) **the contributed controls**: the counts
  48 cases, 3,368 evaluations and 1,968 coefficient checks re-derived by both; the sign control at q = 7, D = 3
  (F = (2/3)e(z₁); the reversed sign off by (4/3)sin(2π/7) = 1.0424) and the example q = D = 3 reproduced exactly.
  (xi) **all rules of claim 301 met** (both). (xii) **dependence**: of C4.85 the definitions `tensor`, `smooth`,
  `Small` and the theorems `positive`, `mass` (0 < D ≤ q; in `averaged_square` only); of C4.84 the definition
  `weight` (its `nonnegative`, `mass_one` only through C4.85); of C4.81 `character`, `nodes`, `point`, `poly`,
  `quadrature`, `torusMean` and the theorems `char_zero`, `mean_poly`, `recover`, `exact_mean`, `parseval` (each
  with 2L < q), `weighted_cs`; of C4.78 `box`; of C4.74 `block`, `kernel`, `cross`; of C4.72 `wave`, `wave_add`;
  no theorem of C4.80, C4.82 or C4.83 (only the import chain passes through their files). Without the theorems of
  C4.84 and C4.85: `averaged_square`, `energy`, `energy_four` fall, the rest stands; without those of C4.81: `dc`,
  `mean`, `recovery`, `column` and the three energy statements fall, `multiplicity` to `tensor_expand`, `as_poly`,
  `contracts`, `vanishes` stand. (xiii) not checked by either: the Lean proofs beyond reading; 280 of B's zero
  tests are numeric at 80 digits, not exact.
- **Must not state**: that the record's F (the convolution) or its coefficients are in Lean; |F̂(k)| ≤ |f̂(k)| or
  "smoothing does not increase any coefficient" relative to f̂; a bound for an individual coefficient or the
  low-frequency bound as part of this entry (C4.87); the translation average, |A|² as a test (C4.89); (6), (5),
  (1); that the rest of §3 follows; a threshold; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.87 (above C4.86): Conjecture 4, the low-frequency estimate of the fifth paragraph of C4.37 §3 for the finite smoother, in Lean, under a cancellation hypothesis: for positive integers P, L, D with D ≤ PL and complex f whose samples on the PL-mesh sum to zero in each of the P² half-open parent squares of side 1/P, the coefficients c(k) of C4.86 satisfy Σ_{|k|∞≤T}|c(k)|² ≤ (4πT/P)²·(the node mean of |f|²) for every natural T, and |c(k)| ≤ 8π·|k|∞/P for every k when |f| ≤ 2; on the mesh (2D + 1)b^m with P = b^(m−1), b ≥ 2, m ≥ 1, and any real weights w_k ≤ 1, Σ over |k|∞ ≤ min(D, b^(m/3)) of |c(k)|²·w_k ≤ 64π²·b^(2−4m/3). Given C4.86 and C4.81. The cancellation is ASSUMED here; for the finite construction, NOT the record's F̂. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 304 (`contrib/lumen/parent-cancellation/`: NOTES.md, six Lean modules `PCGrid`,
  `PCBessel`, `PCPhase`, `PCDecompose`, `PCSum`, `PCScale`, two scripts), merged `3aada70f` on 2026-12-31, for
  claim 303 (target B step (3)); checks `contrib-checks/pr304/CHECK-A.md` (210 lines), `CHECK-B.md` (247) (files
  `A/`, `B/`); compile `contrib-checks/compile-2026-12-31b/REPORT.md`. 23 public theorems, namespace
  `Lumen.Parent`, all on the three standard axioms; no `sorry`. It imports `SSBounds` of C4.86 (imported, not
  copied).
- **Statement** (the compile report's section on 304, "In ordinary mathematics"): `combine`, `Centered`, `hat`,
  `slice`, `diff`, `input`, `low`, `radius`, `group`, `split_point`, `pairing`, `bessel`, `square_mean`,
  `decompose`, `diff_bound`, `slice_energy`, `separated`, `full`, `low_energy`, `low_small`, `individual`,
  `restricted`, `radius_scale`, `mem_radius`, `digit_low`, `digit_weighted`, as printed there, with every
  hypothesis as printed (`bessel`: 2T < P; `decompose`: 0 < P, 0 < L, `Centered`; `low_energy`: 0 < P, 0 < L,
  0 < D, D ≤ PL, `Centered`, T any natural; `individual`: the same and `Small f`; `digit_low`, `digit_weighted`:
  2 ≤ b, 0 < m, 0 < D, `Centered (b^(m−1)) ((2D + 1)b)`, `Small f`, and w_k ≤ 1 on the box).
- **What it stands beside** (both referees, sentence by sentence): the fifth paragraph of C4.37 §3. "At |k|∞ ≤
  b^(m/3), the coefficient is bounded by O(|k|∞·b^(1−m))": `individual` at P = b^(m−1), with the constant 8π, for
  EVERY k, for the coefficient of the finite F. "Indeed f has mean zero on each parent": `Centered`, a statement
  about the L² SAMPLES of each half-open parent on a mesh q = P·L, and a **hypothesis** here (the record derives an
  integral mean zero from f = φ − Πφ; for the Lean difference test the sample form is proved in C4.88). "One can
  subtract the character at one corner of that parent": `on_parent`, `decompose` (the corner is the parent's
  lower-left node). "Smoothing does not increase any coefficient": `contracts` of C4.86 (against the sampled
  coefficient). "The total contribution of these modes is O(b^(2−2m/3))": `digit_weighted`, with 64π²·b^(2−4m/3)
  and any real weights at most one (the weights of display (6) lie in [0, 1]; (6) and its weights are not defined
  here). It replaces no sentence of the record (the record's sentences are about its convolution).
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: all 23 theorems proved as stated, **given C4.86** (`contracts`, `vanishes`, `energy` and
  the definitions `sampled`, `coeff`, `multiplier`; `as_poly` is not used and is needed only to call c the
  coefficients of F) **and C4.81** (`parseval`, `coords`, `weighted_cs`) (A, by reading every line and
  re-deriving each step, with exact checks; B, from its own derivation written first, which is the same route,
  and its own program); no error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the chain**:
  division with remainder v = j + L·u (`group`, `split_point`); the character at the parent's first node u/P
  subtracted at no cost (`on_parent`, by `Centered`): s_q(k) = L^(−2)·Σ_j ĝ_j(k)·conj(e(k·j/q) − 1) with g_j the
  slice at offset j (`decompose`); |e(θ) − 1| = 2|sin πθ| ≤ 2π|θ| with |k·j/q| ≤ 2T/P: the factor 4πT/P
  (`diff_bound`); Bessel on the parent grid at each fixed offset, which needs 2T < P (`bessel`, from `parseval` of
  C4.81); Cauchy–Schwarz over the L² offsets (`square_mean`); for 2T ≥ P the factor 4πT/P is at least 2π ≥ 1 and
  `energy` of C4.86 is used, with `vanishes` for T > D (`full`): **no separation hypothesis remains in
  `low_energy`**. (ii) **the exponent 2 − 4m/3 is right** (re-derived by both): (8πT/P)² at T ≤ b^(m/3),
  P = b^(m−1); the record multiplies the worst coefficient by the number of modes, which is larger by about
  4b^(2m/3) (A: 4.04·10⁴ at b = 10, m = 6; B: 14 to 194 times on its 13 meshes); Bessel bounds all modes together
  by the energy of the data. Either exponent suffices for (5). (iii) **exact checks**: `decompose` as an identity
  in ℚ[x]/(x^q − 1) on 241 comparisons, and with data that are not centred all 241 differ (A); as an identity in
  Q(i)[ℤ/q] on 540 cases, 10 of 10 uncentred controls break it (B); the addresses on 1,296 cases (B). (iv)
  **measured** (B, transforms at 70 digits, error below 10^(−60)): `low_energy` and `individual` on 379 cases
  (268 with 2T < P, 57 with 2T ≥ P, the rest T = 0), q up to 400; **largest low sum/((T/P)²·input) 6.3847 against
  16π² ≈ 157.9** (the character (1, 1) minus its parent-corner average, P = 40, L = 8, D = 320, T = 1; B's
  predicted supremum, written first: 2π²/3 ≈ 6.58); **largest |c(k)|·P/|k|∞ for |f| ≤ 2: 4.1418 against 8π**
  (P = 24, L = 16, k = (1, 1); predicted 4π/3 ≈ 4.19); the digit statements on 13 meshes (b, m, D), q from 10 to
  704, b^m a perfect cube (8, 27, 64) and not; A on random centred data: 0.546 and 0.368. (v) **mutants** (B):
  global mean zero only (P = 96, L = 2, D = 192, f = e(x₁): |c(1, 0)| = 191/192 against 8π/96), a constant f,
  Bessel at 2T = P (g = (−1)^(u₁): the sum is 2 against 1, exact; A the same at P = 2), a constant below 6.3847
  for 16π² or below 4.1418 for 8π, a single weight above one: each fails where it must; the parent's centre in
  place of its corner (4π² for 16π²), weights uniformly just above one, a mesh that is not a multiple of P (there
  `Centered` cannot be stated; the bounds did not fail on the cases tried): cannot fail (room). (vi) **hypotheses
  stronger than needed** (room): `individual` needs neither 0 < D nor D ≤ PL (B); `Small` on all of ℝ² where only
  the node values enter (both); in `low_energy`, 0 < D ≤ PL serves only the branch 2T ≥ P and `Centered` only the
  branch 2T < P (A); b ≥ 2 serves only `compatible` of C4.84; m > 0 is needed. (vii) **size**: no parameter of
  the record occurs; every b ≥ 2, m ≥ 1, D ≥ 1. The total bound 64π²·b^(2−4m/3) is below the bound 4 of C4.86's
  `energy_four` exactly when b^(4m−6) > 4096π⁶: never at m = 1; from m = 7 at b = 2, m = 5 at b = 3 and 4, m = 4
  for 5 ≤ b ≤ 12, m = 3 for 13 ≤ b ≤ 1984, m = 2 from b = 1985 (A; B's sampled values agree); `individual` says
  more than |c| ≤ 2 when 4π|k|∞ < P. At the record's sizes (b ≥ 500,010, m ≥ 10,000) the bound is at most
  10^(−75,972) (both): **content at small sizes for this entry; the record's own range is beyond any
  computation**. (viii) the exact floor: ⌊b^(m/3)⌋ in Lean is the floor of a real power (`mem_radius`: |k|∞ ≤
  b^(m/3), perfect cubes inclusive); a double-precision code would give 3 at b^m = 64 (B); the contributed
  `check.py` uses integer cubes. (ix) **the contributed controls**: 38 cases, 822 signed modes, 14 cases with
  2T ≥ P re-derived by both, the five strict savings by B; the alias value 2 at P = 2, T = 1 and |c(1, 0)| =
  191/192 reproduced exactly. (x) **all rules of claim 303 met** (both); no stop condition triggered: no mesh
  factor in any bound, no loss in the exponent (a gain), no change of smoother, no discrete average equated with
  an integral, the assumption distinguished from its derivation. (xi) **dependence**: of C4.86 as under "Level";
  of C4.72 `wave`, `wave_add`; of C4.74 `chord_norm`; of C4.78 `box`, `height`, `mem_box`; of C4.81 `character`,
  `nodes`, `point`, `poly`, `coords`, `parseval` (2L < q), `weighted_cs`; of C4.84 `meshSize`, `compatible`; of
  C4.85 the definition `Small` only; no theorem of C4.73, C4.75 to C4.77, C4.79, C4.80, C4.82, C4.83. Without
  C4.86: `group`, `split_point`, `size`, `pairing`, `bessel`, `square_mean`, `phase_split`, `on_parent`,
  `coord_bound`, `diff_bound`, `slice_energy`, `mono_box`, `radius_scale`, `mem_radius` stand; `decompose` and
  `restricted` need its definitions only; `separated` needs `contracts`; `full`, `low_energy`, `low_small`,
  `individual`, `digit_low`, `digit_weighted` fall with `energy` (they would stand without it only under
  2T < P). The assignment's list had 21 names; the other two public theorems are `size` and `mono_box`. (xii)
  not checked by either: the Lean proofs beyond reading.
- **Must not state**: that it bounds the record's F̂ or f̂; that the cancellation on parents is proved by this
  entry (it is its hypothesis; C4.88 proves the sample form for the Lean difference test); (6), its weights, the
  translation average, the high modes, (5) or (1) in Lean; a bound with content at a reachable size of the
  record's range; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.88 (above C4.87): Conjecture 4, the cancellation on parents for the difference of a digit test and its parent average, and a prepared test for C4.37 §3, in Lean: for complex φ with |φ| ≤ 1 on [0, 1)², constant on the half-open squares of side 1/(P·b), and f = φ minus the equal-weight mean of its b² child values on each half-open parent of side 1/P (zero off the square): |f| ≤ 2, f keeps the cells, on every mesh P·b·r each child holds exactly r² nodes, so the node values of f sum to zero on every parent, and the node mean of |f|² is at most one; with P = b^(m−1) and r = 2D + 1 (b ≥ 2, m, D ≥ 1) the coefficients a(k) of C4.86 for this f satisfy a(0, 0) = 0, Σ_{|k|∞≤D}|a|² ≤ 1 and Σ_{|k|∞≤b^(m/3)}|a|² ≤ 16π²·b^(2−4m/3); under the hypotheses of `equation_two` the last bound is at most 16π²·b^(−10γi), together with the sup, Lipschitz and smoothing bounds of C4.85 for the same F. Given C4.86 and C4.87 (and C4.85 for three conclusions). The Lean f is the record's φ − Πφ on paper; for the finite construction, NOT the record's F̂. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 306 (`contrib/lumen/digit-centering/`: NOTES.md, six Lean modules `DCAddress`,
  `DCResidual`, `DCNodes`, `DCVariance`, `DCMesh`, `DCRecord`, two scripts), merged `54c69c92` on 2026-12-31, for
  claim 305 (target B step (3)); checks `contrib-checks/pr306/CHECK-A.md` (250 lines), `CHECK-B.md`
  (227) (files `A/`, `B/`); compile `contrib-checks/compile-2026-12-31b/REPORT.md`. 22 public
  theorems, namespace `Lumen.DigitCenter`, all on the three standard axioms (`nested` on one of them); no `sorry`.
  It imports `PCScale` of C4.87 (imported, not copied).
- **Statement** (the compile report's section on 306, "In ordinary mathematics"): `address`, `UnitTest`, `child`,
  `average`, `residual`, `differenceTest`, `address_mem`, `coarsen`, `floor_at`, `address_at`, `small`, `flat`,
  `repeat_value`, `sample`, `parent_sum`, `centered`, `variance`, `variance_bound`, `input_one`, `prepare`,
  `spectral`, `split_gap`, `prepared_test`, as printed there, with every hypothesis as printed (`prepared_test`:
  the eight hypotheses of `equation_two`, any ξ, `UnitTest φ`, `Flat (b^m) φ` with m = ⌊ci⌋; its seven
  conclusions for F = poly D a, a = `coeff` of C4.86 for `differenceTest b m φ` on the mesh (2D + 1)b^m,
  D = ⌈b^(m+γi)⌉: F is the node sum of C4.85; |F| ≤ 2; the Lipschitz bound 8πD; a(0, 0) = 0; Σ_{|k|∞≤D}|a|² ≤ 1;
  Σ_{|k|∞≤⌊b^(m/3)⌋}|a|² ≤ 16π²·b^(−10γi); |test(F) − test(f)| ≤ (64 + 36π²)·b^(−γi/2) for every multiplier of
  modulus at most one).
- **What it stands beside**: the first and the fifth paragraph of C4.37 §3. **The hinge (both referees): is
  `differenceTest` the record's f = φ − Πφ?** The record's Πφ is the area average of φ over the parent; the Lean
  `average` is the equal-weight mean of the b² values of φ at the lower corners of the children. For every φ the
  statements admit (constant on the half-open children, each lower corner inside its child) the two are the same
  function on [0, 1)²: **on paper; no Lean statement uses or needs it** (no integral occurs anywhere in the pull
  request; A checked the equality exactly on every parent of 39 tables). The Lean f is zero off the square; no
  statement evaluates it there. "f has mean zero on each parent" (an integral in the record) is in Lean only in
  the SAMPLE form `centered`, on the meshes P·(b·r) (multiples of P·b), which is exactly the hypothesis `Centered`
  of C4.87. The seven conclusions of `prepared_test` (A's table): 1 beside "Convolve f … writing the result as F"
  for the finite F, with its polynomial form (`as_poly` of C4.86); 2 beside "‖F‖∞ ≤ 2" and 3 beside "‖∇F‖∞ ≪ D"
  (C4.85); 4 the case k = 0 of the fifth paragraph; 5 beside "Use Σ|F̂|² ≤ 4" with the constant one; 6 beside "the
  total contribution of these modes is O(b^(2−2m/3))", explicit and with a smaller exponent; 7 beside "the change
  in the expectation is O(b^(−γi/2))" (C4.85, through C4.82). The multiplier G is any sequence of modulus at most
  one (wider than the record's). **It prepares the rest of §3; it is not (5).** The individual coefficient bound
  is not among the conclusions (it is `individual` of C4.87, used here only at k = 0). It replaces no sentence of
  the record.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: all 22 theorems proved as stated, `spectral` **given C4.86** (`energy`) **and C4.87**
  (`low_energy`, `individual`, `radius_scale`), `prepared_test` given these, `as_poly` of C4.86 and
  `product_smoothing` of C4.85 (and through it `fine` of C4.82 and C4.84) (A, by reading every line and
  re-deriving each step, with exact checks; B, from its own derivation written first and its own program, exact rationals and Gaussian rationals, the spectral side at 60 digits); no error, no gap, no counterexample, no
  hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **addresses**:
  ⌊P·(i + r·v)/(P·r)⌋ = v for 0 ≤ i < r (A: 2,352 exact cases); the parent of a fine address by integer division,
  ⌊Pb·x⌋ div b = ⌊Px⌋ for every real x (A: 9,680 rationals, negative ones included); a node on a cell edge
  belongs to the cell above or to the right (half-open floors). (ii) **size and flatness**: |f| ≤ 2; `flat`: f
  keeps the cell condition `Flat (P·b)`: this is the sentence "Πφ keeps the cell condition" that the entry C4.85
  recorded as written by a referee and not in Lean: **it is now in Lean**. (iii) **multiplicities and
  cancellation**: on the mesh P·b·r the node r(bu + a) + j lies in child a of parent u and carries the child value
  minus the parent mean; each child holds exactly r² nodes; every parent sum is zero (A: 152 aligned cases,
  151,710 nodes, b = 1 to 4, m = 1 to 3, r in {1, 2, 3, 5}, complex rational tables, 378 parents with non-real
  means; all exact). **The unaligned mesh** (both the notes and A): b = 2, one parent, values 1 and −1 on the
  halves: the node mean is 1/3 on the 3-mesh; it is excluded because the statements are made only on meshes
  P·(b·r). (iv) **variance**: Σ_a|v_a − M|² + b²|M|² = Σ_a|v_a|² for complex values; the node mean square is at
  most one for all P, b, r (not the 4 that |f| ≤ 2 gives), with equality exactly when every child value has
  modulus one and every parent mean is zero (A: 24 balanced cases with equality, never above one). (v)
  **`spectral`**: a(0, 0) = 0 from `individual` of C4.87 at k = 0; the total at most the input, at most one;
  **16π² = (4π)²·1**: `low_energy` of C4.87 with input ≤ 1 where C4.87's `digit_weighted` has 64π² = (8π)² from
  |f| ≤ 2 (the factor four is saved by the variance bound); the box is exactly |k|∞ ≤ b^(m/3), closed, whether or
  not b^m is a cube. A's own control: 57 cases (b ≤ 8, m ≤ 4, D ≤ 2), node values exact, characters at 60 digits:
  largest low sum 8.4·10^(−4) of the bound; at those sizes the bound exceeds one (a check of the statements, not
  of the constant). (vi) **`split_gap` and the room**: γi ≥ 100, ci > 100γi and ci < m + 1 give m > 100γi − 1 ≥
  9,999, and 2 − 4m/3 < (10 − 400γi)/3 ≤ −10γi; the hypotheses give about −133.3γi, so the stated −10γi keeps a
  thirteenth of the exponent available (A). **What §3 needs of the low modes**: a low sum O(b^(−γi)) before the
  square root of (5); 16π²·b^(−10γi) is enough at every admissible point, and the record's own O(b^(2−2m/3))
  would be enough there too (A): the smaller exponent of C4.87 is not needed by §3. (vii) **hypotheses stronger
  than needed** (A; room): 0 < c is implied; i ≤ d, d ≤ b/10 and the bound on N serve only conclusion 7;
  conclusions 1, 4, 5 need only b ≥ 2, m, D ≥ 1, `UnitTest`, `Flat`; conclusion 6 also γi ≥ 100 and 100γ < c (the
  1 − 4c part is unused); conclusions 2 and 3 only C4.85's generic `sup_bound` and `lipschitz`; `input_one` uses
  `UnitTest` only at the child corners. `Flat (P·b)` is necessary for the cancellation. (viii) **size and
  content**: the generic statements through `input_one` and `prepare` hold for all P, b, r ≥ 1; `spectral` for
  b ≥ 2, m, D ≥ 1, its low bound below its own total bound 1 only when b^(4m/3−2) > 16π² (from m = 7 at b = 2,
  m = 5 at b = 3 and 4, m = 4 for 5 ≤ b ≤ 12, m = 3 for 13 ≤ b ≤ 1984, m = 2 from b = 1985; never at m = 1);
  **`prepared_test` begins at b ≥ 500,010, i ≥ 50,001**, where conclusion 6 is at most about 10^(−5696.8) and
  conclusion 7 at most about 10^(−282.3) (A): content at every admissible point and **none at a reachable size**.
  (ix) **the contributed controls** (`check.py`, read, not run): A re-derived its counts by hand (64 cases, 46,800
  nodes, 4,800 fine corners, 16 balanced cases with input one, 32 spectral cases, the unaligned mean 1/3) and
  reproduced them in kind with its own tables. (x) **all rules of claim 305 met**; no stop condition triggered:
  equal multiplicity on the claimed mesh, cancellation on every parent, complex data, no mesh factor, no equality
  of a discrete mean with an integral required. (xi) **dependence**: of C4.86 the definition `coeff` and the
  theorems `as_poly` (in `prepared_test`), `energy` (in `spectral`); of C4.87 the definitions `combine`,
  `Centered`, `input`, `low`, `radius`, the elementary `group`, `size`, and `low_energy`, `individual` (at k = 0
  only), `radius_scale`; of C4.85 `Small`, `InSquare`, `Flat`, `smooth`, `test`, `node_in`, `product_smoothing`;
  of C4.84 `meshSize`, `compatible`; of C4.80 `splitIndex`, `split_upper`, `cutoff`, `level`; definitions only of
  C4.81, C4.78, C4.76 and C4.82 (whose `fine` enters through `product_smoothing`). Without C4.86 (and so without
  C4.87's theorems): the 20 theorems other than `spectral` and `prepared_test` stand; without C4.82: conclusion 7
  falls, 2 and 3 survive through C4.85's generic statements. (xii) **B's own checks**: the addresses on 5,460 node and offset identities and the coarsening on 13,575 rationals
  (4,500 with a negative floor); 54 tables: on aligned meshes 756 parents, every parent sum exactly zero, every
  child met exactly r² times; the largest |f| matches the sharp value 2 − 2/b² (room in the bound 2);
  **unaligned meshes**: 810 cases, the parent sum nonzero in 675, the 135 others exactly the constant tables;
  equality (mean square exactly 1) on five tables with |φ| = 1 and every parent mean zero, the converse proved on
  paper; the spectral statements on 33 cases at 60 digits (error below 10^(−50)). **The best constant** (B): for
  fixed sizes the largest low sum/input over all centred cell-constant f is the top eigenvalue of a small
  Hermitian matrix; attained witnesses by power iteration (one cross-checked against a direct transform to
  8·10^(−27)): largest low sum/((T/P)²·input) 4.612 (P = 64, b = 2, D = 60, T = 1) against 16π² ≈ 157.9; in the
  record's form at (b, m, D) = (2, 7, 25) and (3, 5, 30) the bound of `spectral` (0.979 and 0.937) is below the
  total 1 and holds (attained low sums 0.00440 and 0.00294): **the generic statement has content at these small
  sizes**. `split_gap` on 585 exact parameter cases (least room 123.30·γi; it holds also at the excluded edge
  100γ = min(c, 1 − 4c)). **Mutants** (B): the average at the children's upper corners (20 of 20 tables), cells
  closed on the right (6 of 6), the mesh P·b·r + 1 (8 of 8), unequal child multiplicities (3 of 3), |φ| ≤ 2
  (|f|² = 9, mean square 320/81), φ not constant on the cells (3 of 3), the variance identity with M² for |M|²
  (6 of 6 complex parents), centring by the global mean only (3 of 3), a constant below 4.612 for 16π²,
  `split_gap` with i below ⌈100/γ⌉ (117 of 117): each fails where it must; the average at the children's centres
  (the same function) and P = b^m in place of b^(m−1) in `spectral` (it held on every case tried, b up to 7: B's
  cases do not show the exponent 2 − 4m/3 to be sharp) cannot fail: room. B's point (g) writes the weaker
  "m > 100γi − 1 ≥ 99"; the figure is A's 9,999 (from γi ≥ 100); nothing depends on it. B also re-derived the
  counts of the contributed controls by hand and reproduced the unaligned mean 1/3; `prepare` asks 2 ≤ b where
  1 ≤ b suffices (room). (xiii) not checked by either:
  the Lean proofs beyond reading; C4.86 and C4.87 themselves (taken as given by these two referees; they are
  recorded in this round on their own reports).
- **Must not state**: that the Lean difference test is the record's f in Lean (on paper); the integral form of
  "mean zero on each parent"; any identification of a sampled mean or sampled coefficient with an integral; that
  F is the record's convolution; the individual coefficient bound as part of `prepared_test`; the translation
  step, the square as a test, the freezing, (6), the high modes, (5), (1); that a bound has content at a
  reachable size; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.89 (above C4.88): Conjecture 4, the translation average of C4.37 §3 for a trigonometric polynomial, its square and display (4) at arbitrary frozen times, in Lean: for F = Σ_{|k|∞≤D} a_k·e(k·z), real β, t and an integer H ≥ 1, the average A(t, z) = H^(−1)·Σ_{h<H} F(z + hβ(2t, 3t²)) has the coefficients a_k·p_k(t), p_k(t) = H^(−1)·Σ_{h<H} e(hβ(2k₁t + 3k₂t²)); |A(t, ·)|² is a trigonometric polynomial of degree at most 2D whose mean (defined by Riemann sums, and exactly on every grid of order q > 2D) is Σ_k |a_k|²·|p_k(t)|²; and for |F| ≤ 2 with D = ⌈b^(m+γi)⌉ under the hypotheses of `equation_two`, display (4) applied to |A(τ_s, ·)|²/4 with ANY reals τ_s, one per interval, gives |E_t |A(τ_{J(t)}, z(t))|² − Σ_J Pr(J)·Σ_k |a_k|²·|p_k(τ_J)|²| ≤ 4·b^(−5γi). The last statement given C4.81. NOT the freezing step. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 308 (`contrib/lumen/translation-square/`: NOTES.md, five Lean modules `TSPhase`,
  `TSSquare`, `TSMean`, `TSUnit`, `TSFrozen`, two scripts), merged `82e1d2b4` on 2026-12-31, for claim 307
  (target B step (3)); checks `contrib-checks/pr308/CHECK-A.md` (187 lines), `CHECK-B.md` (226) (files `A/`,
  `B/`); compile `contrib-checks/compile-2026-12-31b/REPORT.md`. 22 public theorems, namespace `Lumen.Translate`,
  all on the three standard axioms; no `sorry`. It imports `PSGrid` of C4.85 (imported, not copied; of C4.85 only
  the definition `Small` is used). The 18-line example at the end of its notes is not a module of the pull
  request; it compiles (`Example308.lean` in the compile folder) and rests on C4.88.
- **Statement** (the compile report's section on 308, "In ordinary mathematics"): `move`, `meanShift`, `slope`,
  `pulse`, `shifted`, `squareCoeff`, `diagonal`, `powerTest`, `unitCoeff`, `phase`, `expansion`, `mean_bound`,
  `pulse_bound`, `small`, `gap_mem`, `cross`, `pair_sum`, `square_poly`, `square_zero`, `power_poly`, `power_dc`,
  `torus_mean`, `grid_mean`, `unit_poly`, `unit_mean`, `power_norm`, `unit_family`, `diagonal_bound`,
  `observed_quarter`, `target_quarter`, `frozen`, as printed there, with every hypothesis as printed (the
  identities: none; `grid_mean`: 2D < q; `mean_bound`, `pulse_bound`, `small`, `unit_family`, `diagonal_bound`:
  0 < H, with `Small` for `small` and `unit_family`; `frozen`: the eight hypotheses of `equation_two`, 0 < H,
  `Small (poly (cutoff b i c γ) a)`, then all real β, ξ and every τ : ℕ → ℝ).
- **What it stands beside** (both referees): the third and fourth paragraphs of C4.37 §3 and display (6).
  `meanShift` is the record's A(t, z) = H^(−1)Σ_{h<H}F(z + hβP′(t)), P′ = (2t, 3t²), with the record's + sign and
  normalisation, for ANY real β and any H (the record's H = ⌊b^(−γi)/β⌋ and β = R_*/N are not imposed), and for a
  generic polynomial F bounded by two, **not the record's convolution**. `power_poly`, `small` with `power_norm`,
  and `unit_family` beside "a polynomial test in z of degree at most 2D and norm at most four" (the square taken
  after the average). `torus_mean` (and `grid_mean`) beside the inner integral of display (6) for fixed t, with
  F̂(k) = a_k; the mean is the Riemann-sum mean of C4.81, its equality with the integral is on paper; the outer
  average over t is not here. `frozen` beside "Apply (4)". **What `frozen` is**: display (4) of C4.81 for the
  family g_s = |A(τ_s, ·)|²/4, one polynomial per cell, rescaled by four, the target with the actual sample
  shares. **What it is not**: τ_s is any real, not required to lie in or near J_s, so the statement carries no
  information about freezing; its observed side has A(τ_{J(t)}, z(t)), not A(t, z(t)). It replaces no sentence of
  the record.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: all 22 theorems proved as stated, `frozen` **given C4.81** (`equation_four`, with exactly
  the hypotheses of `equation_two` and `Bounded (cells) (2·cutoff)`) and through it C4.80 (A, by reading every
  line and re-deriving each step, with exact cyclotomic checks; B, from its own derivation written first, which
  agrees on every point, and its own programs, exact in the cyclotomic integers and at 80 digits); no error, no
  gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the phase**:
  k·(z + hβ(2t, 3t²)) = k·z + hβ(2k₁t + 3k₂t²), sign +; at H = 0 Lean's division gives A = 0 and both sides of
  every identity are 0; at an exact resonance p_k = 1. (ii) **the square**: |A|² = Σ over ALL ordered pairs (u, v)
  of the box of c_u·conj(c_v)·e((u − v)·z), grouped by ℓ = u − v in the box |ℓ|∞ ≤ 2D (attained at the corners,
  so 2D − 1 fails); the zero difference is the diagonal Σ|a_k|²|p_k|². (iii) **the grid mean**: exact for every
  coefficient choice exactly when q > 2D (`parseval` of C4.81 applied to A, degree D); **the alias at q = 2D**
  (both, exact): modes ±(2, 0) with unit coefficients, H = 1: the order-4 grid gives 4, the diagonal is 2, the
  order-5 grid gives 2. (iv) **the constant 4** of `frozen` is sup|A|² = 2²: |A|²/4 ≤ 1 is the `Bounded`
  hypothesis of (4), and it is attained (B: F = 2e(z₁) at a resonance, exactly 1): no room in the four; the degree
  required by `equation_four` is 2·cutoff, exactly what `unit_family` gives at D = cutoff. (v) **exact checks**:
  A: 144 cases in Q(ζ_n), n ≤ 360 (D = 0, 1, 2; H = 1, 2, 3, 5; six pairs (β, t) with β = 0 and a resonance; four
  points with negative coordinates and outside the unit square), 0 failures; B: 315 configurations (D = 0 to 2;
  H = 0, 1, 2, 3, 5; negative t, t outside I, β = 0, negative β; grids of orders 2D to 2D + 3 and four points off
  the grid), **64,267 exact checks, 0 failures**, 2,632 of them exact resonances, 945 grid means with q > 2D; at
  80 digits with irrational β and t, D up to 3, H up to 6: 936 comparisons, largest residual 1.3·10^(−76). (vi)
  **`frozen` cannot be tested at its sizes**; tested instead (B): the generic identity behind it for the family
  |A(τ_s, ·)|²/4 on 20 small grids (7 with unequal cell counts), τ_s arbitrary rationals (negative, outside I,
  not in their cell), 120 families: the identity to 4.8·10^(−80), |observed − target|² at most the mass in 120 of
  120 (largest ratio 0.0025). (vii) **mutants** (B; A the minus sign and the conjugation): the square before the
  average (fails at 1,848 of 4,620 points; the notes' unit wave with a half-period step gives 0 against 1), the
  conjugate on the other factor (3,218 of 4,620), q = 2D (119 of 245 exact cases, 24 of 24 random cases at 80
  digits), the degree box 2D − 1 (3,277 of 4,340), P′ replaced by (2t, 3t) (1,785 of 4,620), 1/H² for 1/H (3,415
  of 3,465), the opposite phase sign (1,563 of 4,620), the 1/4 dropped, `Small` with bound 3: each fails where it
  must; **equal weights 1/M in the target** change the target (by up to 0.0385 in 32 families) but cannot fail
  the inequality at the sizes reached: room, not a pass (its error is the record's own O(1/(Nw)) for replacing
  Pr(J) by w/|I|). (viii) **hypotheses stronger than needed** (room): 0 < H in `pulse_bound`, `small`,
  `unit_family`, `diagonal_bound`, `frozen` (at H = 0 every conclusion holds trivially; only `mean_bound` with a
  negative bound needs it; B: the compile report's remark that the bounds need H > 0 overstates this); through
  `equation_four`, `frozen` carries the unused hypotheses recorded at C4.80; q > 2D in `grid_mean` is sharp. (ix)
  **the record's choices meet the hypotheses** (B, from §1 and §3; not in Lean): H = ⌊b^(−γi)/β⌋ ≥ 1 from
  β ≤ b^(−5γi); |F| ≤ 2; a point of each J is one admissible τ_s. (x) **size and content**: the generic
  statements need no size (any D ≥ 0, any H, any real β and t, q > 2D); the range of `frozen` begins at
  b ≥ 500,010, i ≥ 50,001: its bound 4·b^(−5γi) ≤ 4·b^(−500) is below the trivial 4 at every admissible size and
  **there is no content at a reachable size**. (xi) **the optional example** (both): it applies `frozen` to
  a = `coeff (meshSize b m D) D (differenceTest b m φ)` of C4.88, using the second conjunct of `prepared_test`
  (`Small`); what it adds: only that the digit polynomial of C4.88 meets the hypothesis `Small` of `frozen`;
  nothing on freezing. (xii) **the rules of claim 307** (both): all met, with two qualifications: the grid check
  of the contributed controls is at the minimal order 2D + 1 only (A; B's own grids go to 2D + 3), and
  "applicability to the polynomial of 306" is met only through the optional example. (xiii) **the contributed
  controls**: 72 cases × 10 comparisons = 720 re-derived by both; the four controls (cancellation 0 and 3, the
  conjugation 4 against 0, the alias 4 and 2, the half period) reproduced exactly; its double-precision residual
  not reproduced number by number. (xiv) **dependence**: of C4.81 `character`, `poly`, `coords`, `quadrature`,
  `torusMean`, `observed`, `target`, `Bounded`, `mean_poly`, `parseval` (L = D, 2D < q), `equation_four`; of C4.80
  the definitions `cutoff`, `cells`, `width`, `level` (its `equation_two` only inside `equation_four`); of C4.85
  the definition `Small` only; of C4.74 `block`, `cross`; of C4.72 `wave`, `wave_add`, `unit_wave`; of C4.78
  `box`, `mem_box`, `height`; nothing of C4.82 to C4.84 and nothing of C4.86 to C4.88 in the modules. If
  `equation_four` were withdrawn only `frozen` would fall. (xv) not checked by either: the Lean proofs beyond
  reading; anything at the record's sizes.
- **Must not state**: the freezing step, its cost, the unfreezing, the replacement of Pr(J) by w/|I|, the
  integral over t of display (6), display (6) as an integral in Lean, the first Cauchy–Schwarz step, the
  translation of the sample; the estimates below (6); anything about the record's convolution F; (5), (1), the
  transfer estimate, a threshold; that a bound has content at a reachable size; anything on conjecture 4 beyond
  "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.85**: of the list "what the later steps of §3 need of F and is not proved here", the polynomial form
  and periodicity of F, its coefficients (triangular factors times the sampled coefficients of the node values)
  and the energy bound are in Lean (C4.86), the low-frequency bound for those coefficients under cancellation on
  parents (C4.87), and that cancellation for the difference test together with "Πφ keeps the cell condition"
  (C4.88); the translation average, the Taylor step and identity (6) for this F are not.
- At **C4.81**: its `parseval` on the parent grid is the Bessel step of C4.87 and the grid mean of C4.89; its
  `equation_four` applied to |A(τ_s, ·)|²/4 is `frozen` of C4.89.
- At **C4.37**: for the finite smoothing construction of C4.84 and C4.85 (not its convolution) four further
  parts of its §3 are in Lean: the Fourier form with sampled coefficients and the bound Σ|c|² ≤ 4 (C4.86), the
  low-frequency estimate of the fifth paragraph with the total 64π²·b^(2−4m/3) under a cancellation hypothesis
  (C4.87), that cancellation for the difference of a digit test and its parent average (C4.88), and, for any
  trigonometric polynomial bounded by two, the translation average, its square as a test of degree 2D with its
  mean, and display (4) at arbitrary frozen times (C4.89; not the freezing step); the cost of freezing is claimed
  (issue 309); the first Cauchy–Schwarz step, the unfreezing, the translation of the sample, the high modes, (6),
  (5), (1), the identification of the Riemann-sum mean with the normalised integral and the thresholds are not in
  Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), §2 of C4.37 and the cost of the stability
  requirement of §4 are in Lean (C4.72 to C4.83), and for §3 a finite alternative construction with its Fourier
  form, its low-frequency estimate and the translation average (C4.84 to C4.89); the estimate itself is not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at about 11:50 UTC on 2026-12-31: read it fresh): the stamp;
  **1(e)** begins "Claimed: issue 309 (the cost of freezing the time argument in the translation average of C4.37
  §3 and the reduction to display (6) on the sample, in Lean; part of step (3) of target B). Under check:
  nothing. In work here: nothing." (the sentence "Under check: pull requests 302, 304, 306 and 308 (… claims 301,
  303, 305 and 307)." goes); "Pull requests 46 to 308 are checked and recorded"; "every claim up to issue 307
  was delivered and is closed". The list of contributed results gets four bullets in the form of the last ones
  (C4.86: `contrib/lumen/smoother-spectrum/`; C4.87: `contrib/lumen/parent-cancellation/`; C4.88:
  `contrib/lumen/digit-centering/`; C4.89: `contrib/lumen/translation-square/`), each with its dependence, its
  limits from (a) to (e) above (for C4.86: the finite node sum with sampled coefficients, not the record's F̂; no
  limit of range; for C4.87: the cancellation is its hypothesis; given C4.86 and C4.81; no limit of range, the
  record's own range beyond any computation; for C4.88: the Lean difference test is the record's f on paper; the
  range of `prepared_test` as C4.82; for C4.89: any polynomial bounded by two, not the record's convolution;
  `frozen` is display (4) at arbitrary frozen times and not the freezing step; the range of `frozen` as C4.82)
  and "conjecture 4 is decided by nothing here"; in the C4.85 bullet the words "(under check, pull request 302)"
  become "(the polynomial form, the coefficients and the energy bound are C4.86)", keeping the rest of that
  bullet true (the translation average and (6) for this F are still not proved).
  **Target B, in place** (its length as now, at most six lines more): "fourteen entries on C4.37 (C4.72 to
  C4.85)" becomes "eighteen entries on C4.37 (C4.72 to C4.89)" in every place the count stands (target B, item 1
  of the numbered list, the two long sentences on (Q), and wherever else you find it; the twenty-two steps of
  C4.36 are unchanged). "Left, in order", step (3), in place of the present text from "besides, for the first
  step of §3, a finite smoothing construction" to "and its thresholds;": besides, for §3, a finite smoothing
  construction that is not the record's convolution: Fejér weights on a grid of nodes (C4.84), their product with
  a sup bound, a Lipschitz bound and the change of the weighted grid mean (C4.85, given C4.82 and C4.84), its
  Fourier form with sampled coefficients and its energy bound (C4.86), the low-frequency estimate of the fifth
  paragraph under cancellation on every parent square (C4.87, given C4.86), that cancellation and a prepared test
  for the difference of a digit test and its parent average (C4.88, given C4.85 to C4.87), and, for any
  trigonometric polynomial bounded by two, the translation average, its square as a polynomial test with its
  mean, and display (4) applied to it at arbitrary frozen times (C4.89, given C4.81; not the freezing step);
  claimed: the cost of freezing the time argument and the reduction to display (6) on the sample (issue 309);
  **open and unclaimed, in the order of §3** (check each item against the text of §3 as you write it, and word
  it from the "must not state" lists of the four entries, no more): the translation of the sample with its end
  loss and its Taylor error (third paragraph), the first Cauchy–Schwarz step, the unfreezing and the replacement
  of Pr(J) by w/|I| (fourth paragraph), the high-mode estimate (sixth paragraph), the assembly of display (6) and
  of (5); then (1) of C4.37; also open: the identification of the Riemann-sum mean with the normalised integral
  (written in the notes, not in Lean) and the thresholds. The rest of target B (the assembly, the constants,
  "Conjecture 4 is decided by nothing here") stays. Targets A, B and C stay at the top of section 2, in that
  order. Search for every other sentence that says the Fourier representation, the low-frequency estimate, the
  parent cancellation or the translation average is open, claimed or under check, and make it true in place.
- `PUBLIC/README.md`: the conjecture-4 section, in the two places that count what is in Lean of C4.37:
  "fourteen entries on C4.37, C4.72 to C4.85" becomes "eighteen entries on C4.37, C4.72 to C4.89"; nothing is
  added to the parenthesis of the first place (the four entries are about a construction that is not a step of
  the record); clauses only; "Last update" by `date -u`; row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line `"contrib-checks/pr302/",
  "contrib-checks/pr304/", "contrib-checks/pr306/", "contrib-checks/pr308/",` (keep the comment line); the IDs
  C4.86, C4.87, C4.88, C4.89. Nothing else. (`contrib-checks/compile-2026-12-31b/` is not excluded by anything:
  it goes out with this publish.)
- LEDGER (`| DAN12 |` row: last clause true: issue 309 claimed and open, nothing under check, nothing in work
  here; of step (3) of target B §2 of C4.37 and the cost of the stability requirement of §4 in Lean, for §3 a
  finite alternative construction with its Fourier form, its low-frequency estimate, the parent cancellation and
  the translation average in Lean, the freezing step, (6), (5), (1) and the thresholds not), JOURNAL (one bullet,
  dated and timed by `date -u`, under the head entry "2026-12-31: daily cycle 52", after the bullets already
  there; no new head entry), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words for the four entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text" (for C4.86: "statements audited twice"), and in each the sentence that the
  object is not the record's convolution. Every sentence on C4.87 says "given C4.86 and C4.81" wherever a
  dependence is stated and calls the cancellation a hypothesis; every sentence on C4.88's `spectral` and
  `prepared_test` says "given C4.86 and C4.87" (and, for the sup, Lipschitz and smoothing conclusions, "given
  C4.85"); every sentence on C4.89's `frozen` says "given C4.81" and "not the freezing step". No sentence says
  that the transfer estimate, (1), (5), display (6), the freezing step, the high-mode estimate, a bound for the
  record's F̂ or f̂, or a threshold is in Lean, that the mean of (4) or of (6) is an integral in Lean, that the
  Lean difference test is the record's f in Lean (it is on paper), or that a bound has content at a reachable
  size of the record's range. No sentence says that the chain, Theorem TZ, (X), (b), (Q) or the transfer is in
  Lean. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here only".
- Lean's letters, once in each entry: in C4.86 q is the number of nodes per axis (the record has none), D the
  record's D, `tent` the triangular factor (D − |n|)₊/D, `sampled` the discrete coefficient of the node values
  (factor q^(−2), conjugate character), `coeff` their product, r the order of a second grid. In C4.87 P is the
  number of parents per axis (b^(m−1) at the end), L the number of nodes per parent per axis (the mesh is PL), T
  the frequency radius (⌊b^(m/3)⌋ at the end), `Centered` the hypothesis, `input` the node mean square, `low` the
  low sum, `hat` the coefficients on the parent grid at one offset, w the weights (those of display (6) are not
  defined here). In C4.88 φ is the record's φ on [0, 1)², `average` the equal-weight mean of the b² child values
  (the record's Πφ on paper), `residual` and `differenceTest` the Lean f, r the number of nodes per child per
  axis, a the coefficients `coeff` of C4.86 for that f, G the multiplier. In C4.89 F is any trigonometric
  polynomial with |F| ≤ 2 (not the record's F), H the number of translates, β the step (the record's R_*/N),
  `slope` 2k₁t + 3k₂t², `pulse` p_k(t), `diagonal` Σ|a_k|²|p_k|², `powerTest` |A|², τ_s any reals (the record
  freezes t at a point of J_s), M the number of cells and w their width.
- Before-copies in `RECORDER-SCRATCH/before-2026-12-31/` with the suffix `.r183`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
