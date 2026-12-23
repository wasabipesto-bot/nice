import EvalSin
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Base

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

/-- Force a `Nat` to a literal before it is used several times (the kernel reduces the `match` only
after evaluating `n`; the continuation receives `m + 1` with `m` a literal). -/
def force (n : Nat) (k : Nat → Nat) : Nat :=
  match n with
  | 0 => k 0
  | m + 1 => k (m + 1)

/-- Newton's iteration for `⌊N^(1/k)⌋` from above, `fuel` steps, each step forced to a literal and
never increasing. Correctness is not needed: the results are certificate-checked. -/
def rootNewton (k N : Nat) : Nat → Nat → Nat
  | 0, x => x
  | f + 1, x =>
    force x fun x =>
      force (Nat.div (Nat.add (Nat.mul (Nat.sub k 1) x) (Nat.div N (Nat.pow x (Nat.sub k 1)))) k) fun y =>
        match Nat.blt y x with
        | true => rootNewton k N f y
        | false => x

/-- start at `2^(⌊log₂ N / k⌋ + 1) > N^(1/k)`; 24 steps (quadratic convergence after the first few). -/
def rootFloor (k N : Nat) : Nat :=
  rootNewton k N 24 (Nat.pow 2 (Nat.add (Nat.div (Nat.log2 N) k) 1))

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

/-! ## Roots with a rational certificate `u / v` (from a generator) -/

/-- `(u/v)^k ≤ p/q` -/
def rootLoOKQ (k p q u v : Nat) : Bool := Nat.ble (Nat.mul (Nat.pow u k) q) (Nat.mul p (Nat.pow v k))
/-- `p/q ≤ (u/v)^k` -/
def rootHiOKQ (k p q u v : Nat) : Bool := Nat.ble (Nat.mul p (Nat.pow v k)) (Nat.mul (Nat.pow u k) q)

theorem rootLoOKQ_sound (k p q u v : ℕ) (hk : 0 < k) (hq : 0 < q) (hv : 0 < v)
    (h : rootLoOKQ k p q u v = true) : (u : ℝ) / v ≤ ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hv' : (0 : ℝ) < v := by exact_mod_cast hv
  unfold rootLoOKQ at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (u : ℝ) ^ k * q ≤ p * (v : ℝ) ^ k := by exact_mod_cast h
  rw [le_rpow_inv_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ (by positivity) hq']
  linarith

theorem rootHiOKQ_sound (k p q u v : ℕ) (hk : 0 < k) (hq : 0 < q) (hv : 0 < v)
    (h : rootHiOKQ k p q u v = true) : ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) ≤ (u : ℝ) / v := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hv' : (0 : ℝ) < v := by exact_mod_cast hv
  unfold rootHiOKQ at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (p : ℝ) * (v : ℝ) ^ k ≤ (u : ℝ) ^ k * q := by exact_mod_cast h
  rw [rpow_inv_le_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ hq' (by positivity)]
  linarith

/-! ## log₂ by certificates `a / m` -/

/-- `(p/q)^m ≤ 2^a`, i.e. `log₂(p/q) ≤ a/m` -/
def logUpOK (m p q a : Nat) : Bool := Nat.ble (Nat.pow p m) (Nat.mul (Nat.pow 2 a) (Nat.pow q m))
/-- `2^a ≤ (p/q)^m`, i.e. `a/m ≤ log₂(p/q)` -/
def logLoOK (m p q a : Nat) : Bool := Nat.ble (Nat.mul (Nat.pow 2 a) (Nat.pow q m)) (Nat.pow p m)

/-- candidates (their correctness is not used; the checks are) -/
def logLo (m p q : Nat) : Nat := Nat.log2 (Nat.div (Nat.pow p m) (Nat.pow q m))
def logUp (m p q : Nat) : Nat := Nat.add (Nat.log2 (cdiv (Nat.pow p m) (Nat.pow q m))) 1

theorem logUpOK_sound (m p q a : ℕ) (hm : 0 < m) (hp : 0 < p) (hq : 0 < q)
    (h : logUpOK m p q a = true) : Real.logb 2 ((p : ℝ) / q) ≤ (a : ℝ) / m := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hp' : (0 : ℝ) < p := by exact_mod_cast hp
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  unfold logUpOK at h
  rw [Nat.ble_eq, eM, eP, eP, eP] at h
  have h' : (p : ℝ) ^ m ≤ (2 : ℝ) ^ a * (q : ℝ) ^ m := by exact_mod_cast h
  have hx : ((p : ℝ) / q) ^ m ≤ (2 : ℝ) ^ a := by
    rw [div_pow, div_le_iff₀ (by positivity)]; exact h'
  have := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hx
  rw [Real.logb_pow, Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at this
  rw [le_div_iff₀ hm']; linarith

theorem logLoOK_sound (m p q a : ℕ) (hm : 0 < m) (hq : 0 < q)
    (h : logLoOK m p q a = true) : (a : ℝ) / m ≤ Real.logb 2 ((p : ℝ) / q) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  unfold logLoOK at h
  rw [Nat.ble_eq, eM, eP, eP, eP] at h
  have h' : (2 : ℝ) ^ a * (q : ℝ) ^ m ≤ (p : ℝ) ^ m := by exact_mod_cast h
  have hx : (2 : ℝ) ^ a ≤ ((p : ℝ) / q) ^ m := by
    rw [div_pow, le_div_iff₀ (by positivity)]; exact h'
  have := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hx
  rw [Real.logb_pow, Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at this
  rw [div_le_iff₀ hm']; linarith

end F12S.Eval
