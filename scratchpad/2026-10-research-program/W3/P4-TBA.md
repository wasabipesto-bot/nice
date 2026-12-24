# P4-TBA: the open averaged statement (TBA) of the single-label line (report of assignment PA, wave 3)

*Prover agent of this program, working alone (assignment PA of `W3/BRIEF.md`). Nothing here is refereed. Labels:
**[P]** proved here; **[C]** computed (program, range); **[J]** judgement; **[L]** taken from elsewhere, not re-proved.
Working files: `W3/pa/`.*

## State and next step

- 2026-12-24 04:02 UTC: started. Read in full: `W3/BRIEF.md`, `TOOLS/IVORY-RULES.md`, `W2/P4-SINGLE-LABELS.md`,
  `W2/P4T-TOP-BAND.md`, `W2/REFEREE-P4T.md`, `W2/P4T2-BAND-JOINT.md`, `W2/REFEREE-P4T2.md`.
- Nothing runs anywhere (no process started on ivory, the M4 or eventeo).
- **04:40 UTC, the route found (proofs being written below, section by section; until a section exists its
  statement is only a plan):**
  1. *Lemma AC* (all coefficients): |Σ_{x<X} e(γ₀+γ₁x+γ₂x²+γ₃x³)| ≥ δX ⟹ one Q ≤ 2^226δ^−74 with ‖Qγ_i‖ ≤ B_iX^−i
     for i = 1, 2, 3 (B ≤ 2^785δ^−257), from the record's `invTop` (d = 2, 3) and Abel summation on sub-intervals
     where the non-integral remainder varies by ≤ 1/8. No integrality hypothesis.
  2. *Lemma ME* (E1 with smooth marks, at top level h = 0, m = L − 1): a "mark" is a smooth majorant ψ(n^e/b^(t+1))
     of a digit indicator at a TOP position t ≥ e·m − κ + G₁, with Fourier frequencies |g| ≤ G_max. For a middle
     pattern on good positions (t ≤ e·m − κ − 2) the joint sum equals b^(−#pattern)·Σψ up to an ABSOLUTE error
     X·b^(−#pattern−ρ), on every level-0 fibre with low part outside line E's kind of exceptional set. Reason: the
     marks perturb the three coefficient "windings" by at most Ω = 4rG_max·b^(κ−G₁+1), and the middle coefficients lie
     in the lattice b^(κ+1)X^(−i)ℤ; if B + B₀Ω < b^(κ+1), Lemma AC forces exact integrality of the middle part,
     i.e. Res⁺ as in line E's Lemma P. So G₁ = κ_B + log_b(8rG_max) + 1 does not depend on κ.
  3. *Ladder in κ, not in the top block:* κ_i = κ₀ + i(G₁ + 1) at the SAME level 0. top_i ⊔ gap_i ⊔ mid_i, with
     gap_i (G₁ + 1 levels per power) ⊆ top_(i+1). Decompose E by the first i with gap_i free of J; on that part
     every top J-hit is a mark, the middle count is the model's (Bonferroni with a non-negative weight), and the
     price is the band's own law: Σ over mark sets of Pr(marks) = 1 + O(√q·b^(−1/6) + G₁²q/b) with the one-power
     Lemma TOP-k only. Arithmetic ladder ⇒ no tripling, no determined set, no T-good blocks, no partial-block loss.
  4. *Expected main statement (Theorem U4):* #E(J, 1_J) ≤ (1 + O(b^(−δ/2)))·#I_b·P_b(1_J) for every q ≤ b^(1/3−δ),
     b ≥ b₅(δ); with Corollary B1 two-sided. This is the conclusion (TBA) was meant to give (Theorem S), obtained
     directly. (TBA) itself: summed form follows; per-position form needs a two-power pair law for the band (plan
     in §6).
- **Next step:** read line E's proof of E1 (`PUSH24/E/PROOF.md` §4: Lemma P, Res⁺, Proposition X; es_chain in
  `LEAN610/BLUEPRINT-6.md` §4) with one question: for a frequency vector that contains band positions, the
  integrality step fails for a given top block H only when a certain multiple of H is close to a lattice; is the set
  of such top blocks H small (an exceptional set of TOP blocks, next to line E's exceptional set of LOW parts)? If
  yes, route 1 below.
- **Route 1 (planned, not yet examined):** "E1 with r marked band positions outside an exceptional set of top
  blocks", then a recursion on the number of marked band positions: Pr(E ∧ marks) ≤ Pr(marks ∧ middle count) +
  Σ over one more mark; this turns (TBA) into (i) the marked E1 and (ii) an exponential-moment bound for the number
  of J-hits in the band jointly with one digit (the band's own law, no E).
