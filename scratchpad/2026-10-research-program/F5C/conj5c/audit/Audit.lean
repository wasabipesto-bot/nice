import F5C

/-! Auditor's file (not the prover's). Run with `lake env lean Audit.lean` in the audit checkout. -/

set_option pp.all false

/-! ## 1. axioms -/
#print axioms F5C.theoremA_20
#print axioms F5C.conj5_holds
#print axioms F5C.theoremC_20
#print axioms F5C.ic_of_20
#print axioms F5C.class20
#print axioms F5C.uk_band
#print axioms F5C.WW_eq_image
#print axioms F5C.Astar_outer
#print axioms F5C.Aprime_central
#print axioms Lumen.Interior.modified

/-! ## 2. statements as printed -/
#check @F5C.theoremA_20
#check @F5C.conj5_holds
#check @F5C.theoremC_20
#check @F5C.ic_of_20
#check @F5C.class20
#check @F5C.uk_band
#check @F5C.WW_eq_image
#check @F5C.Astar_outer
#check @F5C.Aprime_central
#check @Lumen.Interior.modified
#print Niceness.conj5
#print Niceness.KFeasible
#print Niceness.KNice
#print Niceness.word
#print Niceness.len

namespace AuditC

/-! ## 3. the target of `ASSESS/conj5all/Conj5All.lean`, transcribed token for token -/

/-- the explicit-threshold statement for a set of bases, written out against the pin -/
def HoldsFrom (b₀ : ℕ) : Prop :=
  ∀ b : ℕ, b₀ ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n

/-- **target (fallback)**: every base b ≥ 20 (contributed written proof, PR 18) -/
theorem theoremA_20 : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n := by
  exact F5C.theoremA_20

example : HoldsFrom 20 := theoremA_20
example : HoldsFrom 20 := F5C.theoremA_20

/-! ## 4. `conj5`, unfolded by hand to the pinned primitives (`Iff.rfl`) -/
example : Niceness.conj5 ↔
    ∃ b₀ : ℕ, ∀ b : ℕ, b₀ ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
      (∃ n, (Nat.digits b (n ^ 2)).length + (Nat.digits b (n ^ 3)).length = k * b ∧
        n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]) →
      ∃ n, ∀ d < b, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).count d = k := Iff.rfl

example : Niceness.conj5 := F5C.conj5_holds
example : Niceness.conj5 := ⟨20, F5C.theoremA_20⟩

/-! ## 5. the new statement implies the audited one (`F5B.theoremA`, b ≥ 216), written out as printed in
`F5B/conj5b/audit/audit-out.txt` -/
theorem implies_F5B_statement :
    ∀ (b : ℕ), 216 ≤ b → ∃ K, ∀ (k : ℕ), K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n :=
  fun b hb => F5C.theoremA_20 b (by omega)

example : Niceness.conj5 := ⟨216, implies_F5B_statement⟩

/-! ## 6. non-vacuity -/

/-- in base 20 every k is feasible (knice's audited closed form for `b ≥ 6`) -/
theorem feasible20 (k : ℕ) : Niceness.KFeasible 20 k := by
  rw [KNice5.feasible_iff_six (by norm_num)]
  constructor <;> omega

/-- in base 23 (`b ≡ 3 mod 4`) exactly the even k with `23k mod 5 ≠ 1` are feasible: still unboundedly many -/
theorem feasible23 (j : ℕ) : Niceness.KFeasible 23 (10 * j) := by
  rw [KNice5.feasible_iff_six (by norm_num)]
  constructor <;> omega

theorem not_feasible23_odd (k : ℕ) (hk : k % 2 = 1) : ¬ Niceness.KFeasible 23 k := by
  rw [KNice5.feasible_iff_six (by norm_num)]
  omega

/-- the hypotheses are met beyond every bound in base 20, so the theorem gives k-nice numbers in base 20 for
unboundedly many k -/
theorem unbounded20 : ∀ K : ℕ, ∃ k, K ≤ k ∧ ∃ n, Niceness.KNice 20 k n := by
  intro K
  obtain ⟨K₀, hK₀⟩ := F5C.theoremA_20 20 le_rfl
  exact ⟨max K K₀, le_max_left _ _, hK₀ _ (le_max_right _ _) (feasible20 _)⟩

/-- the conclusion is not trivial: a k-nice number has `ℓ(n²) + ℓ(n³) = kb`, so for k ≥ 1 not every n works
(n = 0 and n = 1 never do in base 20) -/
theorem not_knice_zero (k : ℕ) (hk : 1 ≤ k) : ¬ Niceness.KNice 20 k 0 := by
  intro h
  have := h 0 (by norm_num)
  simp [Niceness.word] at this
  omega

theorem not_knice_one (k : ℕ) : ¬ Niceness.KNice 20 k 1 := by
  intro h
  have := KNice5.knice_len (by norm_num) h
  simp [Niceness.len] at this
  omega

/-- the written theorem asks for a positive n; the Lean form implies it (take K ≥ 1: `KNice b k 0` forces k = 0) -/
theorem positive_form : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, 1 ≤ n ∧ Niceness.KNice b k n := by
  intro b hb
  obtain ⟨K, hK⟩ := F5C.theoremA_20 b hb
  refine ⟨max K 1, fun k hk hf => ?_⟩
  obtain ⟨n, hn⟩ := hK k (le_trans (le_max_left _ _) hk) hf
  refine ⟨n, ?_, hn⟩
  rcases Nat.eq_zero_or_pos n with rfl | h
  · have := hn 0 (by omega)
    simp [Niceness.word] at this
    have : 1 ≤ k := le_trans (le_max_right _ _) hk
    omega
  · exact h

/-- and `KNice` is not empty-true for some other reason: at k = 0 it says no digit occurs, which forces n = 0 -/
example : Niceness.KNice 20 0 0 := by
  intro d _; simp [Niceness.word]

end AuditC
