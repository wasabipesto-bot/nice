import R12V3Hit
import R15Defs

/-!
# Round 15, leg V3 (`R15V3Hit`): TD §7.1, "Hitting the interval"

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model modules: `R12V3Lem`, `R12V3Hit` (here `l = 8`, `R = 512`, `α = h|e|/q`, `κ = 0`, the width `.084`,
`J = ⌊2√m/R⌋`, increments below `32R√m < .001m`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- V3 `arc_hit41` (TD §7.1, "Hitting the interval"): a certificate on a side excludes an end of length `E`
of `x = αm + e` on that side (a tested cube label equals a tested square label). Round 12's `arc_hit` -/
theorem arc_hit41 {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape41 q h e)
    (hx : (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i) (hok : ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))) :
    False := by
  sorry

end F12S.R15
