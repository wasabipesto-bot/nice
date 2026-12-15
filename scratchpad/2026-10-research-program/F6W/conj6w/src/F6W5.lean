import AtPin

/-! F6W, k = 5 (b = 32): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = 32. -/
def n5 : ℕ := 2162580180

theorem diverse5 : diverse 32 n5 26 := by
  apply certify (j := 13) (k := 19) <;> decide +kernel

theorem witness_5 :
    ∃ n ∈ Niceness.I (2^5), 3 * 2^5 ≤ 4 * Niceness.distinctLetters (2^5) n := by
  rw [show (2:ℕ)^5 = 32 by norm_num]
  exact ⟨n5, atPin diverse5⟩

#print axioms diverse5
#print axioms witness_5

end F6W
