# Check B of pull request 318 (`contrib/lumen/paired-replacement/`, claim 317), referee B

Written 2027-01-01 06:21 UTC. Method B: from the record's definitions, own programs (exact rationals and Gaussian
rationals, standard library only), mutants. Lean not compiled by me. The statements of 314 (`translated_test`,
`record_params`, `step_size`) and 316 (`translation`, `bounded`, `digits`) are taken AS GIVEN, as their Lean
sources state them; I did not referee them. Files: `pr318/B/FIRST.md` (written before the notes and proofs were
read), `pr318/B/b318.py` (own program), `pr318/B/consts.py`, outputs `pr318/B/out*.txt` (in `outFE.txt` the complex numbers print without a sign between the parts: a display slip of a first version, values unchanged), `consts.out`.

## Verdict

**PROVED AS STATED, given the statements of 314 and 316 as their sources state them and given a clean compile;
confirmed on every case computed.** `root_loss` and `combine`: proved (generic; each step re-derived; the
hypotheses B ≥ 1, x ≥ 0, C ≥ 0, D ≥ 0 are each needed). `paired`: the glue is exact (same sample, multiplier,
normalisation, polynomial, H; details below). No error, no gap in Lean. One step is outside Lean, by the notes'
own account: the identification of Lean's corner mean with the record's area average (i); it holds on paper under
the floor convention (children closed on the left and bottom) and the hypothesis `Flat (b^m)`, with m ≥ 1, and
fails under the other convention or without `Flat` (computed). **Conjecture 4 is OPEN; nothing here decides it.**

## Statement that may be recorded

For b ≥ 2, c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, real N ≥ b^((1−c+6γ)d) and any real
ξ, with m = ⌊ci⌋, R = b^(i−m), k = (⌊Rt²⌋, ⌊Rt³⌋), z = R(t², t³) − k, the sample t_j = (j+ξ)/N ∈ [1/2, 3/4)
(count measure): for every U: ℤ² → ℂ with |U| ≤ 1 on the realized pairs and every φ: [0,1)² → ℂ with |φ| ≤ 1
and constant on the half-open (floor-convention) squares of side b^(−m),
|E_j U(k)·(φ(z) − b^(−2)Σ_{a∈[0,b)²} φ((b⌊b^(m−1)z⌋ + a)/b^m))| ≤ C₀·b^(−γi/2),
C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837) ∈ [997.174410, 997.174411]; proved in Lean given C4.88 and the end
statements of 314 and 316; on paper only (not in Lean): the corner mean equals the record's area average Πφ, so
this is display (5) of C4.37 §3 with an explicit absolute constant on its range (b ≥ 500,010, i ≥ 50,001). It
must not state: (1), the recursion of §4, a bound for tests not flat at b^(−m), anything for multipliers that read
a digit beyond the prefix, anything at a reachable size, anything about conjecture 4.

## Q1. Proved as stated? (B: every case computed, own programs)

