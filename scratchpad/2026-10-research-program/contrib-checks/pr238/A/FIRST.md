# PR 238, referee A: FIRST (written before reading the proofs of §§1–3 or the Lean proofs)

Index convention: the RECORD (C4.36 §5, C4.44 §3.2) writes the step as i−1 → i with j = i − h, h = n+1;
the notes write it as i → i+1 with j = i − n. Below I use the record's i ("long depth") unless marked (N).

Recorded statements the contribution says it formalises.
1. Target update (C4.44 §3.2, last paragraph). For a test of arity k, total mass w, deadlines j_q, centre
   u_i = w·∏_q λ_{min(i,j_q)}, λ_d = 1 − 2d/b: only coordinates with j_q ≥ i move at the last pair (k' of
   them); "the target loss is 2k'u_j/(bλ_j) + O(n²h/b²) by telescoping". For O tests (C4.36 §5) the centre
   is λ_d^{a_H}, deadlines all s, so the same rule with k' = a_H when i ≤ s. Quantifiers: every test, every
   retained prefix, every depth i with d_0 < i ≤ s, uniformly in k ≤ n (variable A: n grows).
2. Loss of the actual test at the last pair: E[H(S_−) − H(S_+)] = 2k'H_j/(bλ_j) + O(C_n(D_j+1/p)/b);
   deterministic part: a tuple counted just before the last pair is lost iff one of its active letters is
   hit by the square or cube letter; a double hit counts once; tuples already lost stay lost.
3. (6) of C4.36 §6: V_i ≤ V_{i−1} + (C/b)ν_j[(1+tD)V_j] + 2ε_{i−1}, obtained from (2) at (i,h) and (i−1,n),
   same lower depth j, dropping the last pair's survival in the positive term; the single-exponential
   increment is J·e^{σtδ_{i−1}(S_−)}(e^{σtZ} − 1), Z = δ_i(S_+) − δ_{i−1}(S_−), each δ centred at ITS depth.

What would refute the claims. (1) fails if some admissible (k, w, deadlines, i, j) gives
2a u_j/(bλ_j) − (u_i − u_{i+1}) (N) outside [0, 4Wa(k−1)(i+1−j)/b²]; my expectation from 1 − x^a ≤ a(1−x)
and λ_i^{k−1} ≤ λ_j^{k−1} is that both sides hold, with the quadratic Taylor term ~2a(a−1)/b² and the drift
term ~4a(k−1)(i−j)/b², so the constant 4 should be close to sharp only when the drift term dominates.
The exact-loss identity fails if the Lean alphabet/survival at depth min(i, d_q) is on a different side of
the deadline than the record's S_{min(i,j_q)}, or if a double hit is subtracted twice.

Small exact cases: k ∈ {0,1,2,3}, w ∈ {0, 1/2, 1}, deadlines at 0, j, inside (j,i), i, i+1, beyond,
b ∈ {6,10,12,20}, λ_{i+1} = 0 (2(i+1) = b); tiny alphabets for the loss identity with double hits and
repeated tuples.

Where I expect a formal statement of this shape to fall short.
- The ordinary centre ignores deadlines while membership (C4.48 `exponentialTest` with `z.due`) uses them:
  for an ordinary-centred test with a deadline below i, δ would not be the record's δ (the record only has
  deadlines s for O tests). Check whether any statement needs or excludes this.
- (3)/(2) as a ROOT AVERAGE of the two `drawn` expectations (pr236 A, limit L2) may again be per root only.
- The temperature: the record's t_i depends on the depth (§6.1), and (6) is applied with t = t_i at both
  depths; a statement with one t at both depths matches (6) but not a version with t_i, t_{i−1}.
- Hypothesis sets of `fixed_estimate` / `variable_estimate` may be jointly unsatisfiable or far outside
  the record's range (2(i+1) ≤ b versus i ≥ exp(2 ln p/5), ln p ≥ 76,140,000).
- The term T is left open: the contribution cannot deliver (6) itself, only a reduction to T.
