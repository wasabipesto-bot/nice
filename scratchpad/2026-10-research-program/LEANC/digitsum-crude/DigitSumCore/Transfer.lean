import DigitSumCore.Basic
import DigitSumCore.Dist
import WeylTop.Main

/-!
# Large `Z(h)` forces `h/b^w` onto a major arc (BLUEPRINT §3.7; PROOF Lemma 5.1)

Theorem A enters as the hypothesis `hA : InvTop d a e c f`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- if `q·n` is an integer (`0 < n`) then `den q ≤ n` -/
private theorem den_le_of_mul_eq {q : ℚ} {n : ℕ} (hn : 0 < n) {z : ℤ} (h : q * n = z) :
    q.den ≤ n := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hq : q = (z : ℚ) / ((n : ℤ) : ℚ) := by
    rw [Int.cast_natCast, eq_div_iff hn']; exact h
  have hd := Rat.den_dvd z n
  rw [Rat.divInt_eq_div, ← hq] at hd
  exact Nat.le_of_dvd hn (by exact_mod_cast hd)

/-- the values of `P` on the interval as a real polynomial in `t` (Taylor shift by `m₁`) -/
private theorem pval_eq_sum {b w d a' κ₀ M : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (PD : PolyData b w d a' κ₀ P m₁ M) {t : ℕ} (ht : t < M) :
    (pval P m₁ t : ℝ) =
      ∑ i ∈ range (d + 1), (((taylor m₁ P).coeff i : ℤ) : ℝ) * (t : ℝ) ^ i := by
  have h0 : ((pval P m₁ t : ℕ) : ℤ) = P.eval (m₁ + t) := Int.toNat_of_nonneg (PD.range t ht).1
  have h1 : P.eval (m₁ + t) =
      ∑ i ∈ range (d + 1), (taylor m₁ P).coeff i * (t : ℤ) ^ i := by
    rw [add_comm, ← taylor_eval, eval_eq_sum_range, natDegree_taylor, PD.deg]
  rw [← Int.cast_natCast, h0, h1]
  push_cast
  rfl

/-- Lemma 5.1 -/
theorem transfer {b w d a e c f a' κ₀ M T h : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 2 ≤ b) (PD : PolyData b w d a' κ₀ P m₁ M)
    (hT : 1 ≤ T) (hh : h < b ^ w) (hZ : 1 / (T : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    InArc b w (QT b a e a' T) (VT b c f κ₀ T) h := by
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  -- `M ≥ 1`
  have hM : 1 ≤ M := by
    rcases Nat.eq_zero_or_pos M with h0 | h0
    · exfalso
      subst h0
      have hz0 : Zc b w P m₁ 0 h = 0 := by simp [Zc]
      rw [hz0, norm_zero] at hZ
      linarith [one_div_pos.2 hTpos]
    · exact h0
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  -- the Weyl polynomial
  set γ : ℕ → ℝ := fun i => (h : ℝ) / (b : ℝ) ^ w * (((taylor m₁ P).coeff i : ℤ) : ℝ) with hγ
  have hweyl : weyl d γ M = (M : ℂ) * Zc b w P m₁ M h := by
    unfold weyl Zc
    rw [← mul_assoc, mul_inv_cancel₀ (by exact_mod_cast hMpos.ne'), one_mul]
    refine Finset.sum_congr rfl (fun t ht => ?_)
    congr 1
    rw [pval_eq_sum PD (mem_range.1 ht), Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    simp only [hγ]
    ring
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl d γ M‖ := by
    rw [hweyl, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hdist⟩ := hA γ M hM (1 / (T : ℝ)) (one_div_pos.2 hTpos)
    (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [one_div, inv_inv] at hQle hdist
  -- the top coefficient is `ℓ`
  have hcd : (taylor m₁ P).coeff d = P.leadingCoeff := by
    rw [← PD.deg, ← natDegree_taylor P m₁]
    show (taylor m₁ P).leadingCoeff = P.leadingCoeff
    exact leadingCoeff_taylor m₁ P
  set ℓ : ℤ := P.leadingCoeff with hℓ
  have hγd : γ d = (h : ℝ) / (b : ℝ) ^ w * (ℓ : ℝ) := by simp only [hγ, hcd]
  rw [hγd] at hdist
  obtain ⟨L, hL⟩ : ∃ L : ℕ, (L : ℤ) = ℓ := ⟨ℓ.toNat, Int.toNat_of_nonneg PD.lead_pos.le⟩
  have hL1 : 1 ≤ L := by have := PD.lead_pos; omega
  have hLr : (L : ℝ) = (ℓ : ℝ) := by rw [← hL, Int.cast_natCast]
  have hLpos : (0 : ℝ) < L := by exact_mod_cast hL1
  have hQpos : (0 : ℝ) < Q := by exact_mod_cast hQ1
  -- the rational
  set X : ℝ := (Q : ℝ) * ((h : ℝ) / (b : ℝ) ^ w * (ℓ : ℝ)) with hX
  set z : ℤ := round X with hz
  have hn : 0 < Q * L := Nat.mul_pos hQ1 hL1
  refine ⟨(z : ℚ) / ((Q * L : ℕ) : ℚ), ?_, ?_⟩
  · -- the denominator
    have hden := den_le_of_mul_eq hn (z := z)
      (div_mul_cancel₀ _ (by exact_mod_cast hn.ne'))
    have hQn : Q ≤ 2 ^ a * T ^ e := by exact_mod_cast hQle
    have hLn : L ≤ b ^ a' := by
      have : (L : ℤ) ≤ ((b ^ a' : ℕ) : ℤ) := by rw [hL]; push_cast; exact PD.lead_le
      exact_mod_cast this
    calc _ ≤ Q * L := hden
      _ ≤ (2 ^ a * T ^ e) * b ^ a' := Nat.mul_le_mul hQn hLn
      _ = QT b a e a' T := by unfold QT; ring
  · -- the distance
    have hBw : (0 : ℝ) < (b : ℝ) ^ w := pow_pos hbpos w
    have hr : (((z : ℚ) / ((Q * L : ℕ) : ℚ) : ℚ) : ℝ) = (z : ℝ) / ((Q : ℝ) * (ℓ : ℝ)) := by
      push_cast; rw [hLr]
    rw [hr]
    have hQL : (0 : ℝ) < (Q : ℝ) * (ℓ : ℝ) := by rw [← hLr]; positivity
    have heq : (h : ℝ) / (b : ℝ) ^ w - (z : ℝ) / ((Q : ℝ) * (ℓ : ℝ)) =
        (X - z) / ((Q : ℝ) * (ℓ : ℝ)) := by
      have hℓ0 : (ℓ : ℝ) ≠ 0 := by rw [← hLr]; exact hLpos.ne'
      rw [hX]; field_simp
    rw [heq, abs_div, abs_of_pos hQL]
    have hdX : |X - z| = distInt X := rfl
    rw [hdX, div_le_div_iff₀ hQL hBw]
    -- the size condition
    have hS : (b : ℝ) ^ w ≤ 2 * (ℓ : ℝ) * (M : ℝ) ^ d * (b : ℝ) ^ κ₀ := by
      exact_mod_cast PD.size
    have hMd : ((M : ℝ)⁻¹) ^ d * (M : ℝ) ^ d = 1 := by
      rw [inv_pow, inv_mul_cancel₀ (pow_ne_zero _ hMpos.ne')]
    have hℓpos : (0 : ℝ) < ℓ := by rw [← hLr]; exact hLpos
    have hE0 : 0 ≤ 2 ^ c * (T : ℝ) ^ f * ((M : ℝ)⁻¹) ^ d := by positivity
    have hQ1r : (1 : ℝ) ≤ Q := by exact_mod_cast hQ1
    calc distInt X * (b : ℝ) ^ w
        ≤ (2 ^ c * (T : ℝ) ^ f * ((M : ℝ)⁻¹) ^ d) * (b : ℝ) ^ w :=
          mul_le_mul_of_nonneg_right hdist hBw.le
      _ ≤ (2 ^ c * (T : ℝ) ^ f * ((M : ℝ)⁻¹) ^ d) * (2 * (ℓ : ℝ) * (M : ℝ) ^ d * (b : ℝ) ^ κ₀) :=
          mul_le_mul_of_nonneg_left hS hE0
      _ = 2 ^ (c + 1) * (b : ℝ) ^ κ₀ * (T : ℝ) ^ f * (ℓ : ℝ) * (((M : ℝ)⁻¹) ^ d * (M : ℝ) ^ d) := by
          ring
      _ = 2 ^ (c + 1) * (b : ℝ) ^ κ₀ * (T : ℝ) ^ f * (1 * (ℓ : ℝ)) := by rw [hMd]; ring
      _ ≤ 2 ^ (c + 1) * (b : ℝ) ^ κ₀ * (T : ℝ) ^ f * ((Q : ℝ) * (ℓ : ℝ)) := by
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          exact mul_le_mul_of_nonneg_right hQ1r hℓpos.le
      _ = (VT b c f κ₀ T : ℝ) * ((Q : ℝ) * (ℓ : ℝ)) := by unfold VT; push_cast; ring

end DigitSum
