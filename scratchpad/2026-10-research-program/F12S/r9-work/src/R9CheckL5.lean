import R9D2Arcs

/-! Leg L5 check: axioms of `unit_arcs` and its type against the frozen statement of `R9Layer.lean`. -/

example : ∀ {m h N a x : ℕ} {Z : ℤ}, 2 ≤ h → m = h * N → 2048 * (h ^ 2 + 2) ^ 2 ≤ m → 1 ≤ a → a < h →
    Nat.Coprime a h → (Z = 1 ∨ Z = -1) → (x : ℤ) = Z + a * N → x < m → Nat.Coprime x m →
    ¬ F12S.Long (m + 1) x := @F12S.R9.unit_arcs

#print axioms F12S.R9.unit_arcs
#print axioms F12S.R9.l5_select
#print axioms F12S.R9.l5_period
