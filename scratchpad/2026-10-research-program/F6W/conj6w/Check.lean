import F6W3
import F6W5
import F6W6
import F6W7
import F6W13

/-! F6W: the five statements, verbatim, ascribed to the proved theorems. -/

theorem witness_3 : ∃ n ∈ Niceness.I (2^3), 3 * 2^3 ≤ 4 * Niceness.distinctLetters (2^3) n :=
  F6W.witness_3
theorem witness_5 : ∃ n ∈ Niceness.I (2^5), 3 * 2^5 ≤ 4 * Niceness.distinctLetters (2^5) n :=
  F6W.witness_5
theorem witness_6 : ∃ n ∈ Niceness.I (2^6), 3 * 2^6 ≤ 4 * Niceness.distinctLetters (2^6) n :=
  F6W.witness_6
theorem witness_7 : ∃ n ∈ Niceness.I (2^7), 3 * 2^7 ≤ 4 * Niceness.distinctLetters (2^7) n :=
  F6W.witness_7
theorem witness_13 : ∃ n ∈ Niceness.I (2^13), 3 * 2^13 ≤ 4 * Niceness.distinctLetters (2^13) n :=
  F6W.witness_13

#print axioms witness_3
#print axioms witness_5
#print axioms witness_6
#print axioms witness_7
#print axioms witness_13
