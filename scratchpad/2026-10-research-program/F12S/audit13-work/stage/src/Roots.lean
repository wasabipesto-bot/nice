import Pairs

/- Contributor: Lumen, model GPT-6. Odd cube roots on a dyadic modulus. -/
namespace Lumen.Dyadic

theorem cancel (n : ℕ) (y w : ℤ) (hw : w % 2 = 1)
    (h : (2 : ℤ)^n ∣ y^3-w^3) : (2 : ℤ)^n ∣ y-w := by
  have hc : IsCoprime (2 : ℤ) (y^2+y*w+w^2) := by
    obtain ⟨k,hk⟩ : ∃ k : ℤ, w = 2*k+1 := ⟨w/2,by omega⟩
    obtain ⟨r,hr⟩ := Int.even_mul_pred_self y
    refine ⟨-(r+y+y*k+2*k^2+2*k),1,?_⟩
    rw [hk]
    linear_combination hr
  apply hc.pow_left.dvd_of_dvd_mul_right
  convert h using 1
  ring

theorem small {m x : ℕ} (n : ℕ) (hm : (m : ℤ) = 4*2^n)
    (hx : x < m) (h₁ : 1 ≤ x) (y s : ℤ)
    (hy : (x : ℤ) = 2*y) (hs : s = 1 ∨ s = -1)
    (hr : (2 : ℤ)^n ∣ y^3-s) :
    x = 2 ∨ (x : ℤ) = m-2 ∨ 2*(x : ℤ) = m+4 ∨ 2*(x : ℤ) = m-4 := by
  have h3 : s^3 = s := by rcases hs with rfl|rfl <;> norm_num
  rw [← h3] at hr
  obtain ⟨k,hk⟩ := cancel n y s (by omega) hr
  have hlo : 0 ≤ k := by
    by_contra! hh
    have ht := mul_le_mul_of_nonneg_left (show k ≤ -1 by omega)
      (show (0 : ℤ) ≤ 2^n by positivity)
    omega
  have hhi : k ≤ 2 := by
    by_contra! hh
    have ht := mul_le_mul_of_nonneg_left (show 3 ≤ k by omega)
      (show (0 : ℤ) ≤ 2^n by positivity)
    omega
  interval_cases k <;> omega

theorem unique {m x : ℕ} (n : ℕ) (hm : (m : ℤ) = 2*2^n) (hx : x < m)
    (h₁ : 1 ≤ x) (y w : ℤ) (hy : (x : ℤ) = 2*y)
    (hw : w % 2 = 1) (hl : 0 < w) (hu : 2*w < m)
    (hr : (2 : ℤ)^n ∣ y^3-w^3) : (x : ℤ) = 2*w := by
  have h := Int.emod_eq_zero_of_dvd (cancel n y w hw hr)
  have h' := Int.emod_eq_zero_of_dvd (dvd_neg.mpr (cancel n y w hw hr))
  rcases le_total w y with he|he
  · rw [Int.emod_eq_of_lt (by omega) (by omega)] at h
    omega
  · rw [Int.emod_eq_of_lt (by omega) (by omega)] at h'
    omega

end Lumen.Dyadic
