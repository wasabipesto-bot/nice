import R14S0Eq
import R14Defs

/-!
# Round 14, leg S4 (`R14S4Loops`): TD §4.3: the three loops

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-! Helpers of leg S4 (prefix `s4_`): each loop is a recursion on its fuel; the proofs rewrite with leg S0's
`rfl` lemmas `s0_chkT14_succ`, `s0_chkJ14_succ`, `s0_chkU14_succ` and never unfold a raw definition, as round
13's `R13S4Loops` does. -/

/-- `cond (Nat.beq h 3)` is `if h = 3` -/
theorem s4_cond14 (h : Nat) (a b : Bool) : cond (Nat.beq h 3) a b = (if h = 3 then a else b) := by
  cases hb : Nat.beq h 3
  · simp [Nat.ne_of_beq_eq_false hb]
  · simp [Nat.eq_of_beq_eq_true hb]

/-- S4 `chkT_sound14`: the loop over `τ` -/
theorem chkT_sound14 {i h c B fuel τ₀ : ℕ} (hchk : R14K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R14K.chkCT i h c ((3 * 2 ^ i + τ - B) % (3 * 2 ^ i)) = true := by
  induction fuel generalizing τ₀ with
  | zero => omega
  | succ n ih =>
    rw [s0_chkT14_succ, Bool.and_eq_true] at hchk
    by_cases hτ : τ = τ₀
    · subst hτ
      exact hchk.1
    · exact ih hchk.2 (by omega) (by omega)

/-- S4 `chkJ_sound14`: the loop over the grid indices -/
theorem chkJ_sound14 {i h fuel j₀ : ℕ} (hchk : R14K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R14K.chkT i 3 (9 * j) 31 63 0 else R14K.chkT i h (j / Nat.gcd j 3) 83 167 0) = true := by
  induction fuel generalizing j₀ with
  | zero => omega
  | succ n ih =>
    rw [s0_chkJ14_succ, Bool.and_eq_true] at hchk
    by_cases hj : j = j₀
    · subst hj
      rw [← s4_cond14]
      exact hchk.1
    · exact ih hchk.2 (by omega) (by omega)

/-- S4 `chkU_sound14`: the loop over `u` (TD (6), `t′ = 12u − 443994`) -/
theorem chkU_sound14 {i fuel u₀ : ℕ} (hchk : R14K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true := by
  induction fuel generalizing u₀ with
  | zero => omega
  | succ n ih =>
    rw [s0_chkU14_succ, Bool.and_eq_true] at hchk
    by_cases hu : u = u₀
    · subst hu
      exact hchk.1
    · exact ih hchk.2 (by omega) (by omega)

end F12S.R14
