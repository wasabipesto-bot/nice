import Boundary
import BoundaryGaps
import OddCert

/- Contributor: Lumen, model GPT-6. The full boundary row from j = 14. -/
namespace Lumen.FourThree
open F12S Lumen.Dyadic

theorem cover (j : ℕ) (hj : 14 ≤ j) (d : ℤ) (hd : d ∈ Mixed.offsets 2)
    (r : ℕ) (hr : r ∈ List.range 7) :
    ∃ w, Seven.hit (4*3^j) (Mixed.candidate (4*3^j) r d) w := by
  let D : ℤ := 3^(j-5)
  have hD : D%2 = 1 := by
    have h : (3:ℤ) ≡ 1 [ZMOD 2] := by decide
    have h' := h.pow (j-5)
    rw [one_pow] at h'
    exact h'
  have h9 : (3:ℤ)^9 ≤ D := pow_le_pow_right₀ (by decide) (by omega : 9 ≤ j-5)
  obtain ⟨t,ht,hT⟩ : ∃ t : ℤ, D = 2*t+1 ∧ 9841 ≤ t := ⟨D/2,by omega,by omega⟩
  have hm : (4:ℤ)*3^j = 108*(9*D) := by
    unfold D
    rw [show (3:ℤ)^j = 3^(j-5)*3^5 by rw [← pow_add,Nat.sub_add_cancel (by omega)]]
    ring
  rw [hm]
  unfold Mixed.candidate
  have h0 : d = 2 ∨ d = -2 ∨ d = 3 ∨ d = -3 := by simpa [Mixed.offsets] using hd
  have h6 := List.mem_range.mp hr
  by_cases h : (d = 2 ∨ d = -2) ∨ ((d = 3 ∨ d = -3) ∧ 2 ∣ (r : ℤ))
  · exact repeats (9*D) r d (by omega) (by omega) (by omega) h
  have hr' : r = 1 ∨ r = 3 ∨ r = 5 := by omega
  have hd' : d = -3 ∨ d = 3 := by omega
  rw [show 108*(9*D) = 972 + 1944*t by omega,
      show (972 + 1944*t)/6 = 162 + 324*t by omega]
  have ht' : 9000 ≤ t := by omega
  rcases hr' with rfl|rfl|rfl <;> rcases hd' with rfl|rfl
  · convert r1n t ht' using 2
    push_cast; ring_nf
  · convert r1p t ht' using 2
    push_cast; ring_nf
  · convert r3n t ht' using 2
    push_cast; ring_nf
  · convert r3p t ht' using 2
    push_cast; ring_nf
  · convert r5n t ht' using 2
    push_cast; ring_nf
  · convert r5p t ht' using 2
    push_cast; ring_nf

theorem size (j : ℕ) (hj : 14 ≤ j) : 16000000 < 4*3^j :=
  lt_of_lt_of_le (by decide : 16000000 < 4*3^14) (Nat.mul_le_mul_left 4
    (Nat.pow_le_pow_right (by decide) hj))

theorem no_long (I : Given) (j : ℕ) (hj : 14 ≤ j) (x : ℕ) (hx : x ≤ 4*3^j) :
    ¬ Long (4*3^j+1) x := by
  intro h
  have hb := size j hj
  obtain ⟨h₁,hx'⟩ := long_digit_range hb hx h
  obtain ⟨d,hd,r,hr,he⟩ := affine I 2 j x (by decide) (by decide) (by omega) hb hx h
  apply Seven.short hb.le h₁ hx' _ h
  push_cast
  rw [he]
  exact cover j hj d hd r hr

theorem c12_38 (I : Given) : ∀ j, 14 ≤ j → NoTwoRun (4*3^j+1) := by
  intro j hj n h
  obtain ⟨x,hx,hL⟩ := long_digit (size j hj) h
  exact no_long I j hj x hx hL

#print axioms cover
#print axioms no_long
#print axioms c12_38
end Lumen.FourThree
