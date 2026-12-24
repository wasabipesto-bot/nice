import R12F5Two
import R12F3End
import R12F4Int
import R12F6Sum
import R12Local

/-!
# Round 12, leg L31 (`R12F7Field`): the field `c12_39`, builder 4

The proof of the sketch, verbatim (`F12S/sketch/round12/R12Final.lean`, lines 101 to 120), from F5, F3 (twice),
F4, F6 and the contributed `obstruction` (`R12Local`). A Lean check of the assembly from the package's remaining
hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- F7 `c12_39_R12`: the field `c12_39`. Proved here from F5, F3, F4, F6 and the contributed `obstruction` -/
theorem c12_39_R12 : Field39 := by
  unfold Field39 NoTwoRun
  intro i hi58 n hT
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, hab, hcb, hd, hN⟩ := hT
  obtain ⟨A, C, rfl, rfl, hA, hC, hAm, hCm, hEu, hEv, hK, hJ⟩ :=
    two_run_data hi58 hu hv hac ha0 hab hcb hd hN
  have hAC : A ≠ C := fun h => hac (by rw [h])
  have hA1 : 1 ≤ 3 * A := by omega
  have hC1 : 1 ≤ 3 * C := by
    obtain ⟨k, hk⟩ := hC
    omega
  have hea := end_row3 hi58 (x := 3 * A) (y := A) ⟨hA, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩ hA1 hAm (Or.inr hK)
  have hec := end_row3 hi58 (x := 3 * C) (y := C) ⟨hC, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩ hC1 hCm (Or.inl hJ)
  obtain ⟨h7, h1⟩ := interior hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨hl, hr, hn, hdv⟩ := digit_sum hi58 hu hv hA hAC hAm hCm hd hN
  have hm512 : (512 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨j, rfl⟩ : ∃ j, i = 9 + j := ⟨i - 9, by omega⟩
    exact ⟨((9 * 2 ^ j : ℕ) : ℤ), by push_cast; ring⟩
  exact Lumen.NineDyadic.obstruction hm512 hl hr hn hdv hea hec h7 h1

end F12S.R12
