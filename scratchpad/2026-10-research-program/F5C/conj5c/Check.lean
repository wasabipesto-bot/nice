import F5C

/-! Run with `lake env lean Check.lean` after `lake build`. Every line must print only
`propext`, `Classical.choice`, `Quot.sound`. -/

-- the final theorems ascribed to their target statements: `Conj5All.theoremA_20`
-- (`ASSESS/conj5all/Conj5All.lean`) token for token, and the pinned `Niceness.conj5`
example : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := F5C.theoremA_20
example : Niceness.conj5 := F5C.conj5_holds
-- Theorem C with the threshold `Conj5.KK` (same statement as `F5B.theoremC` with `20` for `216`)
example : ∀ {b : ℕ}, 20 ≤ b → ∀ (k : ℕ), Conj5.KK b ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := @F5C.theoremC_20
-- the replaced ingredients
example : ∀ {b : ℕ}, 20 ≤ b → Conj5.IC b := @F5C.ic_of_20
example : ∀ {b w : ℕ}, 20 ≤ b → w % 5 ≠ 1 → 30 ≤ w →
    ∃ N₁ M w₂ w₃, KNice5.ClassData b w N₁ M w₂ w₃ ∧ 10 ≤ w₂ ∧ b ^ 4 ≤ M := @F5C.class20

#print axioms F5C.theoremA_20
#print axioms F5C.conj5_holds
#print axioms F5C.theoremC_20
#print axioms F5C.ic_of_20
#print axioms F5C.class20
#print axioms F5C.uk_band
#print axioms Lumen.Interior.modified
