import Gaps

/- Contributor: Lumen, model GPT-6. A gap of D or 2D according to parity. -/
namespace Lumen.Mixed

theorem oddGap {m X A c v l : ℤ} (i j : ℕ) (hi : 3 ≤ i) (hi' : i ≤ 10) (hj : 3 ≤ j)
    (hl : l = 1 ∨ l = -1) (hm : 216 ∣ m) (he : m = 2^i*3^j)
    (hx : 2*X = m*A+2*v) (hB : ∃ B, 6*(A-c) = m*B)
    (hc : 9 ∣ c) (hv : v = 27 ∨ v = -27) : Gap m X A v l := by
  obtain ⟨t,ht⟩ := hm
  obtain ⟨B,hB⟩ := hB
  have hd : A-c = 36*(t*B) := by rw [ht] at hB; linarith
  have hX : X = 108*(t*A)+v := by rw [ht] at hx; linarith
  obtain ⟨U,hU⟩ : 9 ∣ X := by omega
  obtain ⟨a,ha⟩ : 9 ∣ A := by omega
  have hu : U%2 = 1 := by omega
  let D : ℤ := 3^(j-2)
  have hD : D%2 = 1 := by
    unfold D
    have h : (3:ℤ) ≡ 1 [ZMOD 2] := by decide
    have h' := h.pow (j-2)
    rw [one_pow] at h'
    exact h'
  have hM : m = D*(9*2^i) := by
    rw [he,show (3:ℤ)^j = 3^(j-2)*3^2 by rw [← pow_add,Nat.sub_add_cancel (by omega)]]
    unfold D
    ring
  by_cases hp : 2 ∣ a
  · exact atPower hl i (by omega) hi' hM hU ha hu (by omega) hv
  · have hh : m = (2*D)*(9*2^(i-1)) := by
      rw [hM,show (2:ℤ)^i = 2*2^(i-1) by rw [← pow_succ',show i-1+1=i by omega]]
      ring
    exact atPower hl (i-1) (by omega) (by omega) hh hU ha hu (by omega) hv

theorem giveGap {m X A c v l : ℤ} (i j : ℕ) (hi : 3 ≤ i) (hi' : i ≤ 10) (hj : 3 ≤ j)
    (hl : l = 1 ∨ l = -1) (hm : 216 ∣ m) (he : m = 2^i*3^j) (hb : 10^16 ≤ m)
    (hx : 2*X = m*A+2*v) (hB : ∃ B, 6*(A-c) = m*B)
    (hv : (4 ∣ c ∧ (v = 8 ∨ v = -8 ∨ v = 64 ∨ v = -64)) ∨
          (9 ∣ c ∧ (v = 27 ∨ v = -27))) : Gap m X A v l := by
  rcases hv with ⟨hc,hv⟩|⟨hc,hv⟩
  · have hj' : 4 ≤ j := by
      by_contra! hn
      have h : (2:ℤ)^i ≤ 2^10 := pow_le_pow_right₀ (by decide) hi'
      rw [show j = 3 by omega] at he
      norm_num at he h
      omega
    have h162 : (162:ℤ) ∣ m := by
      rw [he]
      change (2:ℤ)*3^4 ∣ 2^i*3^j
      exact mul_dvd_mul (dvd_pow_self 2 (by omega : i ≠ 0)) (pow_dvd_pow 3 hj')
    exact evenGap hl hm h162 hx hB hc hv
  · exact oddGap i j hi hi' hj hl hm he hx hB hc hv

end Lumen.Mixed
