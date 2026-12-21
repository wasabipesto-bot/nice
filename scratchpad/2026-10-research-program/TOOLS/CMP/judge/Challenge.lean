import NicenessConjectures.Statements

/-! Challenge for `lake comparator --challenge-from-export … --solution-from-export …`: the statements our
packages claim, written here from Dan Stoyell's pinned `NicenessConjectures.Statements` (rev 7eb2feab) and, for
the three conjecture-12 threshold theorems, from the target statements in each package's `Check.lean`.
Every proof is `sorry`; only the statements matter. Compiled with `lean -o` against the existing builds. -/

theorem Conj10.conj10_holds : Niceness.conj10 := sorry
theorem Conj6.conj6_holds : Niceness.conj6 := sorry
theorem Conj5.conj5_holds : Niceness.conj5 := sorry
theorem F5B.conj5_holds : Niceness.conj5 := sorry
theorem Conj7.conj7_holds : Niceness.conj7 := sorry

theorem F6P.conj6constructive_of_small29
    (h : ∀ k : ℕ, 3 ≤ k → k < 29 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) :
    Niceness.conj6constructive := sorry

theorem F12.conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := sorry

theorem F12B.conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := sorry

theorem F12C.conj12_large' : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := sorry
