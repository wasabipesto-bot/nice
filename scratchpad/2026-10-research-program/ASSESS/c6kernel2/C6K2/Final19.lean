import C6K2.Bridge2
import C6K2.K19_0
import C6K2.K19_1
import C6K2.K19_f

/-! C6-KERNEL2: the output condition of `Niceness.conj6constructive` at b = 2^19, from the core-only kernel
checks K19_* (`decide +kernel`) and the proved lemma `C6K2.chain_sound'`. -/

theorem witness_19 : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n :=
  ⟨k19n, C6K2.chain_sound' 19 209715 314573 k19n k19c1_L k19c0 k19c1 (by norm_num)
    (beq_iff_eq.mp k19w) (beq_iff_eq.mp k19s1) k19f⟩

#print axioms C6K2.chain_sound'
#print axioms witness_19
