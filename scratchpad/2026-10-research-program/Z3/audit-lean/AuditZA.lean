/- Z-A audit file (ours, not the source's). Imports the outside package's final module and full Mathlib,
   re-elaborates Dan Stoyell's definitions (Basic.lean lines 17-85 and Statements.lean lines 36-59, at his head
   e0974924 = the commit the source cites; identical code at 7eb2feab) verbatim inside a fresh namespace `DanZA`,
   and checks that the outside `Niceness.conj3` is the same proposition (by `Iff.rfl`, i.e. definitional unfolding
   checked by the kernel). Then prints the axioms of the final theorem. -/
import Mathlib
import Conjecture3

namespace DanZA
/-! ### Digits -/

/-- ℓ(x): the number of base-`b` digits of `x` (zero has none). -/
def len (b x : ℕ) : ℕ := (Nat.digits b x).length

/-- The digit of `x` at position `i`, counted from 0 at the units digit. -/
def dig (b x i : ℕ) : ℕ := x / b ^ i % b

/-- The bottom `k` digits of `x`, zeros included, least significant first. -/
def lowDigits (b x k : ℕ) : List ℕ := (List.range k).map (dig b x)

/-- The output word of `n` for the exponent pair `(e₁, e₂)`: the digits of
`n ^ e₁` followed by those of `n ^ e₂`. Only the multiset of letters matters. -/
def word (b e₁ e₂ n : ℕ) : List ℕ := Nat.digits b (n ^ e₁) ++ Nat.digits b (n ^ e₂)

/-- A word is pandigital in base `b` if it uses each of `0, …, b-1` exactly once. -/
def Pandigital (b : ℕ) (w : List ℕ) : Prop := w.Perm (List.range b)

instance (b : ℕ) (w : List ℕ) : Decidable (Pandigital b w) :=
  inferInstanceAs (Decidable (w.Perm _))

/-- **Nice**: `n²` and `n³` together use every base-`b` digit exactly once.
(This forces `ℓ(n²) + ℓ(n³) = b`.) -/
def Nice (b n : ℕ) : Prop := Pandigital b (word b 2 3 n)

instance (b : ℕ) : DecidablePred (Nice b) := fun _ =>
  inferInstanceAs (Decidable (Pandigital b _))

/-- Number of distinct letters in the output word of `n` (squares and cubes). -/
def distinctLetters (b n : ℕ) : ℕ := (word b 2 3 n).toFinset.card

/-! ### Bases -/

/-- Admissible bases: `b ≢ 1 (mod 5)` (length) and `b ≢ 3 (mod 4)` (digit sum). -/
def Admissible (b : ℕ) : Prop := b % 5 ≠ 1 ∧ b % 4 ≠ 3

/-- ℬ = {2ᵏ : k ≥ 3, 4 ∤ k}, the powers of two that admit roots. -/
def powTwoFamily : Set ℕ := {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}

/-! ### Candidate roots -/

/-- L = ⌊(b+3)/5⌋, the number of digits of every root in base `b`. -/
def rootLen (b : ℕ) : ℕ := (b + 3) / 5

/-- An upper bound on the digit count of a root for the pair `(e₁, e₂)`:
`ℓ(n^e) ≥ e(ℓ(n)-1)+1`, so `ℓ(n) - 1 ≤ (b-2)/(e₁+e₂)`. -/
def rootBound (b e₁ e₂ : ℕ) : ℕ := (b - 2) / (e₁ + e₂) + 1

/-- Roots whose two powers have `b` digits in total (I_b for `(2,3)`). -/
def lengthRoots (b e₁ e₂ : ℕ) : Finset ℕ :=
  (Finset.range (b ^ rootBound b e₁ e₂)).filter
    (fun n => len b (n ^ e₁) + len b (n ^ e₂) = b)

/-- The digit-sum condition: a pandigital word has digit sum `b(b-1)/2`, and a
number is congruent to its digit sum mod `b-1`. -/
def DigitSumOK (b e₁ e₂ n : ℕ) : Prop := n ^ e₁ + n ^ e₂ ≡ b * (b - 1) / 2 [MOD b - 1]

instance (b e₁ e₂ : ℕ) : DecidablePred (DigitSumOK b e₁ e₂) := fun _ =>
  inferInstanceAs (Decidable (Nat.ModEq _ _ _))

/-- Roots passing both the length and the digit-sum conditions (A_b for `(2,3)`). -/
def sieveRoots (b e₁ e₂ : ℕ) : Finset ℕ :=
  (lengthRoots b e₁ e₂).filter (DigitSumOK b e₁ e₂)

/-- I_b: roots whose square and cube have `b` digits in total, `ℓ(n²) + ℓ(n³) = b`. -/
abbrev I (b : ℕ) : Finset ℕ := lengthRoots b 2 3

/-- A_b: the roots in I_b that also pass the digit-sum sieve. -/
abbrev A (b : ℕ) : Finset ℕ := sieveRoots b 2 3

/-- The middle third of the cube: digits at positions `L, …, 2L-1`. -/
def cubeMiddle (b n : ℕ) : List ℕ :=
  (List.range (rootLen b)).map (fun i => dig b (n ^ 3) (rootLen b + i))

/-- The `b - L` output digits outside the middle third: all digits of `n²` and
the digits of `n³` at positions below `L` or from `2L` up to its top digit. -/
def cubeExterior (b n : ℕ) : List ℕ :=
  Nat.digits b (n ^ 2) ++
    (((List.range (len b (n ^ 3))).filter
        (fun i => decide (i < rootLen b ∨ 2 * rootLen b ≤ i))).map (dig b (n ^ 3)))

/-- The exterior digits are distinct, and every middle digit is a label the
exterior does not use (repeats inside the middle are allowed). -/
def MiddleUsesLeftover (b n : ℕ) : Prop :=
  (cubeExterior b n).Nodup ∧ ∀ d ∈ cubeMiddle b n, d ∉ cubeExterior b n

instance (b : ℕ) : DecidablePred (MiddleUsesLeftover b) := fun _ =>
  inferInstanceAs (Decidable (_ ∧ _))

/-- For every sufficiently large `b ∈ ℬ`, at least `e^{-0.85 b}·|A_b|` roots in
`A_b` have the property above. -/
def conj3 : Prop :=
  ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b →
    Real.exp (-(85 / 100) * b) * (A b).card ≤ ((A b).filter (MiddleUsesLeftover b)).card
end DanZA

set_option pp.all false
#check @Niceness.C3.Cost.Mid.conjectureThree
#print Niceness.conj3
#print Niceness.A
#print Niceness.sieveRoots
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.DigitSumOK
#print Niceness.MiddleUsesLeftover
#print Niceness.cubeExterior
#print Niceness.cubeMiddle
#print Niceness.rootLen
#print Niceness.len
#print Niceness.dig
#print Niceness.powTwoFamily

/-- The outside statement is definitionally Dan's statement, re-elaborated here from his text. -/
theorem za_same_statement : Niceness.conj3 ↔ DanZA.conj3 := Iff.rfl

/-- Hence Dan's statement (as re-elaborated) holds. -/
theorem za_dan_conj3 : DanZA.conj3 := za_same_statement.mp Niceness.C3.Cost.Mid.conjectureThree

#print axioms Niceness.C3.Cost.Mid.conjectureThree
#print axioms za_same_statement
#print axioms za_dan_conj3
