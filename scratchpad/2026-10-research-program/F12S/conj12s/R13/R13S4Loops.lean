import R13S0Eq
import Mathlib.Data.Nat.Notation

/-!
# Round 13, leg S4: `chkT_sound`, `chkJ_sound`, `chkU_sound` (the three loops of the checker `R13Chk`)

Each loop is a recursion on its fuel; the proofs rewrite with leg S0's `rfl` lemmas `s0_chkT_succ`,
`s0_chkJ_succ`, `s0_chkU_succ` (module `R13S0Eq`) and never unfold a raw definition. Helpers carry the prefix
`s4_`. Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean
proof of conjecture 12.
-/

namespace F12S.R13

/-- `cond (Nat.beq h 3)` is `if h = 3` -/
theorem s4_cond (h : Nat) (a b : Bool) : cond (Nat.beq h 3) a b = (if h = 3 then a else b) := by
  cases hb : Nat.beq h 3
  · simp [Nat.ne_of_beq_eq_false hb]
  · simp [Nat.eq_of_beq_eq_true hb]

/-- S4 `chkT_sound`: the loop over `τ` -/
theorem chkT_sound {i h c B fuel τ₀ : ℕ} (hchk : R13K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R13K.chkCT i h c ((9 * 2 ^ i + τ - B) % (9 * 2 ^ i)) = true := by
  induction fuel generalizing τ₀ with
  | zero => omega
  | succ n ih =>
    rw [s0_chkT_succ, Bool.and_eq_true] at hchk
    by_cases hτ : τ = τ₀
    · subst hτ
      exact hchk.1
    · exact ih hchk.2 (by omega) (by omega)

/-- S4 `chkJ_sound`: the loop over the grid indices -/
theorem chkJ_sound {i h fuel j₀ : ℕ} (hchk : R13K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R13K.chkT i 3 (3 * j) 49 99 0 else R13K.chkT i h (j / Nat.gcd j 9) 178 357 0) = true := by
  induction fuel generalizing j₀ with
  | zero => omega
  | succ n ih =>
    rw [s0_chkJ_succ, Bool.and_eq_true] at hchk
    by_cases hj : j = j₀
    · subst hj
      rw [← s4_cond]
      exact hchk.1
    · exact ih hchk.2 (by omega) (by omega)

/-- S4 `chkU_sound`: the loop over `u` (NB (6), `t′ = 12u − 1260990`) -/
theorem chkU_sound {i fuel u₀ : ℕ} (hchk : R13K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true := by
  induction fuel generalizing u₀ with
  | zero => omega
  | succ n ih =>
    rw [s0_chkU_succ, Bool.and_eq_true] at hchk
    by_cases hu : u = u₀
    · subst hu
      exact hchk.1
    · exact ih hchk.2 (by omega) (by omega)

end F12S.R13
