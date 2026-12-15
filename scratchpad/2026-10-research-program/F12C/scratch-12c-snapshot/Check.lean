import F12C

/-- the target statement T1, verbatim -/
example : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n :=
  F12C.conj12_large'

#print axioms F12C.conj12_large'
#print axioms F12C.conj12_ge
#print axioms F12C.conj12_above'
#print axioms F12C.large_of_numeral
#print axioms F12C.large_of_pow
#print axioms F12C.force_lf
#print axioms F12C.scalar_obstruction
#print axioms F12C.core_c
