import R12K5aSetup

/-!
# Round 12, leg L20 (K5a): check file

The frozen statement of `count_setup` (`F12S/sketch/round12/R12Ends.lean`, lines 70 to 84), restated and closed by
the leg's theorem; the axioms of the leg's results.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (9 * 2 ^ i) x (E39 (9 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * (y : ℤ) ^ 2)) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2) →
        lo ≤ k₀ + (q : ℤ) * (lamc d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr d : ℤ) * h ∧ p₀ + (lstr d : ℤ) * h ≤ A + (E39 (9 * 2 ^ i) : ℤ) - 5 ∧
        digit (9 * 2 ^ i) (phase (9 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc d : ℤ) * j) / ((9 * 2 ^ i : ℕ) : ℝ)) =
          square (9 * 2 ^ i) x ε (p₀ + (lstr d : ℤ) * h) :=
  count_setup hi58 hrow hx1 hxm hend hrel hco hmem

end F12S.R12

#print axioms F12S.R12.count_setup
#print axioms F12S.R12.k5a_scalars
