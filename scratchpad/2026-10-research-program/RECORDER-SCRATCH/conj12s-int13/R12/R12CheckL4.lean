import R12S1Seg

/-! Check file of leg L4 (S1 `seg_x1`): the frozen statement, restated and closed by the leg's theorem. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1
        (Fq (9 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1) :=
  seg_x1 hi58 hA hC hAC hAm hCm hd hN hEu hEv

#print axioms seg_x1

end F12S.R12
