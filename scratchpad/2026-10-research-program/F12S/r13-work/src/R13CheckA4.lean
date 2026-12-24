import R13A4Claim

/-! Check file of leg A4 (round 13). Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ :=
  F12S.R13.claim13 hT

#print axioms F12S.R13.claim13
