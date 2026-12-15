import F6W11
import F6W14
import F6W15

/-! F6W2: the three statements, verbatim, ascribed to the proved theorems. -/

theorem witness_11 : ∃ n ∈ Niceness.I (2^11), 3 * 2^11 ≤ 4 * Niceness.distinctLetters (2^11) n :=
  F6W.witness_11
theorem witness_14 : ∃ n ∈ Niceness.I (2^14), 3 * 2^14 ≤ 4 * Niceness.distinctLetters (2^14) n :=
  F6W.witness_14
theorem witness_15 : ∃ n ∈ Niceness.I (2^15), 3 * 2^15 ≤ 4 * Niceness.distinctLetters (2^15) n :=
  F6W.witness_15

#print axioms witness_11
#print axioms witness_14
#print axioms witness_15
