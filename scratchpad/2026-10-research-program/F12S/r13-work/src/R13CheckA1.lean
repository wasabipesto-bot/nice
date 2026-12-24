import R13A1U

/-! Check file of leg A1 (round 13). Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst d ≤ k) (hk' : k ≤ klst d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ < uk k :=
  F12S.R13.ubound_r hT k₀ hr ha hrel hk hk' hrk

#print axioms F12S.R13.ubound_r
