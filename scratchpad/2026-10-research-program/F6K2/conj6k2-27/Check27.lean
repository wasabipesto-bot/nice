import C6K2.Final21
import C6K2.Final27

/-! conj6k2, k = 27 leg: the part of `Check.lean` that this clone builds on its own (k = 21 as the regression of the
new code paths, and k = 27): the statements verbatim, ascribed to the proved theorems, the explicit-root forms, and
the axioms of everything they rest on, including every new glue lemma (Split3.lean) and every new kind of kernel
check. Statements identical to the corresponding lines of `Check.lean`. `C6K2.root27` is a literal (module G27_r):
the witness; the theorem is about that number, whatever its origin. -/

theorem witness_21 : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n :=
  C6K2.witness_21
theorem witness_27 : ∃ n ∈ Niceness.I (2^27), 3 * 2^27 ≤ 4 * Niceness.distinctLetters (2^27) n :=
  C6K2.witness_27

example : C6K2.root21 ∈ Niceness.I (2^21) ∧ 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) C6K2.root21 :=
  C6K2.root_spec_21
example : C6K2.root27 ∈ Niceness.I (2^27) ∧ 3 * 2^27 ≤ 4 * Niceness.distinctLetters (2^27) C6K2.root27 :=
  C6K2.root_spec_27

#print axioms witness_21
#print axioms witness_27
#print axioms C6K2.witness_21
#print axioms C6K2.witness_27
#print axioms C6K2.root_spec_21
#print axioms C6K2.root_spec_27
#print axioms C6K2.chain_sound
#print axioms C6K2.chain_sound'
#print axioms C6K2.fin_of_parts
#print axioms C6K2.finA
#print axioms C6K2.pre_of_parts
#print axioms C6K2.finA1
#print axioms C6K2.finA2
#print axioms C6K2.finA3
#print axioms C6K2.finA_of_parts
#print axioms C6K2.sorted2_of_parts
#print axioms C6K2.changes2_of_parts
#print axioms C6K2.L21.hr
#print axioms C6K2.L21.hq2
#print axioms C6K2.L21.hq3
#print axioms C6K2.L21.hp
#print axioms C6K2.L21.hw1
#print axioms C6K2.L21.hs1
#print axioms C6K2.L21.ho
#print axioms C6K2.L21.hg
#print axioms C6K2.L21.hpv
#print axioms C6K2.L21.hfa1
#print axioms C6K2.L21.hfa2
#print axioms C6K2.L21.hfa3
#print axioms C6K2.L21.hfs
#print axioms C6K2.L21.hfc
#print axioms C6K2.L27.hq2
#print axioms C6K2.L27.hq3
#print axioms C6K2.L27.hp
#print axioms C6K2.L27.hw1
#print axioms C6K2.L27.hs1
#print axioms C6K2.L27.ho
#print axioms C6K2.L27.hg
#print axioms C6K2.L27.hpv
#print axioms C6K2.L27.hfa1
#print axioms C6K2.L27.hfa2
#print axioms C6K2.L27.hfa3
#print axioms C6K2.L27.hfs
#print axioms C6K2.L27.hfc
