# R2: what the outside proof of conjecture 1 settles in our record, what it leaves open, and what it opens

Report of assignment R2 of `Z12/BRIEF.md` (it replaced assignment HB of `W3/BRIEF.md`). Working files: `Z12/r2/`.
Written by one agent of this program, alone. Labels: **[P]** proved here, **[C]** computed (program and range),
**[J]** judgement, **[L]** a lead from elsewhere (here mostly: a statement of the outside Lean package, read by me,
not compiled by me; the compile and the axioms are the business of `Z12/AUDIT-LEAN.md`).

## State and next step

- 2026-12-24 04:58 UTC (`date -u`): **the report is complete in a first version**: §1 (what the outside result states), §2 (our record
  against it: the table and the judgements that were wrong about reach), §3 (what is not covered, N1 to N8), §4
  (conjecture 2: Lemma F and Candidates A to D), §5 (the search at reachable bases, with a computed table of the model),
  §6 (not checked, weak points, files). Unrefereed.
- Computed: one run of `r2/model_counts.py` on ivory (a few seconds, under the wrapper; load 1.95 before the start).
  No process of mine runs anywhere; no PID was ever recorded; the M4 and eventeo were not used.
- 2026-12-24 05:00 UTC (`date -u`): compared with the interim state of `Z12/READING-MATH.md` (its "State" entry of 04:57 UTC; its
  sections are not written yet): its interim answer on the middle digits (the package does not prove our H1 or
  (Δ-H1_K); its two inputs are `Circle.ActualMany` and `Circle.ActualFar`; Gowers-uniform masks at a fixed threshold;
  extraction by Cauchy estimates at accuracy 1/5) agrees with §1.2 and §1.4 here. `Z12/AUDIT-LEAN.md` has no verdict yet
  (its rebuild is pending), so every statement about the package here stays [L].
- Next step, if resumed: (1) compare §1.2, §1.4 and the [J] items of §3 with the finished `Z12/READING-MATH.md` and with
  the verdict of `Z12/AUDIT-LEAN.md`; (2) a referee for Lemma F, Lemma W and the one-line [P] items; (3) N2's first step
  (sort the uses of the family in the 72 + 31 files).

## 1. What the outside result states (read by me; nothing compiled by me)

All of this section is **[L]**: statements of the outside Lean package `Niceness-1-Lean-494` and of the author's
corollary files, read in `Z12/src-df752ab/conjectures/submissions/1-perfperfperf/`. Whether they compile and with which
axioms is the business of `Z12/AUDIT-LEAN.md`; the mathematics is the business of `Z12/READING-MATH.md`.

