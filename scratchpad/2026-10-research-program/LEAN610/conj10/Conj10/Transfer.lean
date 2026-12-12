import Conj10.Expand
import Conj10.Weyl2

/-!
# `Conj10.Transfer`: a large `Z` forces both frequencies onto major arcs
(BLUEPRINT-10 §6.6; Lemma 6.1; D2.2)

Milestone T4. Proved: `phase_poly` (S0, from the scratch package), the rest by runner T4.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the phase of `Z10` as a cubic polynomial in `t` -/
theorem phase_poly (β₂ β₃ : ℝ) (N₁ t : ℕ) :
    β₂ * (((N₁ + t) ^ 2 : ℕ) : ℝ) + β₃ * (((N₁ + t) ^ 3 : ℕ) : ℝ)
      = (β₂ * N₁ ^ 2 + β₃ * N₁ ^ 3) + (2 * β₂ * N₁ + 3 * β₃ * N₁ ^ 2) * t
        + (β₂ + 3 * β₃ * N₁) * (t : ℝ) ^ 2 + β₃ * (t : ℝ) ^ 3 := by
  push_cast; ring

/-- `Z10` is a cubic Weyl sum in `t` -/
theorem Z10_eq_weyl {b : ℕ} (hb : 2 ≤ b) (w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) :
    ∃ γ : ℕ → ℝ,
      γ 3 = (j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃ ∧
      γ 2 = ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂)
              + 3 * ((j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃) * N₁ ∧
      weyl 3 γ M = (M : ℂ) * Z10 b w₂ w₃ N₁ M j h := by
  set β₂ : ℝ := (j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂ with hβ₂
  set β₃ : ℝ := (j : ℝ) / ((b : ℝ) - 1) + (h.2 : ℝ) / (b : ℝ) ^ w₃ with hβ₃
  refine ⟨fun i => if i = 0 then β₂ * N₁ ^ 2 + β₃ * N₁ ^ 3
    else if i = 1 then 2 * β₂ * N₁ + 3 * β₃ * N₁ ^ 2
    else if i = 2 then β₂ + 3 * β₃ * N₁ else β₃, by simp, by simp, ?_⟩
  rw [weyl_three_eq]
  unfold Z10
  rcases Nat.eq_zero_or_pos M with hM | hM
  · subst hM; simp
  · rw [← mul_assoc, mul_inv_cancel₀ (by exact_mod_cast hM.ne'), one_mul]
    refine sum_congr rfl fun t _ => ?_
    congr 1
    simp only [OfNat.ofNat_ne_zero, one_ne_zero, ↓reduceIte, OfNat.ofNat_ne_one,
      Nat.succ_ne_self, hβ₂, hβ₃]
    norm_num
    ring

/-- `InArc` is monotone in the denominator bound -/
theorem inArc_mono {b w Q Q' V h : ℕ} (hQ : Q ≤ Q') (H : InArc b w Q V h) : InArc b w Q' V h := by
  obtain ⟨r, hr, hd⟩ := H
  exact ⟨r, hr.trans hQ, hd⟩

/-- D2.2, the rational -/
theorem arc_of_dist {b w Q V j h : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (X : ℝ)
    (hX : distInt (Q * ((j : ℝ) / ((b : ℝ) - 1) + (h : ℝ) / (b : ℝ) ^ w)) ≤ X)
    (hV : X ≤ (V : ℝ) / (b : ℝ) ^ w) :
    InArc b w (Q * b) V h := by
  have hb1 : (1 : ℝ) < b := by exact_mod_cast (by omega : 1 < b)
  have hq0 : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  have hQpos : (0 : ℝ) < Q := by exact_mod_cast hQ
  have hbw : (0 : ℝ) < (b : ℝ) ^ w := by positivity
  set β : ℝ := (j : ℝ) / ((b : ℝ) - 1) + (h : ℝ) / (b : ℝ) ^ w with hβ
  set z : ℤ := round ((Q : ℝ) * β) with hz
  have hn : 0 < Q * (b - 1) := Nat.mul_pos hQ (by omega)
  refine ⟨((z * ((b : ℤ) - 1) - Q * j : ℤ) : ℚ) / ((Q * (b - 1) : ℕ) : ℚ), ?_, ?_⟩
  · have hd := den_dvd_of_mul_eq hn (z := z * ((b : ℤ) - 1) - Q * j)
      (div_mul_cancel₀ _ (by exact_mod_cast hn.ne'))
    calc _ ≤ Q * (b - 1) := Nat.le_of_dvd hn hd
      _ ≤ Q * b := Nat.mul_le_mul_left _ (by omega)
  · have hr : ((((z * ((b : ℤ) - 1) - Q * j : ℤ) : ℚ) / ((Q * (b - 1) : ℕ) : ℚ) : ℚ) : ℝ)
        = ((z : ℝ) * ((b : ℝ) - 1) - Q * j) / ((Q : ℝ) * ((b : ℝ) - 1)) := by
      push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
    rw [hr]
    have heq : (h : ℝ) / (b : ℝ) ^ w - ((z : ℝ) * ((b : ℝ) - 1) - Q * j) / ((Q : ℝ) * ((b : ℝ) - 1))
        = ((Q : ℝ) * β - z) / Q := by
      rw [hβ]; field_simp; ring
    rw [heq, abs_div, abs_of_pos hQpos]
    have hd : |(Q : ℝ) * β - z| = distInt ((Q : ℝ) * β) := rfl
    rw [hd]
    calc distInt ((Q : ℝ) * β) / Q ≤ distInt ((Q : ℝ) * β) :=
          div_le_self (distInt_nonneg _) (by exact_mod_cast hQ)
      _ ≤ X := hX
      _ ≤ _ := hV

theorem transfer10 {b w₂ w₃ N₁ M a e c f T j : ℕ} {h : ℕ × ℕ} (hW : InvTwo a e c f)
    (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₂ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.1 ∧
      InArc b w₃ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.2 := by
  have hM := S.hM
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hM1 : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨γ, hγ3, hγ2, hw⟩ := Z10_eq_weyl hb w₂ w₃ N₁ M j h
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl 3 γ M‖ := by
    rw [hw, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hd3, hd2⟩ := hW γ M hM (1 / (T : ℝ)) (one_div_pos.2 hTpos)
    (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [one_div, inv_inv] at hQle hd3 hd2
  set E : ℝ := 2 ^ c * (T : ℝ) ^ f with hE
  have hE0 : 0 ≤ E := by positivity
  set x : ℝ := (M : ℝ)⁻¹ with hx
  have hx0 : 0 ≤ x := by positivity
  have hxM : x * M = 1 := inv_mul_cancel₀ hMpos.ne'
  -- the denominators
  have hQT : Q * b ≤ QT b a e 1 T := by
    have h' : ((Q * b : ℕ) : ℝ) ≤ ((QT b a e 1 T : ℕ) : ℝ) := by
      calc ((Q * b : ℕ) : ℝ) = (Q : ℝ) * b := by push_cast; ring
        _ ≤ 2 ^ a * (T : ℝ) ^ e * b := mul_le_mul_of_nonneg_right hQle hbpos.le
        _ = ((QT b a e 1 T : ℕ) : ℝ) := by unfold QT; push_cast; ring
    exact_mod_cast h'
  -- the width
  have hV : ((VT b (c + 2) f 2 T : ℕ) : ℝ) = 8 * (E * (b : ℝ) ^ 2) := by
    unfold VT; rw [hE]; push_cast; ring
  have hEb : 0 ≤ E * (b : ℝ) ^ 2 := by positivity
  have hN : (N₁ : ℝ) ≤ 2 * M := by
    have : (N₁ : ℝ) ≤ M + 1 := by exact_mod_cast S.hN
    linarith
  -- e′ = 3
  have hA3 : InArc b w₃ (Q * b) (VT b (c + 2) f 2 T) h.2 := by
    rw [hγ3] at hd3
    refine arc_of_dist hb hQ1 (E * x ^ 3) hd3 ?_
    rw [le_div_iff₀ (pow_pos hbpos _), hV]
    have hs3 : (b : ℝ) ^ w₃ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 3 := by exact_mod_cast S.s3
    calc E * x ^ 3 * (b : ℝ) ^ w₃ ≤ E * x ^ 3 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 3) := by gcongr
      _ = E * (b : ℝ) ^ 2 * (x * M) ^ 3 := by ring
      _ = E * (b : ℝ) ^ 2 := by rw [hxM]; ring
      _ ≤ 8 * (E * (b : ℝ) ^ 2) := by linarith
  -- e′ = 2
  have hA2 : InArc b w₂ (Q * b) (VT b (c + 2) f 2 T) h.1 := by
    have hsplit : (Q : ℝ) * ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂)
        = Q * γ 2 + -(((3 * N₁ : ℕ) : ℝ) * (Q * γ 3)) := by
      rw [hγ2, hγ3]; push_cast; ring
    have hd : distInt ((Q : ℝ) * ((j : ℝ) / ((b : ℝ) - 1) + (h.1 : ℝ) / (b : ℝ) ^ w₂))
        ≤ 7 * E * x ^ 2 := by
      rw [hsplit]
      have h1 := distInt_add_le (Q * γ 2) (-(((3 * N₁ : ℕ) : ℝ) * (Q * γ 3)))
      rw [distInt_neg] at h1
      have h2 := distInt_nat_mul_le (3 * N₁) (Q * γ 3)
      have h3 : ((3 * N₁ : ℕ) : ℝ) * (E * x ^ 3) ≤ 6 * E * x ^ 2 := by
        calc ((3 * N₁ : ℕ) : ℝ) * (E * x ^ 3) = 3 * (N₁ : ℝ) * (E * x ^ 3) := by push_cast; ring
          _ ≤ 3 * (2 * M) * (E * x ^ 3) := by gcongr
          _ = 6 * E * x ^ 2 * (x * M) := by ring
          _ = 6 * E * x ^ 2 := by rw [hxM, mul_one]
      have h4 : ((3 * N₁ : ℕ) : ℝ) * distInt (Q * γ 3) ≤ ((3 * N₁ : ℕ) : ℝ) * (E * x ^ 3) :=
        mul_le_mul_of_nonneg_left hd3 (by positivity)
      linarith
    refine arc_of_dist hb hQ1 (7 * E * x ^ 2) hd ?_
    rw [le_div_iff₀ (pow_pos hbpos _), hV]
    have hs2 : (b : ℝ) ^ w₂ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 2 := by exact_mod_cast S.s2
    calc 7 * E * x ^ 2 * (b : ℝ) ^ w₂ ≤ 7 * E * x ^ 2 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 2) := by gcongr
      _ = 7 * (E * (b : ℝ) ^ 2) * (x * M) ^ 2 := by ring
      _ = 7 * (E * (b : ℝ) ^ 2) := by rw [hxM]; ring
      _ ≤ 8 * (E * (b : ℝ) ^ 2) := by linarith
  exact ⟨inArc_mono hQT hA2, inArc_mono hQT hA3⟩

end Conj10
