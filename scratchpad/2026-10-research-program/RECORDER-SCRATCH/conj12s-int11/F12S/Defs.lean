import Mathlib
import NicenessConjectures.Statements

/-!
# F12S: the definitions (`DESIGN.md` §1)

Taken from `F12S/sketch/Design.lean`, unchanged. `Niceness.conj12`, `Niceness.Nice`, `Niceness.dig` are Dan
Stoyell's, imported from the niceness repository at `7eb2feab` (as in `F12C`). The ends J and K are the concrete
definitions of [C12] (XII2 §0), option (a) of the design.
-/

namespace F12S

open Niceness

/-! ## 1. The statement -/

/-- `n` is nice in base `b` and its digits are `u ≥ 1` copies of `a ≠ 0` above `v ≥ 1` copies of `c ≠ a`:
exactly the antecedent of `Niceness.conj12`. -/
def TwoRunNice (b n : ℕ) : Prop :=
  ∃ u v a c : ℕ, 1 ≤ u ∧ 1 ≤ v ∧ a ≠ c ∧ a ≠ 0 ∧ a < b ∧ c < b ∧
    Nat.digits b n = List.replicate v c ++ List.replicate u a ∧ Nice b n

/-- base `b` has no nice two-run number -/
def NoTwoRun (b : ℕ) : Prop := ∀ n, ¬ TwoRunNice b n

/-- `⌈p/q⌉` for `q ≥ 1` -/
def cdiv (p q : ℕ) : ℕ := (p + q - 1) / q

/-- `L = ⌈b/5⌉` -/
def Lw (b : ℕ) : ℕ := cdiv b 5

/-- the bar `⌈m/10⌉` -/
def bar (m : ℕ) : ℕ := cdiv m 10

/-! ## 2. The two ends of [C12] (XII2 §0), concretely -/

