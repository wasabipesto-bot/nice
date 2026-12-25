import R13S4Loops

/-! Check file of leg S4 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12. -/

example {i h c B fuel τ₀ : ℕ} (hchk : R13K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R13K.chkCT i h c ((9 * 2 ^ i + τ - B) % (9 * 2 ^ i)) = true :=
  F12S.R13.chkT_sound hchk h1 h2

example {i h fuel j₀ : ℕ} (hchk : R13K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R13K.chkT i 3 (3 * j) 49 99 0 else R13K.chkT i h (j / Nat.gcd j 9) 178 357 0) = true :=
  F12S.R13.chkJ_sound hchk h1 h2

example {i fuel u₀ : ℕ} (hchk : R13K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true :=
  F12S.R13.chkU_sound hchk h1 h2

#print axioms F12S.R13.chkT_sound
#print axioms F12S.R13.chkJ_sound
#print axioms F12S.R13.chkU_sound
