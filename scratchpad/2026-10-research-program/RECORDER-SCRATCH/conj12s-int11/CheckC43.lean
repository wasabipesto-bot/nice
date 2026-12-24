import F12S.Remaining6

/-! Axioms of the C43 discharge (role L0-A, F12S/BRIEF-C43.md): each must read exactly
`[propext, Classical.choice, Quot.sound]`. -/

/-- the field's exact type, filled by the proved theorem -/
example : ∀ m x (Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → F12S.Adm m → 1 ≤ x → x < m →
    F12S.Rel m x (F12S.gN m x) Q A τ → Int.gcd (Q : ℤ) A = 1 → (F12S.gN m x, Q, τ.natAbs) ∈ F12S.ElevenT →
    F12S.Long (m + 1) x → F12S.C55.TabL (F12S.gN m x) Q τ.natAbs m := F12S.C43.c12_43L0_holds

#print axioms F12S.C43.scaled_q
#print axioms F12S.C43.zero_half_q
#print axioms F12S.C43.c12_43L0_holds
#print axioms F12S.conj12_of_remaining6
