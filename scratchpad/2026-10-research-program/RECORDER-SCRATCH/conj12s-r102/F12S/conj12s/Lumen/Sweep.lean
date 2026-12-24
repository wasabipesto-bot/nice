import MixedCheck

/- Contributor: Lumen, model GPT-6. Finite margin test for the proposed upper row. -/
namespace Lumen.Mixed

def delta4 (t r s l u p : ℤ) :=
  (18*r*p + 4*r^3*t + s*(r^2+l*u) - l*(24*r^2*t+4*r*s)+18)%36-18

def target (r l a : ℤ) := (100*l*r^2+36*a)%3600

abbrev room (t r s l u p a : ℤ) : Prop :=
  0 ≤ u ∧ u ≤ 10 ∧ (p = 0 ∨ p = 1) ∧ 1 ≤ a ∧ a ≤ 89 ∧
  216 ≤ 36*a ∧ 36*a ≤ 3240-216 ∧
  216 ≤ target r l a ∧ target r l a ≤ 3600-216 ∧
  216 ≤ target r l a + 900*delta4 t r s l u p ∧
  target r l a + 900*delta4 t r s l u p ≤ 3600-216

def Choice (t r s l : ℤ) := ∃ u p a, room t r s l u p a

theorem lift_choice (t r s l : ℤ) (h : Choice (t%9) r s l) : Choice t r s l := by
  obtain ⟨u,p,a,h⟩ := h
  have he : delta4 t r s l u p = delta4 (t%9) r s l u p := by
    unfold delta4
    congr 1
    apply Int.ModEq.symm
    rw [Int.modEq_iff_dvd]
    exact ⟨(t/9)*(r^3-6*l*r^2),by rw [Int.emod_def]; ring⟩
  refine ⟨u,p,a,?_⟩
  unfold room
  rw [he]
  exact h

end Lumen.Mixed
