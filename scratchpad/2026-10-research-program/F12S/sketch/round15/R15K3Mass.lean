import R12K3Mass
import R15Defs

/-!
# Round 15, leg K3 (`R15K3Mass`): TD §6.3: the bound `M > .003`

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12K3Mass` (its `k3_mass_gen` with `201` replaced by `3001`, i.e. `161604` by `36024004`;
the scalar step `R²S²/P − P²(R + S)/36024004 ≥ .003·S²R` for `P ≥ 2^20`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- K3 `mass41` (TD §6.3, the bound `M > .003`): over `P = 2^k`, `S = ⌊.04P⌋`, `R = ⌊.004P⌋`, for odd `s`
whose multiples `v₁·s`, `1 ≤ |v₁| ≤ 3000`, stay farther than `3000` from the multiples of `P`. Round 12's `mass2`
with `R = ⌊.004P⌋`, the separation `3000` and `.003` -/
theorem mass41 {k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 → 3000 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ) :
    (3 / 1000 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn41 (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn41 (2 ^ k)) z₀ (u₀ + h * s) := by
  sorry

end F12S.R15
