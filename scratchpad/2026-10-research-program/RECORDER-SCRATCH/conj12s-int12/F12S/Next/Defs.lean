import F12S.Remaining

/-!
# F12S.Next.Defs: the new definitions of DESIGN-NEXT.md §1.1 (split from `F12S/sketch/Next.lean`, unchanged)
-/

namespace F12S.Next
open F12S F12S.C70 Niceness

/-! ## 1. New definitions -/

/-- `m = G·2^i` -/
def IsGPow2 (G m : ℕ) : Prop := ∃ i, m = G * 2 ^ i

/-- the six classes of C12.57 as `(g; Q; T)` -/
def Six : List (ℕ × ℕ × ℕ) := [(3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64)]

/-- the four g = 9 classes of C12.56 as `(Q, T)`; (9; 3; 27) is empty when 9 ∣ m -/
def NineCls : List (ℕ × ℕ) := [(1,27), (1,54), (2,27), (2,54)]

/-- C12.57's exception table, row by row (P prime) -/
def Exc57 (g Q T m : ℕ) : Prop :=
  ((g, Q, T) = (3,1,9) ∧ (IsGP 3 m ∨ IsGPow2 3 m)) ∨
  (((g, Q, T) = (4,1,8) ∨ (g, Q, T) = (4,2,16)) ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m)) ∨
  ((g, Q, T) = (4,1,16) ∧ IsGP 4 m) ∨
  ((g, Q, T) = (7,1,49) ∧ IsGPow2 7 m)

/-- C12.56's hypothesis on m: 9 ∣ m and m/9 composite with a prime factor other than 2 and 3 -/
def Cond56 (m : ℕ) : Prop :=
  9 ∣ m ∧ ¬ (m / 9).Prime ∧ ∃ p, p.Prime ∧ p ∣ m / 9 ∧ p ≠ 2 ∧ p ≠ 3

/-- the window of C12.56: two equal labels in every m/12 consecutive positions -/
def Window12 (m X : ℤ) : Prop :=
  ∀ a : ℤ, ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 12 * (j - a) < m ∧ lab m X i = lab m X j

end F12S.Next
