import Ledger

/- Contributor: Lumen, model GPT-6. Exhaustion modulo the dyadic part. -/
namespace Lumen.Seven
open F12S

theorem fours (i : ℕ) (hi : 22 ≤ i) (s x : ℤ) (hs : s = 1 ∨ s = -1)
    (hx : 0 < x) (hu : x < 7*2^i) (h : Valid i s)
    (he : 2 ∣ x) (hd : 2*(7*2^i) ∣ x^3 - 8*s) : ∃ t, hit (7*2^i) x t := by
  obtain ⟨_,_,L,_,hL⟩ := h
  have hp : (2 : ℤ)^i = 4*2^(i-2) := by
    rw [show (4 : ℤ) = 2^2 by decide, ← pow_add, Nat.add_sub_of_le (by omega)]
  obtain ⟨y,rfl⟩ := he
  have hr : (2 : ℤ)^(i-2) ∣ y^3-s^3 := by
    obtain ⟨k,hk⟩ := hd
    rw [hp] at hk
    rw [show s^3 = s by rcases hs with rfl|rfl <;> norm_num]
    exact ⟨7*k,by linarith⟩
  obtain ⟨j,hj⟩ := Dyadic.cancel _ y s (by omega) hr
  have hlo : 0 ≤ j := by
    by_contra! hn
    have := mul_le_mul_of_nonneg_left (show j ≤ -1 by omega)
      (show (0 : ℤ) ≤ 2^(i-2) by positivity)
    omega
  have hhi : j < 15 := by
    by_contra! hn
    have := mul_le_mul_of_nonneg_left hn (show (0 : ℤ) ≤ 2^(i-2) by positivity)
    omega
  have h1 : (2 : ℤ)^(i-1) = 2*2^(i-2) := by
    rw [← pow_succ', show i-2+1 = i-1 by omega]
  have heq : liftX i j.toNat s = 2*y := by
    unfold liftX
    rw [h1, Int.toNat_of_nonneg hlo]
    linarith
  have hr' := hL j.toNat (List.mem_range.mpr (by omega))
  unfold test4 at hr'
  rw [heq] at hr'
  exact ⟨_,hr' hx hu hd⟩

theorem sevens (i : ℕ) (s x : ℤ) (hx : 0 < x) (hu : x < 7*2^i) (h : Valid i s)
    (he : 7 ∣ x) (hd : 7*2^i ∣ x^3 - 49*s) : ∃ t, hit (7*2^i) x t := by
  obtain ⟨w,t,_,⟨hl,hw,ho,h7,hc,ht⟩,_⟩ := h
  have hu' : (2 : ℤ)^i ∣ x^3-w^3 :=
    (dvd_mul_left _ 7).trans (by simpa using dvd_sub hd hc)
  have h2 : IsCoprime (7 : ℤ) (2^i) :=
    (show IsCoprime (7 : ℤ) 2 from ⟨1,-3,by decide⟩).pow_right
  have hr := h2.mul_dvd (dvd_sub he h7) (Dyadic.cancel _ x w ho hu')
  have hq := Int.emod_eq_zero_of_dvd hr
  have hn := Int.emod_eq_zero_of_dvd (dvd_neg.mpr hr)
  have eq : x = w := by
    rcases le_total w x with h'|h'
    · rw [Int.emod_eq_of_lt (by omega) (by omega)] at hq
      omega
    · rw [Int.emod_eq_of_lt (by omega) (by omega)] at hn
      omega
  exact ⟨t,eq.symm ▸ ht⟩

theorem no_three (x s : ℤ) (hs : s = 1 ∨ s = -1) : ¬ 7 ∣ x^3 - 24*s := by
  have h : x^3 % 7 = (x%7)^3 % 7 := (Int.mod_modEq x 7).symm.pow 3
  intro hd
  have he : x^3 % 7 = (24*s)%7 := by omega
  have hl := Int.emod_nonneg x (by decide : (7 : ℤ) ≠ 0)
  have hu := Int.emod_lt_of_pos x (by decide : (0 : ℤ) < 7)
  rw [h] at he
  generalize x%7 = t at he hl hu
  interval_cases t <;> norm_num at he <;> omega

#print axioms fours
#print axioms sevens
end Lumen.Seven