- `root_loss` (‖z‖² ≤ C·B^(−3x), B ≥ 1, x ≥ 0, C ≥ 0 ⇒ ‖z‖ ≤ √C·B^(−x/2)): √(C·B^(−3x)) = √C·B^(−3x/2) ≤
  √C·B^(−x/2). Each hypothesis is needed: 0 < B < 1 or x < 0 reverses the last step; C < 0 makes √ of a
  negative bound meaningless (Lean's √ would give 0). Sound.
- `combine` (a, p, z complex): ‖a‖ ≤ ‖a − p‖ + ‖p − z‖ + ‖z‖ ≤ A·B^(−x/2) + D·B^(−x) + √C·B^(−x/2) and
  D·B^(−x) ≤ D·B^(−x/2) for D ≥ 0, B ≥ 1, x ≥ 0. h₁ is stated as ‖p − a‖: `norm_sub_rev` turns it into ‖a − p‖;
  orientation correct. A may have any sign. Sound.
- `paired`: the three inputs are instantiated as follows (read from the source; the instantiation is checked by
  Lean's elaboration, which I did not run): x = γi, B = b (1 ≤ b from 2 ≤ b), a = the empirical mean of
  U(digits R t)·differenceTest(torus(curve R t)), p = the same with F = poly D (coeff q D f), z = the same with
  meanShift H (R/N) F. On paper every identification holds (Q2 and point (c)). Confirmed on every case computed:
  the left side itself could only be evaluated on small cases (Q4), where no hypothesis of the record holds.
- The bound, at the smallest admissible point (b = 500,010, i = d = 50,001, c = 1/5, γ = 100/50,001, so γi = 100
  exactly; all hypotheses verified in exact rationals): C₀·b^(−50), log₁₀ = −281.95. Since γi ≥ 100 throughout the
  range, the bound is at most C₀·b^(−50) < 10^(−281) everywhere on it; it is below the trivial bound 2 (|U| ≤ 1,
  |f| ≤ 2) at every admissible point (C₀·b^(−50) < 2 already at b = 2). Nothing at a reachable size.

## Q2. The record's object? Display (5) item by item (point (a))

| Item of (5) | Lean `paired` | |
|---|---|---|
| tests: complex φ, ‖φ‖ ≤ 1, constant on half-open squares of side b^(−m) | `UnitTest φ` (on [0,1)²), `Flat (b^m) φ` (equal floors of b^m z ⇒ equal values) | same (floor convention; the record's "use floors" in §1) |
| difference: φ − Πφ, Πφ the AREA mean on the parent of side b^(1−m) | φ − equal-weight mean of φ at the b² child lower-left corners (`differenceTest` = `residual (b^(m−1)) b`) | same value for flat φ, on paper only (point (b)) |
| multiplier G: complex, ‖G‖ ≤ 1, depends only on the first r digits of t², t³ | U(⌊Rt²⌋, ⌊Rt³⌋), ‖U‖ ≤ 1 only at realized pairs | same class; hypothesis weaker (more) |
| average: grid points of I = [1/2, 3/4), count measure, no shift on the left | `empirical N ξ`: Σ over W = [⌈N/2 − ξ⌉, ⌈3N/4 − ξ⌉) ∩ ℤ, divided by #W | same |
| shift ξ | 0 ≤ ξ < 1 in §1; Lean any real ξ | more |
| exponent | b^(−γi/2) | same |
| constant | "≪", may depend on c, γ; "b sufficiently large" | absolute C₀ ≈ 997.17, every b in range: more |
| uniformity | in ξ, N, d, G, φ (§1 "uniformly in all other parameters") | all quantified; nothing else enters |
| range | T ≤ i ≤ d ≤ b/10, T fixed ("for example ⌈100/γ⌉") | T = ⌈100/γ⌉, d ≤ ⌊b/10⌋: the record's example |

The prefix pair is exact: t ∈ [1/2, 3/4) gives t² ∈ [1/4, 9/16), t³ ∈ [1/8, 27/64), both in [0, 1), so ⌊Rt²⌋ with R = b^r is the
integer of the first r fractional digits, leading zeros kept (part A: long division against the floor formulas,
all cases). R = `level b i c` = b^(i−m) with natural subtraction, exact since m ≤ i (`split_le`, c ≤ 1).

## Q3. Hypotheses

As printed in the source: 2 ≤ b; 0 < c; 0 < γ; 100γ < min c (1 − 4c); ⌈100/γ⌉₊ ≤ i; i ≤ d; d ≤ b/10 (natural
division); b^((1−c+6γ)d) ≤ N; ξ real; `UnitTest φ`; `Flat (b^splitIndex c i) φ`; `Shift.bounded (level b i c)
N ξ U` (∀ j ∈ W, ‖U(digits R (sample ξ N j))‖ ≤ 1). They hold together (the point above). They are exactly the
record's §1 parameters with T = ⌈100/γ⌉ and (5)'s hypotheses on G and φ; no extra assumption (claim rule 1).

## Q4. Constants and my computations (mutants under "Mutants")

- C₀: 64 + 36π² ∈ [419.305758, 419.305759] (C4.88), 32 + 40π + 36π² ∈ [512.969464, 512.969465] (316),
  √(16π² + 1024π + 837) ∈ [64.899187, 64.899188] (314); sum 96 + 40π + 72π² + √(…) ∈ [997.174410, 997.174411],
  with rational bounds for π (`consts.out`). The sum (64+36π²) + (32+40π+36π²) = 96 + 40π + 72π²: exact.
- All cases below are small (b ≤ 10, i ≤ 6, #W ≤ 400): outside every large-scale hypothesis; they test the
  conventions (floors, parents, corners, window, normalisation, signs), not the estimate. The record's sizes
  cannot be enumerated.
- Part A (`outAB.txt`), digit slicing against the floor formulas: b ∈ {2,3,4,5,10}, r ∈ {0,…,3}, m ∈ {1,2,3},
  N ∈ {16, 57/2, 64, 100, 125/3}, ξ ∈ {0, −1/4, −3, 7/3, 1/2, −11/5}: 1800 cases, 22,500 sample points. The
  Lean window [⌈N/2 − ξ⌉, ⌈3N/4 − ξ⌉) equals the brute-force set {j : 1/2 ≤ (j+ξ)/N < 3/4} in every case; for
  every point, long division of t² and t³ gives: first r digits = ⌊Rt²⌋, ⌊Rt³⌋; next m digits = ⌊b^m z⌋; next
  m − 1 digits = ⌊b^(m−1) z⌋ (Lean's `address`); digit r + m = the offset in the parent; every one of the b²
  corners lies in [0,1)², in its own child and in the parent u. Boundary hits: 1039 points on a child line, 561 on
  a parent line, 382 at a child corner, 219 with a coordinate of z equal to 0 (terminating expansions), 360 at
  t = 1/2: all assigned by floors as §1 says.
- Part B (`outAB.txt`), corner mean against the area mean (area mean evaluated at the centres of the cells on
  which the test is constant, no boundary convention involved), b ≤ 5, m ≤ 3, three tables, all parents: flat
  tests 3108/3108 equal; tests flat only at b^(−m−1) 3108/3108 different; the (·,·] convention 2832/3108
  different; upper-right corners with the floor convention 2832/3108 different (the equal ones are coincidences of
  the tables). The (·,·]-convention test violates Lean's `Flat` (equal floors, values 1 and −i).
- Part C (`outCD.txt`), the left side computed directly, b ∈ {2,3,4}, r ∈ {0,2,3}, m ∈ {1,2}, N ∈ {32, 113/2},
  ξ ∈ {0, −1/4, −3, 5/2}, two flat tables and complex multipliers varying with k: 288 cases; corner form = area
  form EXACTLY in 288/288; all sums nonreal; multiplier non-constant on the sample in 192; constant test gives 0 in
  288/288; max |left side| 0.804 (informative only). A test flat at b^(−m−1) but not at b^(−m) (b = 3, r = 2,
  m = 1): corner form 0.084 + 0.368i, area form 0.158 + 0.061i: they differ, as they must.
- Part D (point (e), the notes' obstruction): φ(z) = (−1)^⌊b^m z₁⌋, multiplier G = φ(z(t)) (reads digit r + m of
  t², the child digit): for even b the left side is EXACTLY 1 in 144/144 cases (b ∈ {2,4,6,10}, r ≤ 2, m ≤ 3,
  negative ξ included); for odd b (no cancellation on parents: Πφ = ±1/b) it lies in [0.79, 1.15]. On paper: for
  even b, Πφ = 0 on every parent (the last digit runs over b/2 even and b/2 odd values) and G·f = φ² = 1 pointwise,
  so the left side is 1 on every nonempty sample, at every size, admissible ones included: the notes' claim holds.
  G is not a prefix function (b = 4, r = 1, m = 2: two sample points with k = (1, 0) and different signs), so it
  is outside `bounded`/`digits`; the obstruction shows the prefix restriction cannot be dropped. **One digit beyond
  the prefix** (digit r + 1 of t² and t³, i.e. the first digit pair of z): at m = 1 that digit IS the child digit,
  so the same example gives 1 (computed: best |E G f| over such G is 1.000 at b = 2, 4); at m ≥ 2 it is a parent
  digit; the small cases give best values 0.17 to 0.32 against 0.06 to 0.32 for prefix-only G (no conclusion at
  these sizes). Lean's statement does not cover such G; in the range m ≥ 100γi − 1 > 1, so the m = 1 obstruction
  is not in the range; whether (5) holds for one extra digit at m ≥ 2 is neither claimed nor tested (my
  expectation: the record's translation step survives with a cost O(b^(1−γi)), unproved).
- Part F: see Q6.

## Point (b): the corner mean against the area average (identification (i); on paper, NOT in Lean)

`differenceTest b m φ z` = φ(z) − b^(−2)Σ_{a∈[0,b)²} φ(((a₁ + b·u₁)/b^m, (a₂ + b·u₂)/b^m)) with
u = (⌊b^(m−1)z₁⌋.toNat, ⌊b^(m−1)z₂⌋.toNat), for z ∈ [0,1)² (else 0; torus points are always in [0,1)²).
The argument, checked completely: (1) m ≥ 1 (`split_gap`, in C4.88's proof; in the range m ≥ 9,999), so
P = b^(m−1) is an integer, parents [u/P, (u+1)/P)² tile [0,1)², and u ∈ [0, P)² (the `toNat` is harmless).
(2) The parent u is the disjoint union of the b² half-open children with indices b·u + a, a ∈ [0,b)², each of
area b^(−2m). (3) The lower-left corner (b·u + a)/b^m has ⌊b^m·corner⌋ = b·u + a, so it lies in its own child
under the floor convention, and in [0,1)² (coordinates ≤ (b^m − 1)/b^m), where φ is defined and bounded.
(4) `Flat (b^m)` gives φ(corner) = the constant value of φ on that child, so the area mean b^(2m−2)∫_parent φ =
b^(−2)Σ_a (child value) = the corner mean. No integration theorem beyond the area of a square. Boundary points: z
on a child or parent line or at a corner is assigned by floors to the child/parent on its right/top, the same
assignment as `Flat` and as §1's "use floors at terminating expansions". **Holds exactly under: m ≥ 1; children
closed on the left and bottom, open on the right and top; φ constant on those children.** Fails: (i) with the
(·,·] convention (φ constant on squares open on the left): the lower-left corner lies in the neighbouring child (at
a = 0 in the neighbouring parent, at u = 0 across the torus seam) and the corner mean is a shifted mean — and such
φ violates Lean's `Flat`, so Lean says nothing about it; (ii) for φ not flat at b^(−m): one point per child is not
the area mean. m = 0: Lean's b^(0−1) = 1 = b^(1−1), so `differenceTest b 0 = differenceTest b 1`; with `Flat 1` φ is
constant and f ≡ 0; outside the range anyway. Computed: part B and part C.

## Mutants

| Mutant | Result |
|---|---|
| `Flat` dropped | FAILS. φ = indicator of the set of sample points z_j that are not child corners, U ≡ 1: left side = (#non-corner points)/#W, computed 15/16 (b = 2, one point, t = 1/2, is a corner), 14/14, 50/50. On paper at every admissible size: with irrational ξ no z_j is a corner, the left side is 1 > C₀b^(−50). |
| `bounded` dropped | FAILS. U ≡ M on the sample: left side M·‖E f‖; computed E f = −0.1217 + 0.2330i ≠ 0 (b = 3, r = 1, m = 2), unbounded in M. |
| exponent −γi in place of −γi/2 | `combine` with B^(−x): FAILS (a − p = B^(−x/2), p = z = 0, A = 1, C = D = 0, B = 4, x = 2: ‖a‖ = 1/4 > 1/16). `paired` with b^(−γi): cannot be tested at any computable size; its proof breaks at C4.88's term, which is only b^(−γi/2). Room, not a pass. |
| test constant on parents | CANNOT FAIL: f ≡ 0 under the corner mean (computed on all samples tried; on paper: all b² corners lie in the same parent). A control, reported as room. |
| own: (·,·] convention | corner ≠ area mean on most parents (part B); violates `Flat` (equal floors, different values). |
| own: upper-right corners with the floor convention | corner mean ≠ area mean (part B). |
| own: multiplier reading the child digit / one digit beyond the prefix | left side 1 (even b, any m; at m = 1 one extra digit suffices). |

## Q5. The rules of claim 317, one by one

1. "Stop or narrow if I need extra parameter assumptions": met (the hypotheses of C4.88's `prepared_test`, plus
   `bounded`; nothing else).
2. "a different centering or sampling law": met (the centering is C4.88's `differenceTest`, the record's φ − Πφ on
   paper; the sample is the window of C4.80/C4.90 with the count measure).
3. "a bound on unrealized prefixes": met (`bounded` only at realized pairs; U unconstrained elsewhere).
4. "a growing loss": met (absolute constant C₀).
5. "Check the actual floor step, orientation of differences and square-root exponent": met (H = `steps`,
   ⌊b^(−γi)N/R⌋, with H·R/N ≤ b^(−γi) < (H+1)R/N checked at thresholds; `norm_sub_rev` in `combine`; −3x/2
   relaxed to −x/2 in `root_loss`).
6. "independent tiny controls with negative shifts, boundary hits, complex and constant tests, a varying prefix
   multiplier and a failure when the prefix restriction is dropped": met in `check.py` (Q6), its failure control
   only at R = 1; reproduced and extended with my own code.
7. "Lean proof and axiom audit intended": the Lean proof is there (scan clean); the axioms are the compile's
   (see "The compile").

## Q6. The contributed controls (`check.py`, read, not run)

Its case grid recomputed with my own code (exact Gaussian rationals, not floats): 216 cases, fine hits 100, coarse
hits 40, varying multipliers 144, nonreal sums 104, constant tests zero: every number agrees. Its 36 floor checks
(H = ⌊G⁻¹/β⌋ = h − [offset < 0] at N = (3hGR + offset)/3): 36/36. Its `negative()` uses R = 1 (r = 0, the sign of
the first digit of t², i.e. m = 1 only); my part D covers m ≤ 3, r ≤ 2 and odd b. Its square-root line
(√(9/G³) ≤ 3/√G) is a float check; `consts.py` and the algebra above replace it.

## Q7. Differences from the recorded text

- Corner mean in place of the area average: explicit form, equal for flat φ on paper ("explicit form", not in Lean).
- |U| ≤ 1 only on realized pairs; any real ξ; absolute constant; every b in range: "wider" / "explicit constant".
- The Lean route is finite smoothing (C4.85, node sum), translation with the multiplier at the ORIGINAL floors
  (316), and a sampled bound for the translated average (314), not the record's convolution, (6) as an integral,
  or its unfreezing: a different proof of the same display; (5) itself is the same statement ("explicit constant").
- T fixed to ⌈100/γ⌉ (the record's example): "narrower" in T only, immaterial.
- No error.

## Q8. What the record may state / must not state

See "Statement that may be recorded" above. It may say display (5) of C4.37 §3 is in Lean for the corner-mean form
with the constant C₀, given C4.88 and the end statements of 314 and 316, the identification with the area average
on paper. It must not say: that the identification is in Lean; (1); §4; the stable form; a threshold; a bound at a
reachable size; anything about conjecture 4 beyond OPEN.

## Q9. Anything that should stop the recording

Nothing in 318 itself. It stands or falls with 314 and 316 (not refereed by me) and with the compile.

## What 318 uses, and what would fall (point (c), the glue)

- **C4.88 `DigitCenter.prepared_test`** (hypotheses: the record's, `UnitTest φ`, `Flat (b^m) φ`, ξ): conjuncts
  1 (poly D a = smooth q D f), 2 (`Small`), 3 (Lipschitz 8πD, which is `Sampled.Regular D` unfolded) and 7 (for
  every G: ℤ → ℂ with ‖G j‖ ≤ 1 on W, ‖test W Z G F − test W Z G f‖ ≤ (64+36π²)b^(−γi/2), Z = `points R N ξ`);
  conjuncts 4 to 6 unused. The multiplier hypothesis is fed G j = U(digits R (sample ξ N j)), so it is
  `Shift.bounded` unfolded (W is `Shift.W N ξ` = `window ξ N (1/2) (1/4)`, an abbreviation). `test W Z G h` =
  (Σ_{j∈W} G j·h(torus(curve R (sample ξ N j))))/#W = `empirical N ξ (t ↦ U(digits R t)·h(torus(curve R t)))`
  by unfolding (`points R N ξ j` = torus(curve R (sample ξ N j))): the same sample, the same division by #W
  (point (d)); no new shift is averaged on the left side.
- **314 `record_params`** (the record's hypotheses without d ≤ b/10) gives `Params (b^(γi)) R N D`; **`step_size`**
  gives 0 < H and H·|R/N| ≤ (b^(γi))⁻¹ with H = `steps (b^(γi)) (R/N)` = ⌊b^(−γi)/(R/N)⌋₊; |R/N| = R/N by
  `Params.hb` (0 < R/N); (b^(γi))⁻¹ = b^(−γi) by `rpow_neg`, b ≥ 0. That is exactly 316's `hstep` with the same H.
- **316 `Shift.translation`** at that H, F = poly D (coeff q D f) with `Small` and `Regular` from C4.88, the same
  U with `bounded`: ‖p − z‖ ≤ (32+40π+36π²)b^(−γi), the multiplier at the original floors in both terms.
- **314 `translated_test`** with U := t ↦ U(digits R t), its hypothesis on `sample ξ N j` for j ∈ W (= `bounded`),
  H = `steps (b^(γi)) β`, β = R/N, F = smooth q D f, rewritten to poly D a by conjunct 1 (right direction: `← he`
  replaces `smooth` by `poly`), exponent −3γi rewritten −3(γi): ‖z‖² ≤ (16π²+1024π+837)b^(−3γi). Same z as in 316.
- Definitions used: `UnitTest`, `differenceTest` (C4.88), `Flat`, `test` (C4.85), `splitIndex`, `level`,
  `cutoff` (C4.80), `empirical` (C4.90), `window`, `sample` (C4.76), `torus`, `curve` (C4.81), `meshSize` (C4.84),
  `smooth`, `Small` (C4.85), `poly`, `coeff` (C4.81, C4.86), `Regular` (C4.90), `meanShift` (C4.89), `steps`,
  `Params` (314), `digits`, `bounded`, `W` (316). `split_gap` is not cited by 318 (only inside C4.88's proof).
- **Withdrawal:** `root_loss` and `combine` are generic and stand alone. `paired` falls with any one of
  `prepared_test`, `record_params`, `step_size`, `translation`, `translated_test`. Room: 316's b^(−γi) and 314's
  b^(−3γi) under the square are both relaxed to b^(−γi/2) by `combine`; weaker versions down to b^(−γi/2) and
  b^(−γi) would give the same exponent. C4.88's (64+36π²)b^(−γi/2) is the binding term.
- Doubts about the inputs (one line each, not refereed): none from their statements; 316's `translation` carries
  its own strip input (C4.82 `coarse`) which I did not check.

## The compile

`compile-2027-01-01/REPORT.md` and `logs/Check318.log` were present at my single look (after `FIRST.md` and all
computations). PRLoss and PRRecord exit 0, no warnings; 3 theorems, 0 definitions (my count of the source: 3);
axioms of all three exactly `propext`, `Classical.choice`, `Quot.sound`; rule-5 scan clean there and in my own
scan. The printed `root_loss`, `combine`, `paired`, `UnitTest`, `Flat`, `test`, `differenceTest`,
`Shift.bounded`, `Shift.digits`, and the 314/316 statements `translated_test`, `record_params`, `step_size`,
`translation`, agree with my reading of the sources word for word (implicit a in `translation`, `have` for the
`let`s). PRRecord's exit 0 confirms that the instantiations above elaborate. My verdict was written before the look
and is unchanged.

## Rule breaches of my own

None known. All computation on the M4 in `~/claude/contrib-check-pr318-b/`, nice 19, one process at a time, busy
count 0 before each start; on ivory only `consts.py` (under a second, niced, capped).
