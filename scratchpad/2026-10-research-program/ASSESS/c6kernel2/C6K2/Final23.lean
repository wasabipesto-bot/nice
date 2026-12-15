import C6K2.Bridge2
import C6K2.K23_0
import C6K2.K23_1
import C6K2.K23_2
import C6K2.K23_3
import C6K2.K23_4
import C6K2.K23_f

/-! C6-KERNEL2: the output condition of `Niceness.conj6constructive` at b = 2^23, from the core-only kernel
checks K23_* (`decide +kernel`) and the proved lemma `C6K2.chain_sound'`. -/

theorem witness_23 : ∃ n ∈ Niceness.I (2^23), 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) n :=
  ⟨k23n, C6K2.chain_sound' 23 3355443 5033165 k23n (k23c1_L ++ (k23c2_L ++ (k23c3_L ++ (k23c4_L)))) k23c0 k23c4 (by norm_num)
    (beq_iff_eq.mp k23w) (C6K2.runL_chunk (beq_iff_eq.mp k23s1) (C6K2.runL_chunk (beq_iff_eq.mp k23s2) (C6K2.runL_chunk (beq_iff_eq.mp k23s3) (beq_iff_eq.mp k23s4)))) k23f⟩

#print axioms C6K2.chain_sound'
#print axioms witness_23
