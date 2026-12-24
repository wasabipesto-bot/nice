import R12F6Sum
import R12Defs

/-! Check file of leg L30 (F6 `digit_sum`): the frozen statement of `F12S/sketch/round12/R12Final.lean`,
verbatim, closed by the leg's theorem; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hA : Odd A) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    1 ≤ 5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ∧
      5 * ((u : ℤ) + (v : ℤ)) - ((9 * 2 ^ i : ℕ) : ℤ) ≤ 4 ∧
      (n : ℤ) ≡ 3 * ((A : ℤ) * (u : ℤ) + (C : ℤ) * (v : ℤ)) [ZMOD 512] ∧
      (512 : ℤ) ∣ (n : ℤ) ^ 2 * ((n : ℤ) + 1) :=
  digit_sum hi58 hu hv hA hAC hAm hCm hd hN

#print axioms F12S.R12.digit_sum

end F12S.R12
