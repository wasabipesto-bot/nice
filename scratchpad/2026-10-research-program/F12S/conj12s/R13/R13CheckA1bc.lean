import R13A1Red

/-! Check file of leg A1bc (round 13). Part of `F12S/conj12s`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12. The `example`s restate the frozen types of
`R13Layer.lean` verbatim. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {m : ℕ} (hm : 1 ≤ m) (X : ℤ) (h : ℕ) :
    ∃ (r : ℕ) (a : ℤ), 1 ≤ r ∧ Int.gcd a r = 1 ∧ (h : ℤ) * X * r = a * m :=
  F12S.R13.red_exists hm X h

example {i m d : ℕ} {Z : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 17)
    (hout : ¬ (m / (Kgrid d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r :=
  F12S.R13.sub_r hi21 hm hd hZ hr ha hrel hk hout

#print axioms F12S.R13.red_exists
#print axioms F12S.R13.sub_r
