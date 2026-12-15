import AtPin

/-! F6W, k = 7 (b = 128): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = 128. -/
def n7 : ℕ := 7 * ((128^26 - 1) / 127) - 100

theorem diverse7 : diverse 128 n7 97 := by
  apply certify (j := 51) (k := 77) <;> decide +kernel

theorem witness_7 :
    ∃ n ∈ Niceness.I (2^7), 3 * 2^7 ≤ 4 * Niceness.distinctLetters (2^7) n := by
  rw [show (2:ℕ)^7 = 128 by norm_num]
  exact ⟨n7, atPin diverse7⟩

#print axioms diverse7
#print axioms witness_7

end F6W
