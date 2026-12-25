import R13N2Nec

/-! Check file of leg N2 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 9 ∧ i ≤ 26 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 1261000 ∧ (m : ℤ) ∣ 2 * Z - t' :=
  F12S.R13.nec_even hT hq hq2 hH ht htb hrel

#print axioms F12S.R13.nec_even
