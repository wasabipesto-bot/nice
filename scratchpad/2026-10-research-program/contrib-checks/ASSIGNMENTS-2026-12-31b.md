# Assignments, 2026-12-31, second batch (pull requests 302, 304, 306 and 308; merged 11:43 UTC on 2026-12-31, public repository at `82e1d2b4`; written 11:48 UTC on 2026-12-31)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to five other referees share the M4 in this batch: the busy count decides, not
this sentence. The compile report of this batch is `contrib-checks/compile-2026-12-31b/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 302 | `smoother-spectrum` | `NOTES.md` (128), five Lean modules (269 lines: `SSPairs` 55, `SSLine` 45, `SSTensor` 48, `SSFormula` 55, `SSBounds` 66), `check.py` (88), `reproduce.sh` (81) | `contrib-checks/pr302/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr302-a/`, `-b/` |
| 304 | `parent-cancellation` | `NOTES.md` (144), six Lean modules (366 lines: `PCGrid` 53, `PCBessel` 53, `PCDecompose` 47, `PCPhase` 45, `PCSum` 76, `PCScale` 92), `check.py` (130), `reproduce.sh` (78) | `contrib-checks/pr304/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr304-a/`, `-b/` |
| 306 | `digit-centering` | `NOTES.md` (161), six Lean modules (315 lines: `DCAddress` 52, `DCResidual` 50, `DCNodes` 55, `DCVariance` 47, `DCMesh` 56, `DCRecord` 55), `check.py` (110), `reproduce.sh` (83) | `contrib-checks/pr306/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr306-a/`, `-b/` |
| 308 | `translation-square` | `NOTES.md` (161), five Lean modules (256 lines: `TSPhase` 54, `TSSquare` 57, `TSMean` 56, `TSUnit` 43, `TSFrozen` 46), `check.py` (84), `reproduce.sh` (67) | `contrib-checks/pr308/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr308-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-30c.md` (its lines 21 to 77,
with the nine common questions at its end), the same section of `contrib-checks/ASSIGNMENTS-2026-12-30d.md`
(C4.74 to C4.77), of `contrib-checks/ASSIGNMENTS-2026-12-30e.md` (C4.78, C4.79) and of
`contrib-checks/ASSIGNMENTS-2026-12-31.md` (C4.80, C4.81, the range, the common objects) are in force: the nine
questions are answered by both referees for every pull request, each in a section of its own. Recorded since
(entries in `EXPERIMENTS.md`, each refereed twice and compiled here; every referee of this batch reads the entries
C4.81 to C4.85 and the sections of `contrib-checks/compile-2026-12-30e/REPORT.md` and
`contrib-checks/compile-2026-12-31/REPORT.md` that print the statements, before the Lean of this batch):

- **C4.82** (pull request 294, `contrib/lumen/boundary-strips/`, namespace `Lumen.Strips`): `closeTo`,
  `boundary`, `points`, `probability`; `fine`, `coarse`: the two strip estimates of §2.4 with the constant 9π²,
  given C4.81.
- **C4.83** (pull request 296, `stable-endpoint`): the cost of the stability requirement of §4 after division by
  p_d, given C4.82. Not used in this batch.
- **C4.84** (pull request 298, `contrib/lumen/finite-smoothing/`, namespace `Lumen.Smoothing`):
  `weight q D x j` = `kernel D (x − j/q)`/q with the `kernel` and `block` of C4.74; nonnegative; mass one for
  0 < D ≤ q; ℓ¹ translation bound 4πD|x − y|; tail 8/(Dρ); `meshSize b m D` = (2D + 1)b^m; `compatible`.
- **C4.85** (pull request 300, `contrib/lumen/product-smoothing/`, namespace `Lumen.ProductTest`):
  `tensor`, `smooth q D f z` = Σ over the q² nodes of tensor·f(node); `Small f` (|f| ≤ 2 everywhere),
  `InSquare`, `Flat B f`, `test W Z G f`; `positive`, `mass`, `weighted_cs`, `sup_bound`, `lipschitz`,
  `grid_error`, `record_error`, `product_smoothing`: |F| ≤ 2, Lipschitz 8πD, and the change of the weighted
  mean at most (64 + 36π²)·b^(−γi/2), given C4.82 and C4.84. **The smoothed function of C4.85 is a sum over nodes
  and NOT the record's convolution.**

**The range of every end statement that names the record's parameters begins at b ≥ 500,010 and i ≥ 50,001**
(forced by 100γ < min(c, 1 − 4c) and ⌈100/γ⌉ ≤ i ≤ d ≤ b/10): no content at a reachable size. In this batch that
concerns `prepared_test` (306) and `frozen` (308): say so, with the smallest sizes. The statements of 302 and 304
and the generic statements of 306 and 308 name no record parameter: say for each from which sizes it holds, and
from which sizes its bound is below the trivial one.

**None of this is the transfer estimate.** After C4.85 the record says of C4.37: in Lean, each under displayed
finite hypotheses, are steps of §2.2 and §2.3, display (2), display (4) for polynomial tests, the two strip
estimates of §2.4 and the cost of the stability requirement of §4 after division by p_d; besides, a finite
smoothing construction that is not the record's convolution, with the three estimates of the first two
paragraphs of §3 for it. Written and NOT in Lean: (1), (5), the rest of §3 for either construction, the
identification of the Riemann-sum mean with the integral, and every threshold. This batch is offered for parts of
"the rest of §3" for the finite construction: the Fourier form of the smoothed function (302), the low-frequency
estimate below display (6) under a hypothesis of cancellation (304), that hypothesis for the difference of a digit
test and its parent average (306), and the translation average, its square and the application of (4) to it (308).

**The four pull requests of this batch are merged and NOT refereed and NOT recorded.** 302 imports `PSGrid` of
C4.85 (and through it C4.72 to C4.84). 304 imports `SSBounds` of 302. 306 imports `PCScale` of 304 (and through
it 302). 308 imports `PSGrid` of C4.85 only: it uses nothing of 302, 304 or 306 (its notes end with an optional
example that joins `frozen` to `prepared_test` of 306: the compile agent compiles it; it is not part of the pull
request's modules). Each referee has ONE pull request. A referee of 304 does not referee 302, and a referee of 306
referees neither 302 nor 304: they say exactly which statements and definitions of them their pull request uses,
with which hypotheses, and which of its statements would stand if the other were withdrawn. Every referee says
the same for C4.72 to C4.85.

**The recorded text** is `contrib/lumen/paired-heads/TRANSFER.md` in the public working copy (C4.37): read §§1 to
4 whole, and the entry C4.37 of `EXPERIMENTS.md` with its dated pointers. §3 is what this batch stands beside:
its first paragraph (G, φ "bounded by one and constant on the half-open squares of side b^(−m)", Πφ "its average
on each parent square of side b^(1−m)", f = φ − Πφ, display (5)); its second (the convolution F); its third
(H = ⌊b^(−γi)/β⌋, the translation by h, "it remains to bound E_t G(t)A(t, z(t)) where
A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t))"); its fourth ("Use Cauchy–Schwarz to bound the squared modulus by
E_t|A(t, z(t))|². This is a polynomial test in z of degree at most 2D and norm at most four. Freezing t in its
first argument on each J costs O(DHβw) … Apply (4). Unfreeze t … Thus it suffices to bound the independent
integral", display (6)); its fifth ("At |k|∞ ≤ b^(m/3), the coefficient is bounded by O(|k|∞ b^(1−m)). Indeed f
has mean zero on each parent and one can subtract the character at one corner of that parent. Smoothing does not
increase any coefficient. The total contribution of these modes is O(b^(2−2m/3))."); and its last ("Use
Σ|F̂|² ≤ 4 and take the square root"). In `FIRST.md`, from that text alone and before reading a contributed
proof: what the sentences your pull request is offered for say, with their quantifiers, parameters and implied
constants ("O", "≪": on what may the constant depend, and for which b is it asserted), and what a Lean statement
about the FINITE construction of C4.85 must contain to do the same work in the argument.

**Common objects** (check each against the Lean printouts in the compile reports named above): `wave t` =
e(t) = exp(2πit); `character k z` = e(k₁z₁ + k₂z₂); `box (L + 1)` = the integer pairs with |k|∞ ≤ L (state it as
Lean prints it); `poly L a z` = Σ over `box (L + 1)` of a(k)·character k z; `nodes q` = {0, …, q − 1}²;
`point q j` = (j₁/q, j₂/q); `quadrature q f` = the mean of f over the q² points; `torusMean f` = Lean's limit
of `quadrature q f` (for a polynomial its constant coefficient, `mean_poly`; its equality with the normalised
integral is on paper); `exact_mean`, `parseval`, `recover` of C4.81 need q > 2L: state each as printed. Lean's
division by zero is zero: say for q = 0, D = 0, H = 0, P = 0 or L = 0 whether a statement allows it and what it
then says.

## Pull request 302, `smoother-spectrum` (claim 301; target B step (3): the Fourier form of the finite smoother of C4.85)

End statements (namespace `Lumen.Spectrum`; 25 theorems by a count of the sources): `multiplicity`,
`block_pairs`, `block_line`, `kernel_line`, `complex_weight`, `tensor_expand`, `multiplier_bounds`,
`multiplier_dc`, `multiplier_edge`, `as_poly`, `contracts`, `vanishes`, `dc`, `mean`, `recovery`, `column`,
`averaged_square`, `energy`, `energy_four`. `line D` = the integers in [−D, D]; `delta p` = p₁ − p₂;
`tent D n` = (D − |n|)/D with the subtraction in the naturals (zero for |n| ≥ D); `multiplier D k` =
tent D k₁ · tent D k₂; `sampled q f k` = q^(−2)·Σ over the nodes of f(node)·conj(character k node);
`coeff q D f k` = multiplier·sampled. `as_poly`: for all q, D, f: `smooth q D f` = `poly D (coeff q D f)` as
functions on ℝ². `contracts`: |coeff| ≤ |sampled|. `vanishes`: coeff = 0 when |k₁| ≥ D or |k₂| ≥ D. `mean`:
torusMean(smooth) = quadrature q f for D > 0. `recovery`: for r > 2D and k in the box, `sampled r (smooth q D f) k`
= coeff. `energy`: for 0 < D ≤ q, Σ over `box (D + 1)` of |coeff|² ≤ the mean of |f|² over the q² nodes.
`energy_four`: ≤ 4 for `Small` f. **The pull request says: an equality of functions at every real point; the
coefficients are SAMPLED coefficients of f times two triangular factors; the energy bound holds down to q = D,
where input frequencies alias; no relation between q and D is needed for the formula.**

Points beyond the nine:
- (a) **Against §3.** The record uses of its F: that |A|² is "a polynomial test in z of degree at most 2D"; (6),
  with coefficients F̂(k); "Smoothing does not increase any coefficient"; "Σ|F̂|² ≤ 4". Set `as_poly`,
  `vanishes`, `contracts` and `energy_four` beside these four and say for each: the same work for the finite F
  or not, and with what difference. The hinge: the Lean coefficients are multiples of the SAMPLED coefficients
  s_q(k) of f on the q² nodes, not of the Fourier coefficients of f (for f = e(qx) the sampled constant term is
  one and the integral is zero: the notes say so). Is that a defect for the argument of §3, given that the later
  bounds (304, 306) are stated for the sampled data, or only a different bookkeeping? What does `contracts` say
  beside "Smoothing does not increase any coefficient" (the record compares F̂ with f̂)? Say plainly what is NOT
  here: any bound for an individual coefficient, the translation average, (6), (5).
- (b) **`multiplicity`, `block_pairs`, `block_line`, `kernel_line`, `complex_weight`**: |B_D(x)|² =
  Σ_{|n| ≤ D} (D − |n|)·e(nx) (the terms n = ±D are zero); the bijection with {0, …, D − |n| − 1} and its inverse;
  kernel = that divided by D; weight = kernel(x − j/q)/q. D = 0 and D = 1.
- (c) **`split_phase`, `tensor_expand`, `as_poly`**: the sign (the positive character at z, the conjugate at the
  node), the factor 1/q², the exchange of two finite sums; every real z, points outside the unit square and
  negative coordinates included; q < D allowed in the formula (what does it say there).
- (d) **`dc`, `mean`, `recovery`**: the constant coefficient is the sampled mean of f; the second grid of order
  r > 2D; the alias at r = 2D (a case that fails).
- (e) **`column`, `averaged_square`, `energy`, `energy_four`**: re-derive: Parseval for the polynomial on the
  grid r = 2D + 1; |F(z)|² ≤ Σ_j tensor(z, j)|f_j|² by the weighted Cauchy–Schwarz inequality with weights ≥ 0 of
  sum one (this needs 0 < D ≤ q: through which statements of C4.85); the mean over the output grid of one input
  node's weight is exactly 1/q². Is equality attained (a constant)? The notes' example q = D = 3, f = e(x):
  s_q(1, 0) = s_q(−2, 0) = 1, output coefficients 2/3 and 1/3: check it. Why Parseval on the input grid alone
  would not do for q ≤ 2D.
- (f) **Dependence and size.** Which statements of C4.74, C4.81, C4.84 and C4.85 are used, with which hypotheses;
  no record parameter occurs: the statements hold for every q ≥ D ≥ 1 (say which need even less).
- **The claim's rules** (issue 301): read them in the issue (`gh issue view 301 --repo
  wasabipesto-bot/niceness-conjectures`, read only) and say for each rule whether it is met.
- **Mutants for B** (exact rationals for nodes and coefficients where the data allow; otherwise 50 digits or more
  with the error stated): the sign of the character reversed; the triangular factor replaced by (D + 1 − |n|)/(D + 1)
  and by (D − |n|)/q; q = D − 1 in `energy` (find a case above the bound or report room); `energy` for the
  SAMPLED coefficients without the multiplier (the alias case exceeds the bound: by how much); r = 2D in
  `recovery` and in `column`; `Small` with bound 3 in `energy_four`; a point far outside the unit square; D = 1;
  the largest ratio energy/(input mean square) seen for non-constant data.

## Pull request 304, `parent-cancellation` (claim 303; target B step (3): the low-frequency estimate below display (6), under a hypothesis of cancellation on the samples)

End statements (namespace `Lumen.Parent`; 23 theorems): `group`, `split_point`, `pairing`, `bessel`,
`square_mean`, `phase_split`, `on_parent`, `decompose`, `coord_bound`, `diff_bound`, `slice_energy`,
`separated`, `full`, `low_energy`, `low_small`, `individual`, `restricted`, `radius_scale`, `mem_radius`,
`digit_low`, `digit_weighted`. `combine L u j` = (j₁ + L·u₁, j₂ + L·u₂); `Centered P L f`: for every u in
`nodes P`, Σ over j in `nodes L` of f(point (P·L) (combine L u j)) = 0; `hat P g k` = P^(−2)·Σ_u g(u)·
conj(character k (point P u)); `slice`, `diff`; `input q f` = the mean of |f|² over the q² nodes; `low q D T f` =
Σ over `box (T + 1)` of |coeff q D f k|²; `radius b m` = ⌊b^(m/3)⌋ (real power, natural floor). `low_energy`: for
P, L, D > 0, D ≤ P·L, `Centered P L f`, every natural T: low ≤ (4πT/P)²·input. `individual`: with `Small` f:
|coeff k| ≤ 8π·|k|∞/P for every k. `digit_weighted`: b ≥ 2, m > 0, D > 0, `Centered (b^(m−1)) ((2D + 1)b) f`,
`Small` f, real weights w_k ≤ 1 on `box (D + 1)`: Σ over the k of the box with |k|∞ ≤ b^(m/3) of |coeff|²·w_k ≤
64π²·b^(2 − 4m/3), on the mesh `meshSize b m D`. **The pull request says: the record's individual bound with the
constant 8π, and a total bound stronger than the record's O(b^(2−2m/3)) by a factor b^(−2m/3), by Bessel's
inequality on the parent grid at each fixed offset; cancellation on every parent is a HYPOTHESIS on the samples.**

Points beyond the nine:
- (a) **Against §3's fifth paragraph.** Sentence by sentence: "the coefficient is bounded by O(|k|∞ b^(1−m))"
  against `individual` at P = b^(m−1) (which coefficient: of the Lean F, that is multiplier·sampled; for all k,
  not only |k|∞ ≤ b^(m/3); the constant); "f has mean zero on each parent" against `Centered` (a sum over the
  SAMPLES of each parent, which needs the mesh to be a multiple of P; the record's is an integral mean: the two
  agree for which f, and is that proved here: no: it is the subject of 306); "subtract the character at one
  corner" against `on_parent` and `decompose`; "Smoothing does not increase any coefficient" against the use of
  `contracts` of 302; "The total contribution of these modes is O(b^(2−2m/3))" against `digit_weighted`: the
  weights of (6) are averages of squared normalised exponential sums, in [0, 1]: the Lean assumes only w ≤ 1 (a
  negative weight makes the statement weaker, not false: check). **Is the stronger exponent 2 − 4m/3 right?**
  Re-derive it and say where the record's count loses the factor.
- (b) **`group`, `split_point`**: v = L·u + j with (u, j) in `nodes P` × `nodes L`, by division with remainder;
  point(v) = point_P(u) + point_{PL}(j); the first nodes of the parents (half-open parents).
- (c) **`pairing`, `bessel`**: for 2T < P and any g on the P² nodes: Σ over `box (T + 1)` of |hat|² ≤ the mean of
  |g|². Re-derive (the pairing of g with the polynomial with coefficients hat equals the left side times P²;
  Parseval of C4.81 for that polynomial needs P > 2T; 2|xy| ≤ |x|² + |y|²). The failure at P = 2, T = 1 that the
  notes give (two aliased modes): check it.
- (d) **`decompose`, `diff_bound`, `slice_energy`, `square_mean`, `separated`**: sampled(k) = L^(−2)·Σ_j
  hat_P(slice_j)(k)·conj(character k (point q j) − 1) under `Centered`; |e(θ) − 1| ≤ 2π|θ| and |k·j/q| ≤ 2T/P
  (each coordinate of j/q is below 1/P): the constant 4π; the squared mean over the L² offsets.
- (e) **`full`, `low_energy`**: for 2T ≥ P the factor (4πT/P)² is at least one (it is at least 4π²) and the full
  energy bound of 302 is used; for T > D the box is cut by `vanishes`. No separation hypothesis remains: check
  the case split and that T is any natural number.
- (f) **`low_small`, `individual`**: input ≤ 4 for `Small` f; one term of the sum at T = |k|∞; k = 0 gives
  coeff(0, 0) = 0.
- (g) **`radius`, `mem_radius`, `radius_scale`, `digit_low`, `restricted`, `digit_weighted`**: the mesh
  (2D + 1)b^m = b^(m−1)·((2D + 1)b); |k|∞ ≤ b^(m/3) as a real inequality against the integer box of radius
  ⌊b^(m/3)⌋ (b^m a perfect cube and not); (8π·b^(m/3)/b^(m−1))² = 64π²·b^(2 − 4m/3).
- (h) **Size.** No record parameter: every b ≥ 2, m ≥ 1, D ≥ 1. From which m is 64π²·b^(2−4m/3) below the bound 4
  that `energy_four` of 302 gives (as a function of b), and at the record's sizes (m = ⌊ci⌋, i ≥ 50,001)?
- **The claim's rules** (issue 303): read them in the issue and say for each rule whether it is met.
- **Mutants for B** (exact arithmetic for addresses and sums of roots of unity where possible, otherwise 50
  digits or more): global mean zero in place of `Centered` (the notes' case P = 96, L = 2, D = 192, f = e(x):
  check |c(1, 0)| = 191/192 against 4π/P); `bessel` at 2T = P; the corner replaced by the parent's centre (does
  the constant improve: room); `Centered` for a mesh that is not a multiple of P (what fails first); the constant
  4π lowered (the largest ratio low/((T/P)²·input) seen, and for which data); `individual` at the corners and on
  the axes, k = 0 included; complex data; L = 1 (then `Centered` forces f = 0 on the nodes: say so); P = 1;
  T far above D; w with a value above one (a failing case) and with negative values.

## Pull request 306, `digit-centering` (claim 305; target B step (3): the function f = φ − Πφ of §3 by finite sums, its cancellation on every parent and its mean square, and one statement that joins C4.85, 302 and 304 for it)

End statements (namespace `Lumen.DigitCenter`; 22 theorems): `address_mem`, `coarsen`, `floor_at`,
`address_at`, `child_bound`, `mean_bound`, `small`, `flat`, `repeat_value`, `sample`, `parent_sum`,
`child_sum`, `centered`, `variance`, `variance_bound`, `input_one`, `prepare`, `spectral`, `split_gap`,
`prepared_test`. `address P z` = (⌊P·z₁⌋, ⌊P·z₂⌋) as naturals; `UnitTest φ`: |φ| ≤ 1 on the unit square;
`child P b φ u a` = φ(point (P·b) (combine b u a)); `average P b φ u` = b^(−2)·Σ_a child; `residual P b φ z` =
φ(z) − average at `address P z` inside the unit square, zero outside; `differenceTest b m φ` =
`residual (b^(m−1)) b φ`. `centered`: for P, b, r > 0 and `Flat (P·b) φ`: `Centered P (b·r) (residual P b φ)`.
`input_one`: with `UnitTest` too: `input (P·(b·r)) (residual)` ≤ 1. `spectral`: b ≥ 2, m, D > 0, `UnitTest`,
`Flat (b^m)`: on the mesh `meshSize b m D`: coeff(0, 0) = 0, Σ over `box (D + 1)` of |coeff|² ≤ 1, and
`low` at `radius b m` ≤ 16π²·b^(2 − 4m/3). `prepared_test`: under the hypotheses of `equation_two`, `UnitTest φ`
and `Flat (b^m) φ` with m = `splitIndex c i`: for D = `cutoff`, f = `differenceTest`, q = `meshSize`, a = coeff,
F = `poly D a`: F = `smooth q D f`; `Small F`; the Lipschitz bound 8πD; a(0, 0) = 0; Σ|a|² ≤ 1; Σ over
`box (radius + 1)` of |a|² ≤ 16π²·b^(−10γi); and for every G with |G_j| ≤ 1 on the sample,
|test(F) − test(f)| ≤ (64 + 36π²)·b^(−γi/2). **The pull request says: Πφ is defined by the equal-weight average of
the b² children (no integral); every child is sampled equally often on every mesh that is a multiple of b^m, so
the sample sum vanishes in every parent; the complex variance identity gives input mean square at most one.**

Points beyond the nine:
- (a) **Is `differenceTest` the record's f = φ − Πφ?** Clause by clause: φ "bounded by one and constant on the
  half-open squares of side b^(−m)" against `UnitTest` and `Flat (b^m)` (state `Flat` as Lean prints it); Πφ
  "its average on each parent square of side b^(1−m)" against `average (b^(m−1)) b φ` at `address`: the mean of the
  b² values at the children's lower corners equals the area average of a function that is constant on the
  half-open children: is that identity needed anywhere in Lean (no: say so), and is it true (yes or no, with the
  reason, on paper); the extension by zero outside the unit square (does any statement evaluate f outside it);
  the record's G "depending only on the first r digits" against any G of modulus ≤ 1 on the sample. Is the Lean
  f, on the unit square, the same function as the record's f?
- (b) **`address`, `floor_at`, `address_at`, `coarsen`**: ⌊P·(i + r·v)/(P·r)⌋ = v for 0 ≤ i < r; the parent of
  a fine address by integer division; negative values and the natural-number cast (only outside the square).
- (c) **`small`, `flat`**: |residual| ≤ 2 everywhere; the residual keeps `Flat (P·b)`.
- (d) **`repeat_value`, `nested`, `sample`, `parent_sum`, `centered`**: on the mesh q = P·b·r every node of the
  parent u is r·(b·u + a) + j with a in `nodes b`, j in `nodes r`; its value is child(u, a) − average(u); each
  child r² times; the sum over a parent is zero. The half-open convention (a node on a cell edge belongs to the
  cell above). **An unaligned mesh** (the notes: b = 2, one parent, values 1 and −1 on the halves, three points
  per axis: mean 1/3): check it and say which hypothesis excludes it.
- (e) **`variance`, `variance_bound`, `input_one`**: Σ_a |v_a − M|² + b²|M|² = Σ_a |v_a|² for complex values; the
  mean square of the residual over the mesh is at most one, with equality for which φ.
- (f) **`prepare`, `spectral`**: P = b^(m−1), r = 2D + 1; coeff(0, 0) = 0 through `individual` of 304 at k = 0;
  the total through `energy` of 302; the low sum through `low_energy` of 304 with input ≤ 1 (the constant
  16π² = (4π)²).
- (g) **`split_gap`, `prepared_test`**: m = ⌊ci⌋ ≥ 1 and 2 − 4m/3 ≤ −10γi from γi ≥ 100 and m > ci − 1 ≥ 100γi − 1
  (re-derive; how much room: what is the best exponent the hypotheses give); the seven conclusions and which
  statement of C4.85, 302 and 304 gives each; the exponent −10γi against what §3 needs of the low modes (the
  record: "All earlier errors fit in (5)", a bound O(b^(−γi)) after the square root: enough or not, with the
  arithmetic). **The range begins at b ≥ 500,010 and i ≥ 50,001.**
- (h) **What it is not**: the bound (5); the high modes; the translation step; the identification of any sampled
  mean of f with an integral.
- **The claim's rules** (issue 305): read them in the issue and say for each rule whether it is met.
- **Mutants for B** (exact rationals throughout: complex values as pairs of rationals): the average taken at the
  children's centres or upper corners (same function or not); closed squares in place of half-open (a node on an
  edge); a mesh P·b·r + 1; unequal child multiplicities forced by r not constant; `UnitTest` with bound 2; φ
  not `Flat` (constant on finer squares only); b = 2 and m = 1; r = 1; a φ with |φ| = 1 and all parent means
  zero (input mean square exactly one); real against complex φ in `variance`; the low-sum constant 16π² lowered
  (the largest ratio seen on small cases, with the spectral side at 50 digits or more).

## Pull request 308, `translation-square` (claim 307; target B step (3): the translation average of §3, its square as a polynomial test, the inner mean of display (6), and the application of display (4) with the time frozen in each cell)

End statements (namespace `Lumen.Translate`; 22 theorems): `phase`, `expansion`, `mean_bound`, `pulse_bound`,
`small`, `gap_mem`, `cross`, `pair_sum`, `square_poly`, `square_zero`, `power_poly`, `power_dc`,
`torus_mean`, `grid_mean`, `unit_poly`, `unit_mean`, `power_norm`, `unit_family`, `diagonal_bound`,
`observed_quarter`, `target_quarter`, `frozen`. `move β t h` = (h·β·2t, h·β·3t²); `meanShift H β F t z` =
H^(−1)·Σ_{h<H} F(z + move β t h); `slope k t` = k₁·2t + k₂·3t²; `pulse H β t k` = B_H(β·slope k t)/H with the
`block` of C4.74; `shifted H β t a k` = a(k)·pulse; `squareCoeff D a ℓ` = Σ over the pairs (u, v) of
`box (D + 1)` with u − v = ℓ of a(u)·conj(a(v)); `diagonal D H β t a` = Σ_k |a(k)|²·|pulse|²;
`powerTest H β F t z` = |meanShift H β F t z|². `expansion`: meanShift of `poly D a` = `poly D (shifted …)`.
`power_poly`: powerTest of `poly D a` = `poly (2D) (squareCoeff D (shifted …))`. `torus_mean`: its torusMean =
diagonal. `grid_mean`: the same on every grid with q > 2D. `frozen`: under the hypotheses of `equation_two`,
H > 0, `Small (poly D a)` with D = `cutoff`, any real β, ξ and any τ : ℕ → ℝ:
|observed(level, N, ξ, w, j ↦ powerTest H β (poly D a) (τ j)) − target(M, N, ξ, w, j ↦ diagonal D H β (τ j) a)|
≤ 4·b^(−5γi), with M = `cells`, w = `width M`. **The pull request says: the square is taken AFTER the average;
the coefficient at a difference collects all ordered pairs; the weights of the target are the actual sample
fractions; no condition on β or on H beyond H ≥ 1.**

Points beyond the nine:
- (a) **Against §3's third and fourth paragraphs and display (6).** "A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t))" with
  P′(t) = (2t, 3t²) against `meanShift` and `move`; "This is a polynomial test in z of degree at most 2D and norm
  at most four" against `power_poly`, `small`, `power_norm`, `unit_family` (the division by four makes a
  `Bounded` family of C4.81: state `Bounded`, `observed` and `target` as Lean prints them); "Apply (4)" against
  `frozen`; the inner integral of (6), "∫|A(t, z)|²dz = Σ_k |F̂(k)|²·|H^(−1)Σ_h e(hβ k·P′(t))|²", against
  `torus_mean` (Lean's mean is the limit of Riemann sums; the equality with the integral is on paper).
  **What `frozen` is and is not**: it is (4) for the family indexed by the cells, with ANY reals τ_s (they are
  not required to lie in their cells: say so); the observed side has A(τ_{J(t)}, z(t)) and NOT A(t, z(t)): the
  cost of freezing ("O(DHβw)"), the unfreezing, the replacement of Pr(J) by w/|I|, the integral over t, the
  first Cauchy–Schwarz step and the translation of the sample itself are NOT here (the first is claimed, issue
  309).
- (b) **`phase`, `expansion`**: the sign of the phase; real β and t of any sign; H = 0; an exact resonance
  (β·slope an integer: pulse = 1).
- (c) **`gap_mem`, `cross`, `pair_sum`, `square_poly`**: |Σ a_k e(k·z)|² = Σ_ℓ (Σ_{u−v=ℓ} a_u·conj a_v)·e(ℓ·z),
  ℓ in `box (2D + 1)`; all ordered pairs; D = 0.
- (d) **`square_zero`, `power_dc`, `torus_mean`, `grid_mean`**: the zero difference is the diagonal; the grid
  identity for q > 2D by Parseval on A (not q > 4D: why); the notes' alias at q = 2D (modes ±(2, 0), grid of
  order four: mean four against two): check it.
- (e) **`mean_bound`, `pulse_bound`, `small`, `unit_family`, `diagonal_bound`**: |pulse| ≤ 1; |A| ≤ 2 for
  `Small` F; |A|²/4 ≤ 1 everywhere; diagonal ≤ Σ|a|².
- (f) **`observed_quarter`, `target_quarter`, `frozen`**: both sides scale by 1/4; the bound 4·b^(−5γi); the
  hypotheses are those of `equation_four` with L = 2D exactly (is the degree bound of `equation_four` 2·cutoff:
  check against its printout). **The range begins at b ≥ 500,010 and i ≥ 50,001.**
- (g) **The optional example** at the end of the notes (it joins `frozen` with `prepared_test` of 306): read it;
  the compile report says whether it compiles; say what it adds (that the polynomial of 306 satisfies the
  hypothesis `Small` of `frozen`) and that it is not part of the modules.
- (h) **Dependence.** Which statements of C4.74, C4.80, C4.81 and C4.85 are used; nothing of 302, 304, 306.
- **The claim's rules** (issue 307): read them in the issue and say for each rule whether it is met.
- **Mutants for B** (exact arithmetic where the phases are roots of unity, otherwise 50 digits or more): the
  square before the average (the notes' case: one unit wave, H = 2, a half-period step); the conjugate on the
  other factor; q = 2D in `grid_mean`; the degree box 2D replaced by 2D − 1 (a failing case); P′ replaced by
  (2t, 3t); the 1/4 dropped in `unit_family` (which hypothesis of (4) fails); `Small` with bound 3; H = 1
  (pulse = 1, diagonal = Σ|a|²); a small sample with unequal cell counts where equal weights in the target
  change the result (the generic `discrepancy` of C4.81 on a small grid, with the mode bound computed and not
  assumed, if your sizes allow: say what was reached).

## The compile (report `contrib-checks/compile-2026-12-31b/REPORT.md`)

The twenty-two contributed Lean modules, unmodified, against our Mathlib, on eventeo in
`~/research/compile1228d/`, by the agent that made it, in its separate folder `sep264/` where the modules of C4.72
to C4.85 were built (123 modules there after the last batch, 126 in the common folder; count both and say so if a
number differs). READ the four `reproduce.sh` (do not run them or any contributed script; each offers
`lake exe cache get` under a variable: never that; three of them extract other pull requests with git: not
needed, the folders are merged). The scan of the brief's rule 5 over the twenty-two files first, and a check
that no new module name collides with one already built in either folder. Read the import lines first; if a file
imports a Mathlib module, its compiled file must already exist in our copy (if it does not, stop and hand back:
nothing of Mathlib is built or fetched). One file at a time under `flock ~/research/pr-lean.lock`, warnings as
errors, each in the foreground with a timeout under ten minutes, each in a call of its own. Imported built modules
(`PSGrid` and whatever else the files import): source hashes compared with the working copy. Order:
`SSPairs`, `SSLine`, `SSTensor`, `SSFormula`, `SSBounds` (302); `PCGrid`, `PCBessel`, `PCDecompose`,
`PCPhase`, `PCSum`, `PCScale` (304); `DCAddress`, `DCResidual`, `DCNodes`, `DCVariance`, `DCMesh`,
`DCRecord` (306); `TSPhase`, `TSSquare`, `TSMean`, `TSUnit`, `TSFrozen` (308) (correct the order if the import
lines require it; say so); then `Check302.lean`, `Check304.lean`, `Check306.lean`, `Check308.lean`: `#check` and
`#print axioms` of every public theorem (25, 23, 22 and 22 by a count of the sources: count them yourself and say
so if a number differs) and `#print` of every definition; then `Example308.lean`: the Lean block at the end of
`contrib/lumen/translation-square/NOTES.md` (between its ```lean line and the closing fence), copied unchanged
into a file of yours and compiled with warnings as errors (it imports `TSFrozen` and `DCRecord`): exit code and
warnings in the report. Hold file `~/research/keep-up.compile-2026-12-31b` first thing; at the end remove it and
run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines, one
section per pull request: exit code, warnings, wall time per file (one line per file: exit code, warnings,
seconds, first 16 hex digits of the sha256, the full hashes going to the hash lists); versions; axioms (one line
if all are subsets of the three standard ones, every exception by name); **in ordinary mathematics, and in full
as Lean prints them for those marked with a star: for 302 `line`, `delta`, `tent`\*, `multiplier`\*,
`sampled`\*, `coeff`\*, `multiplicity`, `block_line`, `kernel_line`, `tensor_expand`\*, `as_poly`\*,
`contracts`\*, `vanishes`\*, `dc`, `mean`\*, `recovery`\*, `column`\*, `averaged_square`, `energy`\*,
`energy_four`\*; for 304 `combine`\*, `Centered`\*, `hat`\*, `slice`, `diff`, `input`\*, `low`\*,
`radius`\*, `group`, `bessel`\*, `decompose`\*, `diff_bound`, `separated`, `full`, `low_energy`\*,
`individual`\*, `restricted`, `mem_radius`\*, `digit_low`, `digit_weighted`\*; for 306 `address`\*,
`UnitTest`\*, `child`\*, `average`\*, `residual`\*, `differenceTest`\*, `small`, `flat`, `sample`,
`parent_sum`\*, `centered`\*, `variance`, `input_one`\*, `prepare`, `spectral`\*, `split_gap`,
`prepared_test`\*; for 308 `move`\*, `meanShift`\*, `slope`, `pulse`\*, `shifted`, `squareCoeff`\*,
`diagonal`\*, `powerTest`\*, `unitCoeff`, `expansion`\*, `square_poly`, `power_poly`\*, `torus_mean`\*,
`grid_mean`\*, `unit_family`\*, `diagonal_bound`, `frozen`\***; every other public declaration in one line;
differences from the notes' own accounts. The full printouts of all are in the logs `Check302.log` to
`Check308.log` in any case: say in the report which are only there. In the ordinary-mathematics lines check every
index range, every floor, ceiling and natural subtraction, every denominator and every normalisation against the
Lean printout before writing it. Names that occur in more than one namespace (`small`, `mean_bound`, `cross`,
`mass`, `diff`, `flat`): print the namespace wherever you mention one. Never `lake update`, never
`lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work on that machine. If the
harness declines the write of the report, the report is returned as text and not written another way.
