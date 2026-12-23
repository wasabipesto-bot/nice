import EvalSin
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# F12S.Eval: k-th roots of rationals on the grid (certificate style)

`rootLoOK k p q r` checks `(r/D)^k ≤ p/q`, `rootHiOK k p q R` checks `p/q ≤ (R/D)^k`, in `Nat`
arithmetic. Candidates are computed by `rootLo`/`rootHi` (bisection on bits, structural fuel); their
correctness is never used: only the checks are, and the kernel runs them.
-/

namespace F12S.Eval

open Real

/-- certificate checks -/
def rootLoOK (k p q r : Nat) : Bool := Nat.ble (Nat.mul (Nat.pow r k) q) (Nat.mul p (Nat.pow D k))
def rootHiOK (k p q R : Nat) : Bool := Nat.ble (Nat.mul p (Nat.pow D k)) (Nat.mul (Nat.pow R k) q)

/-- bisection: largest `r` (on the bits below `b`, above the start) with `r^k ≤ N` -/
def rootAux (k N : Nat) : Nat → Nat → Nat
  | 0, r => r
  | b + 1, r =>
    rootAux k N b (cond (Nat.ble (Nat.pow (Nat.add r (Nat.pow 2 b)) k) N) (Nat.add r (Nat.pow 2 b)) r)
def rootFloor (k N : Nat) : Nat := rootAux k N (Nat.add (Nat.div (Nat.log2 N) k) 1) 0

/-- candidates for the grid root of `p/q` -/
def rootLo (k p q : Nat) : Nat := rootFloor k (Nat.div (Nat.mul p (Nat.pow D k)) q)
def rootHi (k p q : Nat) : Nat := Nat.add (rootFloor k (cdiv (Nat.mul p (Nat.pow D k)) q)) 1

theorem rootLoOK_sound (k p q r : ℕ) (hk : 0 < k) (hq : 0 < q) (h : rootLoOK k p q r = true) :
    (r : ℝ) / (D : ℕ) ≤ ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) := by
  have dpos := D_pos
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  unfold rootLoOK at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (r : ℝ) ^ k * q ≤ p * ((D : ℕ) : ℝ) ^ k := by exact_mod_cast h
  rw [le_rpow_inv_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ (by positivity) hq']
  linarith

theorem rootHiOK_sound (k p q R : ℕ) (hk : 0 < k) (hq : 0 < q) (h : rootHiOK k p q R = true) :
    ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) ≤ (R : ℝ) / (D : ℕ) := by
  have dpos := D_pos
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  unfold rootHiOK at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (p : ℝ) * ((D : ℕ) : ℝ) ^ k ≤ (R : ℝ) ^ k * q := by exact_mod_cast h
  rw [rpow_inv_le_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ hq' (by positivity)]
  linarith

/-- square roots, in `Real.sqrt` form -/
theorem sqrtLo_sound (p q r : ℕ) (hq : 0 < q) (h : rootLoOK 2 p q r = true) :
    (r : ℝ) / (D : ℕ) ≤ Real.sqrt ((p : ℝ) / q) := by
  rw [Real.sqrt_eq_rpow, show (1 : ℝ) / 2 = ((2 : ℕ) : ℝ)⁻¹ by norm_num]
  exact rootLoOK_sound 2 p q r (by norm_num) hq h

theorem sqrtHi_sound (p q R : ℕ) (hq : 0 < q) (h : rootHiOK 2 p q R = true) :
    Real.sqrt ((p : ℝ) / q) ≤ (R : ℝ) / (D : ℕ) := by
  rw [Real.sqrt_eq_rpow, show (1 : ℝ) / 2 = ((2 : ℕ) : ℝ)⁻¹ by norm_num]
  exact rootHiOK_sound 2 p q R (by norm_num) hq h

/-! ## A loop of Boolean checks -/

/-- `∀ j ∈ [1, n], f j = true` (the recursive call in tail position: the kernel then iterates
instead of recursing; `and (allS f n) (f (n+1))` hits "deep recursion" at n = 4,096) -/
def allS (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n + 1 => and (f (n + 1)) (allS f n)

theorem allS_sound (f : ℕ → Bool) (n : ℕ) (h : allS f n = true) : ∀ j, 1 ≤ j → j ≤ n → f j = true := by
  induction n with
  | zero => intro j h1 h2; omega
  | succ n ih =>
    intro j h1 h2
    simp only [allS, Bool.and_eq_true] at h
    rcases Nat.lt_or_ge j (n + 1) with hj | hj
    · exact ih h.2 j h1 (by omega)
    · rw [show j = n + 1 by omega]; exact h.1

end F12S.Eval
