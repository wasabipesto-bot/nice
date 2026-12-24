**2026-12-24 04:27 UTC: ASSIGNMENT REPLACED, WORK STOPPED.** The director replaced assignment HC by assignment R3 of `Z12/BRIEF.md` (an audit of the outside Lean proof of conjecture 1, accepted by the conjectures' author about 04:11 UTC on 2026-12-24), because that proof gives the consequences H1 was wanted for. Nothing below is a finished result; no proof was written into this file.

# H1-SUMS: the analytic core. The inverse-theorem mechanism of C10U against H1 (assignment HC of W3/BRIEF.md)

*Report of one prover agent working alone. Nothing here is refereed. Labels: [P] proved here, [C] computed, [J]
judgement, [L] a lead from elsewhere, not re-proved. Working files: `W3/hc/`.*

## State and next step

- 04:08 UTC: reading done: `W3/BRIEF.md`, `TOOLS/IVORY-RULES.md`, `DAN12/C10U/PROOF.md` §§0-7, `W2/P4T2-BAND-JOINT.md`,
  `EX/Q-CUBES-TWOSIDED.md`, `EX/Q-WEYL.md`, `EX/Q-DEGREE-LOWERING.md` §§0-5, `EX/Q-CORNERS.md` §§0, 1, 4, 5,
  `EX/Q-CT.md` §§0-2, 6, 8, `EX/CONDITIONAL.md` §§0-3, `EX/Q-CUBES.md`, `Z3/READING-PAPER.md` §§1-3, EX.1 of the record.
- Working notes so far (not yet statements of this report; [J] until proved below):
  (a) the C10U mechanism = product formula + level sets of the Weyl sum Z by the inverse theorem + arc-mass lemma; it
  bounds sum_h |F^(h)||Z(h)|, level by level; the arc-mass at level T charges the l1 weight W of the factors at the
  p_T lowest and s_T highest positions only (p_T + s_T ~ g log_b T), the others by their sup;
  (b) for flat blocks the "structured" frequencies (rationals a/q0, q0 coprime to b, i.e. the characters e(aN/q0),
  which ARE digit products) are excluded pointwise by flatness (F is a sup over real beta); the Gowers route (U^k,
  k >= 3) has quadratic digit phases in its structured class: on record at EX.1;
  (c) what the mechanism cannot see: the minor arcs (|Z| ~ X^(-1/2)), where only l1 mass x sup is available.
- Next: (1) write section 1 (exact Fourier statement (FI) sufficient for (Delta-H1_K), all quantifiers; structured case);
  (2) look for the first new provable statement (candidates: level-weighted two-sided theorem with heavy factors
  placed where the arc-mass lemma does not charge them; an l1 lower bound showing where the mechanism stops).
- Nothing of mine runs anywhere. No computation done yet.

## Where the work stood when it was stopped (2026-12-24 04:27 UTC; notes, all [J] unless marked; no proofs written out here)

- **The Fourier statement that would give (Δ-H1_K) (planned §1).** (FI)(C₀, c₀): with the parameters of `EX/Q-CT.md` §8 but the
  block length h free (1 ≤ h ≤ L/250), for every block B ⊂ [1.01L, 1.995L) and all unimodular window digit functions,
  |Ω⁻¹Σ w_r w_s 𝓑_(r,s)| ≤ e^(C₀b)·max_ξ|Â_B(ξ)|^(c₀) + e^(−4Kb)/(1024b⁴), Â_B the transform on ℤ/b^h of the block's digit
  product. By the product formula max_ξ|Â_B(ξ)| ≤ ∏_(j∈B)F(φ_j); (FI)(C₀, 1) with C₀ < K gives (Δ-H1_K) at once, and
  (FI)(C₀, c₀) gives H1 by the proof of Proposition S′ (ii) with a longer block; (CT^B_K) ⇒ (FI) by Lemma D′. Only a U²
  (Fourier sup) norm can stand on the right: quadratic digit phases are flat and keep U³ (EX.1). Not written as a proof.
- **Structured case.** In the undifferenced expansion E_n F(n³) = Σ_h F̂(h)Z(h) the level sets of Z lie near rationals a/q;
  the b-smooth part of q is absorbed by the lowest positions, the width by the highest, and the part q₀ coprime to b
  leaves the middle factors φ̂_i(bⁱa/q₀), the correlation with the character e(aN/q₀), which is itself a digit product.
  So the structured class contains digit products, but none with a flat block: F is a supremum over all real β, hence
  |F̂(h)| ≤ ∏_(j∈B)F(φ_j) at every h. The kill criterion in its literal form is not met for the Fourier route.
- **Where the mechanism stops.** It bounds Σ_h|F̂(h)||Z(h)|. A two-line computation (not refereed, not written out): for the
  twists F_σ(x) = F(x)e(σx/M), σ ∈ ℤ/M, of a unimodular F on ℤ/M and any finite set A of roots,
  E_σ Σ_h|F̂_σ(h)||Z(h)| = M⁻¹‖F̂‖₁‖Z‖₁ ≥ 1/(|A|·‖F̂‖_∞), while E_σ|E_(n∈A)F_σ(n³)|² = 1/|A| when cubing is injective mod M.
  A linear twist keeps every F(φ_j). With quadratic digit phases at all 3L cube positions the right side is b^(L/2−o(L)):
  an explicit family of H1 instances on which every argument that takes absolute values inside the frequency sum fails.
  In the differenced setting every frequency a ≠ 0 has reduced denominator ≥ b^(L−5D−3)/4 (Theorem L, (S4)), so the
  inverse theorem adds nothing to a Weyl bound there.
- **Positive side.** A level inequality (edges charged in ℓ¹, middle by its supremum) and a two-coefficient version of
  Theorem A were sketched; in the flat-block regime they are contained in Theorem L and `Q-CUBES.md` Theorem A up to
  precision. Nothing new for H1 came out.
- No computation was run. Nothing of mine runs anywhere for this assignment.
