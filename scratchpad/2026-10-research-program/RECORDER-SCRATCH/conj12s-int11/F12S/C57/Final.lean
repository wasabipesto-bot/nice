import F12S.C57.Cases37
import F12S.C57.Cases48

/-!
# F12S.C57.Final (DESIGN-C57.md §1(d)): the field `c12_57` with its exact type, from the cases.
-/

namespace F12S.C57
open F12S F12S.C70 F12S.Next Lumen.Wall

/-! ## 5. The field -/

theorem c12_57_holds : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    (gN m x, Q, T.natAbs) ∈ Six → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T →
    ¬ Exc57 (gN m x) Q T.natAbs m → Window m ((x : ℤ) ^ 3) := by
  intro m x Q A T hm hA h1 hx hS hR hexc
  obtain ⟨e, he, h3 | h48 | h416 | h4116 | h7 | h8⟩ := six_rows m x Q A T hS hR
  · obtain ⟨hg, hQ, hT, hX⟩ := h3
    refine row3 m x A e hm hA h1 hx hg he hX (fun h => hexc (Or.inl ⟨?_, h⟩))
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h48
    refine row4 m x (4 * A) e 2 (Or.inl rfl) hm hA h1 hx hg he hX ⟨2 * A, by ring⟩ (by omega)
      ⟨fun _ h => hexc (Or.inr (Or.inl ⟨Or.inl ?_, h⟩)), fun h => absurd h (by decide)⟩
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h416
    refine row4 m x (2 * A) e 2 (Or.inl rfl) hm hA h1 hx hg he hX ⟨A, by ring⟩ (by omega)
      ⟨fun _ h => hexc (Or.inr (Or.inl ⟨Or.inr ?_, h⟩)), fun h => absurd h (by decide)⟩
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h4116
    refine row4 m x (4 * A) e 4 (Or.inr rfl) hm hA h1 hx hg he hX ⟨2 * A, by ring⟩
      (fun _ => four16_odd A e hg he hX)
      ⟨fun h => absurd h (by decide), fun _ h => hexc (Or.inr (Or.inr (Or.inl ⟨?_, h⟩)))⟩
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h7
    refine row7 m x A e hm hA h1 hx hg he hX (fun h => hexc (Or.inr (Or.inr (Or.inr ⟨?_, h⟩))))
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h8
    exact g8 m x A e hm hg he hX

/-- the field's exact type -/
example : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    (gN m x, Q, T.natAbs) ∈ Six → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T →
    ¬ Exc57 (gN m x) Q T.natAbs m → Window m ((x : ℤ) ^ 3) := c12_57_holds

end F12S.C57
