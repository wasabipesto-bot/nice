import R11M1Seg7

/-! Leg L5 check: M1 `mid7_digit` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) {kn : ℕ} (hk1 : cut7 u v + 4 ≤ kn)
    (hk2 : kn + 1 ≤ cut7 u v + min u v) (hX : ¬ (m : ℤ) ∣ X7 a c),
    digit m (Fcut m a c u v (cut7 u v) (kn : ℤ) / m) = ((dig (m + 1) (n ^ 3) kn : ℕ) : ℤ) :=
  @mid7_digit

end F12S.R11

#print axioms F12S.R11.mid7_digit
