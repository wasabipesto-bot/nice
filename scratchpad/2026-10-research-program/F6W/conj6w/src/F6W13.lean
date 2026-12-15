import AtPin

/-! F6W, k = 13 (b = 8192): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = 8192. -/
def n13 : ℕ := 425491602 * 8192^1636 + (8192^1636 - 1) / 8191 + 24794972

theorem diverse13 : diverse 8192 n13 6152 := by
  apply certify (j := 3277) (k := 4915) <;> decide +kernel

theorem witness_13 :
    ∃ n ∈ Niceness.I (2^13), 3 * 2^13 ≤ 4 * Niceness.distinctLetters (2^13) n := by
  rw [show (2:ℕ)^13 = 8192 by norm_num]
  exact ⟨n13, atPin diverse13⟩

#print axioms diverse13
#print axioms witness_13

end F6W
