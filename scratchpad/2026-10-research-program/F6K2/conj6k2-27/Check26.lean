import C6K2.Final21
import C6K2.Final26

/-! conj6k2, k = 26 leg: the part of `Check.lean` that this clone builds on its own (k = 21 as the regression of
the new code paths, and k = 26): the statements verbatim, ascribed to the proved theorems, the explicit-root forms,
and the axioms of everything they rest on, including the new glue lemma `C6K2.fin_of_parts` and the kernel checks
`hfa`, `hfs`, `hfc` that replace `hf`. Statements identical to the corresponding lines of `Check.lean`. -/

theorem witness_21 : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n :=
  C6K2.witness_21
theorem witness_26 : ∃ n ∈ Niceness.I (2^26), 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) n :=
  C6K2.witness_26

example : C6K2.root21 ∈ Niceness.I (2^21) ∧ 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) C6K2.root21 :=
  C6K2.root_spec_21
example : C6K2.root26 ∈ Niceness.I (2^26) ∧ 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) C6K2.root26 :=
  C6K2.root_spec_26

#print axioms witness_21
#print axioms witness_26
#print axioms C6K2.witness_21
#print axioms C6K2.witness_26
#print axioms C6K2.root_spec_21
#print axioms C6K2.root_spec_26
#print axioms C6K2.chain_sound
#print axioms C6K2.chain_sound'
#print axioms C6K2.fin_of_parts
#print axioms C6K2.finA
#print axioms C6K2.L21.hfa1  -- k = 27 leg: k = 21 is built in style 3 (L21.hfa became hfa1, hfa2, hfa3)
#print axioms C6K2.L21.hfs
#print axioms C6K2.L21.hfc
#print axioms C6K2.L26.hfa
#print axioms C6K2.L26.hfs
#print axioms C6K2.L26.hfc
