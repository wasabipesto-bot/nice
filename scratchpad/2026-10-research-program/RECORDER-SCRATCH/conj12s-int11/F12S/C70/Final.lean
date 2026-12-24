import F12S.C70.Shapes

/-!
# C70, part 3: the field `c12_70` (DESIGN-DISCHARGE.md §1(d))
Split from `F12S/sketch/C70.lean` (§4).
-/

namespace F12S.C70
open F12S

/-! ## 4. The field -/

theorem c12_70_holds : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x := by
  intro m x Q A τ hm hadm h1 hx hR hT hexc
  apply not_long_of_window m x hm h1 hx
  obtain ⟨e, he, h3 | h4 | h9⟩ := resid_rows m x Q A τ hR hT
  · exact row3 m x A e hm hadm h1 hx h3.1 he h3.2 (fun h => hexc (Or.inl ⟨h3.1, h⟩))
  · exact row4 m x A e hm hadm h1 hx h4.1 he h4.2 (fun h => hexc (Or.inr (Or.inl ⟨h4.1, h⟩)))
  · exact row9 m x A e hm hadm h1 hx h9.1 he h9.2 (fun h => hexc (Or.inr (Or.inr ⟨h9.1, h⟩)))

/-- the field's exact type, for the audit -/
example : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x := c12_70_holds

end F12S.C70
