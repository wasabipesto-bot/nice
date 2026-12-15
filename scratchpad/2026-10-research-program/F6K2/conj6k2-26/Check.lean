import C6K2.Final21
import C6K2.Final22
import C6K2.Final23
import C6K2.Final25

/-! conj6k2: the statements, verbatim in the shape of `C6K.witness_17` (conj6k), ascribed to the proved theorems,
the explicit-root forms, and the axioms of everything they rest on. -/

theorem witness_21 : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n :=
  C6K2.witness_21
theorem witness_22 : ∃ n ∈ Niceness.I (2^22), 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) n :=
  C6K2.witness_22
theorem witness_23 : ∃ n ∈ Niceness.I (2^23), 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) n :=
  C6K2.witness_23
theorem witness_25 : ∃ n ∈ Niceness.I (2^25), 3 * 2^25 ≤ 4 * Niceness.distinctLetters (2^25) n :=
  C6K2.witness_25

example : C6K2.root21 ∈ Niceness.I (2^21) ∧ 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) C6K2.root21 :=
  C6K2.root_spec_21
example : C6K2.root22 ∈ Niceness.I (2^22) ∧ 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) C6K2.root22 :=
  C6K2.root_spec_22
example : C6K2.root23 ∈ Niceness.I (2^23) ∧ 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) C6K2.root23 :=
  C6K2.root_spec_23
example : C6K2.root25 ∈ Niceness.I (2^25) ∧ 3 * 2^25 ≤ 4 * Niceness.distinctLetters (2^25) C6K2.root25 :=
  C6K2.root_spec_25

#print axioms witness_21
#print axioms witness_22
#print axioms witness_23
#print axioms witness_25
#print axioms C6K2.witness_21
#print axioms C6K2.witness_22
#print axioms C6K2.witness_23
#print axioms C6K2.witness_25
#print axioms C6K2.root_spec_21
#print axioms C6K2.root_spec_22
#print axioms C6K2.root_spec_23
#print axioms C6K2.root_spec_25
#print axioms C6K2.chain_sound
#print axioms C6K2.chain_sound'
#print axioms C6K2.L21.hf
#print axioms C6K2.L22.hf
#print axioms C6K2.L23.hf
#print axioms C6K2.L25.hf
