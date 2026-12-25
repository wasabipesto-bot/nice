import R13A2Cost

/-! Check file of leg A2 (round 13). Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12. The `example` restates the frozen type of `R13Layer.lean`
verbatim. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) {m T : ℝ} (hm : 9 * 2 ^ 21 ≤ m)
    (hT : 4439 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk (klst d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 :=
  F12S.R13.cost13 hd hm hT

#print axioms F12S.R13.cost13
