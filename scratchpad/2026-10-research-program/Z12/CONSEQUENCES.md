# R2: what the outside proof of conjecture 1 settles in our record, what it leaves open, and what it opens

Report of assignment R2 of `Z12/BRIEF.md` (it replaced assignment HB of `W3/BRIEF.md`). Working files: `Z12/r2/`.
Written by one agent of this program, alone. Labels: **[P]** proved here, **[C]** computed (program and range),
**[J]** judgement, **[L]** a lead from elsewhere (here mostly: a statement of the outside Lean package, read by me,
not compiled by me; the compile and the axioms are the business of `Z12/AUDIT-LEAN.md`).

## State and next step

- 2026-12-24 04:39 UTC (`date -u`): §1 below written (what the outside result states, from the author's two READMEs, the package's
  `README.md`, `GUIDE.md`, `Exact.lean`, `FiniteBound.lean`, `Joint.lean`, the corollaries' `Corollaries.lean`, and six of the
  package's notes). Read of our record so far: `PUBLIC/OPEN.md` in full; from before the replacement `EX/CONDITIONAL.md`,
  `EX/Q-ROUTES.md`, `EX/REFEREE-Q4.md`, `EX/C1-CONDITIONAL.md`, `W2/C24-ASSESSMENT.md` §§0–2, `EX/Q-CT.md` §§0–2.
- Nothing computed. No process of mine runs anywhere (no PID recorded).
- Next step: read the public README sections for conjectures 1, 2, 4, `EX/P15-EXTERIOR.md`, `W2/P4-SINGLE-LABELS.md` and
  successors, `DAN12/C2/ASSESSMENT.md`, the rest of `W2/C24-ASSESSMENT.md`; then write §2 (the table), §3 (what is not
  covered), §4 (conjecture 2 after its refutation), §5 (the search at reachable bases).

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
