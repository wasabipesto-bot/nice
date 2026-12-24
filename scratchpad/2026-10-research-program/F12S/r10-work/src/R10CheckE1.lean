import R10E1Class

open F12S.R10 in
example : ∀ {P x : ℕ}, P.Prime → 4000000 ≤ P → 1 ≤ x → x < 4 * P → Even x →
    (F12S.JGe (4 * P + 1) x (Eeven P) ∨ F12S.KGe (4 * P + 1) x (Eeven P)) →
    ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t := @even_class

#print axioms F12S.R10.even_class
#print axioms F12S.R10.even_class_of
