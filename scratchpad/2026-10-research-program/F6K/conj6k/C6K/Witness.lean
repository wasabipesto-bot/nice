import C6K.Bridge
import C6K.D17
import C6K.D18
import C6K.D19

/-! conj6k: the final theorems. At b = 2^k, k ∈ {17, 18, 19}, the output condition of the constructive form of
conjecture 6 (pinned `Niceness.I`, `Niceness.distinctLetters`, rev 7eb2feab) holds for an explicit root `C6K.n<k>`.
Each is the proved correctness lemma `C6K.ok2_sound` (for all inputs) applied to the kernel check `C6K.ok<k>`
(`decide +kernel`, in the core-only module `C6K.D<k>`). -/

namespace C6K

theorem witness_17 : ∃ n ∈ Niceness.I (2^17), 3 * 2^17 ≤ 4 * Niceness.distinctLetters (2^17) n :=
  ⟨n17, ok2_sound 17 _ _ _ (by norm_num) ok17⟩
theorem witness_18 : ∃ n ∈ Niceness.I (2^18), 3 * 2^18 ≤ 4 * Niceness.distinctLetters (2^18) n :=
  ⟨n18, ok2_sound 18 _ _ _ (by norm_num) ok18⟩
theorem witness_19 : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n :=
  ⟨n19, ok2_sound 19 _ _ _ (by norm_num) ok19⟩

#print axioms witness_17
#print axioms witness_18
#print axioms witness_19

end C6K
