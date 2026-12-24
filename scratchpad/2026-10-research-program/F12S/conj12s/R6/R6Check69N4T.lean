import R6Check69N4

/-! Round 6, leg 10 N4 (builder C): the table `pidxTab` against `primAll 32`, by the kernel (Mathlib-free). -/

namespace F12S.R6.C69

def pidxCheck : Bool :=
  (List.range 32).all fun a => (List.range 32).all fun b =>
    cond (Nat.beq (Nat.gcd (a + 1) (b + 1)) 1)
      (decide ((primAll 32)[pidx (a + 1) (b + 1)]? = some (a + 1, b + 1))) true

theorem pidxCheck_true : pidxCheck = true := by decide +kernel

theorem primAll_length : (primAll 32).length ≤ 4095 := by decide +kernel

end F12S.R6.C69
