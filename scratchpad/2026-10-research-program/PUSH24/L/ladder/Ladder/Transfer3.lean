import Ladder.CompareL
import Conj10.Weyl2

/-!
# Ladder.Transfer3: asymmetric arcs: `h₃` from the top coefficient alone (J4)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

theorem expo3 : expA 3 = 31 ∧ expE 3 = 10 ∧ expC 3 = 74 ∧ expF 3 = 26 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- the arc of `h₃` from the top coefficient alone (`WeylTop.invTop 3`) -/
theorem transfer_top3 {b w₂ w₃ N₁ M T j : ℕ} {h : ℕ × ℕ} (hb : 2 ≤ b)
    (S : Setup b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₃ (QT b 31 10 1 T) (VT b 73 26 2 T) h.2 := by
  have hM := S.hM
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨γ, hγ3, hγ2, hw⟩ := Z10_eq_weyl hb w₂ w₃ N₁ M j h
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl 3 γ M‖ := by
    rw [hw, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hd3⟩ := invTop 3 (by norm_num) γ M hM (1 / (T : ℝ))
    (one_div_pos.2 hTpos) (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [expo3.1, expo3.2.1] at hQle
  rw [expo3.2.2.1, expo3.2.2.2] at hd3
  rw [one_div, inv_inv] at hQle hd3
  set x : ℝ := (M : ℝ)⁻¹ with hx
  have hxM : x * M = 1 := inv_mul_cancel₀ hMpos.ne'
  have hQT : Q * b ≤ QT b 31 10 1 T := by
    have h' : ((Q * b : ℕ) : ℝ) ≤ ((QT b 31 10 1 T : ℕ) : ℝ) := by
      calc ((Q * b : ℕ) : ℝ) = (Q : ℝ) * b := by push_cast; ring
        _ ≤ 2 ^ 31 * (T : ℝ) ^ 10 * b := mul_le_mul_of_nonneg_right hQle hbpos.le
        _ = ((QT b 31 10 1 T : ℕ) : ℝ) := by unfold QT; push_cast; ring
    exact_mod_cast h'
  have hV : ((VT b 73 26 2 T : ℕ) : ℝ) = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 := by
    unfold VT; push_cast; ring
  rw [hγ3] at hd3
  refine inArc_mono hQT (arc_of_dist hb hQ1 (2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3) hd3 ?_)
  rw [le_div_iff₀ (pow_pos hbpos _), hV]
  have hs3 : (b : ℝ) ^ w₃ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 3 := by exact_mod_cast S.s3
  have hx0 : 0 ≤ x := by positivity
  calc 2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3 * (b : ℝ) ^ w₃
      ≤ 2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 3) := by gcongr
    _ = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 * (x * M) ^ 3 := by ring
    _ = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 := by rw [hxM]; ring

theorem arcsJ {b w₂ w₃ N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    Arcs b w₂ w₃ N₁ M (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2) := by
  have hb0 : 0 < b := by omega
  refine ⟨fun T hT => ?_, fun T hT => ?_, fun T j h hT hZ => ?_⟩
  · exact Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT _)
  · exact Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT _)
  · exact ⟨(transfer10 invTwo hb S hT hZ).1, transfer_top3 hb S hT hZ⟩

end Ladder