/-- **low end, length `v`**: the low `v` b-adic digits of `x²/m²` (residue `y`) and of `−x³/m³`
(residue `z`), `m = b − 1` a b-adic unit, are `2v` distinct values. -/
def LowOK (b x v : ℕ) : Prop :=
  ∃ y z : ℕ, y < b ^ v ∧ z < b ^ v ∧
    (b : ℤ) ^ v ∣ (y : ℤ) * ((b : ℤ) - 1) ^ 2 - (x : ℤ) ^ 2 ∧
    (b : ℤ) ^ v ∣ (z : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 ∧
    ((List.range v).map (dig b y) ++ (List.range v).map (dig b z)).Nodup

/-- digit `j ≥ 1` after the point of the rational `p/q` (`p ≤ q`) -/
def fracDig (b p q j : ℕ) : ℕ := b ^ j * p / q % b

/-- the number of leading zero digits after the point of `p/q`, capped at 2 (z₂ ≤ 1, z₃ ≤ 2 for `x ≥ 1`) -/
def lead0 (b p q : ℕ) : ℕ := if q ≤ b * p then 0 else if q ≤ b ^ 2 * p then 1 else 2

/-- **high end, length `u`**: the forced digits z₂+1 … u−3 of `(x/m)²` and z₃+1 … u−4 of `(x/m)³` are distinct -/
def HighOK (b x u : ℕ) : Prop :=
  ((List.Ico (lead0 b (x ^ 2) ((b - 1) ^ 2) + 1) (u - 2)).map (fracDig b (x ^ 2) ((b - 1) ^ 2)) ++
   (List.Ico (lead0 b (x ^ 3) ((b - 1) ^ 3) + 1) (u - 3)).map (fracDig b (x ^ 3) ((b - 1) ^ 3))).Nodup

/-- `J(x) ≥ E`, J(x) the largest `v ≤ L − 1` with `LowOK` -/
def JGe (b x E : ℕ) : Prop := ∃ v, E ≤ v ∧ v ≤ Lw b - 1 ∧ LowOK b x v

/-- `K(x) ≥ E`, K(x) the largest `u ≤ L − 1` with `HighOK`, and `K ≥ 7` by convention -/
def KGe (b x E : ℕ) : Prop := E ≤ 7 ∨ ∃ u, E ≤ u ∧ u ≤ Lw b - 1 ∧ HighOK b x u

/-- `J(x) ≤ N` -/
def JLe (b x N : ℕ) : Prop := ¬ JGe b x (N + 1)
/-- `K(x) ≤ N` -/
def KLe (b x N : ℕ) : Prop := ¬ KGe b x (N + 1)

/-- **a long digit**: an end `≥ ⌈m/10⌉` -/
def Long (b x : ℕ) : Prop := JGe b x (bar (b - 1)) ∨ KGe b x (bar (b - 1))

/-- the endpoint facts of [C12] at `x = 0` and `x = m` (DESIGN §4, leg 3): neither end is long -/
def Endpoints : Prop := ∀ m, 16000000 < m → ¬ Long (m + 1) 0 ∧ ¬ Long (m + 1) m

/-! ## 3. Arithmetic -/

/-- `g = gcd(m, x²)` -/
def gN (m x : ℕ) : ℕ := Nat.gcd m (x ^ 2)
/-- `d = gcd(m, x³)` -/
def dN (m x : ℕ) : ℕ := Nat.gcd m (x ^ 3)

/-- the cube relation `Q·x³ = g·m·A + τ` -/
def Rel (m x g Q : ℕ) (A τ : ℤ) : Prop := (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + τ

/-- the eleven classes as `(g; Q; |τ|)` (C12.59, C12.63 (i)) -/
def ElevenT : List (ℕ × ℕ × ℕ) :=
  [(3,1,9), (4,1,8), (4,1,16), (4,2,16), (7,1,49), (8,1,64), (9,1,27), (9,1,54), (9,2,27), (9,2,54), (9,3,27)]
/-- the three residual triples as `(g; Q; |τ|)` (C12.70) -/
def ResidT : List (ℕ × ℕ × ℕ) := [(3,1,18), (4,1,24), (9,4,27)]
/-- the eleven classes as `(g, Q, t)`, `t = |u|`, `τ = g·u` (C12.69) -/
def ElevenU : List (ℕ × ℕ × ℕ) :=
  [(3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3)]
/-- the three residual triples as `(g, Q, t)` (C12.69) -/
def ResidU : List (ℕ × ℕ × ℕ) := [(3,1,6), (4,1,6), (9,4,3)]

/-- `x` lies in one of the eleven classes (coprime form, as C12.63 (i) states the classes) -/
def InClasses (m x : ℕ) : Prop :=
  ∃ (Q : ℕ) (A τ : ℤ), 1 ≤ Q ∧ Rel m x (gN m x) Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧
    (gN m x, Q, τ.natAbs) ∈ ElevenT

/-- the table at the head of `box-descent/PROOF.md` = `progression-grid/PROOF.md` (C12.68 = input of C12.69):
step, bounds at Q = 1, 2, … -/
def rowTbl : ℕ → ℕ → Option (ℕ × List ℕ)
  | 3, 3 => some (3, [24, 15, 9])
  | 4, 4 => some (2, [28, 22, 16, 10])
  | 4, 8 => some (2, [30, 24, 18, 10])
  | 7, 7 => some (7, [28, 21, 21, 14, 14, 7, 7, 7])
  | 8, 8 => some (8, [24, 24, 16, 16, 16, 8, 8, 8])
  | 9, 9 => some (3, [27, 24, 21, 18, 18, 15, 12, 9, 9, 6])
  | 9, 27 => some (3, [42, 36, 33, 30, 27, 24, 21, 15, 12, 9, 6])
  | _, _ => none

/-- `(g, d, Q, t)` is in the table of C12.68 -/
def InTable (g d Q t : ℕ) : Prop :=
  (g = 4 ∧ (d = 4 ∨ d = 8) ∧ Q = 6 ∧ t = 12) ∨
  ∃ s bs, rowTbl g d = some (s, bs) ∧ 1 ≤ Q ∧ Q ≤ bs.length ∧ 0 < t ∧ s ∣ t ∧ t ≤ bs.getD (Q - 1) 0

/-! ## 4. Base shapes -/

/-- `m = G·P` with `P` prime -/
def IsGP (G m : ℕ) : Prop := ∃ P, P.Prime ∧ m = G * P
/-- `m = 2^i` -/
def IsPow2 (m : ℕ) : Prop := ∃ i, m = 2 ^ i
/-- the whole-base families 3P, 4P, 8P, 9P, 2^i -/
def Family (m : ℕ) : Prop := IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m ∨ IsPow2 m
/-- 5 ∤ m and m ≢ 2 (mod 4) -/
def Adm (m : ℕ) : Prop := ¬ 5 ∣ m ∧ m % 4 ≠ 2
/-- the exception column of C12.70, row by row (g = 3, 4, 9) -/
def Exc70 (g m : ℕ) : Prop :=
  (g = 3 ∧ IsGP 3 m) ∨ (g = 4 ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)) ∨ (g = 9 ∧ IsGP 9 m)

/-! ## 5. Units and the class 𝒦₃ -/

/-- `t₀ = m‖x³/m‖` -/
def t0 (m x : ℕ) : ℕ := min (x ^ 3 % m) (m - x ^ 3 % m)
/-- `H_Z = m / gcd(m, x − Z)` -/
def HZ (m x : ℕ) (Z : ℤ) : ℕ := m / Int.gcd (m : ℤ) ((x : ℤ) - Z)

/-- 𝒦₃(3P) = {3x′ : 0 < x′ < P, 3x′³ ≡ ±1 (mod P)} (C12.15) -/
def K3 (P x : ℕ) : Prop :=
  ∃ x' : ℕ, x = 3 * x' ∧ 0 < x' ∧ x' < P ∧
    ((P : ℤ) ∣ 3 * (x' : ℤ) ^ 3 - 1 ∨ (P : ℤ) ∣ 3 * (x' : ℤ) ^ 3 + 1)

/-- (H) of C12.16: every x ∈ 𝒦₃(3P) has J(x), K(x) ≤ L − ⌈7m/100⌉ -/
def HypH (P : ℕ) : Prop :=
  ∀ x, K3 P x → JLe (3 * P + 1) x (Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100) ∧
    KLe (3 * P + 1) x (Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100)

end F12S
