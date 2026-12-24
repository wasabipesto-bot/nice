import R13M5Cert
import R13A1Red
import R13A3Nest
import R14A1U
import R14A1Red

/-!
# Round 14, leg A4 (`R14A4Claim`): TD §4.1: the Claim

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A4 `claim14` (TD §4.1, the Claim): some frequency `1 ≤ h < 2m` has `|U(h)| ≥ γ = u_{k₀}`. From round 13's
`seg_cert13` (M5), `red_exists` (A1b), `nest_sum` (A3) and A1, A1c, A2 with the subgroups
`S k = {h : m/(K·2^k) | h}`, `k₀ ≤ k ≤ last`; the body is in `R14Skel.lean` with its scalar conditions open -/
theorem claim14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
  sorry

end F12S.R14
