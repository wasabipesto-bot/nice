import R12F5Two

/-! Check file of leg L29 (F5 `two_run_data`): the frozen statement of `F12S/sketch/round12/R12Final.lean`,
verbatim, closed by the leg's theorem; the axioms. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i n u v a c : ℕ} (hi58 : 58 ≤ i) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c) (ha0 : a ≠ 0)
    (hab : a < 9 * 2 ^ i + 1) (hcb : c < 9 * 2 ^ i + 1)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a)
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n) :
    ∃ A C : ℕ, a = 3 * A ∧ c = 3 * C ∧ Odd A ∧ Odd C ∧ 3 * A < 9 * 2 ^ i ∧ 3 * C < 9 * 2 ^ i ∧
      E39 (9 * 2 ^ i) ≤ u ∧ E39 (9 * 2 ^ i) ≤ v ∧
      KGe (9 * 2 ^ i + 1) (3 * A) (E39 (9 * 2 ^ i)) ∧ JGe (9 * 2 ^ i + 1) (3 * C) (E39 (9 * 2 ^ i)) :=
  two_run_data hi58 hu hv hac ha0 hab hcb hd hN

#print axioms F12S.R12.two_run_data

end F12S.R12
