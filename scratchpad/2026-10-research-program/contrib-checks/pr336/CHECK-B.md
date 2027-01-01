# Pull request 336 (`contrib/lumen/parent-integral/`, claim 333): check by referee B

Written 2027-01-01, finished 18:08 UTC (from `date -u`). Method B: `B/FIRST.md` (my derivation from the
recorded definitions, C4.94 and the claim, written at 18:03 UTC before the contributed proofs were read), then
the five Lean modules read line by line as statements and proofs, then my own exact programs (`B/area_check.py`,
`B/constant.py`, outputs `B/*.out`; standard library, exact rationals; run on ivory under `timeout 20`, a few
seconds each, the load read before each run). Lean not compiled by me. The contributed scripts were read, not run.

## Verdict

- `identification` (and `mean`, `real_area`, `flat_integrable`, `parent_integrable`, `integral_parent`):
  **PROVED AS STATED**. For all naturals P > 0, b > 0, every u in `nodes P` and every φ with `Flat (P*b) φ`, the
  normalised Lebesgue integral over the half-open parent equals C4.88's equal-weight mean over the b² lower-left
  child corners. An exact identity, no error term, no limit of samples, no boundedness or measurability of φ.
- `centered`, `contains`, `at_torus`: **PROVED AS STATED**; the hypothesis 0 < m of `at_torus` is room (the
  identity also holds at m = 0, below), not a defect.
- `five`: **PROVED AS STATED, given C4.94's `paired` and C4.88's `split_gap` as their Lean sources state them.**
  Its hypotheses are exactly those of `paired`, in the same order; the same `empirical`, multiplier, exponent
  and constant; only the factor `differenceTest b m φ (torus (curve R t))` is replaced by
  φ(torus(curve R t)) − `mean (b^(m−1)) φ (address (b^(m−1)) (torus (curve R t)))`.
- Generic lemmas (`side`, `tile`, `measurable_tile`, `area`, `mem_side`, `inside`, `in_square`, `addressed`,
  `corner`, `refine_side`, `partition`, `separate`, `flat_cell`): proved as stated (read; all need only P > 0,
  and b > 0 where b occurs).
- No error, no gap, no counterexample, no hypothesis that nothing satisfies, no vacuous hypothesis.
- Limits (not errors): flat tests only; the finite smoother of C4.84 to C4.88 is untouched; `five` has the range
  of C4.94 (b ≥ 500,010, i ≥ 50,001) and no content at any reachable size. Conjecture 4 is OPEN and nothing
  here bears on it.

## FIRST.md against the contribution

My derivation (FIRST.md (I)): on T = tile P u, ⌊Pbx⌋ = b⌊Px⌋ + a with 0 ≤ a < b, so T is the disjoint union of
the b² children; u < P puts every child inside [0,1)², so `Flat (P*b)` makes φ equal everywhere on each child to
its value at the child's lower-left corner `point (P*b) (combine b u a)`; integrable as a finite step function;
∫_T φ = Σ_a φ(corner)/(Pb)², divided by 1/P². The Lean proof is this argument step for step: `refine_side`
(the floor of b(Px − j)), `partition`, `separate` (via `addressed` at level Pb), `flat_cell` (pointwise EqOn,
not a.e.), `flat_integrable` (`IntegrableOn.congr_fun` of a constant on a measurable set of finite measure: no
measurability of φ needed), `integral_biUnion_finset`, `setIntegral_const`, `real_area`. I expected the weak
point to be a silent 0 from a non-integrable φ; integrability is proved from `Flat (P*b)` and the node
hypothesis alone and is fed into `integral_biUnion_finset`, so it cannot occur. (II) and (III) as expected.
One expectation of FIRST.md confirmed by computation: m > 0 is not needed for the identity of `at_torus`.

## Point (a): the tiles