**1.1 The statements.** Family: b = 2^k, k ≥ 3, 4 ∤ k (`powTwoFamily`). M := |A_b|·(b − 1)·b!/b^b (`mainTerm`).
- `Joint.finite_bounds` (`FiniteBound.lean`): from `Joint.Bounds p b t`, for each target t (t = none: the pandigital
  test; t = a pair (i, j), i ≠ j: four times the indicator of the profile "pair i uses its even label twice, pair j its
  odd label twice, all else once"): **11·M ≤ 25·Y_t ≤ 41·M**, where Y_none = #nice(b) (`observed_ordinary`) and
  Y_(i,j) = 4·P_ij (`observed_swap`). Both inequalities, for both kinds of target.
- `Corollaries.eventual_bounds` (the author's, repeating the body of `conjecture_one`): there is B with `Bounds` for
  every b ≥ B of the family and every target. Hence for those b: **0.44·M ≤ #nice(b) ≤ 1.64·M** and
  **0.11·M ≤ P_ij ≤ 0.41·M** for every ordered pair i ≠ j, so 0.11·m(m − 1)·M ≤ Q₁ ≤ 0.41·m(m − 1)·M with m = b/2.
  (Only `many_nice`, the lower bound for #nice, is stated as a theorem by the author; the other three inequalities
  follow from `finite_bounds` and `eventual_bounds` in one line each and are not stated there. [P] for that one line,
  given the two Lean statements.)
- `conjecture_one : conj1`: Q(b, 2, 3, 1) ≤ (b/2)(b/2 − 1)·Q(b, 2, 3, 0) for b ≥ B in the family: from
  100·P_ij ≤ 41·M ≤ 44·M ≤ 100·Q₀, summed over the m(m − 1) ordered pairs. It "never divides by a count and covers
  M = 0".
- The author's corollaries: `many_nice` (11·M ≤ 25·#nice); `growth` (#nice ≥ b^(2L/3) in arbitrarily large bases of
  the family); `not_conj2 : ¬ conj2` (the pinned statement: a lister spends one step per number listed);
  `nice_numbers_unbounded` (∀ B ∃ b ≥ B ∃ n ≥ B nice); `exists_other_nice` (a nice number in a base ≠ 10, not
  exhibited); `SievePos.A_pos` (|A_b| > 0 for b ≥ 2^7 in the family); `every_large_base` (∃ B, every b = 2^k ≥ B with
  k ≥ 3, 4 ∤ k has a nice number).
- The threshold B is not a number. No nice number is exhibited.

**1.2 The architecture, in the terms of our record.** The package runs the same three-part comparison as
`EX/CONDITIONAL.md` (actual count, projected count on rational frequencies, model), with the accuracy 1/5 in each part
instead of o(1) (`GUIDE.md`: |S − M| ≤ M/5, |V − S| ≤ S/5, |Y − V| ≤ M/5; (4/5)² − 1/5 = 11/25, (6/5)² + 1/5 = 41/25):

| part | in the package | in our record |
|---|---|---|
| coefficient error \|Y − V\| ≤ M/5: the true digit products against the model on rational frequencies of odd denominator ≤ e^(Cb), C = 100000001 (`Joint.Discrepancy`: ≤ \|A_b\|·e^(−b); `Circle.discrepancy_of_original`, `SparseWork.sparse_comparison`, `Core.actual_far`, `Circle.ActualMany`) | proved, in Lean | **H1** (open in our record) together with the sparse terms (our H3, §17 of the outside paper on conjecture 3) |
| permutation part \|V − S\| ≤ S/5 (`mixing_exponential`) | proved, in Lean | **H2** (our permutation phase lemma, written, two readers) |
| exterior part \|S − M\| ≤ M/5, with the modified inventories of the doubled labels (`Low.eventual_exterior`) | proved, in Lean | **H3** and, for the doubled labels, the pattern argument of `EX/P15-EXTERIOR.md`, `EX/P16-EXT.md` (written, conditional) |

Three differences of structure, each read in the package's notes and `Joint.lean`, not in the proofs [L]:
1. **One mask on all b positions, no exposed set D.** The count is the coefficient of one monomial of the generating
   polynomial Σ_(n∈A_b) ∏_i X_(digit_i) (`Joint.actual`, `Joint.extract`), so the test functions are products of ONE
   function of the label over all digits of n² and n³. Our chain exposes the exterior first and sums over the sets D of
   unused labels; that sum is where Proposition K's entropy term H(1/5) comes from.
2. **Coefficient extraction on a polydisc, not on the torus** (`notes/contour.md`): if
   |P(z)| ≤ A·(H(z) + r)^n + B on |z_i| ≤ K, with H(z) the largest correlation of z with a member of a finite family U,
   then |[z^ν]P| ≤ (A + B)·e^((−1+ε)n). The factor e^(−n), which is the size b!/b^b of the main term, is gained in the
   extraction itself. So for masks far from the character family the comparison is needed only with **some fixed
   positive exponential saving**, and near the family it is the sparse comparison. Our Proposition K needs the saving
   e^(−Kb) with K > 2.3322, because the torus extraction pays e^(b) for the main term, 2^(1.2b) for the expansion and
   e^(H(1/5)b) for D.
3. **The dense estimate is proved for Gowers-uniform factors and the structured factors are treated separately**
   (`notes/middle.md`, `notes/structured.md`): masks are split as v = w + 2g, g small in every Gowers norm up to a fixed
   order (the bound on the order is 10¹³), w of bounded cost in polynomial phases of degree ≤ 3; a positive density of
   positions with small-norm factors gives any fixed exponential saving (`Core.prior`); a common mask at fixed distance
   from every linear character gives some fixed saving (`Core.actual_far`); the input for cubes is the general
   four-window inequality `denseAH` of the outside proof of conjecture 3, used "before the specialization to centered
   digit sets", and carry estimates that bound the Gowers norm of a product of h digit factors on ℤ/b^h by q^(h−2).
   Our H1 asks for the saving from Fourier-flat factors (F(φ) ≤ η_b) with arbitrary bounded factors elsewhere; that
   statement is neither proved nor used by the package (a quadratic digit phase is Fourier-flat and not Gowers-uniform
   as a function of one digit; the package's carry estimates make products of them uniform on blocks of digits).

**1.3 Where the family b = 2^k is used** (read in the notes and statements; a judgement about the proofs is in §3):
conjecture 1 is posed only for this family (it pairs the labels 2i, 2i + 1), and the 39 regenerated modules of the
outside proof of conjecture 3 are its Lean estimates for b = 2^s. Explicit uses of 2 in the notes: odd denominators
and "multiplication by b^a clears the power-of-two part of a denominator" (`notes/sparse.md`); the alphabet mean "for
even b" (`notes/permutation.md`); the low initialisation "on any interval of q = 2^⌊s/3⌋ roots a specified units square
or cube has at most two or three preimages" and the explicit conditions s ≥ 8192, s ≥ 120000 (`notes/exterior.md`).

**1.4 The two analytic theorems that carry the comparison, as stated in Lean** (`PermActual.lean`; read, [L]). A *family*
f gives each of the b positions of the word its own function of the digit, of modulus ≤ 1; `bandSum b s f` is the sum of
∏_i f_i(digit_i) over the n ∈ A_b with len(n²) = s; `Uniform t d φ` means that the Gowers norms U², …, U^t of φ on ℤ/b are
≤ d (`IntegralCover.lean`); `Far u ζ` means Σ_d |u(d) − χ(d)|² ≥ ζ²·b for every phased character χ.
- `Circle.ActualMany`: for every λ > 0 and every rate > 0 there are t, d > 0, N such that for b ≥ N in the family, every
  s, every family f and every set S of at least λ·b positions (**anywhere in the two words**) whose functions are
  (t, d)-uniform: |bandSum| ≤ e^(−rate·b)·|A_b|. Proved unconditionally (`Many.actual_many_localized` from
  `UpperLayout.upper_estimate`, `PairedLayout.paired`, `StripLayout.strips`; the term is written out in the author's
  `Corollaries.actual_many`).
- `Circle.ActualFar`: for every ζ > 0 there are ρ, c > 0, N such that for b ≥ N in the family, every s, every u with
  `Far u ζ`, and every family equal to u outside at most ρ·b positions: |bandSum| ≤ e^(−c·b)·|A_b|
  (`Core.actual_far`).

`ActualMany` is the statement of our H1 with "Fourier-flat, F(φ) ≤ η_b" replaced by "small in U², …, U^t, t fixed", with
the flat positions allowed anywhere (ours: cube positions L + i, .01L ≤ i < .99L) and with every rate (ours: K > 2.3322).
Neither implies the other: a quadratic digit phase e(c·d²/b) has F = O(b^(−1/2)·log b) and U³ = 1 on ℤ/b, so the products of
Lemma Q (EX.1) are covered by our H1 and not by `ActualMany`; a common quadratic phase on all positions is covered by
`ActualFar`, with some fixed rate only. **[J]** (from the statements; the proofs were not read by me): the package does
not prove H1 or Lemma Q as our record states them, and does not need them.

## 2. Our record against the outside result

"The family" = {2^k : k ≥ 3, 4 ∤ k}. "Settled elsewhere" = by the outside Lean package or the author's corollaries, as
read in §1; our audit of the Lean is `Z12/AUDIT-LEAN.md` (pending when this was written). Every "reason" is **[L]** for
what the package states and **[J]** for the comparison, unless marked.

### 2.1 The table

| item of our record | effect | reason |
|---|---|---|
| **P13** target: a nice number in every large admissible prime-power base, at the model rate | **settled elsewhere for the family**, at 0.44 to 1.64 of the model count, in Lean; **open:** odd admissible prime powers; the rate 1 − o(1) | `every_large_base`, `many_nice`, `finite_bounds` (§1.1) |
| **EX.3**, the conditional existence theorem (`EX/CONDITIONAL.md`: H1 ∧ H2 ∧ H3 ⇒ #nice ≥ (1 − o(1))·M) | **superseded on the family**; still the only statement of our record for odd prime powers, and still conditional on H1 there | same three-part architecture, each part proved (§1.2) |
| **H1** (Lemma F′, Fourier-flat product form), **Lemma Q** (EX.1), (O1), (O2), Lemma Q_D, Q_full, Route T, S(ε) (EX.7), (CT_K) (EX.14), (Δ-H1_K), (MS_K), the bilinear statement (EX.15, EX.16) | **untouched as statements** (not proved, not refuted); **superseded as the route to existence** | the package proves the Gowers form `ActualMany` and the common-mask form `ActualFar` instead, and its extraction needs less precision (§1.2 items 2, 3; §1.4) |
| EX.5 ("ℓ¹ methods cannot reach H1 as stated"), the parking of the line at (Δ-H1), P13's second kill criterion ("every reduction to linear windows retains a Gowers cube of dimension ≥ 3") | **right about our routes, wrong about the problem's reach** (§2.2) | the outside proof does not avoid Gowers cubes: it bounds Gowers norms of every order up to 10¹³ through carry estimates (`notes/middle.md`) |
| EX.6 (pure Lemma Q for cubes below half the band), EX.8, EX.12 (squares), EX.14 (Theorem D, Theorem L), EX.10, EX.11 | **untouched** (proved statements; EX.12 and EX.14 are for prime b or prime powers, wider than the family); their purpose, H1 for existence, is gone for the family | — |
| EX.13, EX.17 (small-base tests of products) | **untouched** (data) | — |
| **H2**, our permutation phase lemma (EX.2; written, two readers) | **superseded on the family** by `mixing_exponential` (Lean, every accuracy δ); ours stays the written statement for prime powers | `Bands.Mixing`, `MixingTheorem.lean` |
| **H3** as read (EX.4, EX.9; §§2–8, 10, 17 of the outside paper on conjecture 3, with our repair R1) | **untouched**; still what an extension to odd prime powers would stand on | the package regenerates 39 Lean modules of that proof for b = 2^s only |
| **C1.3** (H1–H3 give Q₀ ≥ (1 − o(1))·M and not the upper bound for Q₁, since 87 % of level-one roots repeat an exterior label) | **superseded on the family** | the package exposes only the guard digits (4·⌊3ηL⌋ positions, η ≤ 1/20) and carries the doubled labels as inventories (`Low.eventual_exterior`: "uniformly for the original and the modified inventories") |
| **C1.4, C1.5, P15** (Theorem P15: conjecture 1 from H1, H2, H3⁺, EXT′; the pattern argument; the open EXT-a⁺) and `EX/P16-EXT.md` | **superseded**: conjecture 1 is proved unconditionally elsewhere, on exactly the family where it is posed | `conjecture_one`; our constant (676/625 + o(1))·M₁ for Q₁ is sharper than 0.41·m(m − 1)·M = 1.64·M₁ and stays conditional |
| **C1.1** (base 32 count), calibration counts (C8.1, CUBE) | **untouched** (finite bases; the theorem has no explicit threshold) | — |
| **C1.2, P7** (rigidity; "first open rung: one pair-balanced root in every large base 2^k; then the ratio of two adjacent single-label counts") | rigidity **untouched**; **both rungs settled elsewhere** for large family bases: nice roots are pair-balanced, and 0.067·m(m − 1) ≤ Q₁/Q₀ ≤ 0.932·m(m − 1) (model: 1/4) [P from the two-sided bounds of §1.1] | `finite_bounds` |
| **C2.3** (H1–H3 ⇒ ¬conj2) and C2.1's Lemma 1 remark ("believed false", [J]) | **superseded**: `not_conj2` is unconditional, in Lean, by the same output-size argument | `Corollaries.not_conj2`, `niceList_length_le_cost` |
| **C2.1** (the assessment: (H), (O), R1–R6) | **untouched** except: **R4's existence clause is met** (its explicit-error clause is not: no threshold); R1, R2, R3, R5, R6 not met; the verdict "it would not help the search" stands (§5) | the outside result is a count over A_b |
| C2.2, W.1, C4.1, C4.2, **conjecture 4**, P10 | **untouched** | algorithmic statements; conjecture 4's bound contains its output Z (C24 §2) |
| the readings R-sub, R-poly of conjecture 2 (C24 Propositions 5, 6; conditional on H1–H3) | **now unconditional on the family** (§4) | they used only Z_b ≥ b^(L−o(L)); the outside result adds Z_b ≤ 1.64·M |
| **The "shared obstruction" judgement** (agenda §0: conjectures 1, 2, 4 stand behind exact single-label resolution on the middle digits; faces (H) and (O)) | **wrong for conjecture 1 and for the literal conjecture 2; stands for conjecture 4 and for every listing question** (§2.2) | counting at fixed relative accuracy at single-label resolution was provable; (H) and (O) ask for exact values and for lists |
| **P4**: SL.1, SL.2, SL.3 and the open (TBA), (BM) | **untouched as statements** (they are over I_b, in every base b ≢ 1 mod 5, for partial label sets); their use as a ladder to conjectures 1 and 2 is gone ("nothing moves" was already recorded). **[J]:** on the family, the comparison part of such counts for every \|J\| ≤ cb follows the package's pattern (masks equal to 1 off J: few changed positions go to the sparse comparison, many to `ActualMany`, whose `small_of_square` makes small-norm masks uniform); the main-term part for partial inventories is not in the package | `Joint.Target` has two kinds of inventory only |
| **P14** (coverage D(n) ≥ θb at rate e^(−0.85b), θ → 0.9687) | **untouched as stated**: nice numbers have θ = 1 but occur at rate e^(−b+o(b)), below the rate P14 fixes. **[J]:** the generating-polynomial count by full histogram is the natural tool for it; it needs the contour bound for inventories with many entries ≠ 1 (`notes/contour.md` assumes at most four) | — |
| **P12** (moment barrier, MB.1, MB.2) | **untouched** (statements in the label-symmetric model) | — |
| **P1** (tree bounds TB.1–TB.10, Conjecture T) | **untouched**; as upper bounds for #nice they are superseded asymptotically on the family by #nice ≤ 1.64·M = \|A_b\|·e^(−b+O(log b)) (ours: b^L·e^(−0.0468b+1.55) for every b ≥ 7; outside paper §8 (1): \|A_b\|·e^(−0.478b)); at every finite base and off the family ours remain the bounds | `finite_bounds`, second inequality |
| P2, P3, P6, P8, P9, P11 | **untouched** | different objects (tails, ends, congruences, designed roots) |
| conjecture 3's line "left here: … nice numbers themselves (the middle may repeat letters there: P13)" | **settled elsewhere for the family** | as P13 |
| `W3/H1-WEAK.md` (assignment HB, stopped) | its question, the weakest hypothesis for existence with loss, is **answered by the structure of the outside proof**: `ActualFar` + `ActualMany` + the sparse comparison, through the polydisc extraction. The analysis reached before the stop (in reasoning only; not written, not checked) concerned our transfer argument: there, by a duality with the quadratic phase of the histogram, every comparison in Fourier ℓ¹ norm on the middle window needs the per-character saving N^(−m/(2L)+o(1)) even for one nice number. **[J]**, unrecorded elsewhere | — |

### 2.2 Judgements of ours that were right about our routes and wrong about the problem's reach

1. **The agenda's map** (`AGENDA/AGENDA-2026-12-21.md` §0, quoted in the public README under conjectures 1, 2, 4):
   "conjectures 1, 2 and 4 share one obstruction, exact single-label resolution on the middle digits". For conjecture 1
   and the literal conjecture 2 this was wrong as a judgement of reach: both needed only a *count* at single-label
   resolution with a fixed relative accuracy, and that was provable. It stands for the listing face (O) and the exact
   face (H), hence for conjecture 4 and for every reading of conjecture 2 with algorithmic content (§4).
2. **P13 and the EX line** treated H1 as *the* open statement behind existence, closed its routes one by one (EX.5 to
   EX.17) and parked the line. The routes fail for the reasons recorded; the problem did not need H1. Three things the
   outside proof uses that our routes did not [L, §1.2, §1.4]: the extraction on a polydisc, after which a small fixed
   exponential saving suffices where our Proposition K needs e^(−Kb) with K > 2.3322; Gowers uniformity of every fixed order in place of Fourier flatness, with
   the structured parts treated as polynomial phases of degree ≤ 3; and one mask on all b positions in place of an
   exposed exterior and a sum over D.
3. **`DAN12/C2/ASSESSMENT.md` §1.1**: "No tool gives one [nice number in large bases]: … statistics of that kind cannot
   reach single labels." Right about the tools then in the record; wrong about reach.
4. **C24** (`W2/C24-ASSESSMENT.md`, item 2): "Nothing unconditional follows: the routes in the record give no lower bound
   on Z_b." Correct as worded (it is about the routes in the record).
5. The same pattern as conjecture 3 (README, conjecture 3: "that judgement was about our routes … it was wrong as a
   judgement of the conjecture's reach"). **[J]:** the rule already adopted (write "these routes fail, for these
   reasons") would have been enough here too; the agenda's word "obstruction" claimed more than the routes showed.

## 3. What the outside result does not cover, as well-posed problems

For each: the statement, whether the outside method reaches it as it stands (**[J]**, with the reason from the proof's
structure as read in §1), and the first step. M(b) = |A_b|·(b − 1)·b!/b^b throughout.

**N1. Powers of two with 4 | k: nothing to prove.** b = 2^(4j) ≡ 1 (mod 5), so I_b = ∅ and there is no nice number
([P] on our record: C24 Proposition 5, C6B.4; [C] `r2/model_counts.out`: I_b = ∅ at every b ≡ 1 mod 5, 8 ≤ b ≤ 140). So
for powers of two the outside result is complete above its threshold: no nice number (4 | k) or between 0.44·M and 1.64·M.

**N2. Odd admissible prime powers** (b = p^a, p odd, b ≡ 1 mod 4, b ≢ 1 mod 5; in the search range: 109, 113, 125).
*Statement:* there are c > 0 and B with #nice(b) ≥ c·M(b) for every such b ≥ B. *Reach:* **[J] yes in writing, with
work; not in Lean without a new base layer.** Reasons:
- the outside paper on conjecture 3 states its estimates for every admissible prime power (our readings EX.4, EX.9 and
  `Z3/READING-PAPER.md`: "nothing in them is p-specific beyond divisor bounds and coprimality of denominators to b");
- in the package, 72 of the 452 Lean files of the archive name `powTwoFamily` and 31 use evenness; the `Carry*` files
  and `Contour.lean`, `Dual.lean`, `Energy.lean` (carry estimates for Gowers norms, the polydisc extraction, the
  uniform/structured split) name neither ([C], grep on the clone; a count of names, not a reading of proofs);
- the uses of 2 named in the notes are of three kinds, each with an odd analogue: denominators coprime to b; an even
  split of the alphabet in one permutation estimate; 2-adic counts of square and cube roots in the low initialisation
  (for odd p a unit has at most 2 square roots and at most 3 cube roots mod p^s);
- for odd b the digit-sum class is n²(n + 1) ≡ (b − 1)/2 instead of 0 (mod b − 1); |A_b| ≥ b^(L−2) holds for every
  admissible b ≥ 128 (C24 Lemma 3). Only the pandigital target is needed: conjecture 1's label pairs need even b.
*First step:* write the three fields of `Joint.Bounds` for b = p^a and the target `none`, and sort every use of the
family in those 72 + 31 files into the three kinds. In Lean the first obstacle is that the 39 regenerated modules exist
for b = 2^s only (our README, conjecture 3: "left here: Lean for odd prime powers").

**N3. Admissible bases that are not prime powers** (in 100 to 130: 100, 102, 104, 105, 108, 110, 112, 114, 117, 118,
120, 122, 124, 129, 130). *Statement:* as N2. *Reach:* **[J] not as it stands.** Reason: the outside paper on conjecture 3
uses the prime-power hypothesis in its low-inventory section and in a vertical-mode lattice count
(`Z3/READING-PAPER.md` §2), and for composite b the low digits of n², n³ are governed by all primes of b (our TB.3:
T₁(b) = b − ∏_(p^a∥b)(p^⌊a/2⌋ + 1); Conjecture T is open for composite bases that are not prime powers). The leading
inventories hold in every base (paper §2), and the package's carry and extraction modules do not see the factorisation.
*First step:* the two-sided low-inventory estimate (the tail law, P2) for composite b, uniform for k ≤ L; our record
has only the upper bound with the constant 2.55 (TB.3). *Why it matters:* 88 % of the model's expected count in the
bases 100 to 130 sits in bases that are not prime powers (§5, [C]).

**N4. The rate 1 − o(1).** *Statement* (`Consequences.UniformCount`): for every ε > 0 and every large family base,
|#nice − M| ≤ εM and |4·P_ij − M| ≤ εM for every i ≠ j; hence Q₁/Q₀ → m(m − 1)/4. *Reach:* **[J] yes; the package
reduces it to one named statement.** `Bands.from_three_estimates` derives conjecture 1 and the limit 4 of the ratio from
`Discrepancy p`, `Mixing p` and `ExteriorEstimate p`. The first two are proved for p = ⟨rate, η₀⟩ (the coefficient error
is ≤ |A_b|·e^(−b) ≤ M/(b − 1) by `error_scale`; `Mixing` holds for every accuracy δ). Only `Assembly.ExteriorEstimate p`
(the exterior count within δ of the expected injections, for every δ) is not proved: `Low.eventual_exterior` gives it
with δ = 1/5 from fixed depths (1152; 3456 to 3840) and fixed tolerances (1/100, 1/300, 1/20, 1/10; `notes/exterior.md`:
"the stronger vanishing relative error of `Joint.ExteriorEstimate` is outside the claim here"). The conjectures' author
reports that the submitter's written proof claims (1 + o(1)) for b = 2^(4t+1); it is unpublished and, in his words, "too
compressed to certify by reading". *First step:* prove `ExteriorEstimate ⟨rate, η₀⟩`, i.e. let the depths of the low
and high transfers grow with b. Our nearest written texts are H3's §8 (1) at 1 + o(1) and the pattern argument of
`EX/P15-EXTERIOR.md`, `EX/P16-EXT.md` (doubled labels carried as a state); they treat the full exterior, not the package's
guard of 4·⌊3ηL⌋ digits, so they are a guide and not the statement.

**N5. An explicit threshold.** *Statement:* a number B₀ such that §1.1 holds for every family base b ≥ B₀. *Reach:*
**[J] a number can be extracted in principle; a useful one cannot.** What is explicit already [L]: the exterior part
holds from b ≥ max(2^120000, 5K), K > 3840/(3η) (`Low.eventual_exterior`), so the threshold of the proof as written is
at least 2^120000; the Lean proof of conjecture 3 it builds on has b = 2^s, s ≥ 10^15 (`Z3/AUDIT-LEAN.md`). What is not:
the thresholds of `Discrepancy` (a chain of choices, each fixed before the next: order, sparse allowance, cost bound,
digit threshold, repeated over the strips x → 7x/8) and of `Mixing`. The tolerance that makes a small mask uniform is
`cutoff t δ = min(δ, 1)^(2^t)` (`IntegralCover.lean`, `small_of_square`), and the dense estimate on the cube's middle is
stated at the order t = 10¹³ (`Core.prior : Many.Prior middle order`, `order` = 10¹³ in `MiddleSelected.lean`); for δ ≤ 1/2
that tolerance is below 2^(−2^(10¹³)). **[J]**, not checked: I expect the threshold to exceed the inverse of this
tolerance (the distance ζ at which a mask stops being "far" is set by it, and the rates and base sizes are chosen after
ζ), that is, to lie beyond 2^(2^(10¹³)).
*First step:* turn the three witnesses B, M, E of `Corollaries.eventual_bounds` into definitions and print their
dependency chain. No such threshold can meet a computation (bases ≤ 130).

**N6. An explicit second nice number.** *Reach:* **[J] no; and [P], given the Lean statements read, none can be
written down in the range the proof covers:** the proof's threshold is at least 2^120000, and a nice number of base b has
⌊(b + 3)/5⌋ ≥ 2^119997 digits in base b. `exists_other_nice` is proved by counting, with no witness. So an explicit
second nice number can only come from a search at reachable bases (§5) or from a construction; our designed roots stop
at 9b/10 distinct digits on the slice where the ceiling is proved (C6B.3, P11), and nothing in the outside proof is a
construction.

**N7. The upper bound for Q₁: covered at fixed accuracy, not beyond.** P_ij ≤ 0.41·M for every i ≠ j, so
Q₁ ≤ 0.41·m(m − 1)·M (§1.1). *Not covered:* the asymptotic Q₁ ~ m(m − 1)·M/4 (it is N4), and the levels j ≥ 2 of the
author's descent: `Joint.Target` has the pandigital and the one-swap inventories only, the contour bound assumes "at
most four entries different from one" and the exterior weights assume ∏ν_i! ≤ 4. *Statement:* for fixed j, every profile
with j doubled even and j doubled odd labels is taken by (1 + o(1))·M/4^j roots. *Reach:* **[J]** yes for fixed j (the
"four" becomes 4j and constants change), no for j growing with b; that needs the contour bound for inventories with many
entries ≠ 1, the same extension P14 would need.

**N8. Also not covered** (one line each): the count in a single residue class of A_b mod b − 1; any other pair of
exponents ((n, n²) of conjecture 8, single cubes of conjecture 9) or other bases of the family below the threshold; any
statement at a finite base; anything algorithmic (conjecture 4; §4).

## 4. Conjecture 2 after its refutation: candidates for a statement with content

The conjectures' author has already written a replacement (README of his repository at df752ab, conjecture 2, "Better
posed, still open"): "There are ε > 0 and an algorithm, with a proven running time, that takes a base b and either
outputs a nice number of base b or correctly reports that base b has none, in b^{(1/2−ε)L+o(L)} bit operations", with the
remark that past about 22,000 "the difficulty is proving that one turns up early; the search problem that matters is in
moderate bases". It is Candidate A below. Nothing here is sent to anyone.

**Lemma F (finite sets of bases are free) [P].** Let a task have a brute-force program p₀ that is correct at every base
(for listing, finding or refuting nice numbers: exhaustive search over I_b). A statement of the shape
"∃ program p, ∃ g = o(L), ∀ b ≥ 2: p solves the task at b within b^(αL + g(b))" (with or without further non-negative
terms in the bound) holds if and only if it holds with "∀ b ≥ B₀" in place of "∀ b ≥ 2", for any B₀.
*Proof.* Let p be good for b ≥ B₀. Let p′ compare b with B₀, run p₀ if b < B₀ and p otherwise. For b < B₀ let c_b be the
finite cost of p₀. Put g′(b) = max(g(b), log_b c_b) + 1 for b < B₀ and g′(b) = g(b) + 1 otherwise. g′ = o(L), since L → ∞
and g′ − g is bounded outside a finite set. The comparison costs O(log b); a bound that p meets is at least 1 (p must
inspect b, and a run that executes an instruction costs at least 1), and b^(x+1) ≥ b^x + (b − 1) ≥ b^x + O(log b) for
b^x ≥ 1 and b large (the finitely many other b go into the finite set). The same argument, with the finite set absorbed
into the constant, applies to bounds with an unspecified factor C·b^k. ∎
*Consequence.* No conjecture of this shape says anything about the bases 60 to 200, whatever its exponent. The set of
admissible bases where the model's count is small is finite [P]: M(b) ≥ b^(L−2)·e^(−b) for admissible b ≥ 128 (C24
Lemma 3 and b!/b^b ≥ e^(−b)), which exceeds b^(L/2) once (L/2 − 2)·ln b ≥ b, i.e. from about b = 2.2·10⁴ on (the record's
figure, BX.4); on the family the true count is then large as well (§1.1), off the family that is N2, N3. So "the cost at
the bases where nice numbers are rare" is a **finite** problem, and a statement about it has
content only with explicit constants (Candidate D).

**Candidate A (find or refute; the author's).** A(ε): there are a program p and g = o(L) such that for every b ≥ 2, p
on input b, within b^((1/2−ε)L+g(b)), outputs one nice number of base b or reports correctly that there is none.
- By Lemma F it concerns large b only. At inadmissible b it is trivial ([P], C24 Proposition 5: test b mod 5, b mod 4).
- **[P], given §1.1:** at large family bases a nice number exists, so A(ε) there follows from SHORT(θ) for some
  θ < 1/2 − ε: *there are sets T_b ⊆ I_b, listed by a program in |T_b|·b^(O(1)) operations, with |T_b| ≤ b^(θL+o(L)),
  each containing a nice number* (list T_b and test each member). At a large admissible base with no nice number, if
  there is one, A(ε) asks for a proof of emptiness in b^((1/2−ε)L) operations.
- So A(ε) is, at large b, existence in every large admissible base (N2, N3) together with a short-set form of the count.
  **[J]:** the outside method does not give SHORT as it stands: its sums run over a whole band {n ∈ A_b : len(n²) = s}
  (`bandSum`). On an interval n = N₀ + x, x < b^(θL), the top (1 − θ)L digits of n² and of n³ are frozen (Lemma W below)
  and must be distinct by the choice of N₀; the three estimates would have to be redone for the remaining digits.
  *First step:* `ActualMany` for n in an interval of length b^(θL).
- Our record: C24 Lemma 4 (a comparison uniform over bounded tests never certifies a non-empty candidate set free of an
  event that the model allows); R4 of C2.1 said in advance that existence "would refute the literal statement and settle
  its wording; it would not help the search". A(ε) is a counting problem at large b and says nothing at moderate b.

**Candidate B (the rate form: cost against the candidates and the output).** B(c): there are a program p and C, k such
that for every b ≥ 2, p lists `niceList b` within C·b^k·(|A_b|·e^(−cb) + Z_b + 1), Z_b = #nice(b).
- Scale [C, arithmetic]: b^((1/2−ε)L) = N·e^(−cb) with N = b^L and c = (1/2 + ε)·(ln b)/5. At b = 120: c = 0.479 for
  ε = 0 and 0.622 for ε = 0.15; at b = 100: 0.461 and 0.599. The record's rates: the present join's pair tests,
  c = 2·I(0.4) = 0.187; the floor of every method that only uses certified end digits ("views"), c = I(0.8) = 0.478,
  I(u) = u + (1 − u)·ln(1 − u) (C2.1 §1.1, [J] there; measured at base 64: 10^19.2 pair tests, 10⁹ roots with both ends
  certified, N = 10^22.6). So **conjecture 2's exponent 1/2 at base 120 is the view floor**, below base 119 the view
  floor N·e^(−0.478b) is under b^(L/2), and the author's "ε ≈ 0.15" at bases 100 to 125 is c ≈ 0.6.
- **[P], given §1.1:** at large family bases Z_b ≤ 1.64·M = |A_b|·e^(−b+O(log b)), so the output term does not trivialise
  B(c) for any c < 1, and B(1) is output-polynomial listing, b^(O(1)) operations per nice number: C24's POLY, whose
  conditional Proposition 6 is thereby unconditional on the family. The reading with slack b^(o(L)) on the output (C24's
  R-sub) is met there by exhaustive search (C24 Proposition 5, now unconditional on the family): no content.
- B(c) is graded: c ≤ 0.187 is the present method; 0.187 < c ≤ 0.478 is reporting inside the view model (C2.1's gap G0, an
  orthogonal-vectors problem on digit masks; at base 64 the pairing is within ×1.2 to ×2 of its measured ceiling, CEIL.1);
  **c > 0.478 needs a test on the middle digits applied to many candidates at once**, the listing face (O); c = 1 is (O)
  in full. Our record on (O): Hopcroft-hard for arbitrary lists; an OV-hard relative (C4.1); an asymptotic algorithm for
  a relative with a shortened window, no saving at computable bases (C4.2); exact joint counts for a fixed number of
  tests (C2.2) and for up to √b upper tests (W.1), neither for about b tests; MB.1, MB.2 (symmetric statistics cannot
  certify the count near the model). **[J]:** "B(c) for some c > 0.478" is the weakest asymptotic statement that needs
  the new idea, and B(0.6) with C = 1 and a small explicit k is the author's payoff stated without ε.

**Candidate C (a window; the search problem at every base).** C(δ): there are a program p and C, k such that for every
b ≥ 2 and every window W = [N₀, N₀ + H) ⊆ [0, b^L), p within C·b^k·H^(1−δ) outputs a nice number of base b in W or
reports correctly that W has none.
- Trivial for H ≤ b^(k/δ) [P]. With H = b^L and δ ≥ 1/2 + ε it gives A(ε) [P] (every root is below b^L). It is not
  trivialised at large b: windows with about one expected nice number exist at every base, and there most windows are
  empty and emptiness must be certified. So C(δ) transplants the moderate-base search to every base. In windows far
  above the critical size it also contains a short-window form of the count, as A does.
- **Lemma W (the digits inside a window) [P].** Let b ≥ 7, N₀ < b^L, 1 ≤ j < L, n = N₀ + x with 0 ≤ x < b^j. Then, with
  κ₁, …, κ₄ ∈ {0, 1} depending on x:
  ⌊n²/b^(L+j+1)⌋ = ⌊N₀²/b^(L+j+1)⌋ + κ₁; ⌊n²/b^(2j)⌋ = ⌊(N₀² + 2N₀x)/b^(2j)⌋ + κ₂;
  ⌊n³/b^(2L+j+1)⌋ = ⌊N₀³/b^(2L+j+1)⌋ + κ₃; ⌊n³/b^(L+2j+1)⌋ = ⌊(N₀³ + 3N₀²x)/b^(L+2j+1)⌋ + κ₄;
  and ⌊n³/b^(3j)⌋ = ⌊(N₀³ + 3N₀²x + 3N₀x²)/b^(3j)⌋ + κ₅, κ₅ ∈ {0, 1}.
  *Proof.* For integers A ≥ 0, 0 ≤ B < m: ⌊(A + B)/m⌋ − ⌊A/m⌋ ∈ {0, 1}. Apply it with (A, B, m) =
  (N₀², 2N₀x + x², b^(L+j+1)), using 2N₀x + x² < 3b^(L+j) ≤ b^(L+j+1); (N₀² + 2N₀x, x², b^(2j));
  (N₀³, 3N₀²x + 3N₀x² + x³, b^(2L+j+1)), using 3N₀²x + 3N₀x² + x³ < 3b^(2L+j) + 3b^(L+2j) + b^(3j) ≤ 7b^(2L+j) ≤ b^(2L+j+1);
  (N₀³ + 3N₀²x, 3N₀x² + x³, b^(L+2j+1)), using 3N₀x² + x³ < 4b^(L+2j) ≤ b^(L+2j+1); (N₀³ + 3N₀²x + 3N₀x², x³, b^(3j)). ∎
  So in a window of j free root digits, up to one carry bit each: about L − j top digits of n² and of n³ are frozen;
  about L − j digits of n² (positions 2j to L + j) and of n³ (positions L + 2j + 1 to 2L + j) are digits of the affine
  forms N₀² + 2N₀x and N₀³ + 3N₀²x; about L − j digits of the cube (positions 3j to L + 2j) are digits of a quadratic in
  x; the remaining 5j low digits are unrestricted.
- Critical size ([J], uniform model): a window with distinct frozen digits has about one nice number when
  H ≈ b^(3L+2j)/(3L + 2j)!, that is H = e^((0.906+o(1))b) and j ≈ 0.906·b/ln b for j ≪ L. This is below L/2 (so that
  most of the digits that move are affine) only for b above about 8,600; at b ≈ 120 it gives j ≈ L: there the whole
  range is one critical window and nothing is affine.
- Our record on the three parts: the affine digits are the setting of W.1 (exact joint counts of up to √b tests at
  square positions ≥ αL and cube positions ≥ (1 + α)L over an interval, asymptotically) and of the open P10 (an exact
  per-word counter for two affine forms); a fixed number of tests anywhere is C2.2 (δ ≤ 2^(−k)); for the cube's
  quadratic third no exact tool exists in the record, and the search's present join (the middle-out design) treats it
  candidate by candidate. **[J]:** C(δ) for any fixed δ > 0 is open; tree and view methods save a constant factor per
  free root digit, i.e. H^(O(1/ln b)), which is no fixed δ.

**Candidate D (the finite statement; the one with practical content).** D(α, C, k; b₁, b₂): one program that for every
admissible b with b₁ ≤ b ≤ b₂ lists the nice numbers of base b within C·b^k·b^(αL) bit operations, with a proof of the
bound; for instance α = 0.35, k = 3, C = 1, 60 ≤ b ≤ 130. By Lemma F only such a statement can express "a practical
search speedup". Where the record stands [C, arithmetic on C2.1 §1.1]: at base 64 the present join is at b^(0.85·L)
(10^19.2 against N = 10^22.6), the view floor at about b^(0.4·L) (10⁹ to 10^9.3), and b^(L/2) = 10^11.7.

**[J] Which to adopt on our agenda.** B(c) with c > 0.478 as the asymptotic statement (it names the barrier, the view
floor, and is not trivialised by the count); D as the practical one; C(δ) as the mathematical core at large b (digits of
two affine forms and one quadratic form). A(ε) is a counting problem and belongs with N2 to N4, not with the search.

## 5. The search for a second nice number near bases 100 to 130

**[C] The model at reachable bases** (`r2/model_counts.py`, `r2/model_counts.out`; exact |I_b|, |A_b| from the pinned
definitions, 8 ≤ b ≤ 140; one run on ivory, a few seconds). M(b) is the main term the outside theorem confirms to within
[0.44, 1.64] at large family bases; at these bases it is the uniform model's expected count, not a theorem.
- Admissibility (b mod 5 ≠ 1 and b mod 4 ≠ 3) agrees with A_b ≠ ∅ at every 12 ≤ b ≤ 140.
- Σ M(b) over 62 ≤ b ≤ 125 is 4.154 (1 − e^(−Σ) = 0.984; the author's "98 %"); over 100 ≤ b ≤ 130 it is 9.428; over
  60 ≤ b ≤ 99 it is 0.098.
- Largest terms in 100 to 130: M(130) = 2.93, M(129) = 2.00, M(122) = 1.61, M(125) = 0.61, M(120) = 0.53,
  M(128) = 0.44, M(124) = 0.38, M(118) = 0.33.
- Prime powers among the admissible bases 100 to 130: 109, 113, 125 and 128 (M = 0.036, 0.038, 0.61, 0.44). The family
  has one member there, 128 (k = 7); M(64) = 9.7·10⁻⁴, M(32) = 8.4·10⁻⁴. The other fifteen admissible bases carry 8.30 of
  the 9.43, that is 88 %.
- **A factor in the record's figure at base 64.** C2.1 §1.1 gives "nice numbers expected: 1.2·10⁻⁴" at base 64 (from
  BX.3, [J] there). That number equals |I_64|·64!/64^64 = 10^(22.577−26.492) = 1.22·10⁻⁴ [C]. M(64) = 9.7·10⁻⁴ is 8 times
  larger: 8 residue classes mod 63 pass the digit-sum test (column "#classes" of the output), a nice number lies in one
  of them, and given the digit sum the model's probability is (b − 1)·b!/b^b. **[J]:** if the record's figure was
  computed without the classes, the expected count there is M(64), eight times the figure; the author's 98 % for the
  bases 62 to 125 already uses M. The number of classes varies with the base (2 at 128, 4 at 130, 9 at 129, 12 at 122).

**Does the proof give constructive or pruning information at reachable bases? No.** Reasons:
1. **[P], given the statements read:** it is a count over the whole of A_b with absolute errors of the size
   |A_b|·e^(−b) (`Joint.Discrepancy`) and M/5 (`Joint.Bounds`), which are far above 1 wherever the theorem applies; it has
   no witness and no statement on a subset of A_b (classes, intervals), so nothing localises.
2. **[L]** its threshold is at least 2^120000; the one family base in reach is 128, and the bulk of the expected count
   at 100 to 130 is in bases that are not prime powers, where not even the type of theorem exists (N3).
3. **[P] on our record + [J]:** what it proves is equidistribution at single-label resolution: the count of nice numbers
   and of each one-swap near miss is the model's up to a constant. A statement of that kind cannot prune: by C24 Lemma 4
   a comparison uniform over bounded tests never certifies a non-empty candidate set free of nice numbers, and it adds no
   exact necessary condition (R3 of C2.1 not met; P6: no congruence beyond the digit sum).
4. **[J]** it says the opposite of a shortcut for strategies that descend through near misses: at large family bases a
   one-swap near miss is completed at the fair rate up to a bounded factor (Q₀/Q₁ between 1.07 and 14.9 times
   1/(m(m − 1)); model 4), so there is neither a penalty nor a bonus to exploit. This agrees with the calibration counts
   at bases 30 and 32 (C8.1, C1.1; both for the pair (n, n²)).

**What it does change for the search [J].** The possibility that 69 is the only nice number is gone, and with it the
one reason to doubt the model's prediction in kind; the model's numbers at 100 to 130 are now backed by a theorem of the
same form at large family bases, with no information at the bases themselves. The planning quantities are unchanged:
the expected count (above), and the cost, which is Candidate D of §4 and where the present join is at b^(0.85·L) at
base 64.

## 6. Not checked, weak points, files

- **Read by me in the package:** the two READMEs of the author and sections 1 and 2 of his `conjectures/README.md`; the
  pinned definitions (`lengthRoots`, `DigitSumOK`, `rootLen`, `powTwoFamily` in `NicenessConjectures/Basic.lean`); the
  package's `README.md`, `GUIDE.md`, `Exact.lean`,
  `FiniteBound.lean`, `Joint.lean`, the author's `Corollaries.lean`; six notes (`counting`, `exterior`, `middle`,
  `permutation`, `sparse`, `structured`) and the first 80 lines of `contour.md`; the statements (not the proofs) of
  `ActualMany`, `ActualFar`, `Many.Prior`, `Many.Local`, `Uniform`, `Far`, `cutoff`, `mixing_exponential`,
  `permutation_l1`, `eventual_exterior`, `ExteriorEstimate`, `PermutationEstimate`, `Mixing`, `from_three_estimates`,
  `UniformCount`, `q_one_bound`, `big_square_base`. **Not read:** every proof body except `finite_bounds`,
  `eventual_bounds`, `many_nice`, `not_conj2`, `every_large_base`; `notes/weyl.md`, the rest of `contour.md`;
  `SievePos.lean`, `RAMBound.lean`; the build logs. Nothing was compiled or run from the clone.
- **Every statement about what the package proves is [L]** and stands or falls with `Z12/AUDIT-LEAN.md` (compilation,
  axioms) and `Z12/READING-MATH.md` (the mathematics); neither existed in final form when this was written. In
  particular §1.2 item 3 and §1.4's comparison with H1 rest on the notes and on the shapes of the Lean statements.
- **Read of our record:** `PUBLIC/OPEN.md` in full; the public README's table and its sections for conjectures 1 to 4;
  `DAN12/C2/ASSESSMENT.md` §§0, 1, 4, 5 (the brief's `C2/ASSESSMENT.md`; there is no `C2/` in the program directory);
  `W2/C24-ASSESSMENT.md` in full; `EX/CONDITIONAL.md`, `EX/C1-CONDITIONAL.md`, `EX/Q-ROUTES.md`, `EX/REFEREE-Q4.md` (before
  the replacement); `EX/P15-EXTERIOR.md` (its outcome section only); `W2/P4-SINGLE-LABELS.md` and `W2/P4T2-BAND-JOINT.md`
  (their "result in short" only; `W2/P4T-TOP-BAND.md` not opened; SL.1 to SL.3 and (TBA) taken from `PUBLIC/OPEN.md` P4);
  `EXPERIMENTS.md` Z12.1. **Not read:** `EX/P16-EXT.md`, the agenda itself (its judgement is quoted from the README).
- **Weak points.** (1) The [J] items of §3 are judgements from statement shapes and notes; N2 in particular ("yes in
  writing") names the uses of 2 that the notes name, and a use not named there would not have been seen. (2) N5's size
  remark is an expectation from the order in which the constants are chosen, not checked. (3) Lemma F, Lemma W and the [P] one-liners of §1.1, §2.1 and §4 are
  short, written to be checked line by line, and unrefereed. (4) The rates 0.187 and 0.478 and the base-64 figures are
  the record's ([J] and measured there), not re-derived. (5) §2.1's row for P4 and P14 gives judgements about what the
  outside method would give; nothing of it is proved.
- **Files of this assignment:** `Z12/CONSEQUENCES.md` (this report); `Z12/r2/model_counts.py`, `Z12/r2/model_counts.out`
  (the empty error file of the run was removed). One dated line was added at the top of `W3/H1-WEAK.md`. Nothing else was written.
