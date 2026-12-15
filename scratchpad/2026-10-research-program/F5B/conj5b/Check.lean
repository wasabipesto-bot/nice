import F5B

/-! Run with `lake env lean Check.lean` after `lake build`. Every line must print only
`propext`, `Classical.choice`, `Quot.sound`. -/

-- the final theorems ascribed to their target statements (those of `Conj5.theoremC`, `Conj5.theoremA`
-- and `Conj5.conj5_holds` with `216` in place of `4096`)
example : ∀ {b : ℕ}, 216 ≤ b → ∀ (k : ℕ), Conj5.KK b ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := @F5B.theoremC
example : ∀ b : ℕ, 216 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := F5B.theoremA
example : Niceness.conj5 := F5B.conj5_holds
-- the replaced lemmas ascribed to the statements of the audited ones, with `216` in place of `4096`
example : ∀ {b : ℕ}, 216 ≤ b → Conj5.IC b := @F5B.ic_of_216
example : ∀ {b w : ℕ}, 216 ≤ b → w % 5 ≠ 1 → 15 ≤ w → ∃ N₁ M w₂ w₃, KNice5.BigClass b w N₁ M w₂ w₃ :=
  @F5B.class_big216

#print axioms F5B.conj5_holds
#print axioms F5B.theoremA
#print axioms F5B.theoremC
#print axioms F5B.ic_of_216
#print axioms F5B.des_ic_D216
#print axioms F5B.class_big216
#print axioms F5B.class_core216
#print axioms F5B.doubles
#print axioms F5B.six_double