- `side P j` = [j/P, (j+1)/P) (Lean: `Set.Ico (↑j/↑P) ((↑j+1)/↑P)`), closed left, open right; `tile P u` the
  product. `mem_side` (P > 0, j : ℕ, any real x): x ∈ side P j ⟺ ⌊P·x⌋ = j (Int.floor; for x < 0 both sides
  are false since j ≥ 0). `area`: `volume` of ℝ×ℝ rewritten by `Measure.volume_eq_prod`, product of two
  Lebesgue lengths 1/P, = ofReal(1/P²); `real_area` its real form. P = 0 is excluded everywhere it matters (at
  P = 0 Lean's side is [0, 0) = ∅ and `nodes 0` is empty).
- `inside`, `in_square`: u ∈ nodes P gives tile P u ⊂ [0,1)². `addressed`: z ∈ tile P u gives C4.88's
  `address P z` = u (toNat of the floor). `corner`: `point P u` ∈ tile P u. `contains`: every z of the square
  lies in tile P (address P z).
- Against C4.94/C4.88: `average P b φ u` evaluates φ at `point (P*b) (combine b u a)`, a ∈ nodes b, which are
  exactly the lower-left corners of the children tile (P*b) (combine b u a); the parent of a point is
  `address P z` (floors) in both C4.88's `residual` and here. **The parent of a point on an internal boundary is
  the same as in C4.94** (the right/upper parent): claim 333's kill rule on parents is met. Exact: at 925 small
  sample points 7 lie on an internal parent line; there the left/lower parent has a different area mean in
  7 of 7 (so the convention matters on the sample, as C4.94 recorded).

## Point (b): `refine_side`, `partition`, `separate`

A parent is the union of exactly the b² children indexed by a ∈ nodes b through `combine b u a` =
(a.1 + b·u.1, a.2 + b·u.2) (a = offset inside the parent); pairwise disjoint (`separate`, Set.PairwiseDisjoint
over the coerced finset). The top and right edges of a parent belong to the next parent (half-open), and the
top/right edges of the unit square belong to no tile of a node. Checked exactly on 1,604 lattice points of
half-step 1/(2b^m) (lines, corners, zero and final addresses) for (b, m) = (3,2), (2,3), (4,2).

## Point (c): `mean` as Lean defines it; `Flat`, `average`

- `mean P φ u` = (∫ z in tile P u, φ z) / ↑(volume.real (tile P u)) (Bochner set integral, real area cast to ℂ).
- Integrability on the parent is PROVED from flatness alone (`parent_integrable`: hypotheses 0 < P, 0 < b,
  u ∈ nodes P, `Flat (P*b) φ`; no measurability, no bound). Values on the excluded edges or outside the unit
  square enter nowhere: `Flat` (C4.85, `product-smoothing/PSCells.lean`, namespace `Lumen.ProductTest`) and
  `UnitTest` constrain φ on [0,1)² only, and every set integrated and every corner evaluated lies in it.
- `average` is recorded in C4.88 (`digit-centering/DCResidual.lean`, `Lumen.DigitCenter`), used by C4.94:
  (Σ_{a ∈ nodes b} φ(point (P b) (combine b u a))) / b², the equal-weight mean over the b² child corners. Yes.

## Point (d): `identification`

Derived in FIRST.md before reading the proof (above). The node hypothesis is used (children inside the square,
through `combine_mem` of C4.88 and `node_in` of C4.85); it excludes tiles leaving the square, where `Flat` says
nothing: in my neighbouring-parent mutant 45 of 165 shifted parents leave the square and the test there is
unconstrained. Nothing is a limit of finite samples: only the Lebesgue measure of boxes and finite additivity.

## Point (e): `centered`, `contains`, `at_torus`

- `centered`: under the hypotheses of `identification`, ∫ over tile P u of C4.88's `residual P b φ` is 0 (the
  residual equals φ − mean on the tile, pointwise, by `addressed` and `identification`).
