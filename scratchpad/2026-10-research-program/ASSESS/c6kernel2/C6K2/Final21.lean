import C6K2.Bridge2
import C6K2.K21_0
import C6K2.K21_1
import C6K2.K21_f

/-! C6-KERNEL2: the output condition of `Niceness.conj6constructive` at b = 2^21, from the core-only kernel
checks K21_* (`decide +kernel`) and the proved lemma `C6K2.chain_sound'`. -/

theorem witness_21 : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n :=
  ⟨k21n, C6K2.chain_sound' 21 838861 1258291 k21n k21c1_L k21c0 k21c1 (by norm_num)
    (beq_iff_eq.mp k21w) (beq_iff_eq.mp k21s1) k21f⟩

#print axioms C6K2.chain_sound'
#print axioms witness_21
