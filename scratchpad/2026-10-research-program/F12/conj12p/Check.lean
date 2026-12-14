import F12

open F12

#check (conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n)
#print axioms conj12_prime
