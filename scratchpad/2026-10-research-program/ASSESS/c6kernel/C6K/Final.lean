import C6K.Bridge
import C6K.D13
import C6K.D14
import C6K.D15
import C6K.D17
import C6K.D18
import C6K.D19

/-! C6-KERNEL spike: the output condition of `Niceness.conj6constructive` at b = 2^k, k ∈ {13, 14, 15, 17, 18, 19},
from the kernel checks `C6K.okNN` (design 2, `decide +kernel`, imported from core-only modules) and the
proved correctness lemma `C6K.ok2_sound`. -/

theorem witness_13 : ∃ n ∈ Niceness.I (2^13), 3 * 2^13 ≤ 4 * Niceness.distinctLetters (2^13) n :=
  ⟨C6K.n13, C6K.ok2_sound 13 _ _ _ (by norm_num) C6K.ok13⟩
theorem witness_14 : ∃ n ∈ Niceness.I (2^14), 3 * 2^14 ≤ 4 * Niceness.distinctLetters (2^14) n :=
  ⟨C6K.n14, C6K.ok2_sound 14 _ _ _ (by norm_num) C6K.ok14⟩
theorem witness_15 : ∃ n ∈ Niceness.I (2^15), 3 * 2^15 ≤ 4 * Niceness.distinctLetters (2^15) n :=
  ⟨C6K.n15, C6K.ok2_sound 15 _ _ _ (by norm_num) C6K.ok15⟩
theorem witness_17 : ∃ n ∈ Niceness.I (2^17), 3 * 2^17 ≤ 4 * Niceness.distinctLetters (2^17) n :=
  ⟨C6K.n17, C6K.ok2_sound 17 _ _ _ (by norm_num) C6K.ok17⟩
theorem witness_18 : ∃ n ∈ Niceness.I (2^18), 3 * 2^18 ≤ 4 * Niceness.distinctLetters (2^18) n :=
  ⟨C6K.n18, C6K.ok2_sound 18 _ _ _ (by norm_num) C6K.ok18⟩
theorem witness_19 : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n :=
  ⟨C6K.n19, C6K.ok2_sound 19 _ _ _ (by norm_num) C6K.ok19⟩

#print axioms C6K.ok2_sound
#print axioms witness_13
#print axioms witness_14
#print axioms witness_15
#print axioms witness_17
#print axioms witness_18
#print axioms witness_19
