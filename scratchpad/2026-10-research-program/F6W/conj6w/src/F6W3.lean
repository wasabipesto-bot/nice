import AtPin

/-! F6W, k = 3 (b = 8): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = 8. -/
def n3 : ℕ := 20

theorem diverse3 : diverse 8 n3 6 := by
  apply certify (j := 3) (k := 5) <;> decide +kernel

theorem witness_3 :
    ∃ n ∈ Niceness.I (2^3), 3 * 2^3 ≤ 4 * Niceness.distinctLetters (2^3) n := by
  rw [show (2:ℕ)^3 = 8 by norm_num]
  exact ⟨n3, atPin diverse3⟩

#print axioms diverse3
#print axioms witness_3

end F6W
