import R12F4Int

/-! Check file of leg L28 (F4 `interior`): the frozen statement, restated and closed by the leg's theorem. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    Lumen.NineDyadic.middle (A : ℤ) (C : ℤ) % 512 ∈ Lumen.NineDyadic.interiors ∧
      Lumen.NineDyadic.middle (C : ℤ) (A : ℤ) % 512 ∈ Lumen.NineDyadic.interiors :=
  interior hi58 hA hC hAC hAm hCm hd hN hEu hEv

#print axioms interior

end F12S.R12
