import R12K4Sep
import R15Defs

/-!
# Round 15, leg K4 (`R15K4Sep`): TD §6.3: the separation for the noncube ratios

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12K4Sep` (the pairs of `NonCube41`, the step `w·y²`, the bound `3000`:
`q²ρ₀²ν³ ≡ w³t²v₁³ (mod P)` is an equality of integers below `2^55` and fails at a prime of `t` or at `3`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- K4 `sep_noncube41` (TD §6.3, second paragraph): for a pair with `|t|/(ρ₀q)` not a rational cube,
`v₁·w·y²` stays farther than `3000` from the multiples of `P` for `1 ≤ |v₁| ≤ 3000`. Round 12's `sep_noncube`
with the step `w·y²` (`w = 3` for `d = 3`) and `3000` -/
theorem sep_noncube41 {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 3) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 →
      3000 < |v₁ * ((wrow d : ℤ) * (y : ℤ) ^ 2) - n * 2 ^ kcnt d i| := by
  sorry

end F12S.R15
