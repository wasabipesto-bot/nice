import C6K2.Bridge2
import C6K2.K22_0
import C6K2.K22_1
import C6K2.K22_2
import C6K2.K22_f

/-! C6-KERNEL2: the output condition of `Niceness.conj6constructive` at b = 2^22, from the core-only kernel
checks K22_* (`decide +kernel`) and the proved lemma `C6K2.chain_sound'`. -/

theorem witness_22 : ∃ n ∈ Niceness.I (2^22), 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) n :=
  ⟨k22n, C6K2.chain_sound' 22 1677722 2516582 k22n (k22c1_L ++ (k22c2_L)) k22c0 k22c2 (by norm_num)
    (beq_iff_eq.mp k22w) (C6K2.runL_chunk (beq_iff_eq.mp k22s1) (beq_iff_eq.mp k22s2)) k22f⟩

#print axioms C6K2.chain_sound'
#print axioms witness_22
