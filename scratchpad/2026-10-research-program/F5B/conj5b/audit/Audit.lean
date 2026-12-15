import F5B

/-! Auditor's file (not part of the package). Run: `lake env lean Audit.lean` after `lake build`. -/

set_option pp.all false

-- the statement of conjecture 5, literally (definitional unfolding checked by `rfl`)
example : Niceness.conj5 = ∃ b₀ : ℕ, ∀ b : ℕ, b₀ ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
    (∃ n, (Nat.digits b (n ^ 2)).length + (Nat.digits b (n ^ 3)).length = k * b ∧
      n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]) →
    ∃ n, ∀ d < b, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).count d = k := rfl

-- the new explicit theorems are the audited ones with 216 in place of 4096 (ascriptions)
example : ∀ b : ℕ, 216 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := F5B.theoremA
example : ∀ {b : ℕ}, 216 ≤ b → ∀ (k : ℕ), Conj5.KK b ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := @F5B.theoremC
-- each new lemma implies the audited one (same conclusion, weaker hypothesis)
example : ∀ {b : ℕ}, 4096 ≤ b → Conj5.IC b := fun hb => F5B.ic_of_216 (by omega)
example : ∀ {b w : ℕ}, 4096 ≤ b → w % 5 ≠ 1 → 15 ≤ w →
    ∃ N₁ M w₂ w₃, KNice5.BigClass b w N₁ M w₂ w₃ := fun hb h5 h15 => F5B.class_big216 (by omega) h5 h15
example {b : ℕ} (hb : 4096 ≤ b) : (1198 / 10000 : ℚ) ≤ Conj5.zz b - 3 / 20 ∧
    Conj5.zz b - 3 / 20 ≤ 1203 / 10000 := F5B.des_ic_D216 (by omega)
-- the audited theorem with 4096 follows from the new one
example : ∀ b : ℕ, 4096 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := fun b hb => F5B.theoremA b (by omega)
-- the new conj5 proof and the audited one prove the same proposition
example : (F5B.conj5_holds : Niceness.conj5) = Conj5.conj5_holds := rfl

#check @F5B.theoremC
#check @F5B.theoremA
#check @F5B.conj5_holds
#check @F5B.ic_of_216
#check @F5B.des_ic_D216
#check @F5B.class_big216
#check @F5B.class_core216
#check @F5B.six_double
#check @F5B.doubles
#check @Conj5.theoremC
#check @Conj5.theoremA
#check @Conj5.ic_of_large
#check @Conj5.des_ic_D
#check @KNice5.class_big
#check @KNice5.class_core_gen
#check @KNice5.six_triple
#check @KNice5.triples
#print KNice5.BigClass
#print KNice5.ClassData
#print Conj5.IC
#print Niceness.conj5
#print Niceness.KFeasible
#print Niceness.KNice

#print axioms F5B.conj5_holds
#print axioms F5B.theoremA
#print axioms F5B.theoremC
#print axioms F5B.ic_of_216
#print axioms F5B.des_ic_D216
#print axioms F5B.class_big216
#print axioms F5B.class_core216
#print axioms F5B.six_double
#print axioms F5B.doubles
