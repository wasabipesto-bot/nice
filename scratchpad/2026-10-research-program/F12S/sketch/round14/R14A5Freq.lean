import R14A4Claim

/-!
# Round 14, leg A5 (`R14A5Freq`): TD §4.1: the frequency of the Claim

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A5 `freq14` (TD §4.1, the table's last column): the frequency of the Claim with its reduced data
`h·d/m = N/r`: `r < 2^k₀` (`512`, `512`, `256`). From A4 and A1 at `k = kfst14 d` -/
theorem freq14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst14 d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
  sorry

end F12S.R14
