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

/-- S4 `chkT_sound14`: the loop over `τ` -/
theorem chkT_sound14 {i h c B fuel τ₀ : ℕ} (hchk : R14K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R14K.chkCT i h c ((3 * 2 ^ i + τ - B) % (3 * 2 ^ i)) = true := by
  sorry

/-- S4 `chkJ_sound14`: the loop over the grid indices -/
theorem chkJ_sound14 {i h fuel j₀ : ℕ} (hchk : R14K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R14K.chkT i 3 (9 * j) 31 63 0 else R14K.chkT i h (j / Nat.gcd j 3) 83 167 0) = true := by
  sorry

/-- S4 `chkU_sound14`: the loop over `u` (TD (6), `t′ = 12u − 443994`) -/
theorem chkU_sound14 {i fuel u₀ : ℕ} (hchk : R14K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true := by
  sorry

end F12S.R14
