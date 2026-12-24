import R9C6Phase13
import R9C6Phase14
import R9C6Phase15

/-!
# Round 9, leg L11, part 16: constants of the assembly (`R9C6Phase16`)
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_sq_le {m : ℕ} (hm : 1000000000 ≤ m) :
    √(m : ℝ) / (Tw m) ≤ √(LayerI.C62.M : ℝ) / LayerI.C62.T0 := by
  obtain ⟨hT1, hTM⟩ := l11_T_bounds hm
  have hTR : (0 : ℝ) < Tw m := by exact_mod_cast hT1
  have hT0 : (0 : ℝ) < LayerI.C62.T0 := by unfold LayerI.C62.T0 LayerI.C62.M; norm_num
  have hMm : (LayerI.C62.M : ℝ) ≤ m := by unfold LayerI.C62.M; exact_mod_cast hm
  have hM0 : (0 : ℝ) < LayerI.C62.M := by unfold LayerI.C62.M; norm_num
  rw [div_le_div_iff₀ hTR hT0]
  have hsm : √(LayerI.C62.M : ℝ) ≤ √(m : ℝ) := Real.sqrt_le_sqrt hMm
  have hs0 : 0 < √(LayerI.C62.M : ℝ) := Real.sqrt_pos.mpr hM0
  have hsm' : 0 < √(m : ℝ) := lt_of_lt_of_le hs0 hsm
  have e1 : √(m : ℝ) * √(m : ℝ) = m := Real.mul_self_sqrt (by positivity)
  have e2 : √(LayerI.C62.M : ℝ) * √(LayerI.C62.M : ℝ) = LayerI.C62.M := Real.mul_self_sqrt hM0.le
  -- √m T₀ · √m = m T₀ ≤ M T = √M √M T ≤ √M T √m
  have h1 : √(m : ℝ) * LayerI.C62.T0 * √(m : ℝ) ≤ √(LayerI.C62.M : ℝ) * (Tw m) * √(m : ℝ) := by
    have : √(m : ℝ) * LayerI.C62.T0 * √(m : ℝ) = m * LayerI.C62.T0 := by
      calc √(m : ℝ) * LayerI.C62.T0 * √(m : ℝ) = (√(m : ℝ) * √(m : ℝ)) * LayerI.C62.T0 := by ring
        _ = m * LayerI.C62.T0 := by rw [e1]
    rw [this]
    calc (m : ℝ) * LayerI.C62.T0 ≤ LayerI.C62.M * (Tw m) := hTM
      _ = √(LayerI.C62.M : ℝ) * √(LayerI.C62.M : ℝ) * (Tw m) := by rw [e2]
      _ ≤ √(LayerI.C62.M : ℝ) * √(m : ℝ) * (Tw m) := by gcongr
      _ = √(LayerI.C62.M : ℝ) * (Tw m) * √(m : ℝ) := by ring
  exact le_of_mul_le_mul_right h1 hsm'

theorem l11_Y0_eq : Ycoef aTL 0 = LayerI.C62.Y0 := by
  unfold Ycoef LayerI.C62.Y0; rw [l11_aR_eq]; simp

theorem l11_v_eq : (∑' i : ℤ, if i = 0 then 0 else Ycoef aTL i) = LayerI.C62.vR := by
  have h := Ycoef_hasSum l11_aTL_pos (by unfold aTL; norm_num)
  have e := h.summable.tsum_eq_add_tsum_ite (0 : ℤ)
  rw [h.tsum_eq] at e
  unfold LayerI.C62.vR
  rw [← l11_Y0_eq]
  linarith

set_option maxHeartbeats 1000000 in
/-- `Σ_{ij} x_j Y_i = w + u` -/
theorem l11_xY_hasSum {w h : ℝ} (hh : 0 < h) (hw : 0 ≤ w) :
    HasSum (fun ij : ℤ × ℤ => Ycoef aTL ij.1 * |coef w h ij.2|)
      (1 * (w + ∑' j : ℤ, if j = 0 then 0 else |coef w h j|)) := by
  have hY := Ycoef_hasSum l11_aTL_pos (by unfold aTL; norm_num)
  have hxs := coef_summable (w := w) hh
  have hx : HasSum (fun j : ℤ => |coef w h j|) (w + ∑' j : ℤ, if j = 0 then 0 else |coef w h j|) := by
    have e := hxs.tsum_eq_add_tsum_ite (0 : ℤ)
    have hc00 : coef w h 0 = w := by unfold coef; rw [if_pos rfl]
    have hc0 : |coef w h 0| = w := by rw [hc00]; exact abs_of_nonneg hw
    rw [hc0] at e
    rw [← e]; exact hxs.hasSum
  exact l11_hasSum_prod hY hx (fun i => Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num) i)
    (fun j => abs_nonneg _)

/-- the line `(L, n)` with `gcd(L, n) = 1` contains exactly the multiples `k(L, n)` -/
theorem l11_on_line {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hcop : Int.gcd L n = 1) {i j : ℤ}
    (h : (L : ℤ) * j - n * i = 0) : ∃ k : ℤ, (i, j) = (k * L, k * n) := by
  have hdvd : (L : ℤ) ∣ n * i := ⟨j, by linarith⟩
  have hc : IsCoprime (L : ℤ) n := Int.isCoprime_iff_gcd_eq_one.mpr hcop
  obtain ⟨k, hk⟩ := hc.dvd_of_dvd_mul_left hdvd
  refine ⟨k, ?_⟩
  have hL0 : (L : ℤ) ≠ 0 := by exact_mod_cast (by omega : L ≠ 0)
  have hj : j = k * n := by
    have : (L : ℤ) * j = (L : ℤ) * (k * n) := by rw [hk] at h; linarith
    exact mul_left_cancel₀ hL0 this
  rw [hk, hj]; ext <;> simp; ring

end F12S.R9
