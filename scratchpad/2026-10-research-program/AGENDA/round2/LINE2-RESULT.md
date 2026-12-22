# Line 2 of round 2: the moment LP for pandigital mass (first experiment)

*Note (2026-12-22): §4 and the last bullet of §3 are refuted for D ≥ 5 by MB.1 (`MB/CHECK.md`: M(b, D) ≤ 2/(b + 2)); the data of §2 stand.*

*Written 2026-12-22 06:56 UTC by the round-2 liaison, alone. Script `momlp.py` (exact rational simplex, standard library); outputs `out/out_b{b}_D{D}[_blk].txt`. All runs
on the M4 (`~/claude/agenda2/line2/`, `nice -n 19`, at most two processes, every call under ten minutes); nothing left running. Not checked by anyone else.*
Labels: **[def]** definition; **[P]** proved here (short argument, unrefereed); **[M]** measured; **[J]** my judgement.

## 1. Definitions
- **Words, model [def].** A word is w ∈ {0,…,b−1}^b (b positions = ℓ(n²) + ℓ(n³)). Uniform model: the b^b words equally likely (iid uniform digits).
  *Simplification:* no split into square and cube, no nonzero leading digits, no digit-sum class, no end constraints. The H4
  construction uses pairs with nonzero leading digits and the digit-sum condition; the gap is named in §4.
- **Counts, profile [def].** c_a(w) = #{positions carrying a}, Σ_a c_a = b. The profile λ(w) is the multiset of nonzero c_a: a partition of b.
- **Statistic class [def].** S_D = symmetric polynomials (under all permutations of the b labels) in c_0, …, c_{b−1} of degree < D. Basis: for
  partitions μ with |μ| ≤ D − 1, F_μ(c) = Σ over ordered tuples of distinct labels (a_1,…,a_ℓ) of ∏_i (c_{a_i})_{μ_i} (falling factorials).
  These span S_D, since each monomial symmetric m_μ(c) is a triangular combination of F_ν with |ν| ≤ |μ|. Under the model,
  E F_μ = (b)_ℓ·(b)_{|μ|}/b^{|μ|}; the script checks this against the exact profile law at every b.
