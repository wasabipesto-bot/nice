import R14Defs
import R12C0Cube
import R12C4Even
import R14A0T
import R14A6Theta

/-!
# Round 14, leg A7 (`R14A7Even`): TD §4.1: even `r`

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A7 `inv_even14` (TD §3 and the last lines of §4.1): for even `r` (`r ≤ 384`, resp. `128`), `q = 2N < 4dr`,
`qZ = mH + t`, `H` odd, `t ≡ 2 (mod 4)`, `|t| < 6300` (`d = 1, 8`), `< 2310` (`d = 3`). From `cube_bounds` (third
bound, `θ = ‖NZ/m + 1/2‖ > 0`) and A6a with `R = r ≤ Rev14 d` -/
theorem inv_even14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst14 d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev14 d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven14 d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

end F12S.R14