- `at_torus` (0 < b, 0 < m, `Flat (b^m) φ`, any v): `differenceTest b m φ (torus v)` = φ(torus v) −
  mean (b^(m−1)) φ (address (b^(m−1)) (torus v)). torus v is always in the square (Int.fract), so the `if` of
  `residual` is taken and the replacement is pointwise, also at sample points on subdivision lines (the notes'
  remark that a.e. equality would not do is right). m = 1: P = 1, the parent is the whole square; deeper: P =
  b^(m−1) > 1. Zero and final addresses: in the lattice test above, 0 failures.
- **m = 0 (mutant): the identity still holds.** Natural subtraction gives P = b^0 = 1, and `Flat (b^0) = Flat 1`
  forces φ constant on the square, so both sides vanish; the same holds if φ is only flat at level b = 1·b
  (18 of 18 exact cases, `area_check.out` line 3e). The Lean proof uses m > 0 only for b^(m−1)·b = b^m. So 0 < m
  is room, not necessity; harmless, since `five` obtains it from `split_gap`.

## Point (f): `five` against `paired`, word for word

Both printouts (`compile-2027-01-01c/logs/Check336.log`) agree with my reading of the sources: twelve
hypotheses identical (2 ≤ b, 0 < c, 0 < γ, 100γ < min c (1−4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10,
b^((1−c+6γ)d) ≤ N, ∀ ξ, `UnitTest φ`, `Flat (b ^ splitIndex c i) φ`, `Shift.bounded (level b i c) N ξ U`);
the same `have m`, `have R`, plus `have P := b^(m−1)`; the same `empirical N ξ`, the same weight
U(`Shift.digits R t`); the same constant (64+36π²)+(32+40π+36π²)+√(16π²+1024π+837) and exponent −(γi/2).
Recomputed at 60 digits: parts 419.305758…, 512.969464…, 64.899187…, sum C = 997.1744105954719…, equal to
96+40π+72π²+√(…), inside [997.174410, 997.174411]. m > 0 comes from `split_gap` (C4.88: 0 < γ,
100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i, all hypotheses of `five`), first conjunct; b > 0 from 2 ≤ b. The proof is
`simpa only [at_torus …] using paired …`: a pointwise rewrite of the integrand. Sample check: at 925 sample
points (five (b, m, i) small triples, N ∈ {40, 64, 81}, ξ ∈ {0, 1/3, 1/7, 1/2}; 14 on a child line, 7 on a
parent line) C4.88's residual form and the area form agree exactly at every point.

## Point (g): what it closes and what not

Closes, in Lean, the identification named open in C4.94 ("its identification with the area average … on
paper"), for tests flat at b^(−m), as an identity with no error term, and restates display (5) with the
normalised area integral over the half-open floor parent. It says nothing about the record's convolution,
about the finite smoother against it, about tests not flat at b^(−m) (the mutant below fails), about the
original correlation, §4 or the iteration.

## Point (h): the rules of claim 333, one by one

1. No continuity: met (none assumed). 2. No assumption on values outside the unit square: met. 3. Parent
choice on a boundary unchanged: met (floors, `address`, as in C4.88). 4. Area not a limit of finite samples:
met. 5. Original error and sample weights kept: met (word for word, above). 6. Integrability required and
correct parent area: met (`parent_integrable`, `real_area` = 1/P²). 7. m = 1 and deeper, zero and final
addresses, internal boundaries, nonconstant complex child values: met (their check and mine). 8. Negative
controls for the wrong normalisation and the wrong parent: present; the wrong-parent control of `check.py` is
weak (it only asserts that the means of parents (0,0) and (1,0) differ, it does not move a boundary point);
mine moves the 7 parent-line sample points to the left/lower parent (7 of 7 differ) and shifts every parent.

## The nine common questions

1. **Proved as stated**: yes for all twenty theorems (reading; the end statements also on every exact case I
   computed: 0 failures in 1,036 + 364 parents, 925 sample points, 1,604 lattice points). Lean not compiled by me.
2. **The record's object**: the record's Πφ is "its average on each parent square of side b^(1−m)"; `mean` at
   P = b^(m−1) is that average as a normalised Lebesgue integral over the half-open floor parent (record §1 "use
   floors"); normalisation 1/P² (the parent's area), not 1/P or the child area. Same grid, shift, window and
   multiplier class as C4.94.
3. **Hypotheses**, as printed: `identification`/`centered`: 0 < P, 0 < b, u ∈ nodes P, `Flat (P*b) φ` (jointly
   satisfiable, e.g. P = b = 1, φ = 0); `at_torus`: 0 < b, 0 < m, `Flat (b^m) φ`; `five`: those of `paired`
   (satisfiable from b ≥ 500,010 as recorded at C4.94; the record's choice meets them for large b exactly as for
   C4.94). None vacuous, none impossible.
4. **Constants and mutants** (`area_check.out`): normalisation 1/P: fails on 162 of 165 parents, equal on the 3
   with P = 1 (at m = 1 the mutant cannot fail: room there; in the record's range m is large); closed tiles:
   `mem_side`/`separate` fail (x = 1/6 lies in the closed sides 0 and 1 at P·b = 6, floor gives 1 only), but the
   integral identity survives (boundaries are null; the Lean route through disjoint unions and `flat_cell`
   would break, the statement would not); neighbouring parent: 165 of 165 differ; φ flat only at a level Q with
   Q ∤ Pb (Q = Pb+1, 2Pb, Pb²): corner mean ≠ area mean on 270 of 270 parents (flatness at P·b is necessary);
   b = 1: holds (included in the 364 parents: one child, the corner value); m = 0: holds (room, above); φ not
   integrable away from the tile: cannot fail (both sides read φ on the tile only; room). Divide by the child
   area (the notes' control): differs on 1,034 of 1,036 with my test; the two equal parents are those where my
   test's mean is 0, where that mutant cannot fail (the notes' test has positive real part, so theirs is 1,036).
5. **Rules of claim 333**: all met (point (h)).
6. **Contributed controls**: reproduced with own code: 1,036 parents (Σ over b = 2..5, m = 1..3 of b^(2m−2)),
   21,546 corners (Σ b^(2m)), identity on all; the 8 wrong-parent cases are b = 2..5, m = 2, 3 (P > 1), count
   reproduced, substance weak (point (h) 8).
7. **Differences from the recorded text**: explicit constant (inherited from C4.94); narrower: flat tests only
   and the finite smoother (as C4.94); wider: the multiplier bounded on realized pairs only, any real ξ (as
   C4.94). The identification itself: none (an exact identity).
8. **The record may state**: "In Lean, for P, b ≥ 1, every node u of the P-grid and every complex φ constant on
   the half-open cells of side 1/(Pb) inside [0,1)² (no bound, measurability or continuity; nothing off the
   square), φ is integrable on the half-open parent and its normalised Lebesgue integral there equals the
   equal-weight mean over the b² lower-left child corners of C4.88/C4.94; hence display (5) in C4.94's form holds
   with the area average over the floor parent of side b^(1−m), same hypotheses and constant C₀." It must not
   state: anything for tests not flat at b^(−m); anything about the record's convolution or the finite smoother
   against it; §4, (1), the stable form; content at a reachable size; anything on conjecture 4 beyond "open".
9. **Nothing should stop the recording.**

## Dependence (which statements stand if an input is withdrawn)

Uses, as given: C4.94 `Lumen.Replacement.paired` (all its hypotheses, once); C4.88 `split_gap` (first
conjunct), `address_mem`, `combine_mem`, and the definitions `average`, `child`, `residual`, `differenceTest`,
`UnitTest`, `address`; C4.85 `Flat`, `InSquare`, `node_in`; `nodes`, `point`, `torus`, `curve` (`Lumen.PolyTest`),
`combine`, `Idx` (`Lumen.Parent`), `Shift.digits`, `Shift.bounded` (C4.93), `empirical` (C4.90), `splitIndex`,
`level` (`Lumen.Saving`). Without `paired` or `split_gap` only `five` falls; without `address_mem` also
`at_torus`; without `node_in` also `flat_cell`, `flat_integrable` and everything after them; without
`combine_mem` also `parent_integrable`, `integral_parent`, `identification`, `centered`, `at_torus`; the
tile and partition lemmas stand on Mathlib alone. No doubt about an earlier link arose.

## Range

Generic statements: all P ≥ 1 and b ≥ 1 (and m ≥ 1 in `at_torus`), no size condition. `five`: from b ≥ 500,010
and i ≥ 50,001 as C4.94; at the smallest admissible point γi ≈ 100, so the bound is about 997·500010^(−50) ≈
10^(−281.95) (recomputed: 50·log10 500010 = 284.95, log10 C = 2.999), below the trivial bound 2 on the whole
range, and it says nothing at any reachable size.

## Slips

- Notes, `five` paragraph: "Assume additionally |φ| ≤ 1 … and |U(k)| ≤ 1": these are C4.94's own hypotheses,
  not additional ones; and the paragraph does not restate the flatness of φ at b^(−m) (`Flat (b^m) φ`), which
  `five` does assume (it appears only earlier, at level Pb, for `identification`). Wording only; the Lean is right.
- Notes, controls: "Assigning the first internal vertical boundary to the left failed" describes more than
  `check.py` does (it compares two neighbouring parent means; no boundary point is reassigned).
- Assignment: "`mean P φ u` equals C4.94's `average P b φ u`": `average` is C4.88's definition (used by
  C4.94). "20 theorems and 3 definitions": confirmed (7+3+6+3+1 theorems; `side`, `tile`, `mean`). Its guessed
  namespaces for the cited declarations are right as the log prints them (`Lumen.DigitCenter.average`,
  `Lumen.ProductTest.Flat`, `Lumen.PolyTest.nodes`, `Lumen.DigitCenter.address`, `Lumen.DigitCenter.split_gap`,
  `Lumen.Saving.splitIndex`, `Lumen.Saving.level`, `Lumen.PolyTest.torus`, `curve`).

## What stays outside Lean

(ii) of the assignment holds: only flat tests and the finite smoother; nothing identifies the finite smoother
with the record's convolution. The paper step "the record's φ is constant on the floor cells of side b^(−m)" is
the hypothesis `Flat (b^m) φ` itself. Nothing here is the count of heads, (b), (Q) or conjecture 4.

## Lean files and the compile

Scan of the five modules for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. Imports: `PRRecord` and
`Mathlib.MeasureTheory.Integral.Prod` (Tile), then a linear chain. `reproduce.sh` and `check.py` do nothing but
build and compute (`reproduce.sh` writes in a `mktemp -d` folder it removes, offers `lake exe cache get` under
`GET_CACHE`); nothing suspicious. The compile report `REPORT.md` did not exist when my verdicts were written
(18:07 UTC); the log `logs/Check336.log` and the five module logs did: all five modules exit 0 with warnings as
errors, source sha256 identical to the working copy (ec5ed229…, 43f4183b…, 36f0bdf9…, 6f3da2f8…, 12a9ddab…),
every theorem on propext, Classical.choice, Quot.sound only; the printed `side`, `tile`, `mean`,
`identification`, `centered`, `contains`, `at_torus`, `five`, `paired`, `split_gap` and the cited definitions
agree with my reading of the sources, character for character in substance.

## Rule breaches of my own

None. No contributed script run; no git command; nothing computed on the M4 (not needed: each run a few
seconds on ivory, load ≤ 0.45 before each); nothing under /tmp; no process of mine left running.
