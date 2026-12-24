import R10Z1Lem5

/-! Leg L7 check: the axioms of Z1 `xii2_lemma5`, and its type against the frozen sketch statement. -/

example : ∀ {m n u v a c : ℕ}, 16000000 < m → 4 ∣ m → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → c ≠ 0 → a < m + 1 →
    c < m + 1 → Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a → Niceness.Nice (m + 1) n →
    Even a → Even c → Odd (m.factorization 2) := F12S.R10.xii2_lemma5

#print axioms F12S.R10.xii2_lemma5
