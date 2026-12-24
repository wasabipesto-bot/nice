import R12R2Half

/-! Check file of leg L7 (R2 `refl_half`): the frozen statement, restated and closed by the leg's theorem. -/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

example {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq143 : q ≤ 143) (ht : Odd t) (ht700 : |t| ≤ 700) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False :=
  refl_half hi58 hm hX hlen hcinj hq hq143 ht ht700 hrel

#print axioms refl_half

end F12S.R12
