# Assignments, 2026-12-31 (pull requests 294, 296, 298 and 300; merged 05:47 UTC on 2026-12-31, public repository at `e5f23b0c`; written 05:52 UTC on 2026-12-31)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to five other referees share the M4 in this batch: the busy count decides, not
this sentence. The compile report of this batch is `contrib-checks/compile-2026-12-31/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 294 | `boundary-strips` | `NOTES.md` (127), four Lean modules (255 lines: `BSMode` 47, `BSCount` 66, `BSUnion` 63, `BSRecord` 79), `check.py` (103), `reproduce.sh` (76) | `contrib-checks/pr294/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr294-a/`, `-b/` |
| 296 | `stable-endpoint` | `NOTES.md` (134), six Lean modules (303 lines: `EPCarry` 62, `EPChange` 61, `EPGrid` 40, `EPLoss` 51, `EPFactor` 48, `EPUniform` 41), `check.py` (108), `reproduce.sh` (69) | `contrib-checks/pr296/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr296-a/`, `-b/` |
| 298 | `finite-smoothing` | `NOTES.md` (129), seven Lean modules (383 lines: `SMGrid` 76, `SMWeights` 53, `SMMove` 47, `SMAway` 49, `SMDominate` 59, `SMTail` 55, `SMScale` 44), `check.py` (82), `reproduce.sh` (56) | `contrib-checks/pr298/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr298-a/`, `-b/` |
| 300 | `product-smoothing` | `NOTES.md` (144), six Lean modules (330 lines: `PSWeights` 51, `PSMove` 42, `PSCells` 63, `PSLocal` 69, `PSAverage` 47, `PSGrid` 58), `check.py` (118), `reproduce.sh` (85) | `contrib-checks/pr300/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr300-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-30c.md` (its lines 21 to 77,
with the nine common questions at its end), the same section of `contrib-checks/ASSIGNMENTS-2026-12-30d.md` (its
list of C4.74 to C4.77) and of `contrib-checks/ASSIGNMENTS-2026-12-30e.md` (C4.78, C4.79) are in force: the nine
questions are answered by both referees for every pull request, each in a section of its own. Recorded since
(entries in `EXPERIMENTS.md`, each refereed twice and compiled here; every referee of this batch reads the entries
C4.80 and C4.81 and the two sections of `contrib-checks/compile-2026-12-30e/REPORT.md`, which print the
statements, before the Lean of this batch):

- **C4.80** (pull request 290, `contrib/lumen/finite-saving/`, namespace `Lumen.Saving`): `splitIndex c i` =
  ⌊ci⌋ = m; `level b i c` = b^(i−m) = R_*; `cutoff b i c γ` = ⌈b^(m+γi)⌉ = D; `cells`; `equation_two`: display
  (2) of C4.37 for the parameters of its §1 with the constant one, under b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c),
  ⌈100/γ⌉ ≤ i ≤ d ≤ b/10 (natural division), N ≥ b^((1−c+6γ)d), any real shift. Given C4.79.
- **C4.81** (pull request 292, `contrib/lumen/polynomial-tests/`, namespace `Lumen.PolyTest`): `character`,
  `poly L a`, `torus`, `curve R t` = (Rt², Rt³), `observed`, `target`, `torusMean`, `Bounded`;
  `discrepancy` (on any `Grid`); `equation_four`: display (4) of §2.4 for polynomial tests, bound b^(−5γi),
  under the hypotheses of `equation_two`. `equation_four` is given C4.80. The mean is a limit of Riemann sums,
  equal to the constant coefficient; its equality with the normalised integral is on paper.

**The range of both end statements begins at b ≥ 500,010 and i ≥ 50,001** (forced by 100γ < min(c, 1 − 4c) and
⌈100/γ⌉ ≤ i ≤ d ≤ b/10): no content at a reachable size. The same hypotheses stand in every end statement of this
batch that names the record's parameters, so the same limit holds for them: say so, with the smallest sizes.

**Neither is the transfer estimate.** After C4.81 the record says of C4.37: in Lean, each under displayed finite
hypotheses, are steps of §2.2 and §2.3, display (2) and display (4) for polynomial tests; written and NOT in Lean
are (1), (5), the two strip estimates of §2.4, the smoothing and everything else of §3, §4, the identification of
the Riemann-sum mean with the integral, and every threshold. This batch is offered for the two strip estimates
(294), for the stability clause of §4's last paragraph (296) and for the first step of §3, by a finite
construction that is NOT the record's convolution (298, 300).

**The four pull requests of this batch are merged and NOT refereed and NOT recorded.** 294 imports `PTTest` of
C4.81 (and through it C4.72 to C4.80) and uses `Lumen.Fejer.count` of C4.74. 296 imports `BSRecord` of 294. 298
imports `PTOrtho` of C4.81. 300 imports `SMScale` of 298 and `BSRecord` of 294. Each referee has ONE pull
request. A referee of 296 or 300 does not referee 294 or 298: they say exactly which statements and definitions
of them their pull request uses, with which hypotheses, and which of its statements would stand if the other
were withdrawn. Every referee says the same for C4.72 to C4.81.

**The recorded text** is `contrib/lumen/paired-heads/TRANSFER.md` in the public working copy (C4.37): §1 (the
statement, with its sentence on the extra requirement "that both d-digit strings be unchanged for all
t′ ∈ [t, t + b^(−s)], where s ≥ 2d", and the step parameters), §2.4 (display (4) and the paragraph after it:
ρ = b^(−m−γi/2); "the grid probability that either coordinate of z(t) lies within ρ of b^(−m)ℤ is O(b^(−γi/2))";
"probability O(b^(−γi)) for distance ≤ 4b^(−γi) to an integer"; "These estimates include exact boundary hits"), §3
(its first two paragraphs: the convolution F of f with F_D ⊗ F_D, the change in the expectation O(b^(−γi/2)),
‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D) and §4 (its last paragraph before "Limit of this proof", with "Throughout the range
p_i ≥ 4^(−i)"). Read §§1 to 4 whole, and the entry C4.37 of `EXPERIMENTS.md` with its dated pointers. In
`FIRST.md`, from that text alone and before reading a contributed proof: what the sentences your pull request is
offered for say, with their quantifiers, parameters and implied constants ("O", "≪", "o(1)": on what may the
constant depend, and for which b is it asserted), and what a Lean statement must contain to be that sentence.

**Common objects** (check each against the Lean printout of C4.80 and C4.81): the sample is
`window ξ N (1/2) (1/4)`, the integers j with t = (j + ξ)/N in [1/2, 3/4); `sample ξ N j` = that t; a
"probability" is a count divided by the count of the whole sample (Lean's division by zero is zero: say where an
empty sample is allowed and that the record's sample is not empty).

## Pull request 294, `boundary-strips` (claim 293; target B step (3): the two strip estimates below display (4))

End statements (namespace `Lumen.Strips`): `record_modes`, `counted`, `both`, `strips`, `by_scale`, `fine`,
`coarse`. `modes s z L ε`: every nonzero k in the closed box |k|∞ ≤ L has |Σ_{j∈s} e(k·z_j)| ≤ #s·ε;
`points R N ξ j` = torus(curve R (sample ξ N j)); `closeTo B δ x`: some integer a has |x − a/B| ≤ δ;
`boundary s z B δ` = the j in s with `closeTo` in the first or in the second coordinate; `probability R N ξ B δ`
= #boundary/#sample. `strips`: for `modes s z L ε`, B > 0, Y ≥ 16, BY ≤ L, Bδ ≤ 4/Y, 0 ≤ ε ≤ 1/Y:
#boundary ≤ 9π²·#s/Y. `by_scale`: under the hypotheses of `equation_two`, 0 < B ≤ b^m, 4 ≤ y ≤ γi,
Bδ ≤ 4/b^y: probability ≤ 9π²·b^(−y). `fine`: B = b^m, δ = b^(−m−γi/2): ≤ 9π²·b^(−γi/2). `coarse`: B = 1,
δ = 4b^(−γi): ≤ 9π²·b^(−γi). **The pull request says: both strip probabilities of §2.4 with the constant 9π², the
union over both coordinates, closed strips, no further threshold; by Fejér counts on single harmonics, not by the
record's convolution.**

Points beyond the nine:
- (a) **Are `fine` and `coarse` the record's two sentences?** Clause by clause: "either coordinate of z(t)"
  (the union; simultaneous hits counted once); "within ρ of b^(−m)ℤ" against `closeTo (b^m) ρ` applied to the
  fractional part (is the distance on the circle: the fractional part lies in [0, 1) and a = 0 and a = B are both
  allowed, so is every wrap-around case covered and nothing extra counted); "distance ≤ 4b^(−γi) to an integer"
  against B = 1; closed inequalities (exact hits); the probability over the whole sample with its own count as
  the denominator; R = `level b i c`. Right sides with the constant 9π² against "O(·)". Is anything the record
  assumes missing, or anything assumed that the record's range does not give?
- (b) **`record_modes`**: one character e(k·z) for a nonzero k with |k|∞ ≤ 2D, put on every interval
  (`spike`), is a `Bounded` family of C4.81 with constant coefficient zero; `equation_four` then bounds the
  normalised sum by b^(−5γi); `unnormalize`. Check `box (L+1)` against |k|∞ ≤ L, the target (zero: by which
  lemma of C4.81), and that the bound is on the SUM over the sample (#s·ε), empty sample included.
- (c) **`moment_le`, `sum_le`, `counted`**: the Fejér count of C4.74 (`Lumen.Fejer.count`: state it as Lean
  prints it, with H > 0 and η ≤ 1/(2H), both endpoints of the distance test included) applied to x_j = B·z_v;
  the harmonics h·B for 1 ≤ h < H must lie in the box: (H − 1)B ≤ L; `simplify_bound`:
  (π²/(4H))(S + 2H·Sε) ≤ (9/2)π²S/Y under Y ≤ 16H and ε ≤ 1/Y: re-derive (π²S/4)(1/H + 2ε) ≤ (π²S/4)(18/Y).
- (d) **`both`, `length_bounds`, `strips`**: `rescale` (|z − a/B| ≤ δ gives |Bz − a| ≤ Bδ); the union bound;
  H = ⌊Y/8⌋ for Y ≥ 16: 0 < H, Y ≤ 16H, 8H ≤ Y; Bδ ≤ 4/Y ≤ 1/(2H); B·H ≤ L from BY ≤ L.
- (e) **`by_scale`**: Y = b^y ≥ 16 from y ≥ 4 and b ≥ 2; B·b^y ≤ b^m·b^(γi) ≤ D ≤ 2D; ε = b^(−5γi) ≤ b^(−y) from
  y ≤ γi (how much room: y ≤ 5γi would do); the division by the sample count. `fine`: y = γi/2 ≥ 4 (from
  γi ≥ 100), Bδ = b^(−γi/2) ≤ 4b^(−γi/2) ("a quarter of the permitted width": so the strip could be four times
  wider: say so as room). `coarse`: y = γi, Bδ = 4b^(−γi).
- (f) **Against the record's route.** The record smooths the indicator of a doubled strip and applies (4); the
  contribution counts with a Fejér kernel in one variable and single characters. Say whether the contributed
  statement is the record's statement (it must be judged as a statement, whatever the route), and whether it is
  narrower, wider or equal in each clause.
- (g) **Size and content.** The range begins at b ≥ 500,010, i ≥ 50,001; nothing can be tested at that size. What
  do your computations test (the generic `strips` on small samples with the mode bound computed, not assumed)?
- **The claim's rules** (issue 293): "Require the exact exponents −γi/2 and −γi, a uniform absolute constant and
  explicit finite conditions met by the paper's parameters. Check the rounded kernel length, positive and highest
  harmonic after rescaling, the inclusive frequency cutoff, both coordinates and their union, arbitrary shifts and
  unequal counts. Include exact hits, equality at boundaries, wraparound, and a deliberately invalid degree or
  width. Compare direct counts on small rational grids with the Fejér bounds. Stop or narrow if the required
  harmonic leaves the box, a boundary case fails, normalization costs a factor depending on the grid or the saving
  needs a stronger exponent gap. This does not claim the convolution step, (5) or the full transfer."
- **Mutants for B**: (H − 1)B ≤ L replaced by a harmonic outside the box; Bδ just above 1/(2H); Y just below 16;
  H = ⌊Y/8⌋ replaced by ⌊Y/4⌋ (which condition fails) and by ⌊Y/16⌋; the constant 9π² lowered (find the least
  constant the generic argument gives, and the largest ratio count·Y/(π²·#s) seen on samples whose nonzero modes
  vanish); open strips in place of closed (an exact hit); one coordinate only (a case where the union is larger);
  B > b^m in `by_scale`; y > γi; ε = b^(−5γi) replaced by b^(−γi/4) in `fine`. Report room where a mutant cannot
  fail.

## Pull request 296, `stable-endpoint` (claim 295; target B step (3): the stability clause of §1 and the last paragraph of §4)

End statements (namespace `Lumen.Endpoint`): `carry`, `failed_digit`, `unstable`, `covered`, `failure_prob`,
`event_loss`, `normalizer_lower`, `normalized_loss`, `small`, `uniform_loss`. `letter b k x` =
⌊b^(k+1)x⌋ − b⌊b^k x⌋; `agrees b d x y`: the letters k < d of x and y are equal; `stable b d s t`: for every u in
the closed [t, t + b^(−s)], `agrees` for t², u² and for t³, u³; `failures` = the sample points that are not
stable; `chance N ξ A` = the share of the sample on which A(t) holds; `normalizer b n d` = (n)_(2d)/b^(2d)
(falling factorial); `threshold γ η` = ⌈(4 + 36π²/η)^(2/γ)⌉. `normalized_loss`: b ≥ 2, c, γ > 0,
100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), s ≥ 2d (real s), any shift, 3b ≤ 4n, any predicate A:
|chance(A)/p_d − chance(A and stable)/p_d| ≤ 9π²·(4/b^(γ/2))^d. `uniform_loss`: the same left side is at most η
once b ≥ `threshold γ η`. **The pull request says: the cost of the extra stability requirement, divided by p_d,
for an arbitrary event; "a uniform o(1)" above an explicit threshold.**

Points beyond the nine:
- (a) **Is this the record's clause?** §1: "the probability with the extra requirement that both d-digit strings
  be unchanged for all t′ ∈ [t, t + b^(−s)], where s ≥ 2d"; §4: "can only fail within 4R_*b^(−s) ≤ ρ of a b^(−m)
  grid line in some coordinate of z(t) … By §2.4 the probability is O(b^(−γd/2)), still o(1) after division by
  p_d". `letter` against "the first d fractional digits … floors at terminating expansions" (t² and t³ lie in
  [1/8, 9/16) on the window, and u ≤ 1: are the letters k < d the first d fractional digits for every value that
  occurs, u² or u³ at or near 1 included?); the closed window with its right endpoint; both powers; A arbitrary
  (the record's A_d is the event "jointly distinct and in Z": is it a predicate on t alone); p_d = (z_*)_(2d)/b^(2d)
  with z_* ≥ 3b/4 against `normalizer b n d` with 3b ≤ 4n; the step is taken at i = d (m = ⌊cd⌋, R = b^(d−m)).
- (b) **The geometry** (`crossed`, `carry`, `to_strip`, `failed_digit`): for x ≤ y, a difference among the first
  d letters gives an integer a with b^d·x < a ≤ b^d·y (strict on the left, weak on the right: why both); then the
  fractional part of b^(d−m)·x is within b^(d−m)(y − x) of b^(−m)ℤ, wrap-around included.
- (c) **`powers`, `scale`, `unstable`**: 0 ≤ u^q − t^q ≤ 4(u − t) for q = 2, 3 on 0 ≤ t ≤ u ≤ 1 (the constant 4:
  3 would do for the cube: say so); b^(−s) ≤ 1/4; b^(d−m)·4b^(−s) ≤ b^(−m−γd/2) from s ≥ 2d, γ ≤ 1, γd ≥ 100, b ≥ 2
  (re-derive; which of these are needed); the strip is that of `fine` of 294 at i = d.
- (d) **`covered`, `failure_prob`, `restrict_event`, `event_loss`**: failures ⊆ `boundary` with exactly the
  arguments of `fine` at i = d (R = `level b d c`, B = b^m, δ = b^(−m−γd/2)): check each argument and the
  hypothesis i ≤ d at i = d; |#A − #(A and stable)| ≤ #failures; the same denominator throughout.
- (e) **The normaliser** (`factors`, `normalizer_lower`): b^k ≤ 2^k·(n)_k for 5k ≤ b and 3b ≤ 4n (each factor
  n − j ≥ 3b/4 − b/5 ≥ b/2: check the induction and the boundary 5k = b); k = 2d with d ≤ b/10 in natural
  division; p_d ≥ 4^(−d), the record's "Throughout the range p_i ≥ 4^(−i)".
- (f) **Size: when is the bound small?** 9π²(4/b^(γ/2))^d is below one only if b^(γ/2) is well above 4, that is
  b > 16^(1/γ), and γ < 1/500 in the record's range: **state the least b at which the bound of `normalized_loss`
  is below 1 for an admissible γ, and the value of `threshold γ η` at η = 1 and γ = 1/501** (as powers of ten).
  Below that size the statement is true and says less than the trivial bound |·| ≤ chance(failures)/p_d ≤ 1/p_d
  only by the factor 9π²b^(−γd/2). The record says "still o(1) after division by p_d" for b → ∞: is
  `uniform_loss` that sentence (uniform in which parameters), and is the threshold's dependence on γ and η only?
- (g) **What it is not**: (1) itself; the transfer from T to d; (5). With (1) NOT in Lean, the stable form of (1)
  is not in Lean either: the statement compares the two left sides only.
- **The claim's rules** (issue 295): "Require both powers and all shorter digit positions, the floor convention
  and a closed perturbation interval including its right endpoint. Allow arbitrary original events so no
  independence from the strip or replacement by continuum measure is needed. Check exact lattice hits, carry
  across a prefix, wraparound, equality s=2d, signed shifts, noninteger N, and a case with b^d greater than sample
  count. Probe a shortened s where stability containment can fail. Verify the falling-factorial normalization up
  to d=floor(b/10) and an explicit condition ensuring uniform decay. Stop or narrow on any failed containment,
  lost grid factor, vacuous uniform bound, or requirement of an extra separation in c and γ. This concerns the
  difference between the two left endpoints of the transfer, not (5) or the underlying transfer (1)."
- **Mutants for B** (exact rationals; small b, d with the strip width replaced as the notes do, and say what that
  replacement leaves untested): s = d and s = 2d − 1 (the notes give b = d = 3, t = 142/239: check it); the right
  endpoint excluded (a case that changes); the weak inequality a ≤ b^d·y made strict; one power only; letters
  k < d − 1; t allowed up to 1 (u > 1); the constant 4 in `powers` lowered to 3 and to 2 (where does each fail);
  3b ≤ 4n replaced by 2b ≤ 4n and d ≤ b/10 by d ≤ b/4 in `normalizer_lower` (find a failing case or report
  room); the threshold with exponent 1/γ in place of 2/γ.

## Pull request 298, `finite-smoothing` (claim 297; target B step (3): one-dimensional Fejér weights on a finite grid, offered as a finite alternative for the kernel estimates of §2.4 and §3)

End statements (namespace `Lumen.Smoothing`): `orthogonal`, `squares`, `block_sum`, `nonnegative`,
`mass_one`, `difference`, `movement`, `translation`, `short_block`, `dominate`, `raw_tail`, `tail_units`,
`tail_one`, `tail`, `compatible`, `cutoff_width`, `record_kernel`. `weight q D x j` = `kernel D (x − j/q)`/q
with the `kernel` of C4.74 (state it as Lean prints it; the notes write |B_D(x − j/q)|²/(Dq)); `Far ρ x`: every
integer z has |x − z| ≥ ρ; `outside q x ρ` = the j < q with `Far ρ (x − j/q)`; `meshSize b m D` = (2D + 1)b^m.
For 0 < D ≤ q and all real x, y: weights ≥ 0; Σ_j weight = 1; Σ_j |weight(x) − weight(y)| ≤ 4πD|x − y|; for every
ρ > 0, Σ over `outside` ≤ 8/(Dρ), and ≤ 1. `record_kernel`: b ≥ 2, any natural i, any real c, γ, q ≥ D =
`cutoff b i c γ`, ρ = b^(−m−γi/2): the four properties, the tail as 8·b^(−γi/2). **The pull request says: a
finite alternative, not the record's convolution; the point x is any real; no quadrature for a discontinuous
function is assumed.**

Points beyond the nine:
- (a) **What it is and what it is not.** The record (§2.4, §3) convolves with F_D ⊗ F_D and uses two facts about
  the kernel: mass beyond ρ is O(1/(Dρ)), and the derivative has L¹ norm O(D). The contribution proves discrete
  counterparts for weights on q fixed nodes. Say exactly which sentence of the record each of `tail`,
  `translation`, `mass_one` stands beside, that the Lean object is a different object from the record's
  convolution, and that whether the rest of §3 can be carried out with it is NOT decided here.
- (b) **Finite Parseval** (`basis`, `values`, `orthogonal`, `coefficient`, `squares`, `block_values`,
  `block_sum`): the D columns e(−aj/q), a < D, on j < q are orthogonal exactly when D ≤ q (differences |a − a′| <
  q); Σ_j |B_D(x − j/q)|² = Dq for every real x. The sharpness: q = D − 1 (the notes: mass 1 + 2/D at x = 0, D > 1:
  check it).
- (c) **The translation bound** (`diff_wave`, `difference`, `cs`, `norm_comparison`, `movement`,
  `translation`): |e(ax) − e(ay)| ≤ 2πa|x − y|; Σ_j |B_D(x − j/q) − B_D(y − j/q)|² ≤ D(2πD|x − y|)²q;
  ||u|² − |v|²| ≤ (|u| + |v|)|u − v|; two Cauchy–Schwarz steps; the constant 4π. All real x, y (the bound is
  trivial where 4πD|x − y| ≥ 2: say so).
- (d) **The tail** (`interior`, `sine`, `short_block`, `chord`, `chord_sq`, `chord_sum`, `swap_bound`,
  `dominate`, `raw_tail`, `tail_units`, `tail`): for dist(t, ℤ) ≥ ρ and Hρ ≥ 1: |B_H(t)| ≤ H/2;
  Σ_{a<H} |e(at) − 1|² = 2H − 2Re B_H(t) ≥ H; |B_D(t)|·|e(at) − 1| = |B_a(t)|·|e(Dt) − 1| ≤ 2|B_a(t)|; so
  H|B_D(t)|² ≤ 4Σ_{a<H}|B_a(t)|²; summed over the far nodes, extended to all nodes, Σ_j |B_a|² = aq for a ≤ q
  (which needs H ≤ q); the choice H = ⌈1/ρ⌉ and the three cases Dρ < 1, ρ > 1, the rest; the constant 8. Ties at
  distance exactly ρ are in the tail (`Far` has ≥).
- (e) **`record_kernel`, `cutoff_width`, `compatible`**: D·ρ ≥ b^(γi/2) from D ≥ b^(m+γi) (no hypothesis on c, γ:
  is D ≥ 1 for every real c, γ and what do `splitIndex` and the real power give for negative values); (2D + 1)b^m
  is a multiple of b^m above 2D.
- (f) **Dependence.** The notes say that neither the power saving nor the discrepancy theorem is a premise:
  list every imported statement actually used (of C4.74: `block`, `wave`, `kernel` and their identities; of
  C4.81: `block_zero`), and say whether every statement of 298 would stand if `equation_two` and
  `equation_four` were withdrawn.
- **The claim's rules** (issue 297): "Check positivity, both sides of zero, arbitrary real offsets, D=1, tight grid
  lengths, a deliberate alias below the usable grid length, exact node hits, ρ at a distance tie, and translations
  crossing the period. Test small grids directly. Require absolute constants independent of q and D, loss linear
  in D for translation and inverse first power of ρ for the tail. Verify stated size conditions allow a multiple
  of b^m in the paper's range. Stop or narrow if forced into an extra power or logarithm, a restriction to
  node-aligned evaluation, or unsupported use of quadrature for a discontinuous indicator. Scope is the kernel
  estimates, leaving construction on the two-torus, (5) and (1) separate."
- **Mutants for B** (exact rational positions; sums at 50 digits or more): q = D − 1 in `mass_one`; the
  translation constant 4π lowered (the largest ratio Σ|Δweight|/(D|x − y|) seen: how close to 4π); the tail
  constant 8 lowered (the largest ratio tail·Dρ seen; the least constant your cases allow); `Far` with a strict
  inequality (a tie); Hρ < 1 in `short_block`; H > q in `raw_tail`; ρ > 1/2 (the far set empty); D = 1; x a
  node, x a half-mesh point, x negative, x and y a full period apart. Report room where a mutant cannot fail.

## Pull request 300, `product-smoothing` (claim 299; target B step (3): the first step of §3, by the finite construction of 298)

End statements (namespace `Lumen.ProductTest`): `mass`, `sup_bound`, `tensor_change`, `lipschitz`,
`ordinary`, `same_floor`, `distant_le`, `cost`, `local_error`, `point_loss`, `grid_error`, `record_error`,
`product_smoothing`. `tensor q D z j` = the product of the two weights of 298; `smooth q D f z` = Σ over the q²
nodes of tensor·f(node); `Small f`: |f| ≤ 2 everywhere; `InSquare`; `Flat B f` (state it as Lean prints it: f
constant on the half-open squares of side 1/B of the unit square); `test W Z G f` = the mean over the sample of
G_j·f(Z_j). For 0 < D ≤ q, `Small` f: |smooth| ≤ 2; |smooth(z) − smooth(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|).
`grid_error`: for ρ > 0, B > 0, `Small` and `Flat B` f, sample points in the unit square, |G_j| ≤ 1:
|test(smooth f) − test(f)| ≤ 64/(Dρ) + 4·#boundary(W, Z, B, ρ)/#W. `record_error`: under the hypotheses of
`equation_two`, q ≥ D, f `Small` and `Flat (b^m)`, any G with |G_j| ≤ 1 on the sample: the error is at most
(64 + 36π²)·b^(−γi/2). `product_smoothing`: the three estimates together for q = (2D + 1)b^m. **The pull request
says: the approximation and regularity step of §3 for a finite construction; no identity with the continuous
convolution; the multiplier need not be independent of the error.**

Points beyond the nine:
- (a) **Against §3's first two paragraphs.** The record: "Convolve f with F_D ⊗ F_D, writing the result as F. The
  change in the expectation is O(b^(−γi/2)) by §2.4 … We have ‖F‖∞ ≤ 2 and ‖∇F‖∞ ≪ D." The Lean F is a sum over
  nodes, a different function. Set the three Lean estimates beside the three of the record and say for each:
  the same statement for a different F, with which constant; the Lipschitz bound in the ℓ¹ distance against a
  gradient bound; f (bounded by two, constant on the b^(−m) squares: the record's f = φ − Πφ: does Πφ keep
  `Flat (b^m)`: yes or no with the reason, though it is not part of the Lean); G (any numbers of modulus ≤ 1 on
  the sample, against the record's G(t)). **Say plainly what the later steps of §3 need of F that is NOT proved
  here** (that F is a trigonometric polynomial of degree at most D or 2D in the convention of C4.81, its
  coefficients, "Smoothing does not increase any coefficient", Σ|F̂|² ≤ 4, the translation average): those are
  claimed separately (issue 301) and must not be recorded.
- (b) **`positive`, `split_sum`, `mass`, `weighted`, `sup_bound`**: the product weights are ≥ 0 and sum to
  one over the q² nodes (through `mass_one` of 298, needing 0 < D ≤ q).
- (c) **`product_diff`, `tensor_change`, `lipschitz`**: |au − bv| ≤ a|u − v| + |a − b|v for a, v ≥ 0; the ℓ¹
  change of the product weights ≤ 4πD(|z₁ − w₁| + |z₂ − w₂|) through `translation` of 298; the factor 2 from
  `Small`.
- (d) **`ordinary`, `same_floor`**: for x, y in [0, 1), x not `closeTo B ρ` and y at circle distance < ρ from x:
  |x − y| < ρ on the line and ⌊Bx⌋ = ⌊By⌋. The cases near 0 and 1 (a = 0 and a = B in `closeTo`), a tie at
  distance exactly ρ (which side is it on: `Far` has ≥, `closeTo` has ≤), B = 1.
- (e) **`cost`, `distant_le`, `local_error`**: off both closed strips each node with both displacements < ρ
  contributes zero (`Flat`); the others at most 4·(far weight in one coordinate × weight in the other, twice);
  two tails of 8/(Dρ) each, times 4: 64/(Dρ). Check the count of the factor (is 64 right, or 32 with care: room).
- (f) **`point_loss`, `grid_error`**: on the strips the bound 4; the mean; the union count of 294's
  `boundary` with ρ as the width; empty sample. **`record_error`**: `in_torus`; 64/(Dρ) ≤ 64·b^(−γi/2) through
  `cutoff_width` of 298; 4p ≤ 36π²·b^(−γi/2) through `fine` of 294: are the arguments of `boundary` here exactly
  those of `fine` (R = `level`, B = b^m, δ = ρ)?
- (g) **Dependence and size**: which statements of 294 and of 298 are used; what stands without each (the three
  generic estimates `sup_bound`, `lipschitz`, `grid_error` do not need 294's `fine`; `record_error` and
  `product_smoothing` do). The range of `record_error` begins at b ≥ 500,010, i ≥ 50,001.
- **The claim's rules** (issue 299): "Check both coordinates, simultaneous hits, torus wraparound, half-open cell
  boundaries and ties, constant and oscillatory complex tests, signed shifts and unequal counts. Include an
  adverse multiplier correlated with the error. Compare direct product sums to the bounds on small grids. Require
  uniform constants with no mesh or cell count loss and a mesh compatible with both the cutoff and digit
  partition. Stop or narrow if control requires an extra power, regularity across boundaries, an unsupported
  quadrature identity for step data or independence of the multiplier. This covers the approximation and
  regularity step. The spectral representation, translations and remaining parts of (5) and (1) stay separate."
- **Mutants for B** (exact rational positions and cells; sums at 50 digits or more): f constant on closed squares
  or with the cell condition dropped (a case where `local_error` fails); `Small` with bound 3; a multiplier of
  modulus 2; q = D − 1; a sample point outside the unit square; one strip only in `grid_error`; open strips (a
  point exactly at distance ρ); the constants 64 and 8π lowered (the largest ratios seen); the multiplier chosen
  as the conjugate phase of the error (the adverse case). Report room where a mutant cannot fail.

## The compile (report `contrib-checks/compile-2026-12-31/REPORT.md`)

The twenty-three contributed Lean modules, unmodified, against our Mathlib, on eventeo in
`~/research/compile1228d/`, by the agent that made it, in its separate folder `sep264/` where the modules of C4.72
to C4.81 were built (100 modules there after the last batch, 126 in the common folder; count both and say so if a
number differs). READ the four `reproduce.sh` (do not run them or any contributed script; each offers
`lake exe cache get` under a variable: never that; three of them extract other pull requests with git: not
needed, the folders are merged). The scan of the brief's rule 5 over the twenty-three files first, and a check
that no new module name collides with one already built in either folder. Read the import lines first; if a file
imports a Mathlib module, its compiled file must already exist in our copy (if it does not, stop and hand back:
nothing of Mathlib is built or fetched). One file at a time under `flock ~/research/pr-lean.lock`, warnings as
errors, each in the foreground with a timeout under ten minutes, each in a call of its own. Imported built modules
(`PTTest`, `PTOrtho` and whatever else the files import): source hashes compared with the working copy. Order:
`BSMode`, `BSCount`, `BSUnion`, `BSRecord` (294); `SMGrid`, `SMWeights`, `SMMove`, `SMAway`, `SMDominate`,
`SMTail`, `SMScale` (298); `EPCarry`, `EPChange`, `EPGrid`, `EPLoss`, `EPFactor`, `EPUniform` (296);
`PSWeights`, `PSMove`, `PSCells`, `PSLocal`, `PSAverage`, `PSGrid` (300) (correct the order if the import lines
require it; say so); then `Check294.lean`, `Check298.lean`, `Check296.lean`, `Check300.lean`: `#check` and
`#print axioms` of every public theorem (16, 28, 16 and 21 by a count of the sources: count them yourself and say
so if a number differs) and `#print` of every definition. Hold file `~/research/keep-up.compile-2026-12-31` first
thing; at the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES
counted with its blank lines, one section per pull request: exit code, warnings, wall time per file; versions;
sha256 of every file; axioms (one line if all are subsets of the three standard ones, every exception by name);
**in ordinary mathematics, and in full as Lean prints them for those marked with a star: for 294 `modes`,
`points`, `closeTo`\*, `boundary`\*, `probability`\*, `record_modes`, `counted`, `strips`\*, `by_scale`\*,
`fine`\*, `coarse`\*; for 296 `letter`\*, `agrees`\*, `stable`\*, `failures`, `chance`\*, `normalizer`\*,
`threshold`\*, `carry`, `failed_digit`, `unstable`, `covered`, `event_loss`, `normalizer_lower`,
`normalized_loss`\*, `uniform_loss`\*; for 298 `weight`\* (with the `kernel` it uses), `Far`\*, `outside`\*,
`meshSize`, `mass_one`\*, `translation`\*, `tail_one`, `tail`\*, `compatible`, `cutoff_width`,
`record_kernel`\*; for 300 `tensor`\*, `smooth`\*, `Small`\*, `InSquare`, `Flat`\*, `test`\*, `sup_bound`,
`lipschitz`\*, `same_floor`, `local_error`, `grid_error`\*, `record_error`\*, `product_smoothing`\***; every
other public declaration in one line; differences from the notes' own accounts. The full printouts of all are in
the logs `Check294.log` to `Check300.log` in any case. In the ordinary-mathematics lines check every index range,
every floor, ceiling and natural subtraction, every denominator and every normalisation against the Lean printout
before writing it. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other
agent's files or work on that machine. If the harness declines the write of the report, the report is returned as
text and not written another way.
