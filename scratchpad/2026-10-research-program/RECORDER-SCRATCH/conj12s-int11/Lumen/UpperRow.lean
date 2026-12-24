import OddGap
import MixedRow

/- Contributor: Lumen, model GPT-6. Close exactly the upper range left in Remaining10. -/
namespace Lumen.Mixed
open F12S Lumen.Dyadic

theorem param {m r d : ℤ} (hm : 216 ∣ m) :
    ∃ A : ℤ, 2*(m/6*r+d)^3 = m*A+2*d^3 ∧ ∃ B, 6*(A-r*d^2) = m*B := by
  obtain ⟨t,rfl⟩ := hm
  refine ⟨432*t^2*r^3+36*t*r^2*d+r*d^2,?_,12*t*r^3+r^2*d,?_⟩
  · rw [show 216*t/6 = 36*t by omega]
    ring
  · ring

theorem bothEnds (i j : ℕ) (hi : 3 ≤ i) (hi' : i ≤ 10) (hj : 3 ≤ j)
    (hm : (10:ℤ)^16 ≤ 2^i*3^j) (d : ℤ) (hd : d ∈ offsets i)
    (r : ℕ) (hr : r ∈ List.range 7) :
    ∃ t, Seven.hit (2^i*3^j) (candidate (2^i*3^j) r d) t := by
  let m : ℤ := 2^i*3^j
  let x := candidate m r d
  have h216 : 216 ∣ m := by
    change (2:ℤ)^3*3^3 ∣ 2^i*3^j
    exact mul_dvd_mul (pow_dvd_pow 2 hi) (pow_dvd_pow 3 hj)
  have hd' : d ∈ ([2,-2,3,-3,4,-4] : List ℤ) := by
    unfold offsets at hd
    split at hd <;> simp at hd ⊢ <;> omega
  have hcase : (4 ∣ (r:ℤ)*d^2 ∧ (d^3 = 8 ∨ d^3 = -8 ∨ d^3 = 64 ∨ d^3 = -64)) ∨
          (9 ∣ (r:ℤ)*d^2 ∧ (d^3 = 27 ∨ d^3 = -27)) := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hd'
    rcases hd' with rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num <;> omega
  have hc : 0 ≤ (r:ℤ)*d^2 ∧ (r:ℤ)*d^2 ≤ 96 := by
    have hsq : d^2 ≤ 16 := (show ∀ z ∈ ([2,-2,3,-3,4,-4] : List ℤ), z^2 ≤ 16 by decide) d hd'
    have h6 := List.mem_range.mp hr
    exact ⟨by positivity, by nlinarith [Nat.cast_nonneg (α := ℤ) r]⟩
  obtain ⟨s,hs,hv⟩ : ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ 1 ≤ s*d^3 ∧ s*d^3 ≤ 64 := by
    by_cases he : 0 ≤ d^3
    · exact ⟨1,Or.inl rfl,by rw [one_mul]; omega⟩
    · exact ⟨-1,Or.inr rfl,by rw [neg_one_mul]; omega⟩
  obtain ⟨A,hx,hB⟩ := param (r := r) (d := d) h216
  have hit (l : ℤ) (hl : l = 1 ∨ l = -1) :
      ∃ p q, 2 ≤ p ∧ p < q ∧ 10*(q+5) ≤ m ∧ cu m x (l*p) = cu m x (l*q) :=
    collide hm hl hs hv hc hx hB (giveGap i j hi hi' hj hl h216 rfl hm hx hB hcase)
  obtain ⟨p,q,hp,hq,he,hu⟩ := hit 1 (Or.inl rfl)
  obtain ⟨a,b,ha,hb,hf,hl⟩ := hit (-1) (Or.inr rfl)
  simp only [one_mul] at hu
  simp only [neg_one_mul] at hl
  refine ⟨(-p,q,-b,-a),Or.inr ?_,Or.inr ?_⟩
  · simp only [neg_neg]
    exact ⟨hp,hq,he,hu⟩
  · change -m ≤ 10*(-b) ∧ -b < -a ∧ -a ≤ -1 ∧ cu m x (-b) = cu m x (-a)
    exact ⟨by omega,by omega,by omega,hl.symm⟩

theorem upper (I : Given) (i j : ℕ) (hi : 3 ≤ i) (hi' : i ≤ 10) (hj : 3 ≤ j)
    (hm : 10^16 ≤ 2^i*3^j) (x : ℕ) (hx : x ≤ 2^i*3^j) : ¬ Long (2^i*3^j+1) x := by
  intro h
  have hb : 16000000 < 2^i*3^j := by omega
  obtain ⟨h₁,hx'⟩ := long_digit_range hb hx h
  obtain ⟨d,hd,r,hr,he⟩ := affine I i j x hi hj hb hx h
  apply Seven.short hb.le h₁ hx' _ h
  push_cast
  rw [he]
  exact bothEnds i j hi hi' hj (by exact_mod_cast hm) d hd r hr

theorem c12_45r (I : Given) : ∀ i j, 3 ≤ i → i ≤ 10 → 3 ≤ j →
    10^16 ≤ 2^i*3^j → NoTwoRun (2^i*3^j+1) := by
  intro i j hi hi' hj h n hT
  obtain ⟨x,hx,hL⟩ := long_digit (show 16000000 < 2^i*3^j by omega) hT
  exact upper I i j hi hi' hj h x hx hL

theorem c12_46r (I : Given) : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2^i*3^j →
    2^i*3^j < 10^16 → (i ≤ 10 ∨ 2^i*3^j < 10^9) → NoTwoRun (2^i*3^j+1) :=
  fun i j hi hj hl hu _ => c12_46 I i j hi hj hl hu

#print axioms bothEnds
#print axioms upper
#print axioms c12_45r
#print axioms c12_46r
end Lumen.Mixed