- **Why this class.**
  - It is exactly the H4 class: "every symmetric digit-count statistic of degree below 2⌊(b−1)/5⌋" (conjectures README, "A constraint on
    every existence proof"; H4 report §1).
  - The typical-coverage, LLN and CLT laws (H4 result 2; EDGE.1 `LLN`; CLT.1, CLT.2) are proved through factorial moments of the
    occurrence counts, i.e. through F_μ of bounded degree [J: their proof inputs are in S_D; the laws themselves are limits of such moments].
  - Pattern laws (EDGE.1 `E1`/`E3`, j positions): averaging the joint law of j positions over position sets gives
    Σ ∏(c_{a_i})_{μ_i}/(b)_j, a function in S_{j+1}. So the position-averaged pattern laws with j < D lie in the class [P].
  - **Not in the class:** the block and histogram laws (C10.2 balanced-histogram and interval laws; LADDER.1). They are not
    label-symmetric, and their label symmetrisations have high degree. They are tested separately as the variant "+blocks" (§3).
- **Event [def].** Pandigital: λ = (1^b), i.e. c ≡ 1; model mass b!/b^b.
- **LP [def].** Variables q_λ ≥ 0, one per partition λ of b. Constraints: Σ_λ q_λ·F_μ(λ) = E F_μ for every |μ| ≤ D − 1 (μ = ∅ gives Σq = 1).
  Objective: maximise q_(1^b). Dependent rows are removed by exact elimination. The number of independent rows equals the number of
  partitions of numbers ≤ D − 1 into parts ≥ 2, because F_μ with a part 1 reduces through Σc = b.
- **Reduction to profiles loses nothing [P].** The constraint functions and the objective depend on w only through its counts, and are
  invariant under the group S_b(labels) × S_b(positions). Averaging any feasible distribution on words over this group keeps it feasible
  with the same objective, and the average is determined by its law on profiles. Conversely, every law on profiles lifts to a word law.
  So the word LP and the profile LP have the same maximum.
- **Certificate.** The script returns a dual y and checks P = Σ y_μ F_μ ≥ 1[pandigital] on every profile with E_model P = LP max. It is an
  exact optimality proof for each (b, D) [P, by computation].

## 2. Results [M] (D* = 2⌊(b−1)/5⌋; ratio = LP max / model mass; "size" = profiles / independent rows at D*)

| b | D* | model mass | LP max at D*−1, D*, D*+1 | ratio at D* | ln(ratio)/b | size |
|---|---|---|---|---|---|---|
| 8 | 2 | 2.40e−3 | 1, 1, 0.875 | 416 | 0.75 | 22 / 1 |
| 11 | 4 | 1.40e−4 | 0.909, 0.463, 0.145 | 3,308 | 0.74 | 56 / 3 |
| 13 | 4 | 2.06e−5 | 0.923, 0.462, 0.130 | 22,449 | 0.77 | 101 / 3 |
| 15 | 4 | 2.99e−6 | 0.933, 0.471, 0.117 | 1.58e5 | 0.80 | 176 / 3 |
| 16 | 6 | 1.13e−6 | 0.108, 0.0826, 0.0405 | 7.28e4 | 0.70 | 231 / 7 |
| 20 | 6 | 2.32e−8 | 0.0889, 0.0720, 0.0338 | 3.11e6 | 0.75 | 627 / 7 |
| 21 | 8 | 8.74e−9 | 0.0335, 0.0190, 0.00776 | 2.17e6 | 0.70 | 792 / 15 |
| 24 | 8 | 4.65e−10 | —, 0.0172, — | 3.70e7 | 0.73 | 1,575 / 15 |
| 25 | 8 | 1.75e−10 | —, 0.0174, — | 9.97e7 | 0.74 | 1,958 / 15 |

Every b from 8 to 25 at D* is in `out/` (rows not shown: 9, 10, 12, 14, 17–19, 22, 23); D*±1 for b ≤ 21 and at 22 as shown. The smallest ratio anywhere is 364
(b = 8, D = 3). The b = 22, D = 9 and b = 23–25, D = 7, 9 runs were not done (b = 22, D = 9 did not finish within 150 s and was not retried).

- **Shape of the optimum [M].** The maximum depends almost only on D. Its limit in b is near 0.47, 0.12, 0.075, 0.034, 0.018, 0.0078 for
  D = 4 to 9, a factor 0.4–0.6 per unit of D. The optimal law sits on at most as many profiles as there are independent rows (Gauss-quadrature
  shape): the pandigital atom plus near-pandigital profiles of 1s, 2s and 3s with a few 4–8s. At b = 21, D = 8 the largest atoms are
  33222111111111 (0.49) and 2222222211111 (0.17). The dual polynomial uses every basis element up to degree D − 1, with alternating signs
  (F_(2) < 0, F_(3) > 0, F_(4) < 0, …); no closed form was found.
- **Variant +blocks [M]** (all label-symmetrised block laws with m | b, 1 < m < b, added at D*): ratio exactly 64, 128, 256 at b = 12, 14, 16,
  i.e. 2^(b/2). The dual uses only the block rows. The optimum is the pair-block law (m = b/2), whose event contains the pandigital words
  with conditional share 2^(−b/2). Those blocks have size 2, far outside the proved range m ≤ b^(1/447) of LADDER.1.

## 3. Verdict by the kill criterion fixed beforehand
**Alive.** The kill was "the LP maximum within a factor 10 of the model's mass at every b tested". Measured: at least 364, and growing like
e^(0.70–0.80·b) at D*, with no downward trend in ln(ratio)/b from b = 8 to 25.
What it means [J]:
- H4-class statistics, even known exactly, cannot certify a pandigital mass below about e^(−0.13 to −0.19·b) here (−ln(max)/b at D*),
  far above the model's e^(−b); they do give an exponential upper bound in principle, capped at a constant times D.

## 4. The theorem I would give a prover
**For every b ≥ 8 and every D ≤ 2⌊(b−1)/5⌋ there is a law on count vectors c ∈ ℕ^b with Σc = b that agrees with the uniform multinomial
law on every label-symmetric polynomial of degree < D and gives c = (1,…,1) mass at least e^(−γD), for an absolute γ (measured
γ ≈ 0.5 for D ≤ 9); hence at D = 2⌊(b−1)/5⌋ the mass exceeds b!/b^b by e^((1 − 0.4γ)b − o(b)).**

What could still break it:
- The decay in D could steepen at larger D. Only D ≤ 9 is measured; a factorial decay would make the cap disappear at D ≈ 0.4b.
- The real model is not label-symmetric (nonzero leading digits, the digit-sum class, two words of fixed lengths), which the H4 class uses.
- The record's proved laws outside the class (block and interval histograms) add constraints. With unproved fine blocks the ratio drops to
  2^(b/2), still exponential; with the proved coarse blocks it is not computed.

The likely proof route is a quadrature-type construction near pandigital (§2) [J].
