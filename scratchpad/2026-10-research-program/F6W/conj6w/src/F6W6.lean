import AtPin

/-! F6W, k = 6 (b = 64): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = 64. -/
def n6 : ℕ := 13 * ((64^13 - 1) / 63) + 19

theorem diverse6 : diverse 64 n6 49 := by
  apply certify (j := 26) (k := 38) <;> decide +kernel

theorem witness_6 :
    ∃ n ∈ Niceness.I (2^6), 3 * 2^6 ≤ 4 * Niceness.distinctLetters (2^6) n := by
  rw [show (2:ℕ)^6 = 64 by norm_num]
  exact ⟨n6, atPin diverse6⟩

#print axioms diverse6
#print axioms witness_6

end F6W
