import R13R1Int

/-! Check file of leg R1 (round 13). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12. -/

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False :=
  F12S.R13.refl_int13 hi5 hm hd hX hη hlin hlen hcinj hq hH ht hrel hsize hroom

#print axioms F12S.R13.refl_int13
