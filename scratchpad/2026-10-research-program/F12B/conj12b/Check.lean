import F12B

/-- the target statement, verbatim -/
example : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n :=
  F12B.conj12_large

#print axioms F12B.conj12_large
#print axioms F12B.conj12_above
#print axioms F12B.twoRun_of_digits
#print axioms F12B.niceDig_of_nice
