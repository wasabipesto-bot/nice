
## 0. Result in short

Setting of the record (`W2/P4-SINGLE-LABELS.md`): b ≥ 2^100, b mod 5 ≠ 1, I_b the roots n whose square and cube
have b digits together, J a set of q labels, E(J, 1_J) = {n ∈ I_b : every label of J occurs exactly once among the
b digits of n², n³}, P_b(1_J) the model probability (b independent uniform digits; ≈ e^(−q)).

- **Corollary U4 [P, not refereed] (§4).** For every δ ∈ (0, 1/3) there is an effective b₅(δ) such that for
 every b ≥ b₅(δ) with b mod 5 ≠ 1 (composite b: also 6^ω(b) ≤ b^(δ/2), 14·3^ω(b) ≤ b^δ, as in Corollary B1) and
 **every J with |J| ≤ b^(1/3−δ): | #E(J, 1_J)/(#I_b·P_b(1_J)) − 1 | ≤ 7b^(−δ/2).** The upper bound is new (Theorem U4,
 explicit); the lower bound is the record's Corollary B1. This is the conclusion of the record's Theorem S,
 now without the hypothesis (TBA); the record had the upper bound up to c₁(ln b)³/ln ln b.
- **Theorem TBA [P, not refereed] (§5.3).** (TBA) of P4T §5.1 holds as stated, with C_A = 6, for every
 δ ∈ (0, 1/3), b ≥ b_A(δ) and q ≤ b^(1/3−δ): for every p ∈ Θ₁ and w ∈ J,
 #{n ∈ E : digit_p(n) = w} ≤ 6·#{n ∈ I_b : digit_p(n) = w}·P_b(1_J) + b^(−3)·#I_b·P_b(1_J).
 (For every non-leading top position of top-distance ≥ D₂ = O(1/δ²), with 5·#I_b/b in place of the first term.)
 **Proposition 5.1 [P]:** the summed form, Pr(E ∩ {a J-hit in the top ≈ 9,400q levels}) ≤ 3b^(−δ/2)·P_b(1_J).
- **How (§§2–3).** *Lemma AC [P on the record's `invTop`, `linear_sum_bound`]:* a cubic exponential sum of size
 ≥ δX has one Q ≤ 2^226δ^(−74) with ‖Qγ_i‖ ≤ 2^786δ^(−257)X^(−i) for i = 1, 2, 3, also on sub-intervals, with no
 integrality hypothesis. *Lemma ME [P]:* line E's Theorem E1 with r ≤ b/3 smooth weights ("marks":
 Fejér-smoothed majorants of digit indicators) on TOP positions, at top level 0, on every fibre with low part
 outside one exceptional set and on every sub-interval of it, with an absolute error; the gap between marks
 and pattern is G₁ = 74d + 2ρ₂ + 6 levels whatever the top discard κ is. *The ladder* is then in κ
 (κ_(i+1) = κ_i + G₁ + 1) at the same level 0: the gap of one step lies in the marked top of the next, and E is
 decomposed by the first gap free of J-labels. The band's own law is needed only for one power at a time
 (Lemma TOP-k of the record); for (TBA) per position also a pair law for a bounded number of digits (Lemma PL).
- **What the earlier routes lacked (§1)**, **the narrowest open statement (§6):** the same count for
 b^(1/3−δ) < |J| ≤ b^(1/2−δ); the exponent 1/3 comes from three losses of the method, each with a named repair.
- **The outside Lean proof of conjecture 1 (§9):** it neither contains nor implies (TBA) or any count for a
 prescribed sub-family J.
- **[C] (§3.5):** a toy-size test of the mechanism of Lemma ME (b = 6): supports it for every leading digit.

## 1. Why the recorded routes stopped, and what is different here

1. *The top block.* Theorems U, U2, U3 fix a top block of ĥ digits of n (level ĥ ≥ 1) so that the digits above
 the band are constant on a block ("determined set", T-good blocks). The band of level ĥ_i (≈ 3ĥ_i + κ levels)
 must lie in the determined set of the next level, which forces ĥ_(i+1) ≥ 3ĥ_i + κ: a geometric ladder, about
 log₃ b steps, and Lemma G's loss q/R_t with R_t ≤ log₃ b. U2/U3 replace the union bound by products over
 bands, which needs the band's own joint law and reaches (ln b)³/ln ln b.
2. *One marked band position by runs* (P4T2 Proposition 2.2): the marked digit is constant on runs of x, E1 is
 applied run by run, and the error b^(−d)X per run allows a mark only within ≈ ρ levels of the middle.
3. *Any norm of 1_E* loses e^(q/r′) (P4T2 §4.5), and (CF_η)/(TB*) ask for a statement about the middle given a
 band digit that the record's E1 could not give.
Here: (i) a mark is a trigonometric polynomial in n^e/b^(t+1); its frequencies shift the three coefficients of
the phase by at most Ω, and the middle's coefficients live in a lattice of spacing b^(κ+1); so a mark may sit
anywhere above a gap of G₁ levels, and E1 holds jointly with any r ≤ b/3 marks (Lemma ME). (ii) At top level 0
nothing above the middle is "determined": every position above the gap is markable, so no exceptional top
blocks, no T-good blocks, no partial-block term. (iii) The unavoidable gap of G₁ levels is made markable by
the next step of a ladder in κ, which is arithmetic (κ_i = κ_0 + i(G₁ + 1)), so it has as many steps as needed
(k_max ≈ q/(δ ln b)) and the event "all k_max gaps are hit" has probability ≤ b^(−5)e^(−q).
