import C6K.Witness

/-! conj6k: the three statements, verbatim (the shape of the F6W/F6W2 witness theorems), ascribed to the proved
theorems, and the axioms of everything they rest on. -/

theorem witness_17 : ∃ n ∈ Niceness.I (2^17), 3 * 2^17 ≤ 4 * Niceness.distinctLetters (2^17) n :=
  C6K.witness_17
theorem witness_18 : ∃ n ∈ Niceness.I (2^18), 3 * 2^18 ≤ 4 * Niceness.distinctLetters (2^18) n :=
  C6K.witness_18
theorem witness_19 : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n :=
  C6K.witness_19

#print axioms witness_17
#print axioms witness_18
#print axioms witness_19
#print axioms C6K.witness_17
#print axioms C6K.witness_18
#print axioms C6K.witness_19
#print axioms C6K.ok2_sound
#print axioms C6K.ok17
#print axioms C6K.ok18
#print axioms C6K.ok19
