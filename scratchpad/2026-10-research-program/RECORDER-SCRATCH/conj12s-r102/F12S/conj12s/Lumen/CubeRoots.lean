import MixedCheck

/- Contributor: Lumen, model GPT-6. A factor of three in cancellation is necessary. -/
namespace Lumen.Mixed

theorem ternary (n : ℕ) (y s : ℤ) (hs : s = 1 ∨ s = -1)
    (hd : 3^(n+1) ∣ y^3-s) : 3^n ∣ y-s := by
  have h3 : 3 ∣ y^3-s := (dvd_pow_self _ (by omega : n+1 ≠ 0)).trans hd
  have h : y^3 % 3 = (y%3)^3 % 3 := (Int.mod_modEq y 3).symm.pow 3
  have he : (y%3)^3 % 3 = y%3 := by
    have hl := Int.emod_nonneg y (by decide : (3 : ℤ) ≠ 0)
    have hu := Int.emod_lt_of_pos y (by decide : (0 : ℤ) < 3)
    generalize y%3 = t at hl hu ⊢
    interval_cases t <;> decide
  obtain ⟨k,hk⟩ : 3 ∣ y-s := by omega
  have h2 : s^2 = 1 := by rcases hs with rfl|rfl <;> norm_num
  have hfac : y^3-s = 3*((y-s)*(1+3*(s*k+k^2))) := by
    rw [show y = s+3*k by omega]
    linear_combination (s+9*k)*h2
  have hc : IsCoprime (3 : ℤ) (1+3*(s*k+k^2)) := ⟨-(s*k+k^2),1,by ring⟩
  rw [hfac,pow_succ'] at hd
  exact hc.pow_left.dvd_of_dvd_mul_right (Int.dvd_of_mul_dvd_mul_left (by decide : (3 : ℤ) ≠ 0) hd)

theorem roots (a b : ℕ) (y s : ℤ) (hs : s = 1 ∨ s = -1)
    (hd : 2^a*3^(b+1) ∣ y^3-s) : 2^a*3^b ∣ y-s := by
  have hc : IsCoprime (2 : ℤ) 3 := ⟨-1,1,by decide⟩
  apply hc.pow.mul_dvd
  · apply Dyadic.cancel _ y s (by omega)
    rw [show s^3 = s by rcases hs with rfl|rfl <;> norm_num]
    exact (dvd_mul_right _ _).trans hd
  · exact ternary b y s hs ((dvd_mul_left _ _).trans hd)

theorem part (i j : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j) :
    (2 : ℤ)^i*3^j / 6 = 2^(i-1)*3^(j-1) := by
  have h : (2 : ℤ)^i*3^j = 6*(2^(i-1)*3^(j-1)) := by
    have he : (2 : ℤ)^i = 2*2^(i-1) := by rw [← pow_succ',show i-1+1=i by omega]
    have hf : (3 : ℤ)^j = 3*3^(j-1) := by rw [← pow_succ',show j-1+1=j by omega]
    rw [he,hf]
    ring
  rw [h, Int.mul_ediv_cancel_left _ (by decide)]

theorem four (i j : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j)
    (x s : ℤ) (he : 2 ∣ x) (hs : s = 1 ∨ s = -1)
    (h : 2*(2^i*3^j) ∣ x^3 - 8*s) : 2^i*3^j / 6 ∣ x-2*s := by
  obtain ⟨y,rfl⟩ := he
  obtain ⟨A,hA⟩ := h
  have hp : (2 : ℤ)^i = 4*2^(i-2) := by
    rw [show (4 : ℤ) = 2^2 by decide, ← pow_add, Nat.add_sub_of_le (by omega)]
  rw [hp] at hA
  obtain ⟨u,hu⟩ := roots (i-2) (j-1) y s hs ⟨A,by rw [show j-1+1=j by omega]; linarith⟩
  rw [part i j hi hj, show (2 : ℤ)^(i-1) = 2*2^(i-2) by rw [← pow_succ',show i-2+1=i-1 by omega]]
  exact ⟨u,by linarith⟩

theorem eight (j : ℕ) (hj : 3 ≤ j)
    (x s : ℤ) (he : 4 ∣ x) (hs : s = 1 ∨ s = -1)
    (h : 8*(2^3*3^j) ∣ x^3 - 64*s) : 2^3*3^j / 6 ∣ x-4*s := by
  obtain ⟨y,rfl⟩ := he
  obtain ⟨A,hA⟩ := h
  obtain ⟨u,hu⟩ := ternary (j-1) y s hs ⟨A,by rw [show j-1+1=j by omega]; linarith⟩
  rw [part 3 j (by decide) hj]
  exact ⟨u,by norm_num; linarith⟩

theorem nine (i j : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j)
    (x s : ℤ) (he : 3 ∣ x) (hs : s = 1 ∨ s = -1)
    (h : 9*(2^i*3^j) ∣ 2*x^3 - 54*s) : 2^i*3^j / 6 ∣ x-3*s := by
  obtain ⟨y,rfl⟩ := he
  obtain ⟨A,hA⟩ := h
  have hp : (2 : ℤ)^i = 2*2^(i-1) := by rw [← pow_succ',show i-1+1=i by omega]
  have hq : (3 : ℤ)^j = 3*3^(j-1) := by rw [← pow_succ',show j-1+1=j by omega]
  rw [hp,hq] at hA
  obtain ⟨u,hu⟩ := roots (i-1) (j-2) y s hs ⟨A,by rw [show j-2+1=j-1 by omega]; linarith⟩
  rw [part i j hi hj, show (3 : ℤ)^(j-1) = 3*3^(j-2) by rw [← pow_succ',show j-2+1=j-1 by omega]]
  exact ⟨u,by linarith⟩

end Lumen.Mixed
