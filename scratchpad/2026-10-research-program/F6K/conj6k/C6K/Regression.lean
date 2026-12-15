import C6K.Bridge
import C6K.R13
import C6K.R14
import C6K.R15

/-! conj6k REGRESSION ONLY. k = 13, 14, 15 are DUPLICATES of witnesses already proved and audited by other
packages (k = 13: F6W/conj6w; k = 14, 15: F6W2/conj6w2; same roots). They are kept here only to exercise the
word-parallel routine on known cases. They are not results of this package; `Check.lean` does not import them. -/

namespace C6K.Regression

theorem witness_13 : ∃ n ∈ Niceness.I (2^13), 3 * 2^13 ≤ 4 * Niceness.distinctLetters (2^13) n :=
  ⟨n13, ok2_sound 13 _ _ _ (by norm_num) ok13⟩
theorem witness_14 : ∃ n ∈ Niceness.I (2^14), 3 * 2^14 ≤ 4 * Niceness.distinctLetters (2^14) n :=
  ⟨n14, ok2_sound 14 _ _ _ (by norm_num) ok14⟩
theorem witness_15 : ∃ n ∈ Niceness.I (2^15), 3 * 2^15 ≤ 4 * Niceness.distinctLetters (2^15) n :=
  ⟨n15, ok2_sound 15 _ _ _ (by norm_num) ok15⟩

#print axioms witness_13
#print axioms witness_14
#print axioms witness_15

end C6K.Regression
