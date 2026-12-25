import F12S.C43.ClassesA
import F12S.C43.ClassesB

/-!
# C43 F: `c12_43L0_holds`, the dispatch over the eleven classes (owner L0-A)
Split from `F12S/sketch/C43.lean` (DESIGN-ROUND4.md Part 2; files and owners in `F12S/BRIEF-C43.md`).
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 4. The field -/

theorem c12_43L0_holds : ∀ m x (Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → Int.gcd (Q : ℤ) A = 1 → (gN m x, Q, τ.natAbs) ∈ ElevenT →
    Long (m + 1) x → TabL (gN m x) Q τ.natAbs m := by
  intro m x Q A τ hm hA h1 hx hR hgcd hE hL
  simp only [ElevenT, List.mem_cons, List.mem_nil_iff, Prod.mk.injEq, or_false] at hE
  unfold TabL
  rcases hE with h | h | h | h | h | h | h | h | h | h | h <;> obtain ⟨hg, hQ, hT⟩ := h
  · exact Or.inl ⟨by simp [hg, hQ, hT], c391 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩
  · exact Or.inr (Or.inl ⟨by simp [hg, hQ, hT], c418 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT], c4116 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c4216 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c7 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩))))
  · exact (c8 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩).elim
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inl (by simp [hg, hQ, hT]),
      c9odd (Or.inl rfl) ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c9154 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c9227 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [hg, hQ, hT],
      c9254 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inr (by simp [hg, hQ, hT]),
      c9odd (Or.inr rfl) ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))

/-- the field's exact type -/
example : ∀ m x (Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → Int.gcd (Q : ℤ) A = 1 → (gN m x, Q, τ.natAbs) ∈ ElevenT →
    Long (m + 1) x → TabL (gN m x) Q τ.natAbs m := c12_43L0_holds

end F12S.C43
