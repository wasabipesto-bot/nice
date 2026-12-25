import R12R2Half
import R15Defs

/-!
# Round 15, leg R2 (`R15R2Half`): TD §2: the half-integer test for `d = 8`

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12R2Half` (`refl_half`; here `M = m/24`, the centre `z` with `2^(i−3) | t·z + H` and
`L = 3(tz + H)/2^(i−3)` in the contributed `Lumen.NineDyadic.half`, `D = 9`, `τ = 8t`, `ζ = 8H`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- R2 `refl_half41` (TD §2, half-integer test for the end with `d = 8`, through `R12Half`'s `half`): odd
`q ≤ 47` and odd `|t| ≤ 200` make a cube digit repeat. End phase only (`c₁ = 0`, `η = 1`, constant `X/m²`).
Round 12's `refl_half` with `m = 3·2^i`, `q ≤ 47`, `|t| ≤ 200` -/
theorem refl_half41 {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 3 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq47 : q ≤ 47) (ht : Odd t) (ht200 : |t| ≤ 200) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False := by
  sorry

end F12S.R15
