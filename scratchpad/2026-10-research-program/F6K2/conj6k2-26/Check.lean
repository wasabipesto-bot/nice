import C6K2.Final21
import C6K2.Final22
import C6K2.Final23
import C6K2.Final25
import C6K2.Final26

/-! conj6k2: the statements, verbatim in the shape of `C6K.witness_17` (conj6k), ascribed to the proved theorems,
the explicit-root forms, and the axioms of everything they rest on. (k = 26 leg: k = 21 and 26 are built with the
split final check, `C6K2.L<k>.hfa`, `hfs`, `hfc` glued by `C6K2.fin_of_parts`; k = 22, 23, 25 with the whole
`C6K2.L<k>.hf`. `Check26.lean` is the part of this file that the k = 26 leg's clone can build on its own.) -/

theorem witness_21 : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n :=
  C6K2.witness_21
theorem witness_22 : ∃ n ∈ Niceness.I (2^22), 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) n :=
  C6K2.witness_22
theorem witness_23 : ∃ n ∈ Niceness.I (2^23), 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) n :=
  C6K2.witness_23
theorem witness_25 : ∃ n ∈ Niceness.I (2^25), 3 * 2^25 ≤ 4 * Niceness.distinctLetters (2^25) n :=
  C6K2.witness_25
theorem witness_26 : ∃ n ∈ Niceness.I (2^26), 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) n :=
  C6K2.witness_26

example : C6K2.root21 ∈ Niceness.I (2^21) ∧ 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) C6K2.root21 :=
  C6K2.root_spec_21
example : C6K2.root22 ∈ Niceness.I (2^22) ∧ 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) C6K2.root22 :=
  C6K2.root_spec_22
example : C6K2.root23 ∈ Niceness.I (2^23) ∧ 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) C6K2.root23 :=
  C6K2.root_spec_23
example : C6K2.root25 ∈ Niceness.I (2^25) ∧ 3 * 2^25 ≤ 4 * Niceness.distinctLetters (2^25) C6K2.root25 :=
  C6K2.root_spec_25
example : C6K2.root26 ∈ Niceness.I (2^26) ∧ 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) C6K2.root26 :=
  C6K2.root_spec_26

#print axioms witness_21
#print axioms witness_22
#print axioms witness_23
#print axioms witness_25
#print axioms witness_26
#print axioms C6K2.witness_21
#print axioms C6K2.witness_22
#print axioms C6K2.witness_23
#print axioms C6K2.witness_25
#print axioms C6K2.witness_26
#print axioms C6K2.root_spec_21
#print axioms C6K2.root_spec_22
#print axioms C6K2.root_spec_23
#print axioms C6K2.root_spec_25
#print axioms C6K2.root_spec_26
#print axioms C6K2.chain_sound
#print axioms C6K2.chain_sound'
#print axioms C6K2.fin_of_parts
#print axioms C6K2.L21.hfa
#print axioms C6K2.L21.hfs
#print axioms C6K2.L21.hfc
#print axioms C6K2.L22.hf
#print axioms C6K2.L23.hf
#print axioms C6K2.L25.hf
#print axioms C6K2.L26.hfa
#print axioms C6K2.L26.hfs
#print axioms C6K2.L26.hfc
