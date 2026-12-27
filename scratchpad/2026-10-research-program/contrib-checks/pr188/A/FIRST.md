# Referee A, PR 188: first notes

Order: NOTES.md was read in one pass (statement and proof together), so this file was written after a first reading
of the proof, not before it, as the brief asks. Said here and in the report.

Statement, every quantifier: for all integers b ≥ 210, s ≥ 2, with B = b^s, for all finite X ⊂ [B, bB) ∩ Z and
Y ⊂ [0, B) ∩ Z with |Y| ≥ 2: if for every y ∈ Y the map x ↦ ⌊(xB+y)³/(bB²)⌋ mod B is constant on X, then
|X|·|Y| ≤ 1000·b^(1/3)·B.

Refutation would be: one (b, s, X, Y) with |Y| ≥ 2 and |X||Y| > 1000 b^(1/3) B. At b = 210, s = 2 that needs
|Y| ≥ 29 and |X| ≥ 5944 (exact, out_consts.txt), so small exact cases cannot touch the theorem itself, only lemmas.

Expected weak points: uniformity in b at the analytic steps (exponents of b in each estimate must be ≤ 0 after
using B ≥ b², and s = 2 is where B ≥ b² is tight); the final steps where a bound in T (which may grow like
b^(1/80)) is multiplied by b; the cell refinement (why exactly two intervals); cited statements used beyond their
hypotheses.
