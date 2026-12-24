import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
namespace AuxNiceness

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

/-- I_b: roots of the square-and-cube problem with the right total length. -/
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
end AuxNiceness

namespace AuxNiceness.C3
open Real

noncomputable def scaled (n : ℕ) : ℝ := exp n * (n.factorial : ℝ) / (n : ℝ)^n

theorem scaled_step (n : ℕ) (hn : 0 < n) : scaled n ≤ scaled (n+1) := by
  have hn' : (0:ℝ) < n := by exact_mod_cast hn
  have h : (n:ℝ) + 1 ≤ exp (1 / (n:ℝ)) * n := by
    rw [← div_le_iff₀ hn', add_div, div_self hn'.ne', add_comm]
    exact add_one_le_exp _
  have hp := pow_le_pow_left₀ (by positivity) h n
  rw [mul_pow, ← exp_nat_mul, mul_one_div_cancel hn'.ne'] at hp
  unfold scaled
  rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, exp_add, pow_succ]
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  calc
    _ = (exp n * (n.factorial:ℝ) * (n+1)) * ((n:ℝ)+1)^n := by ring
    _ ≤ (exp n * (n.factorial:ℝ) * (n+1)) * (exp 1 * (n:ℝ)^n) :=
      mul_le_mul_of_nonneg_left hp (by positivity)
    _ = _ := by ring

theorem scaled_mono {m n : ℕ} (hm : 0 < m) (h : m ≤ n) : scaled m ≤ scaled n := by
  induction n, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n h ih => exact ih.trans (scaled_step n (hm.trans_le h))

noncomputable def benchmark (b : ℕ) : ℝ :=
  ((b.factorial : ℝ) * (rootLen b : ℝ) ^ rootLen b) /
  (((rootLen b).factorial : ℝ) * (b:ℝ)^b)

theorem benchmark_lower (b : ℕ) (hb : 2 ≤ b) :
    exp ((rootLen b:ℝ) - b) ≤ benchmark b := by
  have hl : 0 < rootLen b := by unfold rootLen; omega
  have h := scaled_mono hl (show rootLen b ≤ b by unfold rootLen; omega)
  have hf := Nat.factorial_pos (rootLen b)
  unfold scaled at h
  rw [div_le_div_iff₀ (by positivity) (by positivity)] at h
  unfold benchmark
  rw [exp_sub, div_le_div_iff₀ (by positivity) (by positivity)]
  convert h using 1 <;> ring

theorem rate (b : ℕ) (hb : 100 ≤ b) :
    exp (-(85 / 100) * b) ≤ benchmark b / 4 := by
  have hL : b ≤ 5 * rootLen b + 1 := by unfold rootLen; omega
  have hL' : (b:ℝ) ≤ 5 * rootLen b + 1 := by exact_mod_cast hL
  have hb' : (100:ℝ) ≤ b := by exact_mod_cast hb
  have h4 : (4:ℝ) ≤ exp 3 := by linarith [add_one_le_exp 3]
  rw [le_div_iff₀ (by norm_num : (0:ℝ) < 4)]
  apply le_trans _ (benchmark_lower b (by omega))
  apply le_trans (mul_le_mul_of_nonneg_left h4 (exp_pos _).le)
  rw [← exp_add, exp_le_exp]
  linarith

end AuxNiceness.C3

namespace AuxNiceness.C3
open Finset

/-- A uniform error estimate survives the expansion of every digit mask,
even for signed weights. The bound does not grow with the number of subsets. -/
theorem blend_bound {α : Type} (s : Finset α) (w : α → ℝ)
    (f : ℕ → α → ℝ) (p ε : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1)
    (J : Finset ℕ)
    (H : ∀ I ⊆ J, |∑ x ∈ s, w x * ∏ i ∈ I, f i x| ≤ ε) :
    |∑ x ∈ s, w x * ∏ i ∈ J, (p + (1-p)*f i x)| ≤ ε := by
  induction J using Finset.induction_on generalizing w with
  | empty => simpa using H ∅ (Subset.refl _)
  | @insert a J ha ih =>
    have h₀ := ih w (fun I h => H I (h.trans (subset_insert _ _)))
    have h₁ := ih (fun x => w x * f a x) (by
      intro I hi
      have hai : a ∉ I := fun h => ha (hi h)
      simpa only [prod_insert hai, mul_assoc] using H (insert a I) (insert_subset_insert a hi))
    let u := fun x => ∏ i ∈ J, (p + (1-p)*f i x)
    have heq : (∑ x ∈ s, w x * ∏ i ∈ insert a J, (p + (1-p)*f i x)) =
        p * (∑ x ∈ s, w x * u x) + (1-p) * (∑ x ∈ s, w x * f a x * u x) := by
      rw [mul_sum, mul_sum, ← sum_add_distrib]
      apply sum_congr rfl
      intro x _
      rw [prod_insert ha]
      unfold u
      ring
    rw [heq]
    apply le_trans (abs_add_le _ _)
    rw [abs_mul, abs_mul, abs_of_nonneg hp, abs_of_nonneg (sub_nonneg.mpr hq)]
    exact (add_le_add (mul_le_mul_of_nonneg_left h₀ hp)
      (mul_le_mul_of_nonneg_left h₁ (sub_nonneg.mpr hq))).trans (by right; ring)
end AuxNiceness.C3

namespace AuxNiceness.C3
open Finset Real
open scoped Classical
noncomputable section

def exteriorMass (b : ℕ) : ℝ :=
  (b.factorial : ℝ) / (((rootLen b).factorial : ℝ) * (b:ℝ)^(b-rootLen b))

def middleMass (b : ℕ) : ℝ := ((rootLen b:ℝ)/b)^rootLen b

theorem factorization (b : ℕ) : exteriorMass b * middleMass b = benchmark b := by
  unfold exteriorMass middleMass benchmark
  rw [div_pow, div_mul_div_comm, mul_assoc, ← pow_add,
    Nat.sub_add_cancel (show rootLen b ≤ b by unfold rootLen; omega)]

def good (b : ℕ) (T : ℕ → Prop) :=
  (A b).filter fun n => (cubeExterior b n).Nodup ∧ T n

def mask (b n i : ℕ) : ℝ :=
  if dig b (n^3) (rootLen b + i) ∈ cubeExterior b n then 0 else 1

theorem mask_eq (b n : ℕ) (h : (cubeExterior b n).Nodup) :
    (∏ i ∈ range (rootLen b), mask b n i) =
      if MiddleUsesLeftover b n then (1:ℝ) else 0 := by
  split
  next ht =>
    apply prod_eq_one
    intro i hi
    exact ite_eq_right (ht.2 _ (List.mem_map.mpr ⟨i, List.mem_range.mpr (mem_range.mp hi), rfl⟩))
  next ht =>
    unfold MiddleUsesLeftover at ht
    rw [and_iff_right h] at ht
    push Not at ht
    obtain ⟨d,hd,he⟩ := ht
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hd
    exact prod_eq_zero (mem_range.mpr (List.mem_range.mp hi)) (ite_eq_left he)

theorem count_eq (b : ℕ) (T : ℕ → Prop) :
    (∑ n ∈ good b T, ∏ i ∈ range (rootLen b), mask b n i) =
    (((good b T).filter (MiddleUsesLeftover b)).card:ℝ) := by
  calc
    _ = ∑ n ∈ good b T, if MiddleUsesLeftover b n then (1:ℝ) else 0 :=
      sum_congr rfl fun n hn => mask_eq b n (mem_filter.mp hn).2.1
    _ = _ := by rw [← sum_filter]; simp

def centered (p : ℝ) (b i n : ℕ) : ℝ := (mask b n i - p)/(1-p)

theorem mask_bound (b : ℕ) (s : Finset ℕ) (w : ℕ → ℝ)
    (p ε : ℝ) (hp : 0 ≤ p) (hq : p < 1)
    (H : ∀ I ⊆ range (rootLen b), |∑ n ∈ s, w n * ∏ i ∈ I, centered p b i n| ≤ ε) :
    |∑ n ∈ s, w n * ∏ i ∈ range (rootLen b), mask b n i| ≤ ε := by
  have he : ∀ i n, p + (1-p)*centered p b i n = mask b n i := by
    intro i n
    unfold centered
    rw [mul_div_cancel₀ _ (sub_ne_zero.mpr hq.ne')]
    ring
  simpa only [he] using blend_bound s w (centered p b) p ε hp hq.le _ H

/-- Only lower bounds are needed. Each stage may lose a factor of two. -/
theorem conj3_of_estimates (T : ℕ → ℕ → Prop) (B₁ B₂ : ℕ)
    (ext : ∀ b ∈ powTwoFamily, B₁ ≤ b →
      exteriorMass b * (A b).card / 2 ≤ ((good b (T b)).card:ℝ))
    (mid : ∀ b ∈ powTwoFamily, B₂ ≤ b →
      middleMass b * (good b (T b)).card / 2 ≤
        ∑ n ∈ good b (T b), ∏ i ∈ range (rootLen b), mask b n i) : conj3 := by
  refine ⟨max 100 (max B₁ B₂), ?_⟩
  intro b hf hb
  have he := ext b hf (by omega)
  have hm := mid b hf (by omega)
  rw [count_eq] at hm
  have hn : 0 ≤ middleMass b := by unfold middleMass; positivity
  calc
    _ ≤ benchmark b / 4 * (A b).card :=
      mul_le_mul_of_nonneg_right (rate b (by omega)) (by positivity)
    _ = middleMass b * (exteriorMass b * (A b).card / 2) / 2 := by
      rw [← factorization]; ring
    _ ≤ middleMass b * (good b (T b)).card / 2 :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left he hn) (by norm_num)
    _ ≤ _ := hm
    _ ≤ _ := by
      apply Nat.cast_le.mpr
      apply card_le_card
      intro n hn'
      obtain ⟨hg,hm'⟩ := mem_filter.mp hn'
      exact mem_filter.mpr ⟨(mem_filter.mp hg).1,hm'⟩

end
end AuxNiceness.C3

namespace AuxNiceness.C3
open Finset
/-- Compare the actual count to a reference distribution on arbitrary
synthetic samples. Both populations use the same centering parameter. -/
theorem transfer {α : Type} (b : ℕ) (T : ℕ → Prop)
    (s : Finset α) (v : α → ℝ) (g : ℕ → α → ℝ)
    (p ε : ℝ) (hp : 0 ≤ p) (hq : p < 1)
    (H : ∀ I ⊆ range (rootLen b),
      |(∑ n ∈ good b T, ∏ i ∈ I, centered p b i n) -
        ∑ x ∈ s, v x * ∏ i ∈ I, g i x| ≤ ε) :
    |(((good b T).filter (MiddleUsesLeftover b)).card:ℝ) -
      ∑ x ∈ s, v x * ∏ i ∈ range (rootLen b), (p + (1-p)*g i x)| ≤ ε := by
  let w : ℕ ⊕ α → ℝ := Sum.elim (fun _ => 1) (fun x => -v x)
  let f : ℕ → ℕ ⊕ α → ℝ := fun i => Sum.elim (centered p b i) (g i)
  have he : ∀ i n, p + (1-p)*centered p b i n = mask b n i := by
    intro i n
    unfold centered
    rw [mul_div_cancel₀ _ (sub_ne_zero.mpr hq.ne')]
    ring
  have hh : ∀ I ⊆ range (rootLen b),
      |∑ x ∈ (good b T).disjSum s, w x * ∏ i ∈ I, f i x| ≤ ε := by
    intro I hI
    simpa [sum_disjSum, w, f, sub_eq_add_neg] using H I hI
  rw [← count_eq]
  simp only [sub_eq_add_neg] at he
  simpa [sum_disjSum, w, f, he, sub_eq_add_neg] using
    blend_bound _ w f p ε hp hq.le _ hh

/-- A reference mass of at least 3/4 of the nominal middle count and
uniform discrepancy at most 1/4 suffice. -/
theorem conj3_of_comparison {α : Type} (T : ℕ → ℕ → Prop) (B : ℕ)
    (s : ℕ → Finset α) (v : ℕ → α → ℝ) (g : ℕ → ℕ → α → ℝ)
    (p : ℕ → ℝ)
    (ext : ∀ b ∈ powTwoFamily, B ≤ b →
      exteriorMass b * (A b).card / 2 ≤ ((good b (T b)).card:ℝ))
    (valid : ∀ b ∈ powTwoFamily, B ≤ b → 0 ≤ p b ∧ p b < 1)
    (refLower : ∀ b ∈ powTwoFamily, B ≤ b →
      3 * middleMass b * (good b (T b)).card / 4 ≤
        ∑ x ∈ s b, v b x * ∏ i ∈ range (rootLen b), (p b + (1-p b)*g b i x))
    (disc : ∀ b ∈ powTwoFamily, B ≤ b → ∀ I ⊆ range (rootLen b),
      |(∑ n ∈ good b (T b), ∏ i ∈ I, centered (p b) b i n) -
        ∑ x ∈ s b, v b x * ∏ i ∈ I, g b i x| ≤
        middleMass b * (good b (T b)).card / 4) : conj3 := by
  apply conj3_of_estimates T B B ext
  intro b hf hb
  obtain ⟨hp,hq⟩ := valid b hf hb
  have h := (abs_le.mp (transfer b (T b) (s b) (v b) (g b) (p b) _ hp hq
    (disc b hf hb))).1
  rw [count_eq]
  linarith only [h, refLower b hf hb]

end AuxNiceness.C3


/- Geometry -/
namespace AuxNiceness.C3
open Finset

theorem digits_short {b x k : ℕ} (hb : 1 < b) (hx : x < b^k) :
    len b x ≤ k := by
  unfold len
  induction k generalizing x with
  | zero =>
    rw [pow_zero] at hx
    simp [show x = 0 by omega]
  | succ k ih =>
    by_cases h : x = 0
    · simp [h]
    rw [Nat.digits_eq_cons_digits_div hb h, List.length_cons]
    apply Nat.succ_le_succ
    apply ih
    rw [Nat.div_lt_iff_lt_mul (by omega), ← pow_succ]
    exact hx

theorem lengths {b n : ℕ} (hb : 8 ≤ b) (hn : n ∈ A b) :
    len b (n^2) + len b (n^3) = b ∧
    2*rootLen b - 3 ≤ len b (n^2) ∧ 3*rootLen b - 3 ≤ len b (n^3) := by
  obtain ⟨hr,hs⟩ := mem_filter.mp (mem_filter.mp hn).1
  have h : n < b ^ rootLen b := by
    rw [show rootLen b = rootBound b 2 3 by unfold rootLen rootBound; omega]
    exact mem_range.mp hr
  have bound : ∀ k : ℕ, 0 < k → len b (n^k) ≤ rootLen b * k := by
    intro k hk
    apply digits_short (by omega)
    rw [pow_mul]
    exact Nat.pow_lt_pow_left h hk.ne'
  have h₂ := bound 2 (by decide)
  have h₃ := bound 3 (by decide)
  unfold rootLen at *
  omega

theorem outer_range (L c : ℕ) (hc : 2*L ≤ c) :
    ((List.range c).filter (fun i => decide (i < L ∨ 2*L ≤ i))) =
      List.range L ++ (List.range (c-2*L)).map (fun i => 2*L+i) := by
  let p := fun i : ℕ => decide (i < L ∨ 2*L ≤ i)
  have h₀ : (List.range L).filter p = List.range L := by
    apply List.filter_eq_self.mpr
    intro a ha
    exact decide_eq_true (Or.inl (List.mem_range.mp ha))
  have h₁ : ((List.range L).map (fun i => L+i)).filter p = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro a ha
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
    have := List.mem_range.mp hi
    simp only [p, decide_eq_true_eq]
    omega
  have h₂ : ∀ k, ((List.range k).map (fun i => 2*L+i)).filter p =
      (List.range k).map (fun i => 2*L+i) := by
    intro k
    apply List.filter_eq_self.mpr
    intro a ha
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
    exact decide_eq_true (Or.inr (by omega))
  change (List.range c).filter p = _
  conv => lhs; rw [← Nat.add_sub_of_le hc, List.range_add, List.filter_append, h₂]
  have he : List.range (2*L) = List.range L ++ (List.range L).map (fun i => L+i) := by
    rw [two_mul, List.range_add]
  rw [he, List.filter_append, h₀, h₁, List.append_nil]

def low (b n : ℕ) := (List.range (rootLen b)).map (dig b (n^3))
def high (b n : ℕ) :=
  ((List.range (len b (n^3)-2*rootLen b)).map (fun i => 2*rootLen b+i)).map (dig b (n^3))

def rest (b n g : ℕ) :=
  (low b n).take (rootLen b-g) ++ (high b n).drop g

def afterSquare (b n g : ℕ) := Nat.digits b (n^2) ++ rest b n g

def guards (b n g v : ℕ) :=
  (Nat.digits b (n^2)).take (rootLen b-(g-v)) ++
  (Nat.digits b (n^2)).drop (rootLen b+(g-v)) ++ rest b n g

def unused (b : ℕ) (l : List ℕ) := range b \ l.toFinset

theorem exterior_split {b n : ℕ} (hb : 18 ≤ b) (hn : n ∈ A b) :
    cubeExterior b n = Nat.digits b (n^2) ++ (low b n ++ high b n) := by
  have h := (lengths (by omega) hn).2.2
  have hc : 2*rootLen b ≤ len b (n^3) := by unfold rootLen at *; omega
  unfold cubeExterior low high
  rw [outer_range _ _ hc, List.map_append]

theorem exterior_lengths {b n g v : ℕ} (hb : 18 ≤ b) (hn : n ∈ A b)
    (hg : g + 3 ≤ rootLen b) :
    (cubeExterior b n).length + rootLen b = b ∧
    (afterSquare b n g).length + (rootLen b + 2*g) = b ∧
    (guards b n g v).length + (rootLen b + 2*g + 2*(g-v)) = b := by
  obtain ⟨he,hs,hc⟩ := lengths (by omega) hn
  rw [exterior_split hb hn]
  simp only [guards, afterSquare, rest, low, high, List.length_append,
    List.length_map, List.length_range, List.length_take, List.length_drop]
  unfold len at *
  omega

theorem exterior_valid {b n : ℕ} (hb : 1 < b) :
    (cubeExterior b n).toFinset ⊆ range b := by
  intro a ha
  apply mem_range.mpr
  rcases List.mem_append.mp (List.mem_toFinset.mp ha) with h | h
  · exact Nat.digits_lt_base hb h
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp h
  exact Nat.mod_lt _ (by omega)

theorem unused_card {b k : ℕ} {l : List ℕ} (hs : l.toFinset ⊆ range b)
    (hd : l.Nodup) (hl : l.length + k = b) : (unused b l).card = k := by
  rw [unused, card_sdiff_of_subset hs, card_range, List.toFinset_card_of_nodup hd]
  omega

theorem leftover_size {b n : ℕ} (hb : 18 ≤ b) (hn : n ∈ A b)
    (hx : (cubeExterior b n).Nodup) :
    (unused b (cubeExterior b n)).card = rootLen b :=
  unused_card (exterior_valid (by omega)) hx
    (exterior_lengths (g:=0) (v:=0) hb hn (by unfold rootLen; omega)).1

end AuxNiceness.C3

/- Words -/
namespace AuxNiceness.C3
open Finset

/-- Sum a test over all ordered words, including leading zeroes. -/
def wordSum (b : ℕ) : ℕ → (List ℕ → ℕ) → ℕ
  | 0, F => F []
  | k+1, F => ∑ a ∈ range b, wordSum b k (fun w => F (a::w))

theorem total_words (b k : ℕ) : wordSum b k (fun _ => 1) = b^k := by
  induction k with
  | zero => simp [wordSum]
  | succ k ih => simp [wordSum, ih, pow_succ, mul_comm]

def test (D : Finset ℕ) (w : List ℕ) : ℕ :=
  if w.Nodup ∧ w.toFinset ⊆ D then 1 else 0

theorem test_cons (D : Finset ℕ) (a : ℕ) (w : List ℕ) :
    test D (a::w) = if a ∈ D then test (D.erase a) w else 0 := by
  have h : w.toFinset ⊆ D.erase a ↔ a ∉ w ∧ w.toFinset ⊆ D := by
    constructor
    · intro hs
      exact ⟨fun ha => (mem_erase.mp (hs (List.mem_toFinset.mpr ha))).1 rfl,
        hs.trans (erase_subset _ _)⟩
    · rintro ⟨ha,hs⟩ x hx
      exact mem_erase.mpr ⟨by rintro rfl; exact ha (List.mem_toFinset.mp hx), hs hx⟩
  by_cases ha : a ∈ D <;>
    simp [test, List.nodup_cons, insert_subset_iff, ha, h, and_left_comm, and_assoc]

theorem zero_words (b k : ℕ) : wordSum b k (fun _ => 0) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [wordSum, ih]

theorem count_words (b k : ℕ) (D : Finset ℕ) (hs : D ⊆ range b) :
    wordSum b k (test D) = D.card.descFactorial k := by
  induction k generalizing D with
  | zero => simp [wordSum, test]
  | succ k ih =>
    rw [wordSum]
    calc
      _ = ∑ a ∈ range b, if a ∈ D then (D.card-1).descFactorial k else 0 := by
        apply sum_congr rfl
        intro a _
        by_cases ha : a ∈ D
        · simp only [test_cons, ha, ↓reduceIte]
          rw [ih _ ((erase_subset a D).trans hs), card_erase_of_mem ha]
        · simp [test_cons, ha, zero_words]
      _ = _ := by
        rw [← sum_filter, show (range b).filter (· ∈ D) = D by
          ext a; simp only [mem_filter]; exact and_iff_right_of_imp (fun h => hs h)]
        rw [sum_const, smul_eq_mul]
        cases D.card with
        | zero => simp [Nat.descFactorial_succ]
        | succ n => rw [Nat.succ_descFactorial_succ, Nat.add_sub_cancel]

theorem test_unused {l w : List ℕ} {b : ℕ} (hl : l.Nodup)
    (hw : w.toFinset ⊆ range b) :
    test (unused b l) w = if (l ++ w).Nodup then 1 else 0 := by
  unfold test
  congr 1
  apply propext
  rw [List.nodup_append, and_iff_right hl]
  refine and_congr_right fun _ => ⟨?_,?_⟩
  · intro hs a ha c hc e
    subst c
    exact (mem_sdiff.mp (hs (List.mem_toFinset.mpr hc))).2 (List.mem_toFinset.mpr ha)
  · intro h a ha
    exact mem_sdiff.mpr ⟨hw ha, fun h' =>
      h a (List.mem_toFinset.mp h') a (List.mem_toFinset.mp ha) rfl⟩
end AuxNiceness.C3

/- Windows -/
namespace AuxNiceness.C3
open Finset

def squareBlock (b n g v : ℕ) :=
  ((Nat.digits b (n^2)).drop (rootLen b-(g-v))).take (2*(g-v))

def cubeBlock (b n g : ℕ) :=
  (low b n).drop (rootLen b-g) ++ (high b n).take g

theorem cube_perm {b n : ℕ} (g : ℕ) (hb : 18 ≤ b) (hn : n ∈ A b) :
    (cubeExterior b n).Perm (afterSquare b n g ++ cubeBlock b n g) := by
  rw [exterior_split hb hn]
  unfold afterSquare rest cubeBlock
  rw [List.append_assoc]
  apply List.Perm.append_left
  let a := low b n
  let c := high b n
  let k := rootLen b-g
  have h := List.perm_append_comm (l₁ := a.drop k ++ c.take g) (l₂ := c.drop g)
  have h' := h.append_left (a.take k)
  rw [List.append_assoc (a.drop k), List.take_append_drop, ← List.append_assoc,
      List.take_append_drop, ← List.append_assoc] at h'
  exact h'

theorem square_perm {b n g : ℕ} (v : ℕ) (hg : g + 3 ≤ rootLen b) :
    (afterSquare b n g).Perm (guards b n g v ++ squareBlock b n g v) := by
  let a := Nat.digits b (n^2)
  let k := rootLen b-(g-v)
  let t := 2*(g-v)
  let r := rest b n g
  have he : k+t = rootLen b+(g-v) := by unfold k t; omega
  have h := List.perm_append_comm (l₁ := (a.drop k).take t)
    (l₂ := (a.drop k).drop t ++ r)
  have h' := h.append_left (a.take k)
  rw [← List.append_assoc ((a.drop k).take t), List.take_append_drop,
    ← List.append_assoc, List.take_append_drop, List.drop_drop, he,
    ← List.append_assoc, ← List.append_assoc] at h'
  exact h'

theorem split_valid {l a c : List ℕ} {b : ℕ} (h : l.Perm (a ++ c))
    (hl : l.toFinset ⊆ range b) :
    a.toFinset ⊆ range b ∧ c.toFinset ⊆ range b := by
  constructor
  · intro x hx
    exact hl (List.mem_toFinset.mpr (h.mem_iff.mpr
      (List.mem_append.mpr (Or.inl (List.mem_toFinset.mp hx)))))
  · intro x hx
    exact hl (List.mem_toFinset.mpr (h.mem_iff.mpr
      (List.mem_append.mpr (Or.inr (List.mem_toFinset.mp hx)))))

theorem window_counts {b n g v : ℕ} (hb : 18 ≤ b) (hn : n ∈ A b)
    (hg : g + 3 ≤ rootLen b) :
    (squareBlock b n g v).length = 2*(g-v) ∧
    (cubeBlock b n g).length = 2*g ∧
    ((guards b n g v).Nodup →
      wordSum b (2*(g-v)) (test (unused b (guards b n g v))) =
        (rootLen b+2*g+2*(g-v)).descFactorial (2*(g-v))) ∧
    ((afterSquare b n g).Nodup →
      wordSum b (2*g) (test (unused b (afterSquare b n g))) =
        (rootLen b+2*g).descFactorial (2*g)) := by
  obtain ⟨h₀,h₁,h₂⟩ := exterior_lengths (v:=v) hb hn hg
  have hc := cube_perm g hb hn
  have hs := square_perm (n:=n) v hg
  have hv := (split_valid hc (exterior_valid (by omega))).1
  have hw := (split_valid hs hv).1
  have lc := hc.length_eq
  have ls := hs.length_eq
  rw [List.length_append] at lc ls
  refine ⟨by omega, by omega, ?_, ?_⟩
  · intro hd
    rw [count_words, unused_card hw hd h₂]
    exact sdiff_subset
  · intro hd
    rw [count_words, unused_card hv hd h₁]
    exact sdiff_subset

end AuxNiceness.C3

/- Mass -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section

def fill (b n k : ℕ) : ℝ := (n.descFactorial k : ℝ) / (b:ℝ)^k

theorem fill_nonneg (b n k : ℕ) : 0 ≤ fill b n k := by unfold fill; positivity

theorem fill_le_one {b n : ℕ} (k : ℕ) (hb : 0 < b) (hn : n ≤ b) : fill b n k ≤ 1 := by
  unfold fill
  rw [div_le_iff₀ (by positivity), one_mul]
  exact_mod_cast (Nat.descFactorial_le_pow n k).trans (Nat.pow_le_pow_left hn k)

theorem join_desc {n i j : ℕ} (h : i+j ≤ n) :
    n.descFactorial i * (n-i).descFactorial j = n.descFactorial (i+j) := by
  apply Nat.eq_of_mul_eq_mul_left (Nat.factorial_pos (n-(i+j)))
  rw [Nat.factorial_mul_descFactorial h, Nat.sub_add_eq,
    mul_comm (n.descFactorial i), ← mul_assoc,
    Nat.factorial_mul_descFactorial (by omega : j ≤ n-i),
    Nat.factorial_mul_descFactorial (by omega : i ≤ n)]

theorem join_fill {n i j : ℕ} (b : ℕ) (h : i+j ≤ n) :
    fill b n i * fill b (n-i) j = fill b n (i+j) := by
  unfold fill
  rw [div_mul_div_comm, ← Nat.cast_mul, join_desc h, pow_add]

theorem exterior_eq (b : ℕ) : exteriorMass b = fill b b (b-rootLen b) := by
  have h := Nat.factorial_mul_descFactorial (Nat.sub_le b (rootLen b))
  rw [Nat.sub_sub_self (by unfold rootLen; omega : rootLen b ≤ b)] at h
  have hf := Nat.factorial_pos (rootLen b)
  unfold exteriorMass fill
  rw [← h, Nat.cast_mul, mul_div_mul_left _ _ (by positivity)]

theorem telescope {b l c s : ℕ} (h : l+c+s ≤ b) :
    fill b b (b-(l+c+s)) * fill b (l+c+s) s * fill b (l+c) c =
      fill b b (b-l) := by
  have h₁ := join_fill (n:=b) (i:=b-(l+c+s)) (j:=s) b (by omega)
  rw [Nat.sub_sub_self h, show b-(l+c+s)+s = b-(l+c) by omega] at h₁
  have h₂ := join_fill (n:=b) (i:=b-(l+c)) (j:=c) b (by omega)
  rw [Nat.sub_sub_self (by omega : l+c ≤ b), show b-(l+c)+c = b-l by omega] at h₂
  rw [h₁,h₂]

theorem exterior_lower {b : ℕ} (hb : 2 ≤ b) : exp (-(b:ℝ)) ≤ exteriorMass b := by
  have hl : rootLen b ≤ b := by unfold rootLen; omega
  have hm : middleMass b ≤ 1 := by
    unfold middleMass
    apply pow_le_one₀ (by positivity)
    rw [div_le_iff₀ (by positivity), one_mul]
    exact_mod_cast hl
  have he : 0 ≤ exteriorMass b := by rw [exterior_eq]; exact fill_nonneg _ _ _
  calc
    _ ≤ exp ((rootLen b:ℝ)-b) := exp_le_exp.mpr (by linarith [Nat.cast_nonneg (α:=ℝ) (rootLen b)])
    _ ≤ benchmark b := benchmark_lower b hb
    _ ≤ _ := by rw [← factorization]; exact mul_le_of_le_one_right he hm


def inclusion (b n u : ℕ) : ℝ := (n.descFactorial u : ℝ) / b.descFactorial u

theorem inclusion_step (b : ℕ) {n u k : ℕ} (h : k+u ≤ n) :
    inclusion b n u * fill b (n-u) k = fill b n k * inclusion b (n-k) u := by
  have he := join_desc (n:=n) (i:=u) (j:=k) (by omega)
  rw [add_comm u k, ← join_desc h] at he
  unfold inclusion fill
  rw [div_mul_div_comm, div_mul_div_comm, ← Nat.cast_mul, ← Nat.cast_mul, he, mul_comm ((b:ℝ)^k)]

theorem exclusion_telescope (b : ℕ) {l c s u : ℕ} (hu : u ≤ l) :
    inclusion b (l+c+s) u * fill b (l+c+s-u) s * fill b (l+c-u) c =
      fill b (l+c+s) s * fill b (l+c) c * inclusion b l u := by
  rw [inclusion_step b (by omega : s+u ≤ l+c+s), Nat.add_sub_cancel, mul_assoc,
    inclusion_step b (by omega : c+u ≤ l+c), Nat.add_sub_cancel, mul_assoc]

end
end AuxNiceness.C3

/- Projection -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section

/-- The projected value at fixed guards. R is the real correction from
the nonconstant frequencies. Truncate before applying the comparison. -/
def projected (p Λ R : ℝ) := if p*Λ ≤ 1 then p*(1+R) else 0

theorem projected_bounds {p Λ R : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hr : |R| ≤ Λ) :
    p - p*Λ ≤ projected p Λ R ∧ |projected p Λ R| ≤ 2 := by
  obtain ⟨h₁,h₂⟩ := abs_le.mp hr
  unfold projected
  split
  · constructor
    · nlinarith [mul_le_mul_of_nonneg_left h₁ hp]
    · rw [abs_le]
      constructor <;> nlinarith [mul_le_mul_of_nonneg_left h₁ hp, mul_le_mul_of_nonneg_left h₂ hp]
  · rw [abs_zero]
    constructor <;> linarith

theorem projection_sum {p : ℝ} {J : Finset ℕ} {Λ R : ℕ → ℝ}
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hr : ∀ n ∈ J, |R n| ≤ Λ n)
    (hm : ∑ n ∈ J, Λ n ≤ (J.card:ℝ)/16) :
    (15/16:ℝ)*p*J.card ≤ ∑ n ∈ J, projected p (Λ n) (R n) := by
  apply le_trans _ (sum_le_sum (s:=J) (f:=fun n => p-p*Λ n)
    (fun n hn => (projected_bounds hp hp' (hr n hn)).1))
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, ← mul_sum]
  linarith [mul_le_mul_of_nonneg_left hm hp]

theorem small_error {b : ℕ} (hb : 18 ≤ b) {C : ℝ} (hC : C ≤ b) :
    C * exp (-7*(b:ℝ)) ≤ exteriorMass b / 16 := by
  have hb' : (18:ℝ) ≤ b := by exact_mod_cast hb
  have h : 16*C ≤ exp (6*(b:ℝ)) := by
    have h₀ := add_one_le_exp (3*(b:ℝ))
    rw [show 6*(b:ℝ) = 3*b+3*b by ring, exp_add]
    nlinarith
  apply le_trans _ (div_le_div_of_nonneg_right (exterior_lower (by omega : 2 ≤ b)) (by norm_num : (0:ℝ) ≤ 16))
  rw [le_div_iff₀ (by norm_num : (0:ℝ) < 16), mul_right_comm, mul_comm C]
  apply le_trans (mul_le_mul_of_nonneg_right h (exp_pos _).le)
  rw [← exp_add, show 6*(b:ℝ)+ -7*b = -b by ring]

theorem combine_counts {M j s c N J Y X Z E D : ℝ}
    (ht : j*s*c = M) (hm : 0 ≤ M) (hn : 0 ≤ N)
    (hs : 0 ≤ s) (hc : 0 ≤ c) (hc' : c ≤ 1)
    (hj : (15/16)*j*N ≤ J) (hz : (15/16)*s*J ≤ Z)
    (hy : Z-E ≤ Y) (hx : c*Y-E ≤ X)
    (he : E ≤ M*N/16) (hd : D ≤ X/8) :
    M*N/2 ≤ X-D := by
  have h₁ := mul_le_mul_of_nonneg_left hj hs
  have h₂ : (225/256)*j*s*N - M*N/16 ≤ Y := by linarith
  have h₃ := mul_le_mul_of_nonneg_left h₂ hc
  have h₄ := mul_le_of_le_one_right (mul_nonneg hm hn) hc'
  have h₅ := congrArg (fun t => t*N) ht
  linarith [mul_nonneg hm hn]

end
end AuxNiceness.C3

/- Exterior -/
namespace AuxNiceness.C3
open Finset Real
open scoped Classical
noncomputable section

def Jset (b g v : ℕ) := (A b).filter fun n => (guards b n g v).Nodup
def X₁set (b g : ℕ) := (A b).filter fun n => (afterSquare b n g).Nodup
def Xset (b : ℕ) := (A b).filter fun n => (cubeExterior b n).Nodup

def initial (b g v : ℕ) := fill b b (b-(rootLen b + 2*g + 2*(g-v)))
def squareP (b g v : ℕ) := fill b (rootLen b + 2*g + 2*(g-v)) (2*(g-v))
def cubeP (b g : ℕ) := fill b (rootLen b+2*g) (2*g)
def err (b : ℕ) : ℝ := (b:ℝ) * exp (-7*(b:ℝ)) * (A b).card

theorem stage_identity {b g v : ℕ} (hg : g+3 ≤ rootLen b) :
    initial b g v * squareP b g v * cubeP b g = exteriorMass b := by
  rw [exterior_eq]
  exact telescope (by unfold rootLen at *; omega : rootLen b + 2*g + 2*(g-v) ≤ b)

theorem stage_limits {b g v : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) :
    squareP b g v ≤ 1 ∧ cubeP b g ≤ 1 := by
  constructor <;> apply fill_le_one _ (by omega) <;> unfold rootLen at * <;> omega

theorem counts_nested {b g v : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) :
    Xset b ⊆ X₁set b g ∧ X₁set b g ⊆ Jset b g v := by
  constructor
  · intro n hn
    obtain ⟨ha,hx⟩ := mem_filter.mp hn
    exact mem_filter.mpr ⟨ha,(List.nodup_append.mp ((cube_perm g hb ha).nodup_iff.mp hx)).1⟩
  · intro n hn
    obtain ⟨ha,hx⟩ := mem_filter.mp hn
    exact mem_filter.mpr ⟨ha,(List.nodup_append.mp ((square_perm v hg).nodup_iff.mp hx)).1⟩

/-- Finite, unnormalized comparison estimates required from Sections 4–7. -/
structure Comparisons (b g v : ℕ) (Λ R : ℕ → ℝ) : Prop where
  width : g+3 ≤ rootLen b
  opening : 15/16 * initial b g v * (A b).card ≤ ((Jset b g v).card:ℝ)
  correction : ∀ n ∈ Jset b g v, |R n| ≤ Λ n
  average : (∑ n ∈ Jset b g v, Λ n) ≤ ((Jset b g v).card:ℝ)/16
  square : (∑ n ∈ Jset b g v, projected (squareP b g v) (Λ n) (R n)) - err b ≤
    ((X₁set b g).card:ℝ)
  cube : cubeP b g * (X₁set b g).card - err b ≤ ((Xset b).card:ℝ)

theorem comparison_lower {b g v : ℕ} {Λ R : ℕ → ℝ}
    (hb : 18 ≤ b) (h : Comparisons b g v Λ R) {D : ℝ}
    (hd : D ≤ (Xset b).card / (8:ℝ)) :
    exteriorMass b * (A b).card / 2 ≤ ((Xset b).card:ℝ) - D := by
  obtain ⟨hs,hc⟩ := stage_limits (v:=v) hb h.width
  have hz := projection_sum (fill_nonneg _ _ _) hs h.correction h.average
  have hm : 0 ≤ exteriorMass b := by rw [exterior_eq]; exact fill_nonneg _ _ _
  apply combine_counts (stage_identity h.width) hm (by positivity)
    (fill_nonneg _ _ _) (fill_nonneg _ _ _) hc h.opening hz h.square h.cube _ hd
  unfold err
  rw [mul_div_right_comm]
  exact mul_le_mul_of_nonneg_right (small_error hb le_rfl) (by positivity)

theorem exterior_count {b g v : ℕ} {Λ R : ℕ → ℝ}
    (hb : 18 ≤ b) (h : Comparisons b g v Λ R) :
    exteriorMass b * (A b).card / 2 ≤ ((Xset b).card:ℝ) := by
  simpa using comparison_lower hb h (D:=0) (by positivity)

theorem typical_count {b g v : ℕ} {Λ R : ℕ → ℝ} (T : ℕ → Prop)
    (hb : 18 ≤ b) (h : Comparisons b g v Λ R)
    (bad : (((Xset b).filter (fun n => ¬ T n)).card:ℝ) ≤ (Xset b).card / (8:ℝ)) :
    exteriorMass b * (A b).card / 2 ≤ ((good b T).card:ℝ) := by
  have he := card_filter_add_card_filter_not (s:=Xset b) T
  have he' : ((good b T).card:ℝ) + ((Xset b).filter (fun n => ¬ T n)).card =
      ((Xset b).card:ℝ) := by
    exact_mod_cast (show (good b T).card + ((Xset b).filter (fun n => ¬ T n)).card =
      (Xset b).card by simpa only [Xset, filter_filter, good] using he)
  linarith only [comparison_lower hb h bad, he']
end
end AuxNiceness.C3

/- TwoSided -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section

/-- Pointwise loss of the truncated projection. The discarded part is
also covered when the reference coefficient exceeds the cutoff. -/
theorem projection_deviation {p Λ R : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hr : |R| ≤ Λ) : |projected p Λ R - p| ≤ p*Λ := by
  rw [abs_le]
  refine ⟨by linarith [(projected_bounds hp hp' hr).1], ?_⟩
  unfold projected
  split
  · linarith [mul_le_mul_of_nonneg_left (abs_le.mp hr).2 hp]
  · linarith

theorem sum_deviation {p : ℝ} {J : Finset ℕ} {Λ R : ℕ → ℝ}
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hr : ∀ n ∈ J, |R n| ≤ Λ n) :
    |(∑ n ∈ J, projected p (Λ n) (R n)) - p*J.card| ≤ p * ∑ n ∈ J, Λ n := by
  rw [mul_comm p (J.card:ℝ), ← nsmul_eq_mul, ← sum_const, ← sum_sub_distrib, mul_sum]
  exact (abs_sum_le_sum_abs _ _).trans
    (sum_le_sum (fun n hn => projection_deviation hp hp' (hr n hn)))

theorem discarded_bound {p : ℝ} {J : Finset ℕ} {Λ : ℕ → ℝ}
    (hp : 0 ≤ p) (hΛ : ∀ n ∈ J, 0 ≤ Λ n) :
    ((J.filter (fun n => 1 < p*Λ n)).card:ℝ) ≤ p * ∑ n ∈ J, Λ n := by
  rw [mul_sum]
  calc
    _ = ∑ n ∈ J, if 1 < p*Λ n then (1:ℝ) else 0 := by rw [← sum_filter]; simp
    _ ≤ _ := by
      apply sum_le_sum
      intro n hn
      split
      · exact le_of_lt (by assumption)
      · exact mul_nonneg hp (hΛ n hn)

theorem propagate_error {x y z a e d : ℝ} (ha : 0 ≤ a)
    (hx : |x - a*y| ≤ e) (hy : |y - z| ≤ d) :
    |x - a*z| ≤ e + a*d := by
  rw [show x-a*z = (x-a*y)+a*(y-z) by ring]
  apply le_trans (abs_add_le _ _)
  rw [abs_mul, abs_of_nonneg ha]
  exact add_le_add hx (mul_le_mul_of_nonneg_left hy ha)

theorem square_deviation {b g v : ℕ} {Λ R : ℕ → ℝ} {E : ℝ}
    (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    (hr : ∀ n ∈ Jset b g v, |R n| ≤ Λ n)
    (hs : |((X₁set b g).card:ℝ) -
      ∑ n ∈ Jset b g v, projected (squareP b g v) (Λ n) (R n)| ≤
      E + ((Jset b g v).filter (fun n => 1 < squareP b g v * Λ n)).card) :
    |((X₁set b g).card:ℝ) - squareP b g v * (Jset b g v).card| ≤
      E + 2*squareP b g v * ∑ n ∈ Jset b g v, Λ n := by
  have hp : 0 ≤ squareP b g v := fill_nonneg _ _ _
  have h₁ := sum_deviation hp (stage_limits hb hg).1 hr
  have h₂ := discarded_bound (J:=Jset b g v) (Λ:=Λ) hp
    (fun n hn => (abs_nonneg _).trans (hr n hn))
  apply le_trans (abs_sub_le _ (∑ n ∈ Jset b g v, projected (squareP b g v) (Λ n) (R n)) _)
  linarith only [h₁,h₂,hs]


theorem relative_algebra {N J M j s c E ε δ : ℝ}
    (h : j*s*c = M) 
    (hs : 0 ≤ s) (hc : 0 ≤ c) (hc' : c ≤ 1) (he : 0 ≤ E)
    (hd : 0 ≤ δ) (hJ : |J-j*N| ≤ ε*j*N) :
    E + c*(E + 2*s*(δ*J) + s*(ε*j*N)) ≤
      2*E + (ε+2*δ*(1+ε))*M*N := by
  have h₀ : J ≤ (1+ε)*j*N := by linarith [(abs_le.mp hJ).2]
  have h₁ := mul_le_mul_of_nonneg_left h₀ (show 0 ≤ 2*c*s*δ by positivity)
  rw [← h]
  linarith only [h₁, mul_le_of_le_one_left he hc']

/-- Quantitative unnormalized version of Section 8 (1). The opening
relative error is ε, the mean coefficient bound is δ, and the two
absolute comparison errors are at most E each. -/
theorem exterior_deviation {b g v : ℕ} {Λ R : ℕ → ℝ} {E ε δ : ℝ}
    (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (he : 0 ≤ E) (hd : 0 ≤ δ)
    (hj : |((Jset b g v).card:ℝ) - initial b g v * (A b).card| ≤
      ε*initial b g v*(A b).card)
    (hr : ∀ n ∈ Jset b g v, |R n| ≤ Λ n)
    (hm : ∑ n ∈ Jset b g v, Λ n ≤ δ*(Jset b g v).card)
    (hs : |((X₁set b g).card:ℝ) -
      ∑ n ∈ Jset b g v, projected (squareP b g v) (Λ n) (R n)| ≤
      E + ((Jset b g v).filter (fun n => 1 < squareP b g v * Λ n)).card)
    (hc : |((Xset b).card:ℝ) - cubeP b g * (X₁set b g).card| ≤ E) :
    |((Xset b).card:ℝ) - exteriorMass b * (A b).card| ≤
      2*E + (ε+2*δ*(1+ε))*exteriorMass b*(A b).card := by
  have hp : 0 ≤ squareP b g v := fill_nonneg _ _ _
  have hq : 0 ≤ cubeP b g := fill_nonneg _ _ _

  have a := (square_deviation hb hg hr hs).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left hm (by positivity)))
  have z := propagate_error hq hc (propagate_error hp a hj)
  rw [show cubeP b g * (squareP b g v * (initial b g v * (A b).card)) =
      exteriorMass b * (A b).card by rw [← stage_identity (v:=v) hg]; ring] at z
  exact z.trans (relative_algebra (stage_identity hg)
    hp hq (stage_limits (v:=v) hb hg).2 he hd hj)

end
end AuxNiceness.C3

/- Inclusion -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem avoided_fill {b m u : ℕ} (h : m+u ≤ b) :
    fill b (b-u) m = fill b b m * inclusion b (b-m) u := by
  have ht := inclusion_step b h
  have h₀ : inclusion b b u = 1 := by
    unfold inclusion
    exact div_self (by exact_mod_cast (Nat.descFactorial_pos.mpr (by omega : u ≤ b)).ne')
  rw [h₀, one_mul] at ht
  exact ht

def avoiding (b : ℕ) (S : Finset ℕ) (w : ℕ → List ℕ) (U : Finset ℕ) :=
  S.filter fun n => U ⊆ unused b (w n)

theorem inclusion_nonneg (b n u : ℕ) : 0 ≤ inclusion b n u := by
  unfold inclusion
  positivity

/-- Transfer an unnormalized avoidance upper bound to an inclusion
inequality, without dividing by the number of successful roots. -/
theorem inclusion_from_counts {b m : ℕ} (S : Finset ℕ) (w : ℕ → List ℕ)
    (U : Finset ℕ) {C N : ℝ} (h : m+U.card ≤ b) (hc : 0 ≤ C)
    (lower : fill b b m * N / 2 ≤ (S.card:ℝ))
    (upper : ((avoiding b S w U).card:ℝ) ≤ C * fill b (b-U.card) m * N) :
    ((avoiding b S w U).card:ℝ) ≤ 2*C*inclusion b (b-m) U.card*S.card := by
  rw [avoided_fill h] at upper
  apply upper.trans
  have hi := inclusion_nonneg b (b-m) U.card
  have := mul_le_mul_of_nonneg_left lower
    (show 0 ≤ 2*C*inclusion b (b-m) U.card by positivity)
  linarith only [this]

theorem guard_inclusion {b g v : ℕ} (U : Finset ℕ) {C : ℝ}
    (hg : g+3 ≤ rootLen b) (hu : U.card ≤ rootLen b+2*g+2*(g-v)) (hc : 0 ≤ C)
    (lower : initial b g v * (A b).card / 2 ≤ ((Jset b g v).card:ℝ))
    (upper : ((avoiding b (Jset b g v) (fun n => guards b n g v) U).card:ℝ) ≤
      C * fill b (b-U.card) (b-(rootLen b+2*g+2*(g-v))) * (A b).card) :
    ((avoiding b (Jset b g v) (fun n => guards b n g v) U).card:ℝ) ≤
      2*C*inclusion b (rootLen b+2*g+2*(g-v)) U.card*(Jset b g v).card := by
  have hd : rootLen b+2*g+2*(g-v) ≤ b := by unfold rootLen at *; omega
  have ht := inclusion_from_counts _ _ U (m:=b-(rootLen b+2*g+2*(g-v)))
    (by omega) hc lower upper
  rw [Nat.sub_sub_self hd] at ht
  exact ht

theorem final_inclusion {b g v : ℕ} {Λ R : ℕ → ℝ} (U : Finset ℕ) {C : ℝ}
    (hb : 18 ≤ b) (h : Comparisons b g v Λ R) (hu : U.card ≤ rootLen b) (hc : 0 ≤ C)
    (upper : ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
      C * fill b (b-U.card) (b-rootLen b) * (A b).card) :
    ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
      2*C*inclusion b (rootLen b) U.card*(Xset b).card := by
  have hl := exterior_count hb h
  rw [exterior_eq] at hl
  have hd : rootLen b ≤ b := by unfold rootLen; omega
  have ht := inclusion_from_counts _ _ U (m:=b-rootLen b) (by omega) hc hl upper
  rw [Nat.sub_sub_self hd] at ht
  exact ht
end
end AuxNiceness.C3

/- Moment -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section

theorem inclusion_power {b l : ℕ} (hl : l ≤ b) (k : ℕ) :
    inclusion b l k ≤ ((l:ℝ)/b)^k := by
  by_cases hk : k ≤ l
  · induction k with
    | zero => simp [inclusion]
    | succ k ih =>
      have hb : 0 < b := by omega
      have h₀ : (0:ℝ) < b := by positivity
      have h₁ : (0:ℝ) < ((b-k:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < b-k)
      have h₂ : ((l-k:ℕ):ℝ) / (b-k:ℕ) ≤ (l:ℝ)/b := by
        rw [div_le_div_iff₀ h₁ h₀, Nat.cast_sub (by omega : k ≤ l),
          Nat.cast_sub (by omega : k ≤ b)]
        have h' : (l:ℝ) ≤ b := by exact_mod_cast hl
        nlinarith [mul_le_mul_of_nonneg_left h' (Nat.cast_nonneg (α:=ℝ) k)]
      rw [pow_succ']
      unfold inclusion at *
      rw [Nat.descFactorial_succ, Nat.descFactorial_succ, Nat.cast_mul, Nat.cast_mul,
        ← div_mul_div_comm]
      exact mul_le_mul h₂ (ih (by omega)) (by positivity) (by positivity)
  · have hz : l.descFactorial k = 0 := Nat.eq_zero_of_not_pos
      (fun h => hk (Nat.descFactorial_pos.mp h))
    rw [inclusion, hz, Nat.cast_zero, zero_div]
    positivity

theorem alphabet_expand (b : ℕ) (S : Finset ℕ) (w : ℕ → List ℕ) (f : ℕ → ℝ) :
    (∑ n ∈ S, ∏ d ∈ unused b (w n), (1+f d)) =
    ∑ U ∈ (range b).powerset, ((avoiding b S w U).card:ℝ) * ∏ d ∈ U, f d := by
  calc
    _ = ∑ n ∈ S, ∑ U ∈ (range b).powerset,
          if U ⊆ unused b (w n) then ∏ d ∈ U, f d else 0 := by
      apply sum_congr rfl
      intro n _
      rw [prod_one_add, ← sum_filter]
      have he : ((range b).powerset.filter (fun U => U ⊆ unused b (w n))) =
          (unused b (w n)).powerset := by
        ext U
        simp only [mem_filter, mem_powerset]
        exact and_iff_right_of_imp (fun h => h.trans sdiff_subset)
      rw [he]
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro U _
      rw [← sum_filter, sum_const, nsmul_eq_mul]
      rfl

/-- Inflate each factor by 2 in the tail. Every term of degree > K
gains at least 2^K. No counting of binomial layers is required. -/
theorem alphabet_product {b l K : ℕ} {S : Finset ℕ} {w : ℕ → List ℕ}
    {C : ℝ} (hc : 0 ≤ C) (hl : l ≤ b)
    (h : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b S w U).card:ℝ) ≤ C*inclusion b l U.card*S.card)
    (f : ℕ → ℝ) (hf : ∀ d ∈ range b, 0 ≤ f d) :
    (∑ n ∈ S, ∏ d ∈ unused b (w n), (1+f d)) ≤
    (S.card:ℝ) * (C * (∏ d ∈ range b, (1+((l:ℝ)/b)*f d)) +
      (∏ d ∈ range b, (1+2*f d)) / 2^K) := by
  rw [alphabet_expand, prod_one_add, prod_one_add, mul_sum, div_eq_mul_inv _ ((2:ℝ)^K), sum_mul, ← sum_add_distrib, mul_sum]
  apply sum_le_sum
  intro U hu
  have hs := mem_powerset.mp hu
  have hp : 0 ≤ ∏ d ∈ U, f d := prod_nonneg (fun d hd => hf d (hs hd))
  rw [prod_mul_distrib, prod_mul_distrib, prod_const, prod_const]
  by_cases hk : U.card ≤ K
  · have h₁ := (h U hs hk).trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (inclusion_power hl _) hc) (Nat.cast_nonneg _))
    apply (mul_le_mul_of_nonneg_right h₁ hp).trans
    rw [mul_add]
    apply le_add_of_le_of_nonneg _ (by positivity)
    exact le_of_eq (by ring)
  · have h₁ : ((avoiding b S w U).card:ℝ) ≤ S.card := by
      exact_mod_cast card_filter_le S (fun n => U ⊆ unused b (w n))
    apply (mul_le_mul_of_nonneg_right h₁ hp).trans
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply le_add_of_nonneg_of_le (by positivity)
    rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) (by omega)) hp
end
end AuxNiceness.C3

/- Tail -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section

theorem product_exp (s : Finset ℕ) (f : ℕ → ℝ) (hf : ∀ i ∈ s, 0 ≤ f i) :
    (∏ i ∈ s, (1+f i)) ≤ exp (∑ i ∈ s, f i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [prod_insert ha, sum_insert ha, exp_add]
    have hu := ih (fun i hi => hf i (mem_insert_of_mem hi))
    apply le_trans (mul_le_mul_of_nonneg_left hu (add_nonneg zero_le_one (hf a (mem_insert_self _ _))))
    rw [add_comm 1]
    exact mul_le_mul_of_nonneg_right (add_one_le_exp _) (exp_pos _).le

theorem exponential_moment {b l K : ℕ} {S : Finset ℕ} {w : ℕ → List ℕ}
    {C r : ℝ} (hc : 0 ≤ C) (hb : 0 < b) (hl : l ≤ b)
    (h : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b S w U).card:ℝ) ≤ C*inclusion b l U.card*S.card)
    (x : ℕ → ℝ) (hx : ∀ d ∈ range b, 0 ≤ x d ∧ x d ≤ r) (hr : r ≤ 1) :
    (∑ n ∈ S, exp (∑ d ∈ unused b (w n), x d)) ≤
    (S.card:ℝ) * (C * exp (((l:ℝ)/b)*(∑ d ∈ range b, x d) + l*r^2) +
      exp (4*r*b) / 2^K) := by
  let f := fun i => exp (x i)-1
  have hf : ∀ i ∈ range b, 0 ≤ f i := by
    intro i hi
    exact sub_nonneg.mpr (one_le_exp (hx i hi).1)
  have hu : ∀ i ∈ range b, f i ≤ x i+r^2 ∧ 2*f i ≤ 4*r := by
    intro i hi
    obtain ⟨h₁,h₂⟩ := hx i hi
    have ha : |x i| ≤ 1 := by rw [abs_of_nonneg h₁]; exact h₂.trans hr
    have h₃ := (abs_le.mp (abs_exp_sub_one_sub_id_le ha)).2
    have h₄ := (abs_le.mp (abs_exp_sub_one_le ha)).2
    rw [abs_of_nonneg h₁] at h₄
    unfold f
    constructor <;> nlinarith
  have h₁ := alphabet_product hc hl h f hf
  simp only [f, show ∀ a : ℝ, 1+(a-1) = a by intro a; ring, ← exp_sum] at h₁
  apply h₁.trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply add_le_add
  · apply mul_le_mul_of_nonneg_left _ hc
    apply (product_exp (range b) (fun i => ((l:ℝ)/b)*f i)
      (fun i hi => mul_nonneg (by positivity) (hf i hi))).trans
    apply exp_le_exp.mpr
    rw [← mul_sum]
    apply (mul_le_mul_of_nonneg_left (sum_le_sum (s:=range b)
      (fun i hi => (hu i hi).1)) (by positivity : 0 ≤ (l:ℝ)/b)).trans
    rw [sum_add_distrib, sum_const, nsmul_eq_mul, card_range]
    exact le_of_eq (by field_simp)
  · apply div_le_div_of_nonneg_right _ (by positivity)
    apply (product_exp (range b) (fun i => 2*f i)
      (fun i hi => mul_nonneg (by norm_num) (hf i hi))).trans
    apply exp_le_exp.mpr
    apply (sum_le_sum (s:=range b) (fun i hi => (hu i hi).2)).trans
    rw [sum_const, nsmul_eq_mul, card_range, mul_comm]

theorem exp_tail (s : Finset ℕ) (z : ℕ → ℝ) (t : ℝ) :
    ((s.filter (fun n => t ≤ z n)).card:ℝ) * exp t ≤ ∑ n ∈ s, exp (z n) := by
  rw [← nsmul_eq_mul, ← sum_const]
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg (filter_subset (fun n => t ≤ z n) s)
    (fun n _ _ => (exp_pos (z n)).le))
  exact sum_le_sum (fun n hn => exp_le_exp.mpr (mem_filter.mp hn).2)
end
end AuxNiceness.C3

/- Grid -/
namespace AuxNiceness.C3
open Finset Real
open scoped Classical
noncomputable section

def typical (b : ℕ) (I : Finset ℕ) (x : ℕ → ℕ → ℝ) (t : ℝ) (n : ℕ) : Prop :=
  ∀ i ∈ I, (∑ d ∈ unused b (cubeExterior b n), x i d) <
    ((rootLen b:ℝ)/b)*(∑ d ∈ range b, x i d) + t

theorem finite_union (s I : Finset ℕ) (P : ℕ → ℕ → Prop) {M : ℝ}
    (h : ∀ i ∈ I, ((s.filter (P i)).card:ℝ) ≤ M) :
    ((s.filter (fun n => ∃ i ∈ I, P i n)).card:ℝ) ≤ I.card*M := by
  have hs : s.filter (fun n => ∃ i ∈ I, P i n) ⊆ I.biUnion (fun i => s.filter (P i)) := by
    intro n hn
    obtain ⟨ha,i,hi,hp⟩ := mem_filter.mp hn
    exact mem_biUnion.mpr ⟨i,hi,mem_filter.mpr ⟨ha,hp⟩⟩
  calc
    _ ≤ ∑ i ∈ I, ((s.filter (P i)).card:ℝ) := by
      exact_mod_cast (card_le_card hs).trans card_biUnion_le
    _ ≤ ∑ _i ∈ I, M := sum_le_sum h
    _ = _ := by rw [sum_const,nsmul_eq_mul]

theorem single_tail {b l K : ℕ} {S : Finset ℕ} {w : ℕ → List ℕ}
    {C r : ℝ} (hc : 0 ≤ C) (hb : 0 < b) (hl : l ≤ b)
    (h : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b S w U).card:ℝ) ≤ C*inclusion b l U.card*S.card)
    (x : ℕ → ℝ) (hx : ∀ d ∈ range b, 0 ≤ x d ∧ x d ≤ r) (hr : r ≤ 1) (t : ℝ) :
    ((S.filter (fun n => ((l:ℝ)/b)*(∑ d ∈ range b, x d) + t ≤
      ∑ d ∈ unused b (w n), x d)).card:ℝ) ≤
      (S.card:ℝ) * (C*exp (l*r^2-t) + exp (4*r*b-t)/2^K) := by
  let a := ((l:ℝ)/b)*(∑ d ∈ range b, x d)
  have ha : 0 ≤ a := mul_nonneg (by positivity) (sum_nonneg (fun d hd => (hx d hd).1))
  have ht := exp_tail S (fun n => ∑ d ∈ unused b (w n), x d) (a+t)
  apply (mul_le_mul_iff_left₀ (exp_pos (a+t))).mp
  apply (ht.trans (exponential_moment hc hb hl h x hx hr)).trans
  rw [mul_assoc (S.card:ℝ), add_mul, mul_assoc C, ← exp_add, div_mul_eq_mul_div _ _ (exp (a+t)), ← exp_add]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply add_le_add
  · exact le_of_eq (by unfold a; ring_nf)
  · apply div_le_div_of_nonneg_right _ (by positivity)
    apply exp_le_exp.mpr
    linarith

theorem grid_exterior {b g v K : ℕ} {Λ R : ℕ → ℝ} {C r t : ℝ}
    (hb : 18 ≤ b) (h : Comparisons b g v Λ R) (hk : K ≤ rootLen b) (hc : 0 ≤ C)
    (upper : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
        C * fill b (b-U.card) (b-rootLen b) * (A b).card)
    (I : Finset ℕ) (x : ℕ → ℕ → ℝ)
    (hx : ∀ i ∈ I, ∀ d ∈ range b, 0 ≤ x i d ∧ x i d ≤ r) (hr : r ≤ 1)
    (budget : I.card * (2*C*exp (rootLen b*r^2-t) + exp (4*r*b-t)/2^K) ≤ (1:ℝ)/8) :
    exteriorMass b * (A b).card / 2 ≤ ((good b (typical b I x t)).card:ℝ) := by
  have hu : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
        2*C*inclusion b (rootLen b) U.card*(Xset b).card :=
    fun U hs hl => final_inclusion U hb h (hl.trans hk) hc (upper U hs hl)
  apply typical_count _ hb h
  let P := fun i n => ((rootLen b:ℝ)/b)*(∑ d ∈ range b, x i d) + t ≤
      ∑ d ∈ unused b (cubeExterior b n), x i d
  have h₀ := finite_union (Xset b) I P (fun i hi =>
    single_tail (by positivity : 0 ≤ 2*C) (by omega : 0 < b)
      (by unfold rootLen; omega : rootLen b ≤ b) hu (x i) (hx i hi) hr t)
  have he : (fun n => ¬ typical b I x t n) = (fun n => ∃ i ∈ I, P i n) := by
    funext n
    unfold typical P
    push Not
    rfl
  have hf : (Xset b).filter (fun n => ¬ typical b I x t n) = (Xset b).filter (fun n => ∃ i ∈ I, P i n) := by
    ext n
    simp only [mem_filter, congrFun he n]
  rw [hf]
  apply h₀.trans
  linarith only [mul_le_mul_of_nonneg_left budget (Nat.cast_nonneg (α:=ℝ) (Xset b).card)]
end
end AuxNiceness.C3

/- Finish -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section

/-- Relate the nonnegative tests in the concentration lemma to
centered real or imaginary digit tests. -/
theorem centered_test {b n : ℕ} (hb : 18 ≤ b) (hn : n ∈ Xset b)
    (f : ℕ → ℝ) (a : ℝ) :
    (∑ d ∈ unused b (cubeExterior b n), a*(1+f d)) -
      ((rootLen b:ℝ)/b)*(∑ d ∈ range b, a*(1+f d)) =
    a*((∑ d ∈ unused b (cubeExterior b n), f d) -
      ((rootLen b:ℝ)/b)*(∑ d ∈ range b, f d)) := by
  obtain ⟨ha,hx⟩ := mem_filter.mp hn
  simp only [← mul_sum, sum_add_distrib, sum_const, nsmul_eq_mul, mul_one,
    card_range, leftover_size hb ha hx]
  field_simp
  ring

structure ExteriorData (b : ℕ) where
  g : ℕ
  v : ℕ
  K : ℕ
  Λ : ℕ → ℝ
  R : ℕ → ℝ
  C : ℝ
  r : ℝ
  t : ℝ
  I : Finset ℕ
  x : ℕ → ℕ → ℝ
  comparisons : Comparisons b g v Λ R
  cutoff : K ≤ rootLen b
  nonneg : 0 ≤ C
  upper : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
        C * fill b (b-U.card) (b-rootLen b) * (A b).card
  tests : ∀ i ∈ I, ∀ d ∈ range b, 0 ≤ x i d ∧ x i d ≤ r
  small : r ≤ 1
  budget : I.card * (2*C*exp (rootLen b*r^2-t) + exp (4*r*b-t)/2^K) ≤ (1:ℝ)/8

theorem ExteriorData.lower {b : ℕ} (d : ExteriorData b) (hb : 18 ≤ b) :
    exteriorMass b * (A b).card / 2 ≤ ((good b (typical b d.I d.x d.t)).card:ℝ) :=
  grid_exterior hb d.comparisons d.cutoff d.nonneg d.upper d.I d.x d.tests d.small d.budget

/-- The witness can depend on the base. Only sufficiently large members
of the specified family require witnesses. -/
theorem conj3_of_windows (B : ℕ) (T : ℕ → ℕ → Prop)
    (ext : ∀ b ∈ powTwoFamily, B ≤ b →
      ∃ d : ExteriorData b, T b = typical b d.I d.x d.t)
    (mid : ∀ b ∈ powTwoFamily, B ≤ b →
      middleMass b * (good b (T b)).card / 2 ≤
        ∑ n ∈ good b (T b), ∏ i ∈ range (rootLen b), mask b n i) : conj3 := by
  apply conj3_of_estimates T (max B 18) B _ mid
  intro b hf hb
  obtain ⟨d,hd⟩ := ext b hf (by omega)
  rw [hd]
  exact d.lower (by omega)
end
end AuxNiceness.C3

/- Avoid -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem avoided_stages {b g v u : ℕ} (hg : g+3 ≤ rootLen b) (hu : u ≤ rootLen b) :
    initial b g v * inclusion b (rootLen b+2*g+2*(g-v)) u *
    fill b (rootLen b+2*g+2*(g-v)-u) (2*(g-v)) *
    fill b (rootLen b+2*g-u) (2*g) =
    fill b (b-u) (b-rootLen b) := by
  have hl : rootLen b ≤ b := by unfold rootLen; omega
  rw [avoided_fill (by omega : b-rootLen b+u ≤ b), Nat.sub_sub_self hl, ← exterior_eq,
    ← stage_identity (v:=v) hg, mul_assoc (initial b g v), mul_assoc (initial b g v),
    exclusion_telescope b hu]
  unfold squareP cubeP
  ring

theorem avoided_lower {b u : ℕ} (hb : 18 ≤ b) (hu : u ≤ rootLen b) :
    exteriorMass b * (1/(b:ℝ)^u) ≤ fill b (b-u) (b-rootLen b) := by
  have hl : rootLen b ≤ b := by unfold rootLen; omega
  rw [avoided_fill (by omega : b-rootLen b+u ≤ b), Nat.sub_sub_self hl, ← exterior_eq]
  apply mul_le_mul_of_nonneg_left _ (by rw [exterior_eq]; exact fill_nonneg _ _ _)
  have h₁ : (1:ℝ) ≤ (rootLen b).descFactorial u := by
    exact_mod_cast Nat.descFactorial_pos.mpr hu
  have h₂ : (0:ℝ) < b.descFactorial u := by
    exact_mod_cast Nat.descFactorial_pos.mpr (hu.trans hl)
  unfold inclusion
  rw [div_le_div_iff₀ (by positivity) h₂, one_mul]
  exact (show (b.descFactorial u:ℝ) ≤ (b:ℝ)^u by exact_mod_cast Nat.descFactorial_le_pow b u).trans (le_mul_of_one_le_left (by positivity) h₁)

theorem avoided_upper {b g v : ℕ} (U : Finset ℕ) {C E : ℝ}
    (hg : g+3 ≤ rootLen b) (hu : U.card ≤ rootLen b)
    (he : 0 ≤ E) (hE : E ≤ fill b (b-U.card) (b-rootLen b)*(A b).card)
    (hs : ((avoiding b (X₁set b g) (fun n => afterSquare b n g) U).card:ℝ) ≤
      C * initial b g v * inclusion b (rootLen b+2*g+2*(g-v)) U.card *
        fill b (rootLen b+2*g+2*(g-v)-U.card) (2*(g-v)) * (A b).card + E)
    (hc : ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
      fill b (rootLen b+2*g-U.card) (2*g) *
        (avoiding b (X₁set b g) (fun n => afterSquare b n g) U).card + E) :
    ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
      (C+2)*fill b (b-U.card) (b-rootLen b)*(A b).card := by
  have hb : 0 < b := by unfold rootLen at hg; omega
  have hp := fill_nonneg b (rootLen b+2*g-U.card) (2*g)
  have hp' := fill_le_one (2*g) hb
    (by unfold rootLen at *; omega : rootLen b+2*g-U.card ≤ b)
  apply hc.trans
  apply (add_le_add_left (mul_le_mul_of_nonneg_left hs hp) E).trans
  have hi := congrArg (fun x : ℝ => C*x*(A b).card) (avoided_stages (v:=v) hg hu)
  linarith only [hi, hE, mul_le_of_le_one_right he hp']

/-- A coarse lower bound suffices even if the prescribed set is almost
as large as the whole leftover alphabet. -/
theorem fill_large {b n k : ℕ} (hb : 0 < b) (hl : b ≤ 2*n) (hn : n ≤ b) (hk : k < n) :
    Real.exp (-2*(b:ℝ)) ≤ fill b n k := by
  have hn' : 0 < n := by omega
  have hm : 0 < n-k := by omega
  have hf := Nat.factorial_pos (n-k)
  have h := scaled_mono hm (Nat.sub_le n k)
  unfold scaled at h
  rw [div_le_div_iff₀ (by positivity) (by positivity),
    ← Nat.factorial_mul_descFactorial (by omega : k ≤ n), Nat.cast_mul,
    show (n:ℝ)^n = (n:ℝ)^(n-k)*(n:ℝ)^k by rw [← pow_add, Nat.sub_add_cancel hk.le]] at h
  have h₁ : Real.exp ((n-k:ℕ):ℝ)*(n:ℝ)^k ≤ Real.exp n*n.descFactorial k := by
    have hp := pow_le_pow_left₀ (by positivity : (0:ℝ) ≤ ((n-k:ℕ):ℝ))
      (by exact_mod_cast Nat.sub_le n k : ((n-k:ℕ):ℝ) ≤ n) (n-k)
    apply le_of_mul_le_mul_right _ (show 0 < ((n-k).factorial:ℝ)*((n-k:ℕ):ℝ)^(n-k) by positivity)
    linarith only [h, mul_le_mul_of_nonneg_left hp
      (show 0 ≤ Real.exp ((n-k:ℕ):ℝ)*((n-k).factorial:ℝ)*(n:ℝ)^k by positivity)]
  have h₂ : (b:ℝ) ≤ Real.exp 1*n := by
    have h' : (b:ℝ) ≤ 2*n := by exact_mod_cast hl
    nlinarith [Real.add_one_le_exp 1, Nat.cast_nonneg (α:=ℝ) n]
  have h₃ := pow_le_pow_left₀ (by positivity) h₂ k
  rw [mul_pow, ← Real.exp_nat_mul, mul_one] at h₃
  unfold fill
  rw [le_div_iff₀ (by positivity)]
  apply le_trans (mul_le_mul_of_nonneg_left h₃ (Real.exp_pos _).le)
  rw [← mul_assoc, ← Real.exp_add]
  have h₄ : -2*(b:ℝ)+k ≤ ((n-k:ℕ):ℝ)-n := by
    rw [Nat.cast_sub hk.le]
    linarith [show (k:ℝ) ≤ b by exact_mod_cast hk.le.trans hn]
  apply le_trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr h₄) (by positivity))
  rw [Real.exp_sub, div_mul_eq_mul_div, div_le_iff₀ (Real.exp_pos _), mul_comm _ (Real.exp n)]
  exact h₁

theorem avoided_error {b u : ℕ} (hb : 18 ≤ b) (hu : u < rootLen b) :
    err b ≤ fill b (b-u) (b-rootLen b)*(A b).card := by
  unfold err
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply le_trans _ (fill_large (by omega) (by unfold rootLen at *; omega)
    (Nat.sub_le b u) (by unfold rootLen at *; omega))
  have h : (b:ℝ) ≤ Real.exp (5*b) := by
    linarith [Real.add_one_le_exp (5*b), Nat.cast_nonneg (α:=ℝ) b]
  apply le_trans (mul_le_mul_of_nonneg_right h (Real.exp_pos _).le)
  rw [← Real.exp_add, show 5*(b:ℝ)+ -7*b = -2*b by ring]
end
end AuxNiceness.C3

/- Dyadic -/
namespace AuxNiceness.C3
open Finset

theorem dyadic_split (a c : ℕ) (x y : ℤ)
    (h : (2:ℤ)^(a+c) ∣ x*y) : (2:ℤ)^a ∣ x ∨ (2:ℤ)^c ∣ y := by
  induction a generalizing x with
  | zero => simp
  | succ a ih =>
    rw [Nat.succ_add,pow_succ'] at h
    by_cases hx : (2:ℤ) ∣ x
    · obtain ⟨z,rfl⟩ := hx
      rw [mul_assoc] at h
      rcases ih z ((Int.mul_dvd_mul_iff_left (by decide : (2:ℤ) ≠ 0)).mp h) with hz | hy
      · left
        rw [pow_succ']
        exact mul_dvd_mul_left _ hz
      · exact Or.inr hy
    · right
      have odd : ∀ k : ℕ, (2:ℤ)^k ∣ x*y → (2:ℤ)^k ∣ y := by
        intro k
        clear h ih
        induction k generalizing y with
        | zero => simp
        | succ k hk =>
          rw [pow_succ']
          intro hd
          have hm : (2:ℤ) ∣ x*y := dvd_trans (dvd_mul_right _ _) hd
          have hy : (2:ℤ) ∣ y := by
            obtain ⟨u,hu⟩ : ∃ u : ℤ, x = 2*u+1 := ⟨x/2,by omega⟩
            rw [hu,add_mul,mul_assoc,one_mul] at hm
            omega
          obtain ⟨z,rfl⟩ := hy
          rw [mul_left_comm] at hd
          exact mul_dvd_mul_left _ (hk z ((Int.mul_dvd_mul_iff_left (by decide : (2:ℤ) ≠ 0)).mp hd))
      apply odd c
      exact dvd_trans (dvd_trans (pow_dvd_pow _ (by omega : c ≤ a+c)) (dvd_mul_left _ _)) h

def regular (q x : ℕ) : Prop :=
  ¬(q:ℤ) ∣ (x:ℤ) ∧ ¬(q:ℤ) ∣ (x:ℤ)-1 ∧ ¬(q:ℤ) ∣ 3*(x:ℤ)-2

theorem dyadic_three {b q a : ℕ} (hq : q = 2^a) (hb : q^3 ∣ b)
    {x y z : ℤ} (hx : ¬(q:ℤ) ∣ x) (hy : ¬(q:ℤ) ∣ y)
    (h : (b:ℤ) ∣ x*y*z) : (q:ℤ) ∣ z := by
  have hd := dvd_trans (Int.ofNat_dvd.mpr hb) h
  rw [Nat.cast_pow, hq, Nat.cast_pow, Nat.cast_ofNat, ← pow_mul,
    show a*3 = a+a+a by omega] at hd
  rw [hq,Nat.cast_pow,Nat.cast_ofNat] at hx hy ⊢
  exact (dyadic_split (a+a) a _ _ hd).resolve_left
    (fun h' => hy ((dyadic_split a a _ _ h').resolve_left hx))

theorem units_separate {b q a x : ℕ} (hq : q = 2^a) (hb : q^3 ∣ b)
    (hr : regular q x) : x^2 % b ≠ x^3 % b := by
  intro he
  have hd := Nat.modEq_iff_dvd.mp (show Nat.ModEq b (x^2) (x^3) from he)
  apply hr.2.1
  apply dyadic_three hq hb hr.1 hr.1
  push_cast at hd
  convert hd using 1
  ring

theorem affine_injective {b q a : ℕ} (hq : q = 2^a) (hb : q^3 ∣ b)
    {u v : ℤ} (hu : ¬(q:ℤ) ∣ u) (hv : ¬(q:ℤ) ∣ v)
    {i j : ℕ} (hi : i < q) (hj : j < q)
    (hd : (b:ℤ) ∣ u*v*((j:ℤ)-i)) : i = j := by
  have h := Nat.modEq_iff_dvd.mpr (dyadic_three hq hb hu hv hd)
  unfold Nat.ModEq at h
  rwa [Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] at h
end AuxNiceness.C3

/- Lifts -/
namespace AuxNiceness.C3
open Finset

theorem square_lift {P B : ℕ} (hp : 0 < P) (h : B ∣ P) (x z : ℕ) :
    (x+P*z)^2 / P % B = (x^2/P + 2*x*z) % B := by
  rw [show (x+P*z)^2 = x^2 + P*(2*x*z+P*z^2) by ring,
    Nat.add_mul_div_left _ _ hp, ← add_assoc]
  have ht := (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left h (z^2))).add_left (x^2/P+2*x*z)
  rw [add_zero] at ht
  exact ht

theorem cube_lift {P B : ℕ} (hp : 0 < P) (h : B ∣ P) (x z : ℕ) :
    (x+P*z)^3 / P % B = (x^3/P + 3*x^2*z) % B := by
  rw [show (x+P*z)^3 = x^3 + P*(3*x^2*z+P*(3*x*z^2+P*z^3)) by ring,
    Nat.add_mul_div_left _ _ hp, ← add_assoc]
  have ht := Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left h (3*x*z^2+P*z^3))
  have he := ht.add_left (x^3/P+3*x^2*z)
  rw [add_zero] at he
  exact he

theorem regular_lift {q x P : ℕ} (hr : regular q x) (hp : q ∣ P) (z : ℕ) :
    regular q (x+P*z) := by
  have hd := Int.ofNat_dvd.mpr (dvd_mul_of_dvd_left hp z)
  unfold regular
  rw [Nat.cast_add, mul_add, add_sub_right_comm, add_sub_right_comm (3*(x:ℤ))]
  exact ⟨fun h => hr.1 ((dvd_add_left hd).mp h),
    fun h => hr.2.1 ((dvd_add_left hd).mp h),
    fun h => hr.2.2 ((dvd_add_left (dvd_mul_of_dvd_right hd 3)).mp h)⟩

theorem block_slopes {b q a x : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hb : q^3 ∣ b) (hr : regular q x) (A B t : ℕ) :
    Set.InjOn (fun i => (A+2*x*(t+i))%b) ↑(range q) ∧
    Set.InjOn (fun i => (B+3*x^2*(t+i))%b) ↑(range q) ∧
    ∀ i ∈ range q, ∀ j ∈ range q,
      (A+2*x*(t+i))%b = (B+3*x^2*(t+i))%b →
      (A+2*x*(t+j))%b = (B+3*x^2*(t+j))%b → i=j := by
  have h₂ : ¬(q:ℤ) ∣ 2 := by
    intro h
    have := Int.le_of_dvd (by decide : (0:ℤ)<2) h
    omega
  have h₃ : ¬(q:ℤ) ∣ 3*(x:ℤ) := by
    intro hd
    have hsplit : ∀ k : ℕ, (2:ℤ)^k ∣ 3*(x:ℤ) → (2:ℤ)^k ∣ (x:ℤ) := by
      intro k
      have hh : (2:ℤ)^k ∣ 3*(x:ℤ) → (2:ℤ)^k ∣ (x:ℤ) := by
        intro h
        have hh := Nat.ModEq.cancel_left_of_coprime
          (m:=2^k) (c:=3) (a:=0) (b:=x) ((show Nat.Coprime 2 3 by decide).pow_left k)
        apply Int.ofNat_dvd.mpr
        apply Nat.modEq_zero_iff_dvd.mp
        apply Nat.ModEq.symm
        apply hh
        rw [mul_zero]
        apply Nat.ModEq.symm
        exact Nat.modEq_zero_iff_dvd.mpr (by exact_mod_cast h)
      exact hh
    rw [hq,Nat.cast_pow,Nat.cast_ofNat] at hd
    exact hr.1 (by rw [hq,Nat.cast_pow,Nat.cast_ofNat]; exact hsplit a hd)
  refine ⟨?_,?_,?_⟩
  · intro i hi j hj he
    have hd := Nat.modEq_iff_dvd.mp
      (show Nat.ModEq b (A+2*x*(t+i)) (A+2*x*(t+j)) from he)
    apply affine_injective hq hb h₂ hr.1 (mem_range.mp hi) (mem_range.mp hj)
    push_cast at hd
    convert hd using 1
    ring
  · intro i hi j hj he
    have hd := Nat.modEq_iff_dvd.mp
      (show Nat.ModEq b (B+3*x^2*(t+i)) (B+3*x^2*(t+j)) from he)
    apply affine_injective hq hb h₃ hr.1 (mem_range.mp hi) (mem_range.mp hj)
    push_cast at hd
    convert hd using 1
    ring
  · intro i hi j hj ei ej
    have hx := Nat.modEq_iff_dvd.mp
      (show Nat.ModEq b (A+2*x*(t+i)) (B+3*x^2*(t+i)) from ei)
    have hy := Nat.modEq_iff_dvd.mp
      (show Nat.ModEq b (A+2*x*(t+j)) (B+3*x^2*(t+j)) from ej)
    apply affine_injective hq hb hr.1 hr.2.2 (mem_range.mp hi) (mem_range.mp hj)
    push_cast at hx hy
    convert dvd_sub hy hx using 1
    ring
end AuxNiceness.C3

/- Blocks -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

def failures (n : ℕ) (P : ℕ → Prop) := ((range n).filter (fun i => ¬ P i)).card

theorem count_or (s : Finset ℕ) (P Q : ℕ → Prop) [DecidablePred P] [DecidablePred Q] :
    (s.filter (fun i => P i ∨ Q i)).card ≤ (s.filter P).card + (s.filter Q).card := by
  apply le_trans _ (card_union_le _ _)
  apply card_le_card
  intro i hi
  simp only [mem_filter,mem_union] at hi ⊢
  tauto

theorem count_three (s : Finset ℕ) (P Q R : ℕ → Prop) [DecidablePred P] [DecidablePred Q] [DecidablePred R] {x y z : ℕ}
    (hp : (s.filter P).card ≤ x) (hq : (s.filter Q).card ≤ y)
    (hr : (s.filter R).card ≤ z) :
    (s.filter (fun i => P i ∨ Q i ∨ R i)).card ≤ x+y+z := by
  rw [add_assoc]
  exact (count_or s P (fun i => Q i ∨ R i)).trans (Nat.add_le_add hp
    ((count_or s Q R).trans (Nat.add_le_add hq hr)))

theorem filter_injective (s D : Finset ℕ) (f : ℕ → ℕ) (h : Set.InjOn f ↑s) :
    (s.filter fun i => f i ∈ D).card ≤ D.card := by
  have hin : Set.InjOn f ↑(s.filter fun i => f i ∈ D) :=
    fun _ ha _ hb => h (mem_filter.mp ha).1 (mem_filter.mp hb).1
  rw [← card_image_of_injOn hin]
  apply card_le_card
  intro x hx
  obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
  exact (mem_filter.mp hi).2

theorem step_cost {b q a x : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hb : q^3 ∣ b) (hr : regular q x) (A B t : ℕ) (D : Finset ℕ) :
    ((range q).filter fun i => (A+2*x*(t+i))%b ∈ D ∨
      (B+3*x^2*(t+i))%b ∈ D ∨ (A+2*x*(t+i))%b = (B+3*x^2*(t+i))%b).card
      ≤ D.card + D.card + 1 := by
  obtain ⟨hf,hg,he⟩ := block_slopes hq h4 hb hr A B t
  refine count_three (range q) (fun i => (A+2*x*(t+i))%b ∈ D) (fun i => (B+3*x^2*(t+i))%b ∈ D) (fun i => (A+2*x*(t+i))%b = (B+3*x^2*(t+i))%b) (filter_injective _ D _ hf) (filter_injective _ D _ hg) ?_
  apply card_le_one.mpr
  intro i hi j hj
  exact he i (mem_filter.mp hi).1 j (mem_filter.mp hj).1
    (mem_filter.mp hi).2 (mem_filter.mp hj).2

theorem regular_cost {q a : ℕ} (hq : q = 2^a) (t : ℕ) :
    failures q (fun i => regular q (t+i)) ≤ 3 := by
  let P := fun c d i : ℕ => (q:ℤ) ∣ (c:ℤ)*(t+i:ℕ)-d
  have h : ∀ c d, Nat.Coprime q c → ((range q).filter (P c d)).card ≤ 1 := by
    intro c d hc
    apply card_le_one.mpr
    intro i hi j hj
    obtain ⟨hi,h₁⟩ := mem_filter.mp hi
    obtain ⟨hj,h₂⟩ := mem_filter.mp hj
    unfold P at h₁ h₂
    have he : Nat.ModEq q (c*i) (c*j) := by
      apply Nat.modEq_iff_dvd.mpr
      push_cast at h₁ h₂ ⊢
      convert dvd_sub h₂ h₁ using 1
      ring
    have he' := Nat.ModEq.cancel_left_of_coprime hc he
    unfold Nat.ModEq at he'
    rwa [Nat.mod_eq_of_lt (mem_range.mp hi), Nat.mod_eq_of_lt (mem_range.mp hj)] at he'
  have he := count_three (range q) (P 1 0) (P 1 1) (P 3 2)
    (h 1 0 (by simp)) (h 1 1 (by simp))
    (h 3 2 (by rw [hq]; exact (show Nat.Coprime 2 3 by decide).pow_left a))
  unfold failures
  apply le_trans _ he
  apply card_le_card
  intro i hi
  obtain ⟨hi,hf⟩ := mem_filter.mp hi
  apply mem_filter.mpr
  refine ⟨hi,?_⟩
  simp only [P, Nat.cast_one, Nat.cast_zero, one_mul, sub_zero, Nat.cast_ofNat]
  unfold regular at hf
  tauto

theorem range_blocks (n q : ℕ) (f : ℕ → ℕ) :
    ∑ i ∈ range (q*n), f i = ∑ j ∈ range n, ∑ i ∈ range q, f (q*j+i) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ, sum_range_add, ih, sum_range_succ _ n]

theorem failures_sum (n : ℕ) (P : ℕ → Prop) :
    failures n P = ∑ i ∈ range n, if ¬ P i then 1 else 0 := by
  rw [sum_boole]; rfl

theorem failures_blocks (n q : ℕ) (P : ℕ → Prop) :
    failures (q*n) P = ∑ j ∈ range n, failures q (fun i => P (q*j+i)) := by
  simp only [failures_sum,range_blocks]

theorem block_bound {n q K : ℕ} (hq : q ∣ n) (P : ℕ → Prop)
    (h : ∀ t, failures q (fun i => P (t+i)) ≤ K) :
    q * failures n P ≤ n*K := by
  obtain ⟨m,rfl⟩ := hq
  rw [failures_blocks, mul_assoc]
  apply Nat.mul_le_mul_left
  apply (sum_le_sum (s:=range m) (fun j _ => h (q*j))).trans
  simp
end
end AuxNiceness.C3

/- LowStart -/
namespace AuxNiceness.C3
open Finset
open scoped Classical

def bottom (b n : ℕ) : ℕ → List ℕ
  | 0 => []
  | k+1 => dig b (n^2) k :: dig b (n^3) k :: bottom b n k

theorem bottom_length (b n k : ℕ) : (bottom b n k).length = 2*k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [bottom, ih, Nat.mul_succ]

theorem bottom_perm (b n k : ℕ) :
    (bottom b n k).Perm (lowDigits b (n^2) k ++ lowDigits b (n^3) k) := by
  induction k with
  | zero => exact List.Perm.refl _
  | succ k ih =>
    let s := lowDigits b (n^2) k
    let c := lowDigits b (n^3) k
    let x := dig b (n^2) k
    let y := dig b (n^3) k
    have h₁ : (x::y::bottom b n k).Perm (x::y::(s++c)) := (ih.cons y).cons x
    have h₂ : (y::(s++c)).Perm (s++c++[y]) :=
      List.perm_append_comm (l₁:=[y]) (l₂:=s++c)
    have h₃ : (x::(s++(c++[y]))).Perm (s++(x::(c++[y]))) := List.perm_middle.symm
    apply h₁.trans
    apply (h₂.cons x).trans
    rw [List.append_assoc]
    simpa only [lowDigits, List.range_succ, List.map_append, List.map_cons, List.map_nil,
      List.append_assoc, List.cons_append, List.nil_append, s,c,x,y] using h₃

theorem digit_shift {b k i : ℕ} (hb : 0 < b) (hi : i < k) (u z : ℕ) :
    dig b (u+b^k*z) i = dig b u i := by
  obtain ⟨a,ha⟩ := Nat.pow_dvd_pow b (show i+1 ≤ k by omega)
  unfold dig
  rw [ha,pow_succ, mul_assoc, mul_assoc, Nat.add_mul_div_left _ _ (by positivity),
    Nat.add_mul_mod_self_left]

theorem bottom_shift {b k : ℕ} (hb : 0 < b) (x z : ℕ) :
    bottom b (x+b^k*z) k = bottom b x k := by
  have h : ∀ j ≤ k, bottom b (x+b^k*z) j = bottom b x j := by
    intro j
    induction j with
    | zero => intro; rfl
    | succ i ih =>
      intro hi
      rw [bottom, bottom, ih (by omega),
        show (x+b^k*z)^2 = x^2+b^k*(2*x*z+b^k*z^2) by ring,
        show (x+b^k*z)^3 = x^3+b^k*(3*x^2*z+b^k*(3*x*z^2+b^k*z^3)) by ring,
        digit_shift hb (by omega : i < k), digit_shift hb (by omega : i < k)]
  exact h k le_rfl

def clearBottom (b q k x : ℕ) := regular q x ∧ (bottom b x k).Nodup

theorem first_cost {b q a : ℕ} (hq : q = 2^a) (hb : q^3 ∣ b) :
    q*failures b (clearBottom b q 1) ≤ b*3 := by
  apply block_bound (dvd_trans (dvd_pow_self q (by decide : 3 ≠ 0)) hb)
  intro t
  apply le_trans _ (regular_cost hq t)
  apply card_le_card
  intro i hi
  obtain ⟨hi,h⟩ := mem_filter.mp hi
  refine mem_filter.mpr ⟨hi,fun hr => h ⟨hr,?_⟩⟩
  simpa [bottom,dig] using units_separate hq hb hr

theorem prefix_cost {b q a k x : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^3 ∣ b) (hb : 0 < b) (hk : 0 < k) (hx : clearBottom b q k x) :
    q * failures b (fun z => clearBottom b q (k+1) (x+b^k*z)) ≤ b*(4*k+1) := by
  have hqb := dvd_trans (dvd_pow_self q (by decide : 3 ≠ 0)) hd
  have hp := dvd_pow_self b hk.ne'
  apply block_bound hqb
  intro t
  let D := (bottom b x k).toFinset
  have hc : D.card = 2*k := (List.toFinset_card_of_nodup hx.2).trans (bottom_length _ _ _)
  have h := step_cost hq h4 hd hx.1 (x^2/b^k) (x^3/b^k) t D
  rw [hc,show 2*k+2*k+1=4*k+1 by omega] at h
  apply le_trans _ h
  apply card_le_card
  intro i hi
  obtain ⟨hi,hh⟩ := mem_filter.mp hi
  refine mem_filter.mpr ⟨hi,?_⟩
  by_contra! he
  apply hh
  refine ⟨regular_lift hx.1 (dvd_trans hqb hp) _,?_⟩
  rw [bottom, bottom_shift hb]
  unfold dig
  rw [square_lift (by positivity) hp, cube_lift (by positivity) hp]
  simp only [D,List.mem_toFinset] at he
  simp only [List.nodup_cons,List.mem_cons,hx.2]
  tauto
end AuxNiceness.C3

/- LowBound -/
namespace AuxNiceness.C3
open Finset
open scoped Classical

theorem failures_columns (m n : ℕ) (P : ℕ → Prop) :
    failures (m*n) P = ∑ x ∈ range m, failures n (fun z => P (x+m*z)) := by
  rw [failures_blocks]
  simp only [failures_sum, add_comm (_ * _) _]
  rw [sum_comm]

theorem low_step {b q a k : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^3 ∣ b) (hb : 0 < b) (hk : 0 < k) :
    q * failures (b^(k+1)) (clearBottom b q (k+1)) ≤
      b * (q * failures (b^k) (clearBottom b q k)) + b^(k+1)*(4*k+1) := by
  rw [pow_succ, failures_columns, mul_sum, failures_sum (b^k),
    mul_sum, mul_sum, mul_assoc (b^k)]
  have hu : b^k*(b*(4*k+1)) = ∑ _x ∈ range (b^k), b*(4*k+1) := by simp
  rw [hu, ← sum_add_distrib]
  apply sum_le_sum
  intro x _
  by_cases h : clearBottom b q k x
  · rw [ite_eq_right (not_not.mpr h),mul_zero,mul_zero,zero_add]
    exact prefix_cost hq h4 hd hb hk h
  · rw [ite_eq_left h,mul_one,mul_comm b q]
    apply Nat.le_add_right_of_le
    apply Nat.mul_le_mul_left
    exact (card_filter_le _ _).trans (le_of_eq (card_range b))

theorem low_clear {b q a : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^3 ∣ b) (hb : 0 < b) (k : ℕ) (hk : 0 < k) :
    q * failures (b^k) (clearBottom b q k) ≤ b^k*(2*k^2+k) := by
  induction k, hk using Nat.le_induction with
  | base => simpa using first_cost hq hd
  | succ k hk ih =>
    apply (low_step hq h4 hd hb hk).trans
    apply (Nat.add_le_add_right (Nat.mul_le_mul_left b ih) _).trans
    rw [pow_succ b k]
    rw [← mul_assoc b, mul_comm b (b^k), ← mul_add]
    apply Nat.mul_le_mul_left
    nlinarith

theorem failures_mono {P Q : ℕ → Prop} (m : ℕ) (h : ∀ x, Q x → P x) : failures m P ≤ failures m Q := by
  apply card_le_card
  intro x hx
  obtain ⟨hx,hn⟩ := mem_filter.mp hx
  exact mem_filter.mpr ⟨hx,fun hc => hn (h x hc)⟩

theorem low_collisions {b q a : ℕ} (hq : q = 2^a) (h4 : 4 ≤ q)
    (hd : q^3 ∣ b) (hb : 0 < b) (k : ℕ) :
    q * failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup) ≤
      b^k*(2*k^2+k) := by
  by_cases hk : k = 0
  · simp [hk, failures, lowDigits]
  apply le_trans _ (low_clear hq h4 hd hb k (by omega))
  apply Nat.mul_le_mul_left
  exact failures_mono _ (fun x hc => (bottom_perm b x k).nodup_iff.mp hc.2)

theorem family_low (e k : ℕ) (he : 6 ≤ e) :
    2^(e/3) * failures ((2^e)^k)
      (fun n => (lowDigits (2^e) (n^2) k ++ lowDigits (2^e) (n^3) k).Nodup) ≤
      (2^e)^k*(2*k^2+k) := by
  apply low_collisions (a:=e/3) rfl _ _ (by positivity)
  · exact Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 2 ≤ e/3)
  · rw [← pow_mul]
    exact Nat.pow_dvd_pow _ (by omega)
end AuxNiceness.C3

/- Signs -/
namespace AuxNiceness.C3
open Finset

theorem sign_count {D A B : Finset ℕ} (h : A ∪ B ⊆ D) (hd : Disjoint A B) :
    (D.powerset.filter (fun S => A ⊆ S ∧ B ⊆ D \ S)).card =
    2^(D.card-(A ∪ B).card) := by
  rw [← card_sdiff_of_subset h, ← card_powerset]
  have ha := (union_subset_iff.mp h).1
  have hb := (union_subset_iff.mp h).2
  have hd' := disjoint_left.mp hd
  symm
  apply card_bij (fun S _ => A ∪ S)
  · intro S hs
    have hu := mem_powerset.mp hs
    refine mem_filter.mpr ⟨mem_powerset.mpr (union_subset ha (hu.trans sdiff_subset)),
      subset_union_left, ?_⟩
    intro x hx
    refine mem_sdiff.mpr ⟨hb hx,?_⟩
    intro he
    rcases mem_union.mp he with h₁|h₂
    · exact hd' h₁ hx
    · exact (mem_sdiff.mp (hu h₂)).2 (mem_union_right _ hx)
  · intro S hs T ht he
    ext x
    have hh : x ∈ A ∨ x ∈ S ↔ x ∈ A ∨ x ∈ T := by
      rw [← mem_union,← mem_union,he]
    have h₁ : x ∈ S → x ∉ A := fun hx ha' =>
      (mem_sdiff.mp (mem_powerset.mp hs hx)).2 (mem_union_left _ ha')
    have h₂ : x ∈ T → x ∉ A := fun hx ha' =>
      (mem_sdiff.mp (mem_powerset.mp ht hx)).2 (mem_union_left _ ha')
    tauto
  · intro S hs
    obtain ⟨hs,h₁,h₂⟩ := mem_filter.mp hs
    refine ⟨S \ A, mem_powerset.mpr ?_, union_sdiff_of_subset h₁⟩
    intro x hx
    obtain ⟨hx,hn⟩ := mem_sdiff.mp hx
    refine mem_sdiff.mpr ⟨mem_powerset.mp hs hx,?_⟩
    intro h'
    exact (mem_sdiff.mp (h₂ ((mem_union.mp h').resolve_left hn))).2 hx

theorem split_test {D S : Finset ℕ} (hs : S ⊆ D) (u v : List ℕ) :
    test S u * test (D \ S) v =
      if u.toFinset ⊆ S ∧ v.toFinset ⊆ D \ S then test D (u++v) else 0 := by
  by_cases h : u.toFinset ⊆ S ∧ v.toFinset ⊆ D \ S
  · have h₁ : (u++v).toFinset ⊆ D := by
      rw [List.toFinset_append]
      exact union_subset (h.1.trans hs) (h.2.trans sdiff_subset)
    have h₂ : ∀ a ∈ u, ∀ b ∈ v, a ≠ b := by
      rintro a ha b hb rfl
      exact (mem_sdiff.mp (h.2 (List.mem_toFinset.mpr hb))).2
        (h.1 (List.mem_toFinset.mpr ha))
    rw [ite_eq_left h]
    by_cases hu : u.Nodup <;> by_cases hv : v.Nodup <;>
      simp only [test,h.1,h.2,h₁,List.nodup_append,hu,hv] <;> simp
    exact fun x hx hx' => h₂ x hx x hx' rfl
  · rw [ite_eq_right h]
    by_cases hu : u.toFinset ⊆ S
    · have hv : ¬v.toFinset ⊆ D \ S := fun hv => h ⟨hu,hv⟩
      simp [test,hv]
    · simp [test,hu]

theorem sign_sum (D : Finset ℕ) (u v : List ℕ) :
    (∑ S ∈ D.powerset, test S u * test (D \ S) v) =
      2^(D.card-(u++v).length)*test D (u++v) := by
  rw [sum_congr rfl (fun S hs => split_test (mem_powerset.mp hs) u v), ← sum_filter,
    sum_const, smul_eq_mul]
  by_cases h : (u++v).Nodup ∧ (u++v).toFinset ⊆ D
  · have hd : Disjoint u.toFinset v.toFinset := by
      rw [disjoint_left]
      exact fun x hx hy => (List.nodup_append.mp h.1).2.2 x (List.mem_toFinset.mp hx)
        x (List.mem_toFinset.mp hy) rfl
    have hu := h.2
    rw [List.toFinset_append] at hu
    rw [sign_count hu hd, ← List.toFinset_append, List.toFinset_card_of_nodup h.1]
  · rw [show test D (u++v) = 0 from ite_eq_right h, mul_zero, mul_zero]
end AuxNiceness.C3

/- Refresh -/
namespace AuxNiceness.C3
open Finset

theorem word_add (b k : ℕ) (F G : List ℕ → ℕ) :
    wordSum b k (fun w => F w+G w) = wordSum b k F + wordSum b k G := by
  induction k generalizing F G with
  | zero => rfl
  | succ k ih =>
    simp only [wordSum, ← sum_add_distrib]
    exact sum_congr rfl (fun a _ => ih (fun w => F (a::w)) (fun w => G (a::w)))

theorem word_scale (b k t : ℕ) (F : List ℕ → ℕ) :
    wordSum b k (fun w => t*F w) = t*wordSum b k F := by
  induction k generalizing F with
  | zero => rfl
  | succ k ih =>
    simp only [wordSum, mul_sum]
    exact sum_congr rfl (fun a _ => ih (fun w => F (a::w)))

theorem word_exchange (b k : ℕ) (s : Finset (Finset ℕ)) (F : Finset ℕ → List ℕ → ℕ) :
    (∑ S ∈ s, wordSum b k (F S)) = wordSum b k (fun w => ∑ S ∈ s, F S w) := by
  induction s using Finset.induction_on with
  | empty => simp [zero_words]
  | @insert a s ha ih =>
    simp only [sum_insert ha, ih]
    exact (word_add b k (F a) (fun w => ∑ S ∈ s, F S w)).symm

theorem append_count {b : ℕ} (D : Finset ℕ) (hD : D ⊆ range b) (u : List ℕ) (k : ℕ) :
    wordSum b k (fun w => test D (u++w)) =
      (D.card-u.length).descFactorial k * test D u := by
  induction u generalizing D with
  | nil => simp [count_words _ _ D hD, show test D [] = 1 by simp [test]]
  | cons a u ih =>
    by_cases ha : a ∈ D
    · simp only [List.cons_append, test_cons,ha,↓reduceIte,List.length_cons]
      rw [ih _ ((erase_subset a D).trans hD),card_erase_of_mem ha,
        show D.card-1-u.length=D.card-(u.length+1) by omega]
    · simp [test_cons,ha,zero_words]

theorem refresh_sum {b : ℕ} (D : Finset ℕ) (hD : D ⊆ range b)
    (u v : List ℕ) (k : ℕ) :
    (∑ S ∈ D.powerset, test S u * ((D \ S).card-v.length).descFactorial k *
      test (D \ S) v) =
      2^(D.card-((u++v).length+k)) *
      ((D.card-(u++v).length).descFactorial k * test D (u++v)) := by
  let F := fun S w => test S u * test (D \ S) (v++w)
  calc
    _ = ∑ S ∈ D.powerset, wordSum b k (F S) := by
      apply sum_congr rfl
      intro S _
      unfold F
      rw [word_scale, append_count _ (sdiff_subset.trans hD), mul_assoc]
    _ = wordSum b k (fun w => ∑ S ∈ D.powerset, F S w) := word_exchange _ _ _ _
    _ = wordSum b k (fun w => 2^(D.card-((u++v).length+k)) * test D ((u++v)++w)) := by
      have aux : ∀ j (l : List ℕ), j+l.length=k →
          wordSum b j (fun w => ∑ S ∈ D.powerset, F S (l++w)) =
          wordSum b j (fun w => 2^(D.card-((u++v).length+k)) * test D ((u++v)++(l++w))) := by
        intro j
        induction j with
        | zero =>
          intro l hl
          simp only [wordSum,F,List.append_nil,sign_sum,← List.append_assoc]
          rw [List.length_append,show l.length=k by omega]
        | succ j ih =>
          intro l hl
          rw [wordSum,wordSum]
          apply sum_congr rfl
          intro a _
          simpa only [List.append_assoc,List.cons_append,List.nil_append] using
            ih (l++[a]) (by simp; omega)
      exact aux k [] (by simp)
    _ = _ := by rw [word_scale,append_count D hD]
end AuxNiceness.C3

/- Mixing -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def pass (D : Finset ℕ) (u : List ℕ) : ℝ := test D u

def signError (b k : ℕ) (D S : Finset ℕ) (u v w : List ℕ) : ℝ :=
  pass S u * (pass (D \ S) (v++w) -
    fill b ((D \ S).card - v.length) k * pass (D \ S) v)

theorem sign_identity {b k m : ℕ} (D : Finset ℕ) (hD : D ⊆ range b)
    (u v w : List ℕ) (hm : (u++v).length = m) (hk : w.length = k) :
    (∑ S ∈ D.powerset, signError b k D S u v w) =
    (2:ℝ)^(D.card-(m+k)) *
      (pass D ((u++v)++w) - fill b (D.card-m) k * pass D (u++v)) := by
  have h₁ := congrArg Nat.cast (α:=ℕ) (β:=ℝ) (sign_sum D u (v++w))
  have h₂ := congrArg Nat.cast (α:=ℕ) (β:=ℝ) (refresh_sum D hD u v k)
  rw [← List.append_assoc, List.length_append,hm,hk] at h₁
  rw [hm] at h₂
  push_cast at h₁ h₂
  unfold signError pass fill
  simp only [mul_sub,sum_sub_distrib]
  rw [h₁]
  congr 1
  calc
    _ = (∑ S ∈ D.powerset, (test S u:ℝ) *
        ((D \ S).card-v.length).descFactorial k * test (D \ S) v) / (b:ℝ)^k := by
      rw [div_eq_mul_inv, sum_mul]
      apply sum_congr rfl
      intro S _
      ring
    _ = _ := by rw [h₂]; ring

/-- The weight can depend on the entire sample. The hypothesis is a
separate centered mixing bound for each sign assignment. -/
theorem signed_transfer {α : Type} {b m k : ℕ} (D : Finset ℕ) (hD : D ⊆ range b)
    (s : Finset α) (p : α → ℝ) (u v w : α → List ℕ)
    (hm : ∀ i ∈ s, (u i ++ v i).length = m) (hk : ∀ i ∈ s, (w i).length = k)
    (hsize : m+k ≤ D.card) {ε : ℝ}
    (mix : ∀ S ∈ D.powerset,
      |∑ i ∈ s, p i * signError b k D S (u i) (v i) (w i)| ≤ ε) :
    |(∑ i ∈ s, p i * pass D ((u i ++ v i) ++ w i)) -
      fill b (D.card-m) k * ∑ i ∈ s, p i * pass D (u i ++ v i)| ≤ 2^(m+k)*ε := by
  have h := (abs_sum_le_sum_abs _ _).trans (sum_le_sum mix)
  rw [sum_const, nsmul_eq_mul, card_powerset, Nat.cast_pow, Nat.cast_ofNat, sum_comm] at h
  have he : (∑ i ∈ s, ∑ S ∈ D.powerset, p i * signError b k D S (u i) (v i) (w i)) =
      (2:ℝ)^(D.card-(m+k)) * ((∑ i ∈ s, p i * pass D ((u i ++ v i) ++ w i)) -
      fill b (D.card-m) k * ∑ i ∈ s, p i * pass D (u i ++ v i)) := by
    rw [mul_sum (s:=s) (a:=fill b (D.card-m) k), ← sum_sub_distrib, mul_sum]
    apply sum_congr rfl
    intro i hi
    rw [← mul_sum, sign_identity D hD _ _ _ (hm i hi) (hk i hi)]
    ring
  rw [he,abs_mul,abs_of_pos (by positivity : (0:ℝ)<2^(D.card-(m+k)))] at h
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<2^(D.card-(m+k)))
  rw [← mul_assoc, ← pow_add,Nat.sub_add_cancel hsize]
  exact h
end
end AuxNiceness.C3

/- Survival -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem fill_positive {b n k : ℕ} (hb : 0 < b) (hk : k ≤ n) : 0 < fill b n k := by
  unfold fill
  have := Nat.descFactorial_pos.mpr hk
  positivity

theorem fill_floor {b n k : ℕ} (hb : 0 < b) (hk : b ≤ 10*(n-k)) :
    (1/10:ℝ)^k ≤ fill b n k := by
  induction k with
  | zero => simp [fill]
  | succ k ih =>
    have h₁ := ih (by omega)
    have h₂ : (1/10:ℝ) ≤ ((n-k:ℕ):ℝ)/b := by
      rw [div_le_div_iff₀ (by norm_num) (by positivity),one_mul,mul_comm _ (10:ℝ)]
      exact_mod_cast (show b ≤ 10*(n-k) by omega)
    rw [pow_succ']
    apply (mul_le_mul h₂ h₁ (by positivity) (by positivity)).trans
    unfold fill
    rw [div_mul_div_comm, Nat.descFactorial_succ, Nat.cast_mul,pow_succ']

theorem normalize_step {b n m k : ℕ} {x y ε : ℝ}
    (hb : 0 < b) (hs : m+k ≤ n)
    (h : |x - fill b (n-m) k * y| ≤ ε) :
    |x / fill b n (m+k) - y / fill b n m| ≤ ε / fill b n (m+k) := by
  have hf := fill_positive hb hs
  have hp := fill_positive hb (show m ≤ n by omega)
  have hc := fill_positive hb (show k ≤ n-m by omega)
  have he : y / fill b n m = fill b (n-m) k*y / fill b n (m+k) := by
    rw [← join_fill b hs]
    field_simp
  rw [he, ← sub_div,abs_div,abs_of_pos hf]
  exact div_le_div_of_nonneg_right h hf.le

theorem normalized_transfer {α : Type} {b m k : ℕ} (D : Finset ℕ) (hD : D ⊆ range b)
    (s : Finset α) (p : α → ℝ) (u v w : α → List ℕ)
    (hm : ∀ i ∈ s, (u i ++ v i).length = m) (hk : ∀ i ∈ s, (w i).length = k)
    (hb : 0 < b) (hs : b ≤ 10*(D.card-(m+k))) {ε : ℝ} (hε : 0 ≤ ε)
    (mix : ∀ S ∈ D.powerset,
      |∑ i ∈ s, p i * signError b k D S (u i) (v i) (w i)| ≤ ε) :
    |(∑ i ∈ s, p i * pass D ((u i ++ v i) ++ w i))/fill b D.card (m+k) -
      (∑ i ∈ s, p i * pass D (u i ++ v i))/fill b D.card m| ≤ 20^(m+k)*ε := by
  have hsize : m+k ≤ D.card := by omega
  have h := signed_transfer D hD s p u v w hm hk hsize mix
  apply (normalize_step hb hsize h).trans
  rw [div_le_iff₀ (fill_positive hb hsize)]
  apply le_trans _ (mul_le_mul_of_nonneg_left (fill_floor hb hs) (by positivity))
  rw [mul_right_comm, ← mul_pow,show (20:ℝ)*(1/10)=2 by norm_num]

/-- A transfer may skip depths. No particular sequence of cuts is imposed. -/
theorem descent (r : ℕ → ℝ) (e : ℕ → ℝ) (T d : ℕ) (ht : T ≤ d)
    (he : ∀ j, 0 ≤ e j)
    (step : ∀ j, T < j → j ≤ d → ∃ i, T ≤ i ∧ i < j ∧ |r j-r i| ≤ e j) :
    |r d-r T| ≤ ∑ j ∈ range (d+1), e j := by
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    by_cases hd : T=d
    · rw [hd,sub_self,abs_zero]
      exact sum_nonneg (fun i _ => he i)
    obtain ⟨i,hi,hi',h⟩ := step d (by omega) le_rfl
    have h' := ih i hi' hi (fun j hj hj' => step j hj (by omega))
    apply (abs_sub_le _ (r i) _).trans
    rw [sum_range_succ,add_comm _ (e d)]
    apply add_le_add h
    exact h'.trans (sum_le_sum_of_subset_of_nonneg (range_mono (by omega))
      (fun j _ _ => he j))
end
end AuxNiceness.C3

/- Leading -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section
def phase (u v x : ℝ) := u*x^2+v*x^3
def slope (u v x : ℝ) := 2*u+3*v*x

theorem secant {u v x y η M : ℝ} (hm : 0 ≤ M) (he : 0 ≤ η)
    (hx : η ≤ x) (hxy : x ≤ y)
    (ha : η*M ≤ slope u v x) (hb : η*M ≤ slope u v y) :
    η^2*M*(y-x) ≤ phase u v y-phase u v x := by
  have h₁ := mul_le_mul_of_nonneg_left ha (show 0 ≤ 2*x+y by linarith)
  have h₂ := mul_le_mul_of_nonneg_left hb (show 0 ≤ x+2*y by linarith)
  have h₃ := mul_le_mul_of_nonneg_right (show 6*η ≤ (2*x+y)+(x+2*y) by linarith)
    (mul_nonneg he hm)
  have h₄ : 6*η^2*M ≤ (2*x+y)*slope u v x+(x+2*y)*slope u v y := by
    linarith only [h₁,h₂,h₃]
  have h₅ := mul_le_mul_of_nonneg_right h₄ (sub_nonneg.mpr hxy)
  unfold slope at h₅
  unfold phase
  linarith only [h₅]

theorem small_slope {u v η x y : ℝ} (hm : 0 < max |u| |v|)
    (he : η ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1) (hxy : x ≤ y)
    (ha : |slope u v x| < η * max |u| |v|)
    (hb : |slope u v y| < η * max |u| |v|) :
    y-x ≤ 2*η := by
  let M := max |u| |v|
  have h : M ≤ 3*|v| := by
    by_contra! h
    have hu : M = |u| := max_eq_left (by
      by_contra! hv
      unfold M at h
      rw [max_eq_right hv.le] at h
      linarith [abs_nonneg v])
    have h₁ : |2*u| ≤ |slope u v x| + |3*v*x| := by
      simpa [slope] using abs_sub (2*u+3*v*x) (3*v*x)
    rw [abs_mul, abs_mul,abs_mul, abs_of_nonneg hx, abs_of_pos (by norm_num : (0:ℝ)<2),
        abs_of_pos (by norm_num : (0:ℝ)<3)] at h₁
    have h₂ := mul_le_mul_of_nonneg_left hx' (show 0 ≤ 3*|v| by positivity)
    change |slope u v x| < η*M at ha
    have h₃ := mul_le_of_le_one_left hm.le he
    change η*M ≤ M at h₃
    linarith
  have h₁ := abs_sub (slope u v y) (slope u v x)
  rw [show slope u v y - slope u v x = 3*v*(y-x) by unfold slope; ring,
    abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr hxy),
    abs_of_pos (by norm_num : (0:ℝ)<3)] at h₁
  apply le_of_mul_le_mul_left _ hm
  unfold M at h
  linarith [mul_le_mul_of_nonneg_right h (sub_nonneg.mpr hxy)]

theorem spaced_count (s : Finset ℕ) (X : ℕ → ℝ) {σ R : ℝ} (hσ : 0 < σ)
    (hr : 0 ≤ R)
    (sep : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → σ*((j:ℝ)-i) ≤ X j-X i)
    (diam : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → X j-X i ≤ R) :
    (s.card:ℝ) ≤ 1+R/σ := by
  by_cases h : s.Nonempty
  · let a := s.min' h
    let b := s.max' h
    have ha : a ∈ s := min'_mem s h
    have hb : b ∈ s := max'_mem s h
    have hab : a ≤ b := s.min'_le b hb
    have h₀ : s ⊆ Icc a b := fun i hi => mem_Icc.mpr ⟨s.min'_le i hi,s.le_max' i hi⟩
    have h₁ : (s.card:ℝ) ≤ (b:ℝ)+1-a := by
      have hh := card_le_card h₀
      rw [Nat.card_Icc] at hh
      have h' := (Nat.cast_le (α:=ℝ)).mpr hh
      rw [Nat.cast_sub (by omega),Nat.cast_add,Nat.cast_one] at h'
      exact h'
    have h₂ : (b:ℝ)-a ≤ R/σ := by
      rw [le_div_iff₀ hσ, mul_comm]
      exact (sep a ha b hb hab).trans (diam a ha b hb hab)
    linarith
  · rw [not_nonempty_iff_eq_empty.mp h,card_empty,Nat.cast_zero]
    positivity
end
end AuxNiceness.C3

/- Phase -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

def zone (u v η M : ℝ) (x : ℝ) := η ≤ x ∧ η*M ≤ slope u v x
def closePhase (u v c ρ : ℝ) (x : ℝ) : Prop := ∃ z : ℤ, |phase u v x+c-z| ≤ ρ

theorem near_count (s : Finset ℕ) (X : ℕ → ℝ) {σ η M ρ : ℝ} (u v c : ℝ)
    (hσ : 0 < σ) (he : 0 < η) (hm : 0 < M) (hr : 0 ≤ ρ)
    (sep : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → σ*((j:ℝ)-i) ≤ X j-X i) (z : ℤ) :
    ((s.filter (fun i => zone u v η M (X i) ∧ |phase u v (X i)+c-z| ≤ ρ)).card:ℝ) ≤
      1 + (2*ρ/(η^2*M))/σ := by
  apply spaced_count _ X hσ (by positivity)
  · intro i hi j hj
    exact sep i (mem_filter.mp hi).1 j (mem_filter.mp hj).1
  intro i hi j hj hij
  obtain ⟨hi,⟨hx,ha⟩,h₁⟩ := mem_filter.mp hi
  obtain ⟨hj,⟨_,hb⟩,h₂⟩ := mem_filter.mp hj
  have hxy : X i ≤ X j := sub_nonneg.mp
    ((mul_nonneg hσ.le (sub_nonneg.mpr (Nat.cast_le.mpr hij))).trans (sep i hi j hj hij))
  rw [le_div_iff₀ (by positivity), mul_comm]
  apply (secant hm.le he.le hx hxy ha hb).trans
  linarith [(abs_le.mp h₁).1,(abs_le.mp h₂).2]

theorem near_union (s : Finset ℕ) (X : ℕ → ℝ) {σ η M ρ : ℝ} (u v c : ℝ)
    (hσ : 0 < σ) (he : 0 < η) (hm : 0 < M) (hr : 0 ≤ ρ)
    (sep : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → σ*((j:ℝ)-i) ≤ X j-X i)
    (bound : ∀ i ∈ s, |phase u v (X i)| ≤ 2*M) :
    ((s.filter (fun i => zone u v η M (X i) ∧ closePhase u v c ρ (X i))).card:ℝ) ≤
      (4*M+2*ρ+2)*(1 + (2*ρ/(η^2*M))/σ) := by
  let Z := Icc ⌊c-2*M-ρ⌋ ⌊c+2*M+ρ⌋
  let F := fun z : ℤ => s.filter (fun i => zone u v η M (X i) ∧ |phase u v (X i)+c-z| ≤ ρ)
  have hz : (Z.card:ℝ) ≤ 4*M+2*ρ+2 := by
    unfold Z
    rw [Int.card_Icc]
    have h : ⌊c-2*M-ρ⌋ ≤ ⌊c+2*M+ρ⌋ := Int.floor_mono (by linarith)
    have h' : ((⌊c+2*M+ρ⌋+1-⌊c-2*M-ρ⌋).toNat:ℝ) =
        (⌊c+2*M+ρ⌋:ℝ)+1-(⌊c-2*M-ρ⌋:ℝ) := by
      rw [← Int.cast_natCast, Int.toNat_of_nonneg (by omega)]
      push_cast
      rfl
    rw [h']
    linarith [Int.lt_floor_add_one (c-2*M-ρ),Int.floor_le (c+2*M+ρ)]
  have hs : s.filter (fun i => zone u v η M (X i) ∧ closePhase u v c ρ (X i)) ⊆
      Z.biUnion F := by
    intro i hi
    obtain ⟨hi,ha,z,hz'⟩ := mem_filter.mp hi
    obtain ⟨h₁,h₂⟩ := abs_le.mp hz'
    obtain ⟨h₃,h₄⟩ := abs_le.mp (bound i hi)
    refine mem_biUnion.mpr ⟨z,mem_Icc.mpr ⟨?_,?_⟩,mem_filter.mpr ⟨hi,ha,hz'⟩⟩
    · exact_mod_cast (show (⌊c-2*M-ρ⌋:ℝ) ≤ z by linarith [Int.floor_le (c-2*M-ρ)])
    · exact Int.le_floor.mpr (by linarith)
  apply le_trans (Nat.cast_le.mpr ((card_le_card hs).trans card_biUnion_le))
  rw [Nat.cast_sum]
  apply (sum_le_sum (s:=Z) (fun z _ => near_count s X u v c hσ he hm hr sep z)).trans
  rw [sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right hz (by positivity)
end
end AuxNiceness.C3

/- LeadingBound -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

theorem phase_bound {u v x M : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 1)
    (hu : |u| ≤ M) (hv : |v| ≤ M) : |phase u v x| ≤ 2*M := by
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,abs_pow,abs_pow,abs_of_nonneg hx,two_mul]
  exact add_le_add ((mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ hx hx')).trans hu)
    ((mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ hx hx')).trans hv)

theorem leading_count (s : Finset ℕ) (X : ℕ → ℝ) {σ η ρ : ℝ} (u v c : ℝ)
    (hσ : 0 < σ) (he : 0 < η) (he' : η ≤ 1)
    (hm : 0 < max |u| |v|) (hr : 0 ≤ ρ)
    (unit : ∀ i ∈ s, 0 ≤ X i ∧ X i ≤ 1)
    (sep : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → σ*((j:ℝ)-i) ≤ X j-X i) :
    let M := max |u| |v|
    ((s.filter (fun i => closePhase u v c ρ (X i))).card:ℝ) ≤
      2 + 3*η/σ + 2*(4*M+2*ρ+2)*(1 + (2*ρ/(η^2*M))/σ) := by
  let M := max |u| |v|
  let A := s.filter (fun i => X i < η)
  let B := s.filter (fun i => |slope u v (X i)| < η*M)
  let F := fun a b d => s.filter (fun i => zone a b η M (X i) ∧ closePhase a b d ρ (X i))
  have ha : (A.card:ℝ) ≤ 1+η/σ := by
    apply spaced_count _ X hσ he.le
    · exact fun i hi j hj => sep i (mem_filter.mp hi).1 j (mem_filter.mp hj).1
    intro i hi j hj _
    linarith [(unit i (mem_filter.mp hi).1).1,(mem_filter.mp hj).2]
  have hb : (B.card:ℝ) ≤ 1+2*η/σ := by
    apply spaced_count _ X hσ (by positivity)
    · exact fun i hi j hj => sep i (mem_filter.mp hi).1 j (mem_filter.mp hj).1
    intro i hi j hj hij
    obtain ⟨hi,h₁⟩ := mem_filter.mp hi
    obtain ⟨hj,h₂⟩ := mem_filter.mp hj
    exact small_slope hm he' (unit i hi).1 (unit i hi).2
      (sub_nonneg.mp ((mul_nonneg hσ.le (sub_nonneg.mpr (Nat.cast_le.mpr hij))).trans
        (sep i hi j hj hij))) h₁ h₂
  have hf : ∀ a b d : ℝ, |a| ≤ M → |b| ≤ M →
      ((F a b d).card:ℝ) ≤ (4*M+2*ρ+2)*(1+(2*ρ/(η^2*M))/σ) := by
    intro a b d h₁ h₂
    exact near_union s X a b d hσ he hm hr sep (fun i hi =>
      phase_bound (unit i hi).1 (unit i hi).2 h₁ h₂)
  have hs : s.filter (fun i => closePhase u v c ρ (X i)) ⊆
      (A ∪ B) ∪ (F u v c ∪ F (-u) (-v) (-c)) := by
    intro i hi
    obtain ⟨hi,h⟩ := mem_filter.mp hi
    by_cases h₁ : X i < η
    · exact mem_union_left _ (mem_union_left _ (mem_filter.mpr ⟨hi,h₁⟩))
    by_cases h₂ : |slope u v (X i)| < η*M
    · exact mem_union_left _ (mem_union_right _ (mem_filter.mpr ⟨hi,h₂⟩))
    apply mem_union_right
    rcases le_abs.mp (le_of_not_gt h₂) with h₃|h₃
    · exact mem_union_left _ (mem_filter.mpr ⟨hi,⟨le_of_not_gt h₁,h₃⟩,h⟩)
    obtain ⟨z,hz⟩ := h
    refine mem_union_right _ (mem_filter.mpr ⟨hi,⟨le_of_not_gt h₁,?_⟩,-z,?_⟩)
    · unfold slope at *
      linarith
    · rw [Int.cast_neg,show phase (-u) (-v) (X i)+ -c - -(z:ℝ) =
          -(phase u v (X i)+c-z) by unfold phase;ring,abs_neg]
      exact hz
  apply (Nat.cast_le.mpr ((card_le_card hs).trans ((card_union_le _ _).trans
    (Nat.add_le_add (card_union_le _ _) (card_union_le _ _))))).trans
  push_cast
  have hp := hf u v c (le_max_left _ _) (le_max_right _ _)
  have hn := hf (-u) (-v) (-c) (by rw [abs_neg]; exact le_max_left _ _)
    (by rw [abs_neg]; exact le_max_right _ _)
  change _ ≤ 2 + 3*η/σ + 2*(4*M+2*ρ+2)*(1+(2*ρ/(η^2*M))/σ)
  simp only [div_eq_mul_inv] at hp hn ha hb ⊢
  linarith only [hp,hn,ha,hb]
end
end AuxNiceness.C3

/- DigitPhase -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

theorem digit_interval {b : ℕ} (hb : 0 < b) (n i : ℕ) :
    let y := (n:ℝ)/(b:ℝ)^(i+1)
    let z := ((n/b^i/b:ℕ):ℝ)
    let d := (dig b n i:ℝ)/b
    0 ≤ y-z-d ∧ y-z-d < 1/b := by
  have h₁ : (n:ℝ) = ((n%b^i:ℕ):ℝ)+(b:ℝ)^i*((n/b^i:ℕ):ℝ) := by
    exact_mod_cast (Nat.mod_add_div n (b^i)).symm
  have h₂ : ((n/b^i:ℕ):ℝ) = (dig b n i:ℝ)+(b:ℝ)*((n/b^i/b:ℕ):ℝ) := by
    unfold dig
    exact_mod_cast (Nat.mod_add_div (n/b^i) b).symm
  have h₃ : ((n%b^i:ℕ):ℝ) < (b:ℝ)^i := by
    exact_mod_cast Nat.mod_lt n (show 0 < b^i by positivity)
  dsimp only
  rw [h₁,h₂,pow_succ]
  constructor
  · field_simp
    linarith [Nat.cast_nonneg (α:=ℝ) (n%b^i)]
  · field_simp
    linarith

structure Position where
  cube : Bool
  place : ℕ

def Position.power (p : Position) : ℕ := if p.cube then 3 else 2
def Position.read (p : Position) (b n : ℕ) := dig b (n^p.power) p.place
def Position.U (p : Position) (b : ℕ) (N : ℝ) :=
  if p.cube then 0 else N^2/(b:ℝ)^(p.place+1)
def Position.V (p : Position) (b : ℕ) (N : ℝ) :=
  if p.cube then N^3/(b:ℝ)^(p.place+1) else 0

theorem read_phase (p : Position) {b : ℕ} {N : ℝ} (hb : 0 < b) (hn : 0 < N) (n : ℕ) :
    ∃ z : ℤ, 0 ≤ phase (p.U b N) (p.V b N) (n/N) - z - (p.read b n:ℝ)/b ∧
      phase (p.U b N) (p.V b N) (n/N) - z - (p.read b n:ℝ)/b < 1/b := by
  refine ⟨↑(n^p.power/b^p.place/b),?_⟩
  have he : phase (p.U b N) (p.V b N) (n/N) =
      ((n^p.power:ℕ):ℝ)/(b:ℝ)^(p.place+1) := by
    cases p with
    | mk cube i =>
      cases cube <;> simp [phase,Position.U,Position.V,Position.power] <;> field_simp
  rw [he,Int.cast_natCast]
  exact digit_interval hb _ _

theorem pair_phase (p q : Position) {b n : ℕ} {N : ℝ} (hb : 0 < b) (hn : 0 < N)
    (he : p.read b n = q.read b n) :
    closePhase (p.U b N-q.U b N) (p.V b N-q.V b N) 0 (1/b) (n/N) := by
  obtain ⟨z,h₁,h₂⟩ := read_phase p hb hn n
  obtain ⟨w,h₃,h₄⟩ := read_phase q hb hn n
  rw [he] at h₁ h₂
  refine ⟨z-w,?_⟩
  rw [Int.cast_sub,abs_le]
  unfold phase at *
  constructor <;> linarith

theorem forbidden_phase (p : Position) {b n d : ℕ} {N : ℝ} (hb : 0 < b) (hn : 0 < N)
    (he : p.read b n = d) :
    closePhase (p.U b N) (p.V b N) (-(d:ℝ)/b) (1/b) (n/N) := by
  obtain ⟨z,h₁,h₂⟩ := read_phase p hb hn n
  rw [he] at h₁ h₂
  refine ⟨z,?_⟩
  rw [neg_div,abs_le]
  constructor <;> linarith
end
end AuxNiceness.C3

/- HeadBound -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

theorem phase_rate {η M σ ρ : ℝ} (he : 0 < η) (hm : 0 < M) (hs : 0 < σ)
    (hr : 0 ≤ ρ) (hr' : ρ ≤ 1)
    (h₁ : ρ ≤ η^3) (h₂ : ρ ≤ M*η^3) (h₃ : σ*(1+M) ≤ η) :
    2 + 3*η/σ + 2*(4*M+2*ρ+2)*(1+(2*ρ/(η^2*M))/σ) ≤ 45*η/σ := by
  have ha : 4*M+2*ρ+2 ≤ 4*(1+M) := by linarith
  have hb : (1+M)*(2*ρ/(η^2*M)) ≤ 4*η := by
    rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
    linarith only [h₂,mul_le_mul_of_nonneg_left h₁ hm.le]
  have hc : σ ≤ η := by nlinarith
  apply (add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left ha (by norm_num : (0:ℝ) ≤ 2)) (by positivity))).trans
  rw [le_div_iff₀ hs]
  simp only [div_eq_mul_inv] at hb ⊢
  field_simp
  linarith only [h₂,mul_le_mul_of_nonneg_left h₁ hm.le,
    mul_le_mul_of_nonneg_right h₃ (show 0 ≤ η^2*M by positivity),
    mul_le_mul_of_nonneg_right hc (show 0 ≤ η^2*M by positivity)]

def headScale (b : ℕ) (N η u v : ℝ) : Prop :=
  0 < max |u| |v| ∧ 1/(b:ℝ) ≤ max |u| |v| *η^3 ∧
    (1/N)*(1+max |u| |v|) ≤ η

theorem head_event {b : ℕ} {N η u v c : ℝ} (s : Finset ℕ) (P : ℕ → Prop)
    (hb : 0 < b) (hn : 0 < N) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (n:ℝ) ≤ N)
    (scale : headScale b N η u v)
    (event : ∀ n ∈ s, P n → closePhase u v c (1/b) (n/N)) :
    ((s.filter P).card:ℝ) ≤ 45*η*N := by
  let X := fun n : ℕ => (n:ℝ)/N
  have unit : ∀ n ∈ s, 0 ≤ X n ∧ X n ≤ 1 := by
    intro n h
    unfold X
    exact ⟨by positivity, (div_le_one hn).mpr (hs n h)⟩
  have sep : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → 1/N*((j:ℝ)-i) ≤ X j-X i := by
    intro i _ j _ _
    unfold X
    exact le_of_eq (by ring)
  have h₁ : s.filter P ⊆ s.filter (fun i => closePhase u v c (1/b) (X i)) :=
    fun i hi => mem_filter.mpr ⟨(mem_filter.mp hi).1,event i (mem_filter.mp hi).1 (mem_filter.mp hi).2⟩
  have h₂ : 1/(b:ℝ) ≤ 1 := (div_le_one (by positivity)).mpr (by exact_mod_cast hb)
  apply (Nat.cast_le.mpr (card_le_card h₁)).trans
  apply (leading_count s X u v c (by positivity) he he' scale.1 (by positivity) unit sep).trans
  apply (phase_rate he scale.1 (by positivity) (by positivity) h₂ hr scale.2.1 scale.2.2).trans
  exact le_of_eq (by field_simp)
end
end AuxNiceness.C3

/- HeadStart -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

def headOK (b : ℕ) (I D : Finset ℕ) (p : ℕ → Position) (n : ℕ) : Prop :=
  (∀ i ∈ I, (p i).read b n ∉ D) ∧ Set.InjOn (fun i => (p i).read b n) ↑I

theorem head_start {b : ℕ} {N η : ℝ} (s I D : Finset ℕ) (p : ℕ → Position)
    (hb : 0 < b) (hn : 0 < N) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (n:ℝ) ≤ N)
    (sc : ∀ i ∈ I, headScale b N η ((p i).U b N) ((p i).V b N))
    (pair : ∀ i ∈ I, ∀ j ∈ I, i ≠ j →
      headScale b N η ((p i).U b N-(p j).U b N) ((p i).V b N-(p j).V b N)) :
    ((s.filter (fun n => ¬ headOK b I D p n)).card:ℝ) ≤
      I.card * ((D.card:ℝ)+I.card) * (45*η*N) := by
  let F := fun i d n => (p i).read b n = d
  let G := fun i j n => i ≠ j ∧ (p i).read b n = (p j).read b n
  let bad := fun i n => (∃ d ∈ D, F i d n) ∨ (∃ j ∈ I, G i j n)
  have hh : ∀ i ∈ I, ((s.filter (bad i)).card:ℝ) ≤
      ((D.card:ℝ)+I.card) * (45*η*N) := by
    intro i hi
    have h₁ := finite_union s D (F i) (fun d _ =>
      head_event (c:=-(d:ℝ)/b) s (F i d) hb hn he he' hr hs (sc i hi)
        (fun n _ h => forbidden_phase (p i) hb hn h))
    have h₂ := finite_union s I (G i) (M:=45*η*N) (by
      intro j hj
      by_cases hij : i=j
      · subst j
        simp [G]
        positivity
      exact head_event (c:=0) s (G i j) hb hn he he' hr hs (pair i hi j hj hij)
        (fun n _ h => pair_phase (p i) (p j) hb hn h.2))
    have h₃ := count_or s (fun n => ∃ d ∈ D, F i d n) (fun n => ∃ j ∈ I, G i j n)
    have h₄ := Nat.cast_le (α:=ℝ) |>.mpr h₃
    rw [Nat.cast_add] at h₄
    have hu : s.filter (bad i) = s.filter (fun n => (∃ d ∈ D, F i d n) ∨ ∃ j ∈ I, G i j n) := by
      ext n; simp only [mem_filter,bad]
    rw [hu,add_mul]
    apply h₄.trans
    exact add_le_add (by convert h₁ using 3; ext n; simp) (by convert h₂ using 3; ext n; simp)
  rw [mul_assoc (I.card:ℝ)]
  apply le_trans _ (finite_union s I bad (M:=((D.card:ℝ)+I.card) * (45*η*N)) (by
    intro i hi
    convert hh i hi using 3
    ext n; simp))
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n h
  obtain ⟨h,hn'⟩ := mem_filter.mp h
  simp only [mem_filter]
  refine ⟨h,?_⟩
  by_contra hc
  apply hn'
  constructor
  · intro i hi hd
    exact hc ⟨i,hi,Or.inl ⟨_,hd,rfl⟩⟩
  · intro i hi j hj heq
    by_contra hne
    exact hc ⟨i,hi,Or.inr ⟨j,hj,hne,heq⟩⟩
end
end AuxNiceness.C3

/- StartPair -/
namespace AuxNiceness.C3
open Finset
open scoped Classical
noncomputable section

def startLoss (b k : ℕ) (s I : Finset ℕ) (p : ℕ → Position) (x : ℕ) : ℝ :=
  if (bottom b x k).Nodup then
    ((s.filter fun n => ¬ headOK b I (bottom b x k).toFinset p n).card:ℝ)
  else s.card

def startRate (b k : ℕ) (s I : Finset ℕ) (p : ℕ → Position) : ℝ :=
  1 - (∑ x ∈ range (b^k), startLoss b k s I p x) / ((b:ℝ)^k*s.card)

def highCost (k : ℕ) (I : Finset ℕ) (η N : ℝ) : ℝ :=
  I.card * ((2*k:ℕ)+(I.card:ℝ)) * (45*η*N)

theorem joint_start_loss {b q a k : ℕ} {N η : ℝ} (s I : Finset ℕ) (p : ℕ → Position)
    (hq : q = 2^a) (h4 : 4 ≤ q) (hd : q^3 ∣ b)
    (hb : 0 < b) (hn : 0 < N) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (n:ℝ) ≤ N)
    (sc : ∀ i ∈ I, headScale b N η ((p i).U b N) ((p i).V b N))
    (pair : ∀ i ∈ I, ∀ j ∈ I, i ≠ j →
      headScale b N η ((p i).U b N-(p j).U b N) ((p i).V b N-(p j).V b N)) :
    ∑ x ∈ range (b^k), startLoss b k s I p x ≤
      (b:ℝ)^k * highCost k I η N + ((b:ℝ)^k*((2*k^2+k:ℕ):ℝ)/q)*s.card := by
  let P := fun x => (bottom b x k).Nodup
  have hc : q*failures (b^k) P ≤ b^k*(2*k^2+k) := by
    apply le_trans _ (low_collisions hq h4 hd hb k)
    exact Nat.mul_le_mul_left _ (failures_mono _ (fun x hx => (bottom_perm b x k).nodup_iff.mpr hx))
  have hf : (failures (b^k) P:ℝ) ≤ (b:ℝ)^k*((2*k^2+k:ℕ):ℝ)/q := by
    rw [le_div_iff₀ (by positivity),mul_comm]
    exact_mod_cast hc
  have hu : ∀ x ∈ range (b^k), startLoss b k s I p x ≤
      highCost k I η N + (if ¬ P x then (1:ℝ) else 0)*s.card := by
    intro x _
    by_cases hx : (bottom b x k).Nodup
    · have h := head_start s I (bottom b x k).toFinset p hb hn he he' hr hs sc pair
      rw [List.toFinset_card_of_nodup hx,bottom_length] at h
      simpa [startLoss,P,hx,highCost] using h
    · simp [startLoss,P,hx]
      unfold highCost
      positivity
  apply (sum_le_sum hu).trans
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, card_range,Nat.cast_pow,← sum_mul]
  apply add_le_add le_rfl
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  rw [failures_sum,Nat.cast_sum] at hf
  simpa using hf

theorem seed_lower {b k : ℕ} {s I : Finset ℕ} {p : ℕ → Position} {M : ℝ}
    (hb : 0 < b) (hs : s.Nonempty) (hm : 0 < M) (hm' : M ≤ 1)
    (loss : ∑ x ∈ range (b^k), startLoss b k s I p x ≤ ((b:ℝ)^k*s.card)/32) :
    31/32 ≤ startRate b k s I p / M := by
  have h := card_pos.mpr hs
  have hh := (div_le_iff₀ (by positivity : (0:ℝ)<(b:ℝ)^k*s.card)).mpr
    (show (∑ x ∈ range (b^k), startLoss b k s I p x) ≤ (1/32)*((b:ℝ)^k*s.card) by linarith)
  rw [le_div_iff₀ hm,startRate]
  linarith
end
end AuxNiceness.C3

/- Opening -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def normalizedCount (b g v : ℕ) : ℝ :=
  ((Jset b g v).card:ℝ) / (initial b g v * (A b).card)

theorem opening_from_start {b g v q a k : ℕ} {N η : ℝ} (s I : Finset ℕ) (p : ℕ → Position)
    (hq : q = 2^a) (h4 : 4 ≤ q) (hd : q^3 ∣ b)
    (hb : 0 < b) (hn : 0 < N) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (n:ℝ) ≤ N)
    (sc : ∀ i ∈ I, headScale b N η ((p i).U b N) ((p i).V b N))
    (pair : ∀ i ∈ I, ∀ j ∈ I, i ≠ j →
      headScale b N η ((p i).U b N-(p j).U b N) ((p i).V b N-(p j).V b N))
    (hS : s.Nonempty) (size : 2*k + I.card ≤ b)
    (budget : (b:ℝ)^k * highCost k I η N + ((b:ℝ)^k*((2*k^2+k:ℕ):ℝ)/q)*s.card ≤
      ((b:ℝ)^k*s.card)/32)
    (r e : ℕ → ℝ) (d : ℕ)
    (first : r 0 = startRate b k s I p / fill b b (2*k+I.card))
    (last : r d = normalizedCount b g v)
    (en : ∀ j, 0 ≤ e j) (total : ∑ j ∈ range (d+1), e j ≤ 1/32)
    (step : ∀ j, 0 < j → j ≤ d → ∃ i, 0 ≤ i ∧ i < j ∧ |r j-r i| ≤ e j) :
    15/16 * initial b g v * (A b).card ≤ ((Jset b g v).card:ℝ) := by
  have hl := seed_lower hb hS (fill_positive hb size) (fill_le_one _ hb le_rfl)
    ((joint_start_loss s I p hq h4 hd hb hn he he' hr hs sc pair).trans budget)
  have h := (descent r e 0 d (Nat.zero_le _) en step).trans total
  rw [first,last] at h
  have h₁ : 15/16 ≤ normalizedCount b g v := by linarith [(abs_le.mp h).1]
  by_cases ha : (A b).card = 0
  · rw [ha,Nat.cast_zero,mul_zero]
    positivity
  have hp : 0 < initial b g v := fill_positive hb (Nat.sub_le _ _)
  rw [mul_assoc]
  exact (le_div_iff₀ (by positivity : 0 < initial b g v * (A b).card)).mp h₁

theorem avoidance_from_start {b g v m : ℕ} (U : Finset ℕ)
    (hb : 0 < b) 
    (hs : b ≤ 10*(b-U.card-m)) {z : ℝ} (hz : z ≤ 1)
    (transfer : |((avoiding b (Jset b g v) (fun n => guards b n g v) U).card:ℝ) -
      z / fill b (b-U.card) m *
        (fill b (b-U.card) (b-(rootLen b+2*g+2*(g-v))) * (A b).card)| ≤
          fill b (b-U.card) (b-(rootLen b+2*g+2*(g-v))) * (A b).card) :
    ((avoiding b (Jset b g v) (fun n => guards b n g v) U).card:ℝ) ≤
      (10^m+1) * fill b (b-U.card) (b-(rootLen b+2*g+2*(g-v))) * (A b).card := by
  have hpos := fill_positive (n:=b-U.card) (k:=m) hb (by omega)
  have hz' : z / fill b (b-U.card) m ≤ 10^m := by
    rw [div_le_iff₀ hpos]
    apply hz.trans
    apply le_trans _ (mul_le_mul_of_nonneg_left (fill_floor hb hs) (by positivity))
    rw [← mul_pow,show (10:ℝ)*(1/10)=1 by norm_num,one_pow]
  have hm := fill_nonneg b (b-U.card) (b-(rootLen b+2*g+2*(g-v)))
  have hx := mul_le_mul_of_nonneg_right hz' (mul_nonneg hm (Nat.cast_nonneg (α:=ℝ) (A b).card))
  linarith only [hx,(abs_le.mp transfer).2]
end
end AuxNiceness.C3

/- Modes -/
namespace AuxNiceness.C3
open Finset
open scoped Classical

theorem short_mod {i j q m : ℕ} (hi : i < q) (hj : j < q) (hd : q ∣ m)
    (he : Nat.ModEq m i j) : i=j := by
  have h := he.of_dvd hd
  unfold Nat.ModEq at h
  rwa [Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at h

theorem mode_block (a u v t : ℕ) (h : ¬2 ∣ u ∨ ¬2 ∣ v) :
    let q := 2^a
    let m := 2^(a+2)
    ((range q).filter (fun i => q*m ∣ 2*u*(t+i)+3*v*(t+i)^2)).card ≤ 2 := by
  let q := 2^a
  let m := 2^(a+2)
  let P := fun i => q ∣ t+i
  let R := fun i => m ∣ 2*u+3*v*(t+i)
  have hp : ((range q).filter P).card ≤ 1 := by
    apply card_le_one.mpr
    intro i hi j hj
    obtain ⟨hi,h₁⟩ := mem_filter.mp hi
    obtain ⟨hj,h₂⟩ := mem_filter.mp hj
    exact short_mod (mem_range.mp hi) (mem_range.mp hj) (dvd_refl q)
      (Nat.ModEq.add_left_cancel' t ((Nat.modEq_zero_iff_dvd.mpr h₁).trans
        (Nat.modEq_zero_iff_dvd.mpr h₂).symm))
  have hr : ((range q).filter R).card ≤ 1 := by
    apply card_le_one.mpr
    intro i hi j hj
    obtain ⟨hi,h₁⟩ := mem_filter.mp hi
    obtain ⟨hj,h₂⟩ := mem_filter.mp hj
    unfold R at h₁ h₂
    have h₄ : ¬ 4 ∣ 3*v := by
      intro h₄
      have hh : 4 ∣ 2*u+3*v*(t+i) := dvd_trans (Nat.pow_dvd_pow 2
        (by omega : 2 ≤ a+2)) h₁
      have hu := (Nat.dvd_add_iff_left (dvd_mul_of_dvd_left h₄ (t+i))).mpr hh
      omega
    have he := Nat.ModEq.add_left_cancel' (2*u)
      ((Nat.modEq_zero_iff_dvd.mpr h₁).trans (Nat.modEq_zero_iff_dvd.mpr h₂).symm)
    have hd := Nat.modEq_iff_dvd.mp he
    unfold m at hd
    push_cast at hd
    rw [Nat.add_comm a 2, ← mul_sub] at hd
    have hz := (dyadic_split 2 a _ _ hd).resolve_left (by exact_mod_cast h₄)
    have hz' : Nat.ModEq q (t+i) (t+j) := by
      rw [Nat.modEq_iff_dvd]
      unfold q
      push_cast
      exact hz
    exact short_mod (mem_range.mp hi) (mem_range.mp hj) (dvd_refl q)
      (Nat.ModEq.add_left_cancel' t hz')
  apply le_trans _ ((count_or (range q) P R).trans (Nat.add_le_add hp hr))
  apply card_le_card
  intro i hi
  obtain ⟨hi,hd⟩ := mem_filter.mp hi
  refine mem_filter.mpr ⟨hi,?_⟩
  have he : q*m ∣ (t+i)*(2*u+3*v*(t+i)) := by
    convert hd using 1
    ring
  have hh := Int.ofNat_dvd.mpr he
  unfold q m at hh
  rw [← pow_add] at hh
  push_cast at hh
  have hz := dyadic_split a (a+2) _ _ hh
  unfold P R q m
  exact_mod_cast hz

theorem primitive_modes {a u v B Q : ℕ} (hv : ¬2 ∣ u ∨ ¬2 ∣ v)
    (hq : 2^(2*a+2) ∣ Q) (hb : Q ∣ B) :
    2^a * ((range B).filter (fun x => Q ∣ 2*u*x+3*v*x^2)).card ≤ B*2 := by
  have ha : 2^a ∣ B := dvd_trans (Nat.pow_dvd_pow 2 (by omega : a ≤ 2*a+2))
    (dvd_trans hq hb)
  let P := fun x => ¬Q ∣ 2*u*x+3*v*x^2
  have h := block_bound (K:=2) ha P (by
    intro t
    apply le_trans _ (mode_block a u v t hv)
    apply card_le_card
    intro i hi
    simp only [mem_filter] at hi
    obtain ⟨hi,hx⟩ := hi
    refine mem_filter.mpr ⟨hi,?_⟩
    rw [← pow_add,show a+(a+2)=2*a+2 by omega]
    exact dvd_trans hq (not_not.mp hx))
  have he : failures B P = ((range B).filter (fun x => Q ∣ 2*u*x+3*v*x^2)).card := by
    unfold failures
    congr 1
    ext x
    simp [P]
  rwa [he] at h
end AuxNiceness.C3

/- Roots -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
def rootZ (B : ℕ) := Complex.exp (2*(Real.pi:ℂ)*Complex.I / B)

theorem root_order {B : ℕ} (hb : 0 < B) (j : ℕ) : rootZ B ^ j = 1 ↔ B ∣ j := by
  have hB : (B:ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hp : 2*(Real.pi:ℂ)*Complex.I ≠ 0 := by
    exact mul_ne_zero (mul_ne_zero (by norm_num) (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero
  rw [rootZ, ← Complex.exp_nat_mul, Complex.exp_eq_one_iff,← Int.ofNat_dvd]
  constructor
  · rintro ⟨n,hn⟩
    refine ⟨n,?_⟩
    have he : (j:ℂ) = B*n := by
      apply mul_right_cancel₀ hp
      field_simp at hn
      rw [hn]
    exact_mod_cast he
  · rintro ⟨n,hn⟩
    refine ⟨n,?_⟩
    rw [show (j:ℂ) = B*n by exact_mod_cast hn]
    field_simp

theorem root_unit (B : ℕ) : rootZ B * (starRingEnd ℂ) (rootZ B) = 1 := by
  rw [rootZ, ← Complex.exp_conj, ← Complex.exp_add]
  simp [map_div₀,neg_div]
  rw [show (starRingEnd ℂ) 2 = 2 by rw [show (2:ℂ)=1+1 by norm_num,map_add,map_one],add_neg_cancel,Complex.exp_zero]

theorem root_period {B : ℕ} (hb : 0 < B) (j : ℕ) :
    rootZ B ^ (j%B) = rootZ B ^ j := by
  conv => rhs; rw [← Nat.mod_add_div j B,pow_add,pow_mul,(root_order hb B).mpr (dvd_refl _),
    one_pow,mul_one]

theorem root_distinct {i j B : ℕ} (hb : 0 < B) (hi : i < B) (hj : j < B)
    (he : rootZ B ^ i = rootZ B ^ j) : i=j := by
  have hz : rootZ B ≠ 0 := exp_ne_zero _
  have h : ∀ i j : ℕ, i < B → j ≤ i → rootZ B ^ i = rootZ B ^ j → i=j := by
    intro m n hm hmn he'
    have ht : rootZ B ^ (m-n) = 1 := by
      apply mul_right_cancel₀ (pow_ne_zero n hz)
      rw [← pow_add,Nat.sub_add_cancel hmn,he',one_mul]
    have hd := (root_order hb _).mp ht
    by_contra hne
    have := Nat.le_of_dvd (by omega : 0 < m-n) hd
    omega
  rcases le_total i j with h₁|h₁
  · exact (h j i hj h₁ he.symm).symm
  exact h i j hi h₁ he

theorem root_filter {B : ℕ} (_hb : 0 < B) {z : ℂ} (hz : z^B=1) :
    (∑ i ∈ range B, z^i) = if z=1 then B else 0 := by
  split
  · next h => simp [h]
  · next h =>
      apply (mul_eq_zero.mp _).resolve_right (sub_ne_zero.mpr h)
      rw [geom_sum_mul,hz,sub_self]

theorem root_orthogonal {i j B : ℕ} (hb : 0 < B) (hi : i < B) (hj : j < B) :
    (∑ x ∈ range B, rootZ B ^ (i*x) * (starRingEnd ℂ) (rootZ B ^ (j*x))) =
      if i=j then B else 0 := by
  let z := rootZ B ^ i * (starRingEnd ℂ) (rootZ B ^ j)
  have hz : z^B=1 := by
    unfold z
    rw [mul_pow,← map_pow,← pow_mul,← pow_mul,(root_order hb _).mpr (dvd_mul_left B i),
      (root_order hb _).mpr (dvd_mul_left B j),map_one,mul_one]
  have he : z=1 ↔ i=j := by
    have hu : rootZ B ^ j * (starRingEnd ℂ) (rootZ B ^ j) = 1 := by
      rw [map_pow,← mul_pow,root_unit,one_pow]
    constructor
    · intro h
      apply root_distinct hb hi hj
      exact mul_right_cancel₀ (right_ne_zero_of_mul_eq_one hu) (h.trans hu.symm)
    · intro h
      unfold z
      rw [h]
      exact hu
  have h := root_filter hb hz
  rw [if_congr he rfl rfl] at h
  simpa only [z,mul_pow,map_pow,pow_mul] using h
end
end AuxNiceness.C3

/- GridFourier -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def lattice (B : ℕ) := range B ×ˢ range B
def wave (B : ℕ) (p x : ℕ × ℕ) := rootZ B ^ (p.1*x.1+p.2*x.2)
def synth (B : ℕ) (c : ℕ × ℕ → ℂ) (x : ℕ × ℕ) :=
  ∑ p ∈ lattice B, c p * wave B p x
def energy (B : ℕ) (f : ℕ × ℕ → ℂ) :=
  ∑ x ∈ lattice B, normSq (f x)

theorem wave_orthogonal {B : ℕ} (hb : 0 < B) {p q : ℕ × ℕ}
    (hp : p ∈ lattice B) (hq : q ∈ lattice B) :
    (∑ x ∈ lattice B, wave B p x * (starRingEnd ℂ) (wave B q x)) =
      if p=q then (B:ℂ)^2 else 0 := by
  obtain ⟨a,b⟩ := p
  obtain ⟨c,d⟩ := q
  simp only [lattice,mem_product,mem_range] at hp hq
  rw [lattice,sum_product]
  let f := fun i j x => rootZ B^(i*x)*(starRingEnd ℂ) (rootZ B^(j*x))
  calc
    _ = (∑ x ∈ range B, f a c x)*(∑ y ∈ range B, f b d y) := by
      rw [sum_mul_sum]
      apply sum_congr rfl
      intro x _
      apply sum_congr rfl
      intro y _
      simp only [wave,f,pow_add,map_mul]
      ring
    _ = _ := by
      unfold f
      rw [root_orthogonal hb hp.1 hq.1,root_orthogonal hb hp.2 hq.2]
      by_cases h : a=c <;> by_cases h' : b=d <;> simp [h,h',sq]

theorem grid_parseval {B : ℕ} (hb : 0 < B) (c : ℕ × ℕ → ℂ) :
    energy B (synth B c) = (B:ℝ)^2 * energy B c := by
  apply Complex.ofReal_injective
  unfold energy synth
  rw [Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_sum]
  push_cast
  simp only [← Complex.mul_conj,map_sum,sum_mul_sum]
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro p hp
  rw [sum_comm]
  calc
    _ = ∑ q ∈ lattice B, if p=q then (B:ℂ)^2*(c p*(starRingEnd ℂ) (c p)) else 0 := by
      apply sum_congr rfl
      intro q hq
      calc
        _ = c p * (starRingEnd ℂ) (c q) *
            ∑ x ∈ lattice B, wave B p x * (starRingEnd ℂ) (wave B q x) := by
          rw [mul_sum]
          apply sum_congr rfl
          intro x _
          rw [map_mul]
          ring
        _ = _ := by
          rw [wave_orthogonal hb hp hq]
          split
          · next he => subst q; ring
          · ring
    _ = _ := by simp [hp]

def coeff (B : ℕ) (f : ℕ × ℕ → ℂ) (p : ℕ × ℕ) :=
  (∑ x ∈ lattice B, f x * (starRingEnd ℂ) (wave B p x)) / (B:ℂ)^2

theorem grid_inversion {B : ℕ} (hb : 0 < B) (f : ℕ × ℕ → ℂ) {x : ℕ × ℕ}
    (hx : x ∈ lattice B) : synth B (coeff B f) x = f x := by
  have hB : (B:ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hw : ∀ p x, wave B p x = wave B x p := by
    intro p y
    unfold wave
    rw [mul_comm p.1,mul_comm p.2]
  unfold synth coeff
  simp only [div_eq_mul_inv,sum_mul]
  rw [sum_comm]
  calc
    _ = ∑ y ∈ lattice B, if x=y then f x else 0 := by
      apply sum_congr rfl
      intro y hy
      calc
        _ = f y * ((B:ℂ)^2)⁻¹ *
            ∑ p ∈ lattice B, wave B x p * (starRingEnd ℂ) (wave B y p) := by
          rw [mul_sum]
          apply sum_congr rfl
          intro p _
          rw [hw p x,hw p y]
          ring
        _ = _ := by
          rw [wave_orthogonal hb hx hy]
          split
          · next he => subst y; field_simp
          · ring
    _ = _ := by simp [hx]
end
end AuxNiceness.C3

/- Line -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def speed (p : ℕ × ℕ) (a : ℕ) := 2*p.1*a+3*p.2*a^2

theorem mode_reduction {e k u v : ℕ}
    (h : ¬ (2^e ∣ u*2^k ∧ 2^e ∣ v*2^k)) :
    ∃ t r s : ℕ, k < t ∧ t ≤ e ∧ (¬2 ∣ r ∨ ¬2 ∣ s) ∧
      ∀ x : ℕ, (2^e ∣ 2*u*x+3*v*x^2 ↔ 2^t ∣ 2*r*x+3*s*x^2) := by
  induction e generalizing u v with
  | zero => simp at h
  | succ e ih =>
    have ht : k < e+1 := by
      by_contra! hn
      have hd := Nat.pow_dvd_pow 2 hn
      exact h ⟨dvd_mul_of_dvd_right hd u,dvd_mul_of_dvd_right hd v⟩
    by_cases hd : 2 ∣ u ∧ 2 ∣ v
    · obtain ⟨⟨u,rfl⟩,⟨v,rfl⟩⟩ := hd
      have h' : ¬(2^e ∣ u*2^k ∧ 2^e ∣ v*2^k) := by
        rintro ⟨h₁,h₂⟩
        rw [pow_succ',mul_assoc,mul_assoc 2 v] at h
        exact h ⟨mul_dvd_mul_left _ h₁,mul_dvd_mul_left _ h₂⟩
      obtain ⟨t,r,s,h₁,h₂,h₃,h₄⟩ := ih h'
      refine ⟨t,r,s,h₁,by omega,h₃,?_⟩
      intro x
      rw [← h₄ x,pow_succ',show 2*(2*u)*x+3*(2*v)*x^2 = 2*(2*u*x+3*v*x^2) by ring]
      exact ⟨Nat.dvd_of_mul_dvd_mul_left (by decide),mul_dvd_mul_left _⟩
    · exact ⟨e+1,u,v,ht,le_rfl,by tauto,fun _ => Iff.rfl⟩

theorem active_count {e k a : ℕ} (ha : 2*a+1 ≤ k) (p : ℕ × ℕ)
    (h : ¬ (2^e ∣ p.1*2^k ∧ 2^e ∣ p.2*2^k)) :
    2^a * ((range (2^e)).filter (fun x => 2^e ∣ speed p x)).card ≤ 2^e*2 := by
  obtain ⟨t,r,s,h₁,h₂,h₃,h₄⟩ := mode_reduction h
  have he : (range (2^e)).filter (fun x => 2^e ∣ speed p x) =
      (range (2^e)).filter (fun x => 2^t ∣ 2*r*x+3*s*x^2) := by
    ext x
    simp only [mem_filter,speed,h₄]
  rw [he]
  exact primitive_modes h₃ (Nat.pow_dvd_pow _ (by omega)) (Nat.pow_dvd_pow _ h₂)

def move (B a z : ℕ) (x : ℕ × ℕ) :=
  ((x.1+2*a*z)%B,(x.2+3*a^2*z)%B)
def lineMean (B a : ℕ) (f : ℕ × ℕ → ℂ) (x : ℕ × ℕ) :=
  (∑ z ∈ range B, f (move B a z x)) / (B:ℂ)
def resonant (B a : ℕ) (c : ℕ × ℕ → ℂ) (p : ℕ × ℕ) :=
  if B ∣ speed p a then c p else 0

theorem wave_move {B : ℕ} (hb : 0 < B) (a z : ℕ) (p x : ℕ × ℕ) :
    wave B p (move B a z x) = wave B p x * (rootZ B ^ speed p a)^z := by
  have hr : ∀ n k, rootZ B ^ (n*(k%B)) = rootZ B ^ (n*k) := by
    intro n k
    rw [mul_comm n,mul_comm n k,pow_mul,pow_mul,root_period hb]
  unfold wave move speed
  dsimp only
  rw [pow_add,hr,hr,← pow_add,← pow_mul,← pow_add]
  congr 1
  ring

theorem line_projection {B : ℕ} (hb : 0 < B) (a : ℕ) (f : ℕ × ℕ → ℂ) (x : ℕ × ℕ) :
    lineMean B a f x = synth B (resonant B a (coeff B f)) x := by
  have hB : (B:ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  unfold lineMean
  have hi : ∀ z, f (move B a z x) = synth B (coeff B f) (move B a z x) := by
    intro z
    exact (grid_inversion hb _ (mem_product.mpr
      ⟨mem_range.mpr (Nat.mod_lt _ hb),mem_range.mpr (Nat.mod_lt _ hb)⟩)).symm
  simp only [hi,synth,wave_move hb]
  rw [sum_comm,div_eq_mul_inv,sum_mul]
  apply sum_congr rfl
  intro p _
  have hz : (rootZ B ^ speed p a)^B = 1 := by
    rw [← pow_mul,root_order hb]
    exact dvd_mul_left _ _
  rw [← mul_sum,← mul_sum,root_filter hb hz,resonant]
  by_cases h : B ∣ speed p a
  · simp only [root_order hb,h,↓reduceIte]; field_simp
  · simp [root_order hb,h]
end
end AuxNiceness.C3

/- LowFourier -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def residue (K : ℕ) (x : ℕ × ℕ) := (x.1%K,x.2%K)
def fiberZero (B K : ℕ) (f : ℕ × ℕ → ℂ) :=
  ∀ r ∈ lattice K, ∑ x ∈ (lattice B).filter (fun x => residue K x = r), f x = 0

theorem coarse_wave {B K : ℕ} (hb : 0 < B) {p : ℕ × ℕ}
    (hp : B ∣ p.1*K ∧ B ∣ p.2*K) (x : ℕ × ℕ) :
    wave B p x = wave B p (residue K x) := by
  have h : ∀ u n : ℕ, B ∣ u*K → rootZ B^(u*n) = rootZ B^(u*(n%K)) := by
    intro u n hu
    conv => lhs; rw [← Nat.mod_add_div n K,mul_add,← mul_assoc,pow_add,pow_mul _ (u*K),
      (root_order hb _).mpr hu,one_pow,mul_one]
  simp only [wave,residue,pow_add,h p.1 x.1 hp.1,h p.2 x.2 hp.2]

theorem coarse_zero {B K : ℕ} (hb : 0 < B) (hk : 0 < K)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero B K f) {p : ℕ × ℕ}
    (hp : B ∣ p.1*K ∧ B ∣ p.2*K) : coeff B f p = 0 := by
  have hr : ∀ x ∈ lattice B, residue K x ∈ lattice K :=
    fun x _ => mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ hk),mem_range.mpr (Nat.mod_lt _ hk)⟩
  unfold coeff
  rw [← sum_fiberwise_of_maps_to hr]
  suffices ∀ r ∈ lattice K, (∑ x ∈ (lattice B).filter (fun x => residue K x = r),
      f x * (starRingEnd ℂ) (wave B p x)) = 0 by rw [sum_eq_zero this,zero_div]
  intro r hr'
  calc
    _ = (∑ x ∈ (lattice B).filter (fun x => residue K x = r), f x) *
        (starRingEnd ℂ) (wave B p r) := by
      rw [sum_mul]
      apply sum_congr rfl
      intro x hx
      rw [coarse_wave hb hp x,(mem_filter.mp hx).2]
    _ = 0 := by rw [hf r hr',zero_mul]

theorem mode_energy {e k a : ℕ} (ha : 2*a+1 ≤ k)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f) (p : ℕ × ℕ) :
    (2:ℝ)^a * (∑ x ∈ range (2^e), normSq (resonant (2^e) x (coeff (2^e) f) p)) ≤
      (2:ℝ)^e*2*normSq (coeff (2^e) f p) := by
  by_cases h : 2^e ∣ p.1*2^k ∧ 2^e ∣ p.2*2^k
  · have hz := coarse_zero (by positivity) (by positivity) hf h
    simp [resonant,hz]
  have hu := active_count ha p h
  have h' : (2:ℝ)^a * ((range (2^e)).filter (fun x => 2^e ∣ speed p x)).card ≤ (2:ℝ)^e*2 := by
    exact_mod_cast hu
  simp only [resonant,apply_ite Complex.normSq,normSq_zero,← sum_filter,
    sum_const,nsmul_eq_mul,← mul_assoc]
  exact mul_le_mul_of_nonneg_right h' (normSq_nonneg _)

/-- Dyadic low-word mixing with uniform offsets. Both sides are
unnormalized. Divide by 2^a times the number of slopes and offsets. -/
theorem low_grid_mixing {e k a : ℕ} (ha : 2*a+1 ≤ k)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f) :
    (2:ℝ)^a * (∑ x ∈ range (2^e), energy (2^e) (lineMean (2^e) x f)) ≤
      (2:ℝ)^e*2*energy (2^e) f := by
  have hb : 0 < (2:ℕ)^e := by positivity
  have h₀ : energy (2^e) f = ((↑((2:ℕ)^e)):ℝ)^2 * energy (2^e) (coeff (2^e) f) := by
    rw [← grid_parseval hb]
    apply sum_congr rfl
    intro x hx
    rw [grid_inversion hb f hx]
  have h₁ : ∀ x, energy (2^e) (lineMean (2^e) x f) =
      ((↑((2:ℕ)^e)):ℝ)^2 * energy (2^e) (resonant (2^e) x (coeff (2^e) f)) := by
    intro x
    rw [← grid_parseval hb]
    exact congrArg (energy (2^e)) (funext (line_projection hb x f))
  simp only [h₀,h₁,← mul_sum]
  rw [mul_left_comm, mul_left_comm ((2:ℝ)^e*2)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  unfold energy
  rw [sum_comm,mul_sum,mul_sum]
  exact sum_le_sum (fun p _ => mode_energy ha hf p)
end
end AuxNiceness.C3

/- Offsets -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def offsets (P B x : ℕ) := (x^2/P%B,x^3/P%B)
def actualLine (P B x : ℕ) (f : ℕ × ℕ → ℂ) :=
  (∑ z ∈ range B, f (offsets P B (x+P*z))) / (B:ℂ)

theorem actual_line {B P : ℕ} (hp : 0 < P) (hd : B ∣ P)
    (x : ℕ) (f : ℕ × ℕ → ℂ) :
    actualLine P B x f = lineMean B (x%B) f (offsets P B x) := by
  unfold actualLine lineMean
  congr 1
  apply sum_congr rfl
  intro z _
  congr 1
  unfold offsets move
  dsimp only
  rw [square_lift hp hd,cube_lift hp hd]
  have h : Nat.ModEq B x (x%B) := by unfold Nat.ModEq; simp
  have h' : ∀ n, Nat.ModEq B n (n%B) := by intro n; unfold Nat.ModEq; simp
  exact Prod.ext ((h' _).add ((h.mul_left 2).mul_right z))
    ((h' _).add (((h.pow 2).mul_left 3).mul_right z))

theorem mean_unit {B : ℕ} (hb : 0 < B) (f : ℕ × ℕ → ℂ)
    (hf : ∀ x ∈ lattice B, ‖f x‖ ≤ 1) (a : ℕ) (c : ℕ × ℕ) :
    normSq (lineMean B a f c) ≤ 1 := by
  rw [normSq_eq_norm_sq]
  apply pow_le_one₀ (norm_nonneg _)
  unfold lineMean
  rw [norm_div,Complex.norm_natCast,div_le_one (by positivity)]
  apply (norm_sum_le _ _).trans
  apply (sum_le_card_nsmul _ _ 1 (fun z _ => hf _ (mem_product.mpr
    ⟨mem_range.mpr (Nat.mod_lt _ hb),mem_range.mpr (Nat.mod_lt _ hb)⟩))).trans
  simp

theorem shift_loss (f : ℕ → ℝ) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (P t : ℕ) :
    (∑ x ∈ range P, f x) ≤ t + ∑ x ∈ range P, f (x+t) := by
  have he := sum_range_add f t P
  have h₁ := sum_le_sum_of_subset_of_nonneg (f:=f) (range_mono (show P ≤ t+P by omega))
    (fun i _ _ => (hf i).1)
  rw [he] at h₁
  apply h₁.trans
  apply add_le_add
  · simpa using (sum_le_card_nsmul (range t) f 1 (fun x _ => (hf x).2))
  · simp only [add_comm t]; exact le_rfl

theorem residue_average {B P : ℕ} (_hb : 0 < B) (hd : B ∣ P) (g : ℕ → ℝ) :
    (B:ℝ)*(∑ x ∈ range P, g (x%B)) = P*(∑ a ∈ range B, g a) := by
  obtain ⟨n,rfl⟩ := hd
  have h : ∀ j, (∑ x ∈ range (B*j), g (x%B)) = (j:ℝ)*(∑ a ∈ range B, g a) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.mul_succ,sum_range_add,ih,Nat.cast_succ,add_mul,one_mul]
      congr 1
      apply sum_congr rfl
      intro x hx
      rw [add_comm,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp hx)]
  rw [h,Nat.cast_mul,mul_assoc]

theorem offset_replacement {P B Y : ℕ} (hb : 0 < B) (hy : 0 < Y) (hd : B ∣ P)
    (F : ℕ → ℕ × ℕ → ℝ) (hf : ∀ a c, 0 ≤ F a c ∧ F a c ≤ 1)
    (δ : ℕ → ℝ)
    (tv : ∀ w ∈ range P, ∀ G : ℕ × ℕ → ℝ, (∀ c, 0 ≤ G c ∧ G c ≤ 1) →
      (∑ y ∈ range Y, G (offsets P B (w+B*y))) ≤
        Y * ((∑ c ∈ lattice B, G c)/(B:ℝ)^2 + δ w)) :
    (∑ x ∈ range P, F (x%B) (offsets P B x)) ≤
      B*(Y:ℝ) + (∑ w ∈ range P, δ w) +
      P * (∑ a ∈ range B, ∑ c ∈ lattice B, F a c)/(B:ℝ)^3 := by
  let f := fun x => F (x%B) (offsets P B x)
  have h : ∀ y ∈ range Y, (∑ x ∈ range P, f x) ≤
      (B:ℝ)*Y + ∑ w ∈ range P, F (w%B) (offsets P B (w+B*y)) := by
    intro y hy'
    apply (shift_loss f (fun x => hf _ _) P (B*y)).trans
    apply add_le_add
    · exact_mod_cast Nat.mul_le_mul_left B (mem_range.mp hy').le
    · simp [f,Nat.add_mul_mod_self_left]
  have hh := sum_le_sum h
  rw [sum_const,nsmul_eq_mul,card_range,sum_add_distrib,sum_const,nsmul_eq_mul,
    card_range,sum_comm] at hh
  have ht := sum_le_sum (s:=range P) (fun w hw => tv w hw (F (w%B)) (hf _))
  rw [← mul_sum,sum_add_distrib] at ht
  have he := residue_average hb hd (fun a => (∑ c ∈ lattice B, F a c)/(B:ℝ)^2)
  simp only [div_eq_mul_inv,← sum_mul] at he
  have hn : (∑ x ∈ range P, (∑ c ∈ lattice B, F (x%B) c)/(B:ℝ)^2) =
      P*(∑ a ∈ range B, ∑ c ∈ lattice B, F a c)/(B:ℝ)^3 := by
    simp only [div_eq_mul_inv,← sum_mul]
    apply mul_left_cancel₀ (by positivity : (B:ℝ) ≠ 0)
    rw [he]
    field_simp
  rw [hn] at ht
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<Y)
  unfold f at hh
  linarith only [hh,ht]
end
end AuxNiceness.C3

/- ActualMix -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def hits (P B Y w : ℕ) (c : ℕ × ℕ) :=
  ((range Y).filter (fun y => offsets P B (w+B*y) = c)).card

def offsetTV (P B Y w : ℕ) : ℝ :=
  ∑ c ∈ lattice B, max (((hits P B Y w c):ℝ)/Y - 1/(B:ℝ)^2) 0

theorem offset_tv {P B Y : ℕ} (hb : 0 < B) (hy : 0 < Y) (w : ℕ)
    (G : ℕ × ℕ → ℝ) (h : ∀ c, 0 ≤ G c ∧ G c ≤ 1) :
    (∑ y ∈ range Y, G (offsets P B (w+B*y))) ≤
      Y * ((∑ c ∈ lattice B, G c)/(B:ℝ)^2 + offsetTV P B Y w) := by
  have hr : ∀ y ∈ range Y, offsets P B (w+B*y) ∈ lattice B :=
    fun _ _ => mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ hb),mem_range.mpr (Nat.mod_lt _ hb)⟩
  rw [← sum_fiberwise_of_maps_to hr,offsetTV,div_eq_mul_inv,sum_mul,← sum_add_distrib,mul_sum]
  apply sum_le_sum
  intro c _
  have he : (∑ y ∈ (range Y).filter (fun y => offsets P B (w+B*y) = c),
      G (offsets P B (w+B*y))) = (hits P B Y w c:ℝ)*G c := by
    rw [hits, ← nsmul_eq_mul,← sum_const]
    exact sum_congr rfl (fun i hi => congrArg G (mem_filter.mp hi).2)
  rw [he]
  let d := (hits P B Y w c:ℝ)/Y - 1/(B:ℝ)^2
  have hu : d*G c ≤ max d 0 :=
    (mul_le_mul_of_nonneg_right (le_max_left _ _) (h c).1).trans
      (mul_le_of_le_one_right (le_max_right _ _) (h c).2)
  apply le_trans _ (mul_le_mul_of_nonneg_left (add_le_add le_rfl hu)
    (by positivity : (0:ℝ) ≤ Y))
  unfold d
  exact le_of_eq (by field_simp; ring)

theorem uniform_energy {e k a : ℕ} (ha : 2*a+1 ≤ k)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f)
    (h : ∀ c ∈ lattice (2^e), ‖f c‖ ≤ 1) :
    (∑ x ∈ range (2^e), energy (2^e) (lineMean (2^e) x f)) ≤
      ((2:ℝ)^e)^3 * (2/(2:ℝ)^a) := by
  have hu : energy (2^e) f ≤ ((2:ℝ)^e)^2 := by
    apply (sum_le_card_nsmul (lattice (2^e)) (fun x => normSq (f x)) 1
      (fun i hi => by rw [normSq_eq_norm_sq]; exact pow_le_one₀ (norm_nonneg _) (h i hi))).trans
    simp [lattice,sq]
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<2^a)
  apply (low_grid_mixing ha hf).trans
  apply (mul_le_mul_of_nonneg_left hu (by positivity : (0:ℝ) ≤ 2^e*2)).trans
  exact le_of_eq (by field_simp)

theorem actual_mixing {P Y e k a : ℕ} (ha : 2*a+1 ≤ k) (hp : 0 < P)
    (hy : 0 < Y) (hd : 2^e ∣ P)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f)
    (h : ∀ c ∈ lattice (2^e), ‖f c‖ ≤ 1) :
    (∑ x ∈ range P, normSq (actualLine P (2^e) x f)) ≤
      (2:ℝ)^e*Y + (∑ w ∈ range P, offsetTV P (2^e) Y w) + P*(2/(2:ℝ)^a) := by
  have hb : 0 < (2:ℕ)^e := by positivity
  have ht := offset_replacement hb hy hd
    (fun x c => normSq (lineMean (2^e) x f c))
    (fun x c => ⟨normSq_nonneg _,mean_unit hb f h x c⟩) (offsetTV P (2^e) Y)
    (fun w _ => offset_tv hb hy w)
  simp only [actual_line hp hd,Nat.cast_pow,Nat.cast_ofNat] at ht ⊢
  apply ht.trans
  apply add_le_add le_rfl
  rw [div_le_iff₀ (by positivity),mul_assoc, mul_comm (2/(2:ℝ)^a)]
  exact mul_le_mul_of_nonneg_left (uniform_energy ha hf h) (by positivity)

theorem weighted_mixing {P Y e k a : ℕ} (ha : 2*a+1 ≤ k) (hp : 0 < P)
    (hy : 0 < Y) (hd : 2^e ∣ P)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f)
    (h : ∀ c ∈ lattice (2^e), ‖f c‖ ≤ 1)
    (w : ℕ → ℂ) (hw : ∀ x ∈ range P, ‖w x‖ ≤ 1) :
    ‖∑ x ∈ range P, w x * actualLine P (2^e) x f‖^2 ≤
      P * ((2:ℝ)^e*Y + (∑ u ∈ range P, offsetTV P (2^e) Y u) + P*(2/(2:ℝ)^a)) := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2).trans
  simp only [norm_mul]
  apply (sum_mul_sq_le_sq_mul_sq (range P) (fun x => ‖w x‖)
    (fun x => ‖actualLine P (2^e) x f‖)).trans
  simp only [Complex.sq_norm]
  have hu : (∑ x ∈ range P, normSq (w x)) ≤ (P:ℝ) := by
    simpa using (sum_le_card_nsmul (range P) (fun x => normSq (w x)) 1
      (fun x hx => by rw [normSq_eq_norm_sq]; exact pow_le_one₀ (norm_nonneg _) (hw x hx)))
  exact mul_le_mul hu (actual_mixing ha hp hy hd hf h)
    (sum_nonneg (fun _ _ => normSq_nonneg _)) (by positivity)
end
end AuxNiceness.C3

/- Gauss -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem complete_shift {P : ℕ} (f : ℕ → ℂ) (per : ∀ x, f (P+x) = f x) (t : ℕ) :
    (∑ x ∈ range P, f (t+x)) = ∑ x ∈ range P, f x := by
  have h := sum_range_add f t P
  rw [add_comm t P,sum_range_add] at h
  simp only [per] at h
  rw [add_comm] at h
  exact (add_left_cancel h).symm

theorem resonant_size {P : ℕ} (hp : 0 < P) (A : ℕ) :
    ((range P).filter (fun t => P ∣ A*t)).card ≤ Nat.gcd P A := by
  let g := Nat.gcd P A
  let m := P/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hp
  have hm : g*m=P := Nat.mul_div_cancel' (Nat.gcd_dvd_left P A)
  have hm' : 0 < m := by
    by_contra! h
    rw [Nat.eq_zero_of_le_zero h,mul_zero] at hm
    omega
  have hd : ∀ t, P ∣ A*t → m ∣ t := by
    intro t ht
    apply (Nat.coprime_div_gcd_div_gcd hg).dvd_of_dvd_mul_left
    apply Nat.dvd_of_mul_dvd_mul_left hg
    rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left P A),← mul_assoc,
        Nat.mul_div_cancel' (Nat.gcd_dvd_right P A)]
    exact ht
  rw [← card_range (Nat.gcd P A)]
  apply card_le_card_of_injOn (fun t => t/m)
  · intro t ht
    apply mem_range.mpr
    rw [Nat.div_lt_iff_lt_mul hm',hm]
    exact mem_range.mp (mem_filter.mp ht).1
  · intro i hi j hj he
    have hx := Nat.mul_div_cancel' (hd i (mem_filter.mp hi).2)
    have hy := Nat.mul_div_cancel' (hd j (mem_filter.mp hj).2)
    exact hx.symm.trans ((congrArg (m * ·) he).trans hy)

def chirp (P A D C x : ℕ) := rootZ P ^ (A*x^2+D*x+C)

theorem chirp_period {P : ℕ} (hp : 0 < P) (A D C x : ℕ) :
    chirp P A D C (P+x) = chirp P A D C x := by
  unfold chirp
  rw [show A*(P+x)^2+D*(P+x)+C = A*x^2+D*x+C+P*(A*P+2*A*x+D) by ring,
    pow_add,pow_mul,(root_order hp _).mpr (dvd_refl _),one_pow,mul_one]

theorem chirp_diff (P A D C x t : ℕ) :
    chirp P A D C (x+t)*(starRingEnd ℂ) (chirp P A D C x) =
      rootZ P ^ (A*t^2+D*t) * (rootZ P ^ (2*A*t))^x := by
  unfold chirp
  rw [show A*(x+t)^2+D*(x+t)+C = A*t^2+D*t+(2*A*t)*x+(A*x^2+D*x+C) by ring,
    pow_add, mul_assoc, map_pow,← mul_pow,root_unit,one_pow,mul_one,pow_add,pow_mul _ (2*A*t)]

theorem quadratic_energy {P : ℕ} (hp : 0 < P) (A D C : ℕ) :
    normSq (∑ x ∈ range P, chirp P A D C x) ≤ (Nat.gcd P (2*A):ℝ)*P := by
  let f := chirp P A D C
  have he : (∑ x ∈ range P, f x)*(starRingEnd ℂ) (∑ x ∈ range P, f x) =
      ∑ t ∈ range P, rootZ P^(A*t^2+D*t) * (if P ∣ 2*A*t then (P:ℂ) else 0) := by
    rw [map_sum,mul_sum]
    calc
      _ = ∑ x ∈ range P, ∑ t ∈ range P, f (x+t)*(starRingEnd ℂ) (f x) := by
        apply sum_congr rfl
        intro x _
        rw [← sum_mul,complete_shift f (chirp_period hp A D C) x]
      _ = _ := by
        rw [sum_comm]
        apply sum_congr rfl
        intro t _
        have hz : (rootZ P ^ (2*A*t))^P = 1 := by
          rw [← pow_mul,root_order hp]
          exact dvd_mul_left _ _
        simp only [f,chirp_diff,← mul_sum,root_filter hp hz,root_order hp]
        split <;> simp
  rw [Complex.mul_conj] at he
  have hu : ‖rootZ P‖ = 1 := by
    have h := congrArg (fun z : ℂ => ‖z‖) (root_unit P)
    simp only [norm_mul, Complex.norm_conj,norm_one] at h
    nlinarith [norm_nonneg (rootZ P)]
  have ht := congrArg (fun z : ℂ => ‖z‖) he
  simp only [Complex.norm_real, Real.norm_eq_abs,abs_of_nonneg (normSq_nonneg _)] at ht
  change normSq (∑ x ∈ range P, f x) ≤ _
  rw [ht]
  apply (norm_sum_le _ _).trans
  simp only [norm_mul,Complex.norm_pow,hu,one_pow,one_mul,apply_ite (fun z : ℂ => ‖z‖),
    Complex.norm_natCast,norm_zero,← sum_filter,sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (resonant_size hp _)) (by positivity)
end
end AuxNiceness.C3

/- Correlation -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def offsetWave (P B h l w y : ℕ) :=
  rootZ (P*B) ^ (h*(w+B*y)^2 + l*(w+B*y)^3)

theorem root_scale {P B : ℕ} (hb : 0 < B) : rootZ (P*B)^B = rootZ P := by
  unfold rootZ
  rw [← Complex.exp_nat_mul,Nat.cast_mul]
  congr 1
  have hB : (B:ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  by_cases h : P=0
  · simp [h]
  have hP : (P:ℂ) ≠ 0 := by exact_mod_cast h
  field_simp

theorem offset_phase {P B : ℕ} (hb : 0 < B) (h l w y v : ℕ) :
    offsetWave P B h l w (y+v)*(starRingEnd ℂ) (offsetWave P B h l w y) =
    chirp P (3*l*v) (v*(2*h+3*l*B*v)) (h*B*v^2+l*B^2*v^3) (B*y+w) := by
  let X := w+B*y
  let D := v*(2*h+3*l*B*v)
  let C := h*B*v^2+l*B^2*v^3
  have he : h*(w+B*(y+v))^2+l*(w+B*(y+v))^3 =
      B*(3*l*v*(B*y+w)^2+D*(B*y+w)+C)+(h*X^2+l*X^3) := by unfold X D C; ring
  unfold offsetWave
  rw [he,pow_add,mul_assoc,map_pow]
  change _ * (rootZ (P*B)^(h*X^2+l*X^3) * (starRingEnd ℂ) (rootZ (P*B))^(h*X^2+l*X^3)) = _
  rw [← mul_pow,root_unit,one_pow,mul_one,pow_mul,root_scale hb]
  rfl

theorem offset_correlation {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (h l y v : ℕ) :
    normSq (∑ w ∈ range P, offsetWave P B h l w (y+v)*
      (starRingEnd ℂ) (offsetWave P B h l w y)) ≤ (Nat.gcd P (6*l*v):ℝ)*P := by
  simp only [offset_phase hb]
  rw [complete_shift _ (chirp_period hp _ _ _) (B*y),show 6*l*v=2*(3*l*v) by ring]
  exact quadratic_energy hp _ _ _

theorem linear_vanish {P : ℕ} (hp : 0 < P) (D C : ℕ) (hd : ¬ P ∣ D) :
    (∑ x ∈ range P, chirp P 0 D C x) = 0 := by
  have hz : (rootZ P ^ D)^P = 1 := by
    rw [← pow_mul,root_order hp]
    exact dvd_mul_left _ _
  simp only [chirp,zero_mul,zero_add,pow_add,pow_mul _ D,← sum_mul,root_filter hp hz]
  simp [root_order hp,hd]

theorem offset_linear {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (h y v : ℕ)
    (hd : ¬P ∣ 2*h*v) :
    (∑ w ∈ range P, offsetWave P B h 0 w (y+v)*
      (starRingEnd ℂ) (offsetWave P B h 0 w y)) = 0 := by
  simp only [offset_phase hb, mul_zero,zero_mul,add_zero]
  rw [complete_shift _ (chirp_period hp _ _ _) (B*y),mul_comm v]
  exact linear_vanish hp _ _ hd
end
end AuxNiceness.C3

/- PairEnergy -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem pair_energy (P Y : ℕ) (F : ℕ → ℕ → ℂ)
    (hu : ∀ w y, normSq (F w y) = 1)
    (D : ℕ → ℝ) (hd : ∀ v, 0 ≤ D v)
    (bound : ∀ y v, 0 < v → (∑ w ∈ range P, F w (y+v)*(starRingEnd ℂ) (F w y)).re ≤ D v) :
    (∑ w ∈ range P, normSq (∑ y ∈ range Y, F w y)) ≤
      Y*((P:ℝ)+2*∑ i ∈ range Y, D (i+1)) := by
  have aux : ∀ n ≤ Y, (∑ w ∈ range P, normSq (∑ y ∈ range n, F w y)) ≤
      n*((P:ℝ)+2*∑ i ∈ range Y, D (i+1)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have ht : (∑ w ∈ range P, (F w n * (starRingEnd ℂ) (∑ y ∈ range n, F w y)).re) ≤
          ∑ i ∈ range Y, D (i+1) := by
        simp only [map_sum,mul_sum,Complex.re_sum]
        rw [sum_comm]
        apply le_trans _ (sum_le_sum_of_subset_of_nonneg (range_mono (show n ≤ Y by omega))
          (fun i _ _ => hd (i+1)))
        rw [← sum_range_reflect (fun i => D (i+1)) n]
        apply sum_le_sum
        intro y hy
        have := mem_range.mp hy
        rw [← Complex.re_sum]
        simpa only [show y+(n-1-y+1)=n by omega] using bound y (n-1-y+1) (by omega)
      simp only [sum_range_succ _ n,add_comm _ (F _ n),normSq_add,hu,
        sum_add_distrib, ← mul_sum,sum_const,card_range,nsmul_eq_mul,mul_one,Nat.cast_succ]
      linarith only [ht,ih (by omega)]
  exact aux Y le_rfl

theorem offset_unit (P B h l w y : ℕ) : normSq (offsetWave P B h l w y) = 1 := by
  have hu : normSq (rootZ (P*B)) = 1 := by
    apply Complex.ofReal_injective
    rw [← Complex.mul_conj,root_unit,Complex.ofReal_one]
  rw [offsetWave,map_pow,hu,one_pow]

theorem offset_energy {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (Y h l : ℕ) :
    (∑ w ∈ range P, normSq (∑ y ∈ range Y, offsetWave P B h l w y)) ≤
      Y*((P:ℝ)+2*∑ i ∈ range Y, Real.sqrt ((Nat.gcd P (6*l*(i+1)):ℝ)*P)) := by
  apply pair_energy P Y _ (offset_unit _ _ _ _)
    (fun v => Real.sqrt ((Nat.gcd P (6*l*v):ℝ)*P)) (fun _ => by positivity)
  intro y v _
  apply (Complex.re_le_norm _).trans
  rw [← Real.sqrt_sq (norm_nonneg _),Complex.sq_norm]
  exact Real.sqrt_le_sqrt (offset_correlation hp hb h l y v)
end
end AuxNiceness.C3

/- Divisors -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def divisorsOf (P : ℕ) := (range (P+1)).filter (fun d => d ∣ P)

theorem gcd_product {P : ℕ} (hp : 0 < P) (a b : ℕ) :
    Nat.gcd P (a*b) ≤ Nat.gcd P a * Nat.gcd P b := by
  apply Nat.le_of_dvd (Nat.mul_pos (Nat.gcd_pos_of_pos_left _ hp) (Nat.gcd_pos_of_pos_left _ hp))
  apply dvd_trans (Nat.dvd_gcd_mul_gcd_iff_dvd_mul.mpr (Nat.gcd_dvd_right P (a*b)))
  exact Nat.mul_dvd_mul (Nat.gcd_dvd_gcd_of_dvd_left _ (Nat.gcd_dvd_left _ _))
    (Nat.gcd_dvd_gcd_of_dvd_left _ (Nat.gcd_dvd_left _ _))

theorem multiples_count {d : ℕ} (hd : 0 < d) (Y : ℕ) :
    ((range Y).filter (fun i => d ∣ i+1)).card ≤ Y/d := by
  rw [← card_range (Y/d)]
  apply card_le_card_of_injOn (fun i => (i+1)/d-1)
  · intro i hi
    obtain ⟨hi,h⟩ := mem_filter.mp hi
    have hu : (i+1)/d ≤ Y/d := Nat.div_le_div_right (show i+1 ≤ Y from mem_range.mp hi)
    have hv := Nat.div_pos (Nat.le_of_dvd (by omega : 0 < i+1) h) hd
    exact mem_range.mpr (show (i+1)/d-1 < Y/d by omega)
  · intro i hi j hj he
    have h₁ := (mem_filter.mp hi).2
    have h₂ := (mem_filter.mp hj).2
    have hi' := Nat.div_pos (Nat.le_of_dvd (by omega : 0 < i+1) h₁) hd
    have hj' := Nat.div_pos (Nat.le_of_dvd (by omega : 0 < j+1) h₂) hd
    dsimp only at he
    have he' : (i+1)/d=(j+1)/d := by omega
    have h := congrArg (· * d) he'
    rw [Nat.div_mul_cancel h₁,Nat.div_mul_cancel h₂] at h
    omega

theorem gcd_sum {P : ℕ} (hp : 0 < P) (Y : ℕ) :
    (∑ i ∈ range Y, Nat.gcd P (i+1)) ≤ (divisorsOf P).card * Y := by
  calc
    _ ≤ ∑ i ∈ range Y, ∑ d ∈ divisorsOf P, if d ∣ i+1 then d else 0 := by
      apply sum_le_sum
      intro i _
      have hm : Nat.gcd P (i+1) ∈ divisorsOf P :=
        mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (Nat.gcd_le_left _ hp)),Nat.gcd_dvd_left _ _⟩
      have hh := single_le_sum (f:=fun d => if d ∣ i+1 then d else 0)
        (fun _ _ => Nat.zero_le _) hm
      simpa only [Nat.gcd_dvd_right,↓reduceIte] using hh
    _ ≤ _ := by
      rw [sum_comm]
      apply (sum_le_card_nsmul _ _ Y ?_).trans
      · simp
      intro d hd
      have h : 0 < d := Nat.pos_of_dvd_of_pos (mem_filter.mp hd).2 hp
      rw [← sum_filter,sum_const,smul_eq_mul]
      exact (Nat.mul_le_mul_right _ (multiples_count h Y)).trans (Nat.div_mul_le_self _ _)

theorem root_gcd_bound {P : ℕ} (hp : 0 < P) (l v : ℕ) :
    Real.sqrt ((Nat.gcd P (6*l*v):ℝ)*P) ≤
      Real.sqrt (6*P) * (Nat.gcd P l:ℝ) * Nat.gcd P v := by
  have h₁ := (gcd_product hp (6*l) v).trans (Nat.mul_le_mul_right _
    ((gcd_product hp 6 l).trans (Nat.mul_le_mul_right _ (Nat.gcd_le_right P (by decide : 0 < 6)))))
  have h₂ : (Nat.gcd P (6*l*v):ℝ) ≤ 6*Nat.gcd P l*Nat.gcd P v := by exact_mod_cast h₁
  have h₃ : (1:ℝ) ≤ (Nat.gcd P l:ℝ)*Nat.gcd P v := by
    exact_mod_cast Nat.mul_pos (Nat.gcd_pos_of_pos_left l hp) (Nat.gcd_pos_of_pos_left v hp)
  rw [Real.sqrt_le_iff]
  refine ⟨by positivity,?_⟩
  rw [mul_pow,mul_pow,Real.sq_sqrt (by positivity)]
  have h₄ := mul_le_mul_of_nonneg_left (show (Nat.gcd P l:ℝ)*Nat.gcd P v ≤
    ((Nat.gcd P l:ℝ)*Nat.gcd P v)^2 by nlinarith) (show 0 ≤ 6*(P:ℝ) by positivity)
  linarith only [h₄,mul_le_mul_of_nonneg_right h₂ (Nat.cast_nonneg (α:=ℝ) P)]
end
end AuxNiceness.C3

/- Spectrum -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def waveEnergy (P B Y h l : ℕ) :=
  ∑ w ∈ range P, normSq (∑ y ∈ range Y, offsetWave P B h l w y)

theorem gcd_sum_real {P : ℕ} (hp : 0 < P) (Y : ℕ) :
    (∑ i ∈ range Y, (Nat.gcd P (i+1):ℝ)) ≤ (divisorsOf P).card * (Y:ℝ) := by
  exact_mod_cast gcd_sum hp Y

theorem wave_bound {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (Y h l : ℕ) :
    waveEnergy P B Y h l ≤ (Y:ℝ)*P +
      (2*Y^2*Real.sqrt (6*P)*(divisorsOf P).card)*(Nat.gcd P l:ℝ) := by
  apply (offset_energy hp hb Y h l).trans
  have h₁ := sum_le_sum (s:=range Y) (fun i _ => root_gcd_bound hp l (i+1))
  rw [← mul_sum] at h₁
  have h₂ := h₁.trans (mul_le_mul_of_nonneg_left (gcd_sum_real hp Y) (by positivity))
  linarith only [mul_le_mul_of_nonneg_left h₂ (Nat.cast_nonneg (α:=ℝ) Y)]

/-- Positive vertical frequencies and arbitrary horizontal representatives. -/
theorem band_energy {P B : ℕ} (hp : 0 < P) (hb : 0 < B)
    (Y H : ℕ) (U : Finset ℕ) :
    (∑ h ∈ U, ∑ j ∈ range H, waveEnergy P B Y h (j+1)) ≤
      (U.card:ℝ) * H * (Y*P + 2*Y^2*Real.sqrt (6*P)*((divisorsOf P).card:ℝ)^2) := by
  rw [mul_assoc (U.card:ℝ),← nsmul_eq_mul,← sum_const]
  apply sum_le_sum
  intro h _
  apply (sum_le_sum (s:=range H) (fun i _ => wave_bound hp hb Y h (i+1))).trans
  rw [sum_add_distrib,sum_const,nsmul_eq_mul,card_range,← mul_sum]
  apply (add_le_add le_rfl (mul_le_mul_of_nonneg_left (gcd_sum_real hp H)
    (by positivity))).trans
  exact le_of_eq (by ring)

theorem linear_energy {P B Y : ℕ} (hp : 0 < P) (hb : 0 < B)
    (hy : Y < P) (h : ℕ) (hh : 0 < h) :
    waveEnergy P B Y h 0 ≤ (Y:ℝ)*P*(1+4*h) := by
  let D := fun v => if P ∣ 2*h*v then (P:ℝ) else 0
  have h₁ : ∀ y v, 0 < v → (∑ w ∈ range P, offsetWave P B h 0 w (y+v)*
      (starRingEnd ℂ) (offsetWave P B h 0 w y)).re ≤ D v := by
    intro y v _
    unfold D
    split
    · rw [Complex.re_sum]
      apply (sum_le_card_nsmul _ _ 1 ?_).trans
      · simp
      intro w _
      apply (Complex.re_le_norm _).trans
      rw [norm_mul, Complex.norm_conj]
      have hu : ∀ i, ‖offsetWave P B h 0 w i‖ = 1 := by
        intro i
        have ht := offset_unit P B h 0 w i
        rw [normSq_eq_norm_sq] at ht
        nlinarith [norm_nonneg (offsetWave P B h 0 w i)]
      rw [hu,hu,mul_one]
    · next hd => rw [offset_linear hp hb h y v hd,zero_re]
  apply (pair_energy _ _ _ (offset_unit _ _ _ _) D (fun v => by unfold D; split <;> positivity) h₁).trans
  have hc : ((range Y).filter (fun i => P ∣ 2*h*(i+1))).card ≤ 2*h := by
    apply le_trans _ ((resonant_size hp (2*h)).trans (Nat.gcd_le_right _ (by positivity)))
    apply card_le_card_of_injOn (fun x => x+1)
    · intro i hi
      obtain ⟨hi,hv⟩ := mem_filter.mp hi
      exact mem_filter.mpr ⟨mem_range.mpr (show i+1 < P by have := mem_range.mp hi; omega),hv⟩
    · exact fun _ _ _ _ he => Nat.add_right_cancel he
  unfold D
  rw [← sum_filter,sum_const,nsmul_eq_mul]
  have hd : (((range Y).filter (fun i => P ∣ 2*h*(i+1))).card:ℝ) ≤ 2*h := by exact_mod_cast hc
  linarith only [mul_le_mul_of_nonneg_right hd (show 0 ≤ (Y:ℝ)*P by positivity)]
end
end AuxNiceness.C3

/- Bands -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem dyadic_divisors (e : ℕ) : (divisorsOf (2^e)).card = e+1 := by
  have he : divisorsOf (2^e) = (range (e+1)).image (fun i => 2^i) := by
    ext d
    constructor
    · intro h
      obtain ⟨k,hk,rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp (mem_filter.mp h).2
      exact mem_image.mpr ⟨k,mem_range.mpr (by omega),rfl⟩
    · intro h
      obtain ⟨k,hk,rfl⟩ := mem_image.mp h
      have hh := Nat.pow_dvd_pow 2 (Nat.le_of_lt_succ (mem_range.mp hk))
      exact mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd (by positivity) hh)),hh⟩
  rw [he,card_image_of_injective,card_range]
  intro i j h
  exact le_antisymm ((Nat.pow_dvd_pow_iff_le_right (by decide : 1 < 2)).mp (dvd_of_eq h))
    ((Nat.pow_dvd_pow_iff_le_right (by decide : 1 < 2)).mp (dvd_of_eq h.symm))

theorem reverse_gcd {P B i : ℕ} (hi : i ≤ P*B) :
    Nat.gcd P (P*B-i) = Nat.gcd P i := by
  apply Nat.dvd_antisymm
  · have h := Nat.gcd_dvd_left P (P*B-i)
    exact Nat.dvd_gcd h ((Nat.dvd_sub_iff_right hi (dvd_mul_of_dvd_left h B)).mp
      (Nat.gcd_dvd_right _ _))
  · have h := Nat.gcd_dvd_left P i
    exact Nat.dvd_gcd h ((Nat.dvd_sub_iff_right hi (dvd_mul_of_dvd_left h B)).mpr
      (Nat.gcd_dvd_right _ _))

theorem reverse_energy {P B : ℕ} (hp : 0 < P) (hb : 0 < B)
    (Y H : ℕ) (hh : H ≤ P*B) (U : Finset ℕ) :
    (∑ h ∈ U, ∑ j ∈ range H, waveEnergy P B Y h (P*B-(j+1))) ≤
      (U.card:ℝ) * H * (Y*P + 2*Y^2*Real.sqrt (6*P)*((divisorsOf P).card:ℝ)^2) := by
  rw [mul_assoc (U.card:ℝ),← nsmul_eq_mul,← sum_const]
  apply sum_le_sum
  intro h _
  have h₁ := fun i (hi : i ∈ range H) => by
    have ht := wave_bound hp hb Y h (P*B-(i+1))
    rw [reverse_gcd (by have := mem_range.mp hi; omega : i+1 ≤ P*B)] at ht
    exact ht
  apply (sum_le_sum h₁).trans
  rw [sum_add_distrib,sum_const,nsmul_eq_mul,card_range,← mul_sum]
  apply (add_le_add le_rfl (mul_le_mul_of_nonneg_left (gcd_sum_real hp H)
    (by positivity))).trans
  exact le_of_eq (by ring)

theorem negative_linear {P B Y : ℕ} (hp : 0 < P) (hb : 0 < B)
    (hy : Y < P) (h : ℕ) (hh : 0 < h) (hu : h ≤ P*B) :
    waveEnergy P B Y (P*B-h) 0 ≤ (Y:ℝ)*P*(1+4*h) := by
  have he : ∀ w y, offsetWave P B (P*B-h) 0 w y =
      (starRingEnd ℂ) (offsetWave P B h 0 w y) := by
    intro w y
    let z := offsetWave P B h 0 w y
    have h₁ : offsetWave P B (P*B-h) 0 w y * z = 1 := by
      simp only [z,offsetWave,zero_mul,add_zero,← pow_add,← add_mul,Nat.sub_add_cancel hu]
      rw [root_order (Nat.mul_pos hp hb)]
      exact dvd_mul_right _ _
    have h₂ : z*(starRingEnd ℂ) z = 1 := by
      rw [Complex.mul_conj,offset_unit,Complex.ofReal_one]
    apply mul_right_cancel₀ (left_ne_zero_of_mul_eq_one h₂)
    exact h₁.trans ((mul_comm _ _).trans h₂).symm
  apply le_trans _ (linear_energy hp hb hy h hh)
  simp only [waveEnergy,he,← map_sum,Complex.normSq_eq_norm_sq,Complex.norm_conj]
  exact le_rfl
end
end AuxNiceness.C3

/- Smoothing -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def excess (P B Y w : ℕ) :=
  (lattice B).filter (fun c => 1/(B:ℝ)^2 < (hits P B Y w c:ℝ)/Y)

theorem excess_eq {P B Y : ℕ} (hb : 0 < B) (hy : 0 < Y) (w : ℕ) :
    Y*offsetTV P B Y w =
      (∑ y ∈ range Y, if offsets P B (w+B*y) ∈ excess P B Y w then (1:ℝ) else 0) -
      Y*((excess P B Y w).card/(B:ℝ)^2) := by
  have hr : ∀ y ∈ range Y, offsets P B (w+B*y) ∈ lattice B :=
    fun _ _ => mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ hb),mem_range.mpr (Nat.mod_lt _ hb)⟩
  let A := excess P B Y w
  have hc : (∑ y ∈ range Y, if offsets P B (w+B*y) ∈ A then (1:ℝ) else 0) =
      ∑ c ∈ A, (hits P B Y w c:ℝ) := by
    rw [← sum_fiberwise_of_maps_to hr]
    symm
    have hs : A ⊆ lattice B := filter_subset _ _
    have he : A = (lattice B).filter (fun c => c ∈ A) := by
      ext c
      simp only [mem_filter]
      exact (and_iff_right_of_imp (fun h => hs h)).symm
    conv => lhs; rw [he,sum_filter]
    apply sum_congr rfl
    intro c _
    simp only [hits]
    split
    · next ha =>
        symm
        rw [← mul_one (((range Y).filter (fun y => offsets P B (w+B*y) = c)).card:ℝ),
          ← nsmul_eq_mul, ← sum_const]
        exact sum_congr rfl (fun y hy' => ite_eq_left (by rw [(mem_filter.mp hy').2]; exact ha))
    · next ha =>
        symm
        exact sum_eq_zero (fun y hy' => ite_eq_right (by rw [(mem_filter.mp hy').2]; exact ha))
  have he : offsetTV P B Y w = ∑ c ∈ A, ((hits P B Y w c:ℝ)/Y-1/(B:ℝ)^2) := by
    unfold offsetTV A excess
    rw [sum_filter]
    apply sum_congr rfl
    intro c _
    split
    · next h => exact max_eq_left (by linarith)
    · next h => exact max_eq_right (by linarith)
  change _ = (∑ y ∈ range Y, if offsets P B (w+B*y) ∈ A then (1:ℝ) else 0) - Y*(A.card/(B:ℝ)^2)
  rw [hc,he,sum_sub_distrib,sum_const,nsmul_eq_mul]
  simp only [div_eq_mul_inv, ← sum_mul]
  field_simp

def bandTest (P B : ℕ) (J : Finset (ℕ × ℕ)) (c : ℕ × ℕ → ℂ) (w y : ℕ) :=
  (∑ p ∈ J, c p * offsetWave P B p.1 p.2 w y).re

theorem test_energy (P B Y w : ℕ) (J : Finset (ℕ × ℕ)) (c : ℕ × ℕ → ℂ)
    (hc : ∑ p ∈ J, normSq (c p) ≤ 1) :
    (∑ y ∈ range Y, bandTest P B J c w y) ≤
    Real.sqrt (∑ p ∈ J, normSq (∑ y ∈ range Y, offsetWave P B p.1 p.2 w y)) := by
  unfold bandTest
  rw [← Complex.re_sum,sum_comm]
  apply (Complex.re_le_norm _).trans
  apply (norm_sum_le _ _).trans
  simp only [← mul_sum,norm_mul]
  apply Real.le_sqrt_of_sq_le
  apply (sum_mul_sq_le_sq_mul_sq J (fun p => ‖c p‖)
    (fun p => ‖∑ y ∈ range Y, offsetWave P B p.1 p.2 w y‖)).trans
  simp only [Complex.sq_norm]
  exact mul_le_of_le_one_left (sum_nonneg (fun _ _ => normSq_nonneg _)) hc
end
end AuxNiceness.C3

/- TV -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

/-- A sufficient finite approximation property for unions of coarse cells.
The coefficients may depend on the union. -/
def Majorants (P B Y : ℕ) (J : Finset (ℕ × ℕ)) (δ : ℝ) :=
  ∀ A ⊆ lattice B, ∃ c : ℕ × ℕ → ℂ, (∑ p ∈ J, normSq (c p)) ≤ 1 ∧
    ∀ w ∈ range P, ∀ y ∈ range Y,
      (if offsets P B (w+B*y) ∈ A then (1:ℝ) else 0) ≤
        A.card/(B:ℝ)^2 + δ + bandTest P B J c w y

theorem sum_sqrt_bound {α : Type} (s : Finset α) (f : α → ℝ)
    (hn : ∀ i ∈ s, 0 ≤ f i) :
    ∑ i ∈ s, Real.sqrt (f i) ≤ Real.sqrt (s.card * ∑ i ∈ s, f i) := by
  apply Real.le_sqrt_of_sq_le
  have h := sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) (fun i => Real.sqrt (f i))
  have he : ∑ i ∈ s, Real.sqrt (f i)^2 = ∑ i ∈ s, f i :=
    sum_congr rfl (fun i hi => Real.sq_sqrt (hn i hi))
  rw [he] at h
  simpa using h

theorem smoothed_tv {P B Y : ℕ} (hb : 0 < B) (hy : 0 < Y)
    {J : Finset (ℕ × ℕ)} {δ : ℝ} (h : Majorants P B Y J δ) :
    ∑ w ∈ range P, offsetTV P B Y w ≤
      P*δ + Real.sqrt (P * ∑ p ∈ J, waveEnergy P B Y p.1 p.2)/Y := by
  let Q := fun w => ∑ p ∈ J, normSq (∑ y ∈ range Y, offsetWave P B p.1 p.2 w y)
  have ht : ∀ w ∈ range P, Y * offsetTV P B Y w ≤ Y*δ + Real.sqrt (Q w) := by
    intro w hw
    obtain ⟨c,hc,hu⟩ := h (excess P B Y w) (filter_subset _ _)
    have hh := sum_le_sum (hu w hw)
    rw [sum_add_distrib,sum_const,nsmul_eq_mul,card_range] at hh
    rw [excess_eq hb hy]
    unfold Q
    linarith only [hh,test_energy P B Y w J c hc]
  have hu := sum_le_sum ht
  rw [← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,card_range] at hu
  have hh := sum_sqrt_bound (range P) Q (fun w _ => sum_nonneg (fun _ _ => normSq_nonneg _))
  rw [card_range] at hh
  have he : (∑ w ∈ range P, Q w) = ∑ p ∈ J, waveEnergy P B Y p.1 p.2 := sum_comm
  rw [he] at hh
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<Y)
  rw [mul_add,mul_div_cancel₀ _ (by positivity : (Y:ℝ) ≠ 0)]
  linarith only [hu,hh]

theorem reduced_low_mixing {P Y e k a : ℕ} (ha : 2*a+1 ≤ k) (hp : 0 < P)
    (hy : 0 < Y) (hd : 2^e ∣ P)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f)
    (h : ∀ c ∈ lattice (2^e), ‖f c‖ ≤ 1)
    (w : ℕ → ℂ) (hw : ∀ x ∈ range P, ‖w x‖ ≤ 1)
    {J : Finset (ℕ × ℕ)} {δ : ℝ} (hm : Majorants P (2^e) Y J δ) :
    ‖∑ x ∈ range P, w x * actualLine P (2^e) x f‖^2 ≤
      P * ((2:ℝ)^e*Y + (P*δ + Real.sqrt (P * ∑ p ∈ J,
        waveEnergy P (2^e) Y p.1 p.2)/Y) + P*(2/(2:ℝ)^a)) := by
  apply (weighted_mixing ha hp hy hd hf h w hw).trans
  exact mul_le_mul_of_nonneg_left (add_le_add (add_le_add le_rfl
    (smoothed_tv (by positivity) hy hm)) le_rfl) (by positivity)
end
end AuxNiceness.C3

/- Rectangle -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def signedBand (M H : ℕ) :=
  (range H).image (fun j => j+1) ∪ (range H).image (fun j => M-(j+1))

def rectangle (M H : ℕ) :=
  ((insert 0 (signedBand M H)) ×ˢ (signedBand M H)) ∪
    ((signedBand M H) ×ˢ ({0} : Finset ℕ))

theorem union_weight {α : Type} [DecidableEq α] (s t : Finset α) (f : α → ℝ)
    (hf : ∀ a, 0 ≤ f a) :
    (∑ a ∈ s ∪ t, f a) ≤ (∑ a ∈ s, f a) + (∑ a ∈ t, f a) := by
  rw [← sum_union_inter]
  exact le_add_of_nonneg_right (sum_nonneg (fun a _ => hf a))

theorem signed_sum {M H : ℕ} (hh : H ≤ M) (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i) :
    (∑ j ∈ signedBand M H, f j) ≤
      (∑ i ∈ range H, f (i+1)) + (∑ i ∈ range H, f (M-(i+1))) := by
  unfold signedBand
  apply (union_weight _ _ f hf).trans
  rw [sum_image (fun i _ j _ he => Nat.add_right_cancel he), sum_image]
  intro i hi j hj he
  have := mem_range.mp hi
  have := mem_range.mp hj
  change M-(i+1)=M-(j+1) at he
  omega

def energyCap (P Y H : ℕ) : ℝ :=
  2*(2*(H:ℝ)+1)*H*(Y*P+2*Y^2*Real.sqrt (6*P)*((divisorsOf P).card:ℝ)^2) +
  2*H*Y*P*(1+4*H)

theorem rectangle_energy {P B Y H : ℕ} (hp : 0 < P) (hb : 0 < B)
    (hy : Y < P) (hh : H < P*B) :
    (∑ p ∈ rectangle (P*B) H, waveEnergy P B Y p.1 p.2) ≤ energyCap P Y H := by
  let U := insert 0 (signedBand (P*B) H)
  have hu : (U.card:ℝ) ≤ 2*H+1 := by
    have hs : (signedBand (P*B) H).card ≤ H+H := by
      unfold signedBand
      apply (card_union_le _ _).trans
      exact Nat.add_le_add (card_image_le.trans (le_of_eq (card_range H)))
        (card_image_le.trans (le_of_eq (card_range H)))
    have ht : U.card ≤ 2*H+1 := (card_insert_le 0 (signedBand (P*B) H)).trans (by omega)
    exact_mod_cast ht
  have hw : ∀ h l, 0 ≤ waveEnergy P B Y h l := fun _ _ => sum_nonneg (fun _ _ => normSq_nonneg _)
  unfold rectangle energyCap
  apply (union_weight (U ×ˢ signedBand (P*B) H) ((signedBand (P*B) H) ×ˢ ({0} : Finset ℕ)) (fun p => waveEnergy P B Y p.1 p.2) (fun p => hw p.1 p.2)).trans
  rw [sum_product,sum_product]
  apply add_le_add
  · apply (sum_le_sum (s:=U) (fun i _ => signed_sum hh.le (waveEnergy P B Y i) (hw i))).trans
    rw [sum_add_distrib]
    apply (add_le_add (band_energy hp hb Y H U) (reverse_energy hp hb Y H hh.le U)).trans
    rw [← two_mul,← mul_assoc,← mul_assoc]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hu (by norm_num)) (by positivity)) (by positivity)
  · simp only [sum_singleton]
    apply (signed_sum hh.le (fun i => waveEnergy P B Y i 0) (fun i => hw i 0)).trans
    have h₁ : (∑ i ∈ range H, waveEnergy P B Y (i+1) 0) ≤ H*((Y:ℝ)*P*(1+4*H)) := by
      conv => rhs; rw [← nsmul_eq_mul]; lhs; rw [← card_range H]
      rw [← sum_const]
      apply sum_le_sum
      intro i hi
      apply (linear_energy hp hb hy (i+1) (by omega)).trans
      have h' : ((i+1:ℕ):ℝ) ≤ H := by exact_mod_cast (mem_range.mp hi)
      exact mul_le_mul_of_nonneg_left (add_le_add le_rfl (mul_le_mul_of_nonneg_left h' (by norm_num))) (by positivity)
    have h₂ : (∑ i ∈ range H, waveEnergy P B Y (P*B-(i+1)) 0) ≤ H*((Y:ℝ)*P*(1+4*H)) := by
      conv => rhs; rw [← nsmul_eq_mul]; lhs; rw [← card_range H]
      rw [← sum_const]
      apply sum_le_sum
      intro i hi
      have hi' := mem_range.mp hi
      apply (negative_linear hp hb hy (i+1) (by omega) (by omega)).trans
      have h' : ((i+1:ℕ):ℝ) ≤ H := by exact_mod_cast hi'
      exact mul_le_mul_of_nonneg_left (add_le_add le_rfl (mul_le_mul_of_nonneg_left h' (by norm_num))) (by positivity)
    apply (add_le_add h₁ h₂).trans
    exact le_of_eq (by ring)

theorem dyadic_transfer_bound {P Y H e k a : ℕ} (ha : 2*a+1 ≤ k) (hp : 0 < P)
    (hy : 0 < Y) (hd : 2^e ∣ P) (hyp : Y < P) (hh : H < P*2^e)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f)
    (h : ∀ c ∈ lattice (2^e), ‖f c‖ ≤ 1)
    (w : ℕ → ℂ) (hw : ∀ x ∈ range P, ‖w x‖ ≤ 1)
    {δ : ℝ} (hm : Majorants P (2^e) Y (rectangle (P*2^e) H) δ) :
    ‖∑ x ∈ range P, w x * actualLine P (2^e) x f‖^2 ≤
      P * ((2:ℝ)^e*Y + (P*δ + Real.sqrt (P * energyCap P Y H)/Y) + P*(2/(2:ℝ)^a)) := by
  apply (reduced_low_mixing ha hp hy hd hf h w hw hm).trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply add_le_add _ le_rfl
  apply add_le_add le_rfl
  apply add_le_add le_rfl
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left
    (rectangle_energy hp (by positivity) hyp hh) (by positivity))
end
end AuxNiceness.C3

/- Chord -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem sine_quarter {x : ℝ} (hx : 0 ≤ x) (hu : x ≤ Real.pi/2) :
    x/4 ≤ Real.sin x := by
  have ha : |x/2| ≤ 1 := by rw [abs_of_nonneg (by positivity)]; linarith [Real.pi_le_four]
  have h := (abs_le.mp (Real.sin_bound ha)).1
  rw [abs_of_nonneg (by positivity : 0 ≤ x/2)] at h
  have h₁ := pow_le_one₀ (by positivity : 0 ≤ x/2) (by linarith [Real.pi_le_four]) (n:=2)
  have h₂ := pow_le_one₀ (by positivity : 0 ≤ x/2) (by linarith [Real.pi_le_four]) (n:=4)
  apply le_trans _ (Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) hu
    (show x/2 ≤ x by linarith))
  linarith [mul_le_mul_of_nonneg_left h₁ hx,mul_le_mul_of_nonneg_left h₂ hx]

theorem root_norm (M i : ℕ) : normSq (rootZ M^i) = 1 := by
  have h : normSq (rootZ M) = 1 := by
    apply Complex.ofReal_injective
    rw [← Complex.mul_conj,root_unit,Complex.ofReal_one]
  rw [map_pow,h,one_pow]

theorem chord {M i : ℕ} (hm : 0 < M) (hi : i < M) :
    ((min i (M-i):ℕ):ℝ)^2 ≤ (M:ℝ)^2 * normSq (rootZ M^i - 1) := by
  let x := (i:ℝ)*Real.pi/M
  let d := min i (M-i)
  have hM : (0:ℝ) < M := by positivity
  have hpi : 2 ≤ Real.pi := Real.two_le_pi
  have hd : ((d:ℝ)*Real.pi/M) ≤ Real.pi/2 := by
    rw [div_le_iff₀ hM]
    have ht : 2*(d:ℝ) ≤ M := by exact_mod_cast (by unfold d;omega : 2*d ≤ M)
    nlinarith
  have he : Real.sin ((d:ℝ)*Real.pi/M) = Real.sin x := by
    unfold d x
    rcases le_total i (M-i) with h|h
    · rw [min_eq_left h]
    · rw [min_eq_right h,Nat.cast_sub hi.le,
        show ((M:ℝ)-i)*Real.pi/M = Real.pi-i*Real.pi/M by field_simp,Real.sin_pi_sub]
  have hs := sine_quarter (by positivity) hd
  rw [he] at hs
  have ht : (d:ℝ) ≤ 2*M*Real.sin x := by
    have hh : (d:ℝ)*Real.pi ≤ 4*Real.sin x*M := (div_le_iff₀ hM).mp (by linarith)
    nlinarith [Nat.cast_nonneg (α:=ℝ) d]
  have hroot : (rootZ M^i).re = Real.cos (2*x) := by
    rw [rootZ,← Complex.exp_nat_mul,← Complex.exp_ofReal_mul_I_re]
    congr 2
    unfold x
    push_cast
    ring
  rw [normSq_sub,root_norm,normSq_one,map_one,mul_one,hroot,Real.cos_two_mul]
  have hh := pow_le_pow_left₀ (Nat.cast_nonneg (α:=ℝ) d) ht 2
  change (d:ℝ)^2 ≤ _
  linarith only [hh,congrArg (fun r : ℝ => (M:ℝ)^2*r) (Real.sin_sq_add_cos_sq x)]

def fejerRaw (M H i : ℕ) : ℝ := normSq (∑ j ∈ range H, (rootZ M^i)^j)

theorem fejer_decay {M i : ℕ} (hm : 0 < M) (hi : i < M) (H : ℕ) :
    fejerRaw M H i * ((min i (M-i):ℕ):ℝ)^2 ≤ 4*(M:ℝ)^2 := by
  apply (mul_le_mul_of_nonneg_left (chord hm hi) (normSq_nonneg _)).trans
  rw [mul_left_comm,← normSq_mul,geom_sum_mul,← pow_mul,mul_comm (4:ℝ)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have h := norm_sub_le (rootZ M^(i*H)) 1
  rw [norm_one] at h
  have hu : ‖rootZ M^(i*H)‖ = 1 := by
    have h' := root_norm M (i*H)
    rw [normSq_eq_norm_sq] at h'
    nlinarith [norm_nonneg (rootZ M^(i*H))]
  rw [normSq_eq_norm_sq]
  nlinarith [norm_nonneg (rootZ M^(i*H)-1)]
end
end AuxNiceness.C3

/- TailKernel -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
def gap (R i : ℕ) : ℝ := 1/((R:ℝ)+i) - 1/((R:ℝ)+(i+1:ℕ))
def spill (M H R i : ℕ) := if R < min i (M-i) then fejerRaw M H i else 0

theorem gap_pos {R : ℕ} (hr : 0 < R) (i : ℕ) : 0 ≤ gap R i := by
  unfold gap
  apply sub_nonneg.mpr
  apply one_div_le_one_div_of_le (by positivity)
  push_cast
  linarith

theorem gap_total {R : ℕ} (hr : 0 < R) (M : ℕ) :
    (∑ i ∈ range M, gap R i) ≤ 1/R := by
  unfold gap
  rw [sum_range_sub' (fun i => 1/((R:ℝ)+(i:ℝ))), Nat.cast_zero,add_zero]
  exact sub_le_self _ (by positivity)

theorem gap_decay {R d i : ℕ} (hr : 0 < R) (hd : R < d) (hi : i ≤ d) :
    1 ≤ 6*gap R i*(d:ℝ)^2 := by
  have h₁ : (R:ℝ)+i ≤ 2*d := by exact_mod_cast (by omega : R+i ≤ 2*d)
  have h₂ : (R:ℝ)+(i+1:ℕ) ≤ 3*d := by exact_mod_cast (by omega : R+(i+1) ≤ 3*d)
  have h := mul_le_mul h₁ h₂ (by positivity) (by positivity)
  unfold gap
  push_cast at *
  field_simp
  linarith

theorem fejer_tail {M R : ℕ} (hm : 0 < M) (hr : 0 < R) (H : ℕ) :
    (∑ i ∈ range M, spill M H R i) ≤ 48*(M:ℝ)^2/R := by
  have h : ∀ i ∈ range M, spill M H R i ≤
      24*(M:ℝ)^2*(gap R i+gap R (M-1-i)) := by
    intro i hi
    have h₁ := gap_pos hr i
    have h₂ := gap_pos hr (M-1-i)
    unfold spill
    split
    · next hd =>
      let d := min i (M-i)
      have hg : 1 ≤ 6*(gap R i+gap R (M-1-i))*(d:ℝ)^2 := by
        rcases le_total i (M-i) with he|he
        · apply (gap_decay hr hd (show i ≤ d by unfold d;omega)).trans
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right h₂)
            (by norm_num)) (by positivity)
        · apply (gap_decay hr hd (show M-1-i ≤ d by unfold d;omega)).trans
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left h₁)
            (by norm_num)) (by positivity)
      have h₃ := mul_le_mul_of_nonneg_left hg (show 0 ≤ fejerRaw M H i from normSq_nonneg _)
      have h₄ := mul_le_mul_of_nonneg_left (fejer_decay hm (mem_range.mp hi) H)
        (add_nonneg h₁ h₂)
      unfold d at h₃
      linarith only [h₃,h₄]
    · positivity
  apply (sum_le_sum h).trans
  rw [← mul_sum,sum_add_distrib,sum_range_reflect]
  apply (mul_le_mul_of_nonneg_left (add_le_add (gap_total hr M) (gap_total hr M))
    (by positivity : 0 ≤ 24*(M:ℝ)^2)).trans
  exact le_of_eq (by ring)
end
end AuxNiceness.C3

/- Kernel -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def kernel (M H i : ℕ) := fejerRaw M H i / ((M:ℝ)*H)
def symbolK (M H p : ℕ) :=
  ∑ i ∈ range M, (kernel M H i:ℂ) * rootZ M^(p*i)

theorem raw_spectrum {M H : ℕ} (hm : 0 < M) (hh : H ≤ M) (p : ℕ) :
    (∑ i ∈ range M, (fejerRaw M H i:ℂ)*rootZ M^(p*i)) =
      ∑ j ∈ range H, ∑ k ∈ range H, if (j+p)%M=k then (M:ℂ) else 0 := by
  simp only [fejerRaw,← Complex.mul_conj,map_sum,mul_sum,sum_mul]
  conv => rhs; rw [sum_comm]
  rw [sum_comm]
  apply sum_congr rfl
  intro k hk
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  have he := root_orthogonal hm (Nat.mod_lt (j+p) hm) ((mem_range.mp hk).trans_le hh)
  push_cast at he
  rw [← he]
  apply sum_congr rfl
  intro i _
  rw [pow_mul _ ((j+p)%M),root_period hm,← pow_mul _ (j+p),add_mul,pow_add _ (j*i),← pow_mul _ i j,← pow_mul _ i k,mul_comm i j,mul_comm i k]
  ring

theorem kernel_pos (M H i : ℕ) : 0 ≤ kernel M H i :=
  div_nonneg (normSq_nonneg _) (by positivity)

theorem kernel_sum {M H : ℕ} (hm : 0 < M) (hh : H ≤ M) (hp : 0 < H) :
    ∑ i ∈ range M, kernel M H i = 1 := by
  have h := raw_spectrum hm hh 0
  have hs : ∀ j ∈ range H, (∑ k ∈ range H, if (j+0)%M=k then (M:ℂ) else 0) = M := by
    intro j hj
    rw [add_zero,Nat.mod_eq_of_lt ((mem_range.mp hj).trans_le hh)]
    simp [hj]
  rw [sum_congr rfl hs,sum_const,nsmul_eq_mul,card_range] at h
  simp only [zero_mul,pow_zero,mul_one] at h
  have hv : ∑ i ∈ range M, fejerRaw M H i = (M:ℝ)*H := by
    apply Complex.ofReal_injective
    rw [Complex.ofReal_sum,h,Complex.ofReal_mul,Complex.ofReal_natCast,Complex.ofReal_natCast,
      mul_comm]
  unfold kernel
  simp only [div_eq_mul_inv,← sum_mul,hv]
  field_simp

theorem off_band {M H p : ℕ} (hh : H < M) (hp : p < M)
    (h : p ∉ insert 0 (signedBand M H)) : symbolK M H p = 0 := by
  have h₁ : H < p := by
    by_contra! he
    apply h
    by_cases he' : p = 0
    · simp [he']
    exact mem_insert_of_mem (mem_union_left _ (mem_image.mpr
      ⟨p-1,mem_range.mpr (by omega),by omega⟩))
  have h₂ : p+H < M := by
    by_contra! he
    apply h
    exact mem_insert_of_mem (mem_union_right _ (mem_image.mpr
      ⟨M-p-1,mem_range.mpr (by omega),by omega⟩))
  have he := raw_spectrum (by omega : 0 < M) hh.le p
  have hz : (∑ i ∈ range M, (fejerRaw M H i:ℂ)*rootZ M^(p*i)) = 0 := by
    rw [he]
    apply sum_eq_zero
    intro j hj
    apply sum_eq_zero
    intro k hk
    have := mem_range.mp hj
    have := mem_range.mp hk
    rw [Nat.mod_eq_of_lt (by omega : j+p<M),ite_eq_right (by omega)]
  unfold symbolK kernel
  simp only [div_eq_mul_inv,Complex.ofReal_mul]
  conv => lhs; arg 2; ext i; rw [mul_right_comm]
  rw [← sum_mul,hz,zero_mul]

theorem symbol_bound {M H : ℕ} (hm : 0 < M) (hh : H ≤ M) (hp : 0 < H) (p : ℕ) :
    normSq (symbolK M H p) ≤ 1 := by
  rw [normSq_eq_norm_sq]
  apply pow_le_one₀ (norm_nonneg _)
  apply (norm_sum_le _ _).trans
  rw [← kernel_sum hm hh hp]
  apply sum_le_sum
  intro i _
  have hu : ‖rootZ M^(p*i)‖ = 1 := by
    have h := root_norm M (p*i)
    rw [normSq_eq_norm_sq] at h
    nlinarith [norm_nonneg (rootZ M^(p*i))]
  rw [norm_mul,hu,mul_one,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (kernel_pos _ _ _)]
end
end AuxNiceness.C3

/- Convolve -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def shiftFine (M : ℕ) (x y : ℕ × ℕ) :=
  ((x.1+y.1)%M,(x.2+y.2)%M)
def massK (M H : ℕ) (y : ℕ × ℕ) := kernel M H y.1 * kernel M H y.2
def smooth (M H : ℕ) (f : ℕ × ℕ → ℝ) (x : ℕ × ℕ) :=
  ∑ y ∈ lattice M, massK M H y * f (shiftFine M x y)
def tapered (M H : ℕ) (f : ℕ × ℕ → ℝ) (p : ℕ × ℕ) :=
  coeff M (fun y => (f y:ℂ)) p * (symbolK M H p.1 * symbolK M H p.2)

theorem wave_shift {M : ℕ} (hm : 0 < M) (p x y : ℕ × ℕ) :
    wave M p (shiftFine M x y) = wave M p x * wave M p y := by
  have ht : ∀ a i j : ℕ, rootZ M^(a*((i+j)%M)) =
      rootZ M^(a*i)*rootZ M^(a*j) := by
    intro a i j
    rw [mul_comm,pow_mul,root_period hm,← pow_mul,mul_comm, mul_add,pow_add]
  simp only [wave,shiftFine,pow_add,ht]
  ring

theorem smooth_formula {M : ℕ} (hm : 0 < M) (H : ℕ) (f : ℕ × ℕ → ℝ) (x : ℕ × ℕ) :
    (smooth M H f x:ℂ) = synth M (tapered M H f) x := by
  let g := fun y => (f y:ℂ)
  have h : ∀ y, (f (shiftFine M x y):ℂ) = synth M (coeff M g) (shiftFine M x y) :=
    fun y => (grid_inversion hm g (mem_product.mpr
      ⟨mem_range.mpr (Nat.mod_lt _ hm),mem_range.mpr (Nat.mod_lt _ hm)⟩)).symm
  simp only [smooth,Complex.ofReal_sum,Complex.ofReal_mul,h,synth,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro p _
  unfold tapered symbolK
  rw [lattice,sum_product,sum_mul_sum,mul_sum,sum_mul]
  apply sum_congr rfl
  intro i _
  rw [mul_sum,sum_mul]
  apply sum_congr rfl
  intro j _
  rw [wave_shift hm]
  simp only [massK,Complex.ofReal_mul,wave,pow_add,g]
  ring

theorem band_inside {M H i : ℕ} (hh : H < M) (hi : i ∈ signedBand M H) :
    0 < i ∧ i < M := by
  rcases mem_union.mp hi with h | h <;>
    obtain ⟨j,hj,rfl⟩ := mem_image.mp h <;> have := mem_range.mp hj <;> omega

theorem rectangle_inside {M H : ℕ} (hh : H < M) :
    rectangle M H ⊆ lattice M ∧ (0,0) ∉ rectangle M H := by
  constructor
  · rintro ⟨i,j⟩ h
    simp only [rectangle,mem_union,mem_product,mem_insert,mem_singleton] at h
    simp only [lattice,mem_product,mem_range]
    rcases h with ⟨hi|hi,hj⟩|⟨hi,hj⟩
    · exact ⟨by omega,(band_inside hh hj).2⟩
    · exact ⟨(band_inside hh hi).2,(band_inside hh hj).2⟩
    · exact ⟨(band_inside hh hi).2,by omega⟩
  · have h : 0 ∉ signedBand M H := fun h => (Nat.lt_irrefl 0) (band_inside hh h).1
    simp [rectangle,h]

theorem tapered_zero {M H : ℕ} (hh : H < M) (f : ℕ × ℕ → ℝ)
    (p : ℕ × ℕ) (hp : p ∈ lattice M) (hn : p ∉ insert (0,0) (rectangle M H)) :
    tapered M H f p = 0 := by
  obtain ⟨i,j⟩ := p
  simp only [lattice,mem_product,mem_range] at hp
  simp only [mem_insert,rectangle,mem_union,mem_product,mem_singleton,Prod.mk.injEq] at hn
  simp only [tapered]
  by_cases h : i ∈ insert 0 (signedBand M H)
  · have hj : j ∉ insert 0 (signedBand M H) := by
      simp only [mem_insert] at h ⊢
      tauto
    rw [off_band hh hp.2 hj,mul_zero,mul_zero]
  · rw [off_band hh hp.1 h,zero_mul,mul_zero]
end
end AuxNiceness.C3

/- Coefficients -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem tapered_bound {M H : ℕ} (hh : H < M) (hp : 0 < H) (f : ℕ × ℕ → ℝ)
    (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    ∑ p ∈ rectangle M H, normSq (tapered M H f p) ≤ 1 := by
  have hm : 0 < M := by omega
  let g := fun i => (f i:ℂ)
  have he : energy M g ≤ (M:ℝ)^2 := by
    apply (sum_le_card_nsmul (lattice M) (fun i => normSq (g i)) 1 ?_).trans
    · simp [lattice,sq]
    intro i _
    rw [show g i = (f i:ℂ) by rfl,Complex.normSq_ofReal]
    exact (mul_le_of_le_one_right (hf i).1 (hf i).2).trans (hf i).2
  have hc : energy M (coeff M g) ≤ 1 := by
    apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ) < (M:ℝ)^2)
    rw [mul_one,← grid_parseval hm]
    apply le_trans _ he
    apply sum_le_sum
    intro i hi
    rw [grid_inversion hm g hi]
  apply le_trans _ hc
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg (f:=fun i => normSq (coeff M g i))
    (rectangle_inside hh).1 (fun _ _ _ => normSq_nonneg _))
  apply sum_le_sum
  intro p _
  rw [tapered,normSq_mul,normSq_mul]
  exact mul_le_of_le_one_right (normSq_nonneg _)
    ((mul_le_of_le_one_right (normSq_nonneg _) (symbol_bound hm hh.le hp p.2)).trans
      (symbol_bound hm hh.le hp p.1))

theorem smooth_band {M H : ℕ} (hh : H < M) (hp : 0 < H) (f : ℕ × ℕ → ℝ) (x : ℕ × ℕ) :
    smooth M H f x = (∑ i ∈ lattice M, f i)/(M:ℝ)^2 +
      (∑ p ∈ rectangle M H, tapered M H f p * wave M p x).re := by
  have hm : 0 < M := by omega
  have hs : symbolK M H 0 = 1 := by
    simp only [symbolK,zero_mul,pow_zero,mul_one,← Complex.ofReal_sum,kernel_sum hm hh.le hp,
      Complex.ofReal_one]
  have h := smooth_formula hm H f x
  unfold synth at h
  have h₀ : (0,0) ∈ lattice M := mem_product.mpr ⟨mem_range.mpr hm,mem_range.mpr hm⟩
  rw [← sum_subset (insert_subset h₀ (rectangle_inside hh).1)
    (fun p h₁ h₂ => by rw [tapered_zero hh f p h₁ h₂,zero_mul]),sum_insert (rectangle_inside hh).2] at h
  have hw : ∀ y, wave M (0,0) y = 1 := by simp [wave]
  have ht : tapered M H f (0,0) = (((∑ i ∈ lattice M, f i)/(M:ℝ)^2):ℝ) := by
    simp only [tapered,hs,mul_one,coeff,hw,map_one,Complex.ofReal_div,Complex.ofReal_sum,
      Complex.ofReal_pow,Complex.ofReal_natCast]
  rw [hw,mul_one,ht] at h
  simpa only [Complex.ofReal_re,Complex.add_re] using congrArg Complex.re h
end
end AuxNiceness.C3

/- Padding -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def edge (P R x : ℕ) : Prop := x%P < R ∨ P ≤ x%P+R
instance (P R x : ℕ) : Decidable (edge P R x) :=
  inferInstanceAs (Decidable (_ ∨ _))
def padded (P R : ℕ) (A : Finset (ℕ × ℕ)) (x : ℕ × ℕ) : ℝ :=
  if (x.1/P,x.2/P) ∈ A ∨ edge P R x.1 ∨ edge P R x.2 then 1 else 0

theorem padded_bounds (P R : ℕ) (A : Finset (ℕ × ℕ)) (x : ℕ × ℕ) :
    0 ≤ padded P R A x ∧ padded P R A x ≤ 1 := by
  unfold padded
  split <;> simp

theorem stay_cell {x y P B R : ℕ} (hp : 0 < P) (hy : y < P*B)
    (hn : min y (P*B-y) ≤ R) (he : ¬edge P R ((x+y)%(P*B))) :
    (x+y)%(P*B)/P = x/P%B := by
  unfold edge at he
  rw [Nat.mod_mul_right_mod] at he
  rw [Nat.mod_mul_right_div_self]
  let z := x+y
  have hz := Nat.mod_add_div z P
  have hu := Nat.mod_lt z hp
  change ¬(z%P < R ∨ P ≤ z%P+R) at he
  rcases le_or_gt y R with h|h
  · have hx : x = (z%P-y)+P*(z/P) := by unfold z at *;omega
    have ht : x/P = z/P := by
      conv => lhs; rw [hx,Nat.add_mul_div_left _ _ hp,Nat.div_eq_of_lt (by omega),zero_add]
    exact congrArg (· % B) ht.symm
  · have hx : x+P*B = (z%P+(P*B-y))+P*(z/P) := by unfold z at *;omega
    have ht : x/P+B = z/P := by
      rw [← Nat.add_mul_div_left x B hp,hx,Nat.add_mul_div_left _ _ hp,
        Nat.div_eq_of_lt (by omega),zero_add]
    change z/P%B = x/P%B
    rw [← ht,Nat.add_mod_right]

theorem inner_cover {P B R i j : ℕ} (hp : 0 < P) (A : Finset (ℕ × ℕ)) (n : ℕ)
    (h : offsets P B n ∈ A) (hi : i < P*B) (hj : j < P*B)
    (h₁ : min i (P*B-i) ≤ R) (h₂ : min j (P*B-j) ≤ R) :
    padded P R A (shiftFine (P*B) (n^2,n^3) (i,j)) = 1 := by
  unfold padded
  apply ite_eq_left
  simp only [shiftFine]
  by_cases he : edge P R ((n^2+i)%(P*B))
  · exact Or.inr (Or.inl he)
  by_cases he' : edge P R ((n^3+j)%(P*B))
  · exact Or.inr (Or.inr he')
  left
  rw [stay_cell hp hi h₁ he,stay_cell hp hj h₂ he']
  exact h

theorem real_blocks (n q : ℕ) (f : ℕ → ℝ) :
    ∑ i ∈ range (q*n), f i = ∑ j ∈ range n, ∑ i ∈ range q, f (q*j+i) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ, sum_range_add, ih, sum_range_succ _ n]

theorem edge_count (P R : ℕ) :
    ((range P).filter (fun i => i < R ∨ P ≤ i+R)).card ≤ 2*R := by
  rw [two_mul]
  apply (count_or (range P) (fun i => i < R) (fun i => P ≤ i+R)).trans
  apply Nat.add_le_add
  · conv => rhs; rw [← card_range R]
    exact card_le_card (fun i hi => mem_range.mpr (mem_filter.mp hi).2)
  · exact le_trans (card_le_card_of_injOn (t:=range R) (fun i => P-1-i)
      (by intro i hi; apply mem_range.mpr; obtain ⟨hi,h⟩ := mem_filter.mp hi; have := mem_range.mp hi; exact (by omega : P-1-i < R))
      (by intro i hi j hj he; simp only [mem_filter,mem_range,mem_coe] at hi hj; dsimp at he;omega))
      (le_of_eq (card_range R))

theorem edge_mass (P B R : ℕ) :
    (∑ x ∈ range (P*B), if edge P R x then (1:ℝ) else 0) ≤ B*(2*(R:ℝ)) := by
  rw [real_blocks]
  apply (sum_le_card_nsmul _ _ (2*(R:ℝ)) ?_).trans
  · simp
  intro j _
  simp only [edge,Nat.mul_add_mod_self_left]
  have hu : (∑ i ∈ range P, if i < R ∨ P ≤ i+R then (1:ℝ) else 0) ≤ 2*R := by
    rw [sum_boole]
    exact_mod_cast edge_count P R
  apply le_trans _ hu
  apply sum_le_sum
  intro i hi
  rw [Nat.mod_eq_of_lt (mem_range.mp hi)]
end
end AuxNiceness.C3

/- PadMass -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem coarse_total {P : ℕ} (hp : 0 < P) (B : ℕ) (f : ℕ → ℝ) :
    (∑ x ∈ range (P*B), f (x/P)) = P * ∑ j ∈ range B, f j := by
  rw [real_blocks,mul_sum]
  apply sum_congr rfl
  intro j _
  rw [← nsmul_eq_mul]
  conv => rhs; lhs; rw [← card_range P]
  rw [← sum_const]
  apply sum_congr rfl
  intro i hi
  rw [add_comm,Nat.add_mul_div_left _ _ hp,Nat.div_eq_of_lt (mem_range.mp hi),zero_add]

theorem coarse_pairs {P : ℕ} (hp : 0 < P) (B : ℕ) (f : ℕ × ℕ → ℝ) :
    (∑ x ∈ lattice (P*B), f (x.1/P,x.2/P)) =
      (P:ℝ)^2 * ∑ p ∈ lattice B, f p := by
  rw [lattice,lattice,sum_product,sum_product]
  simp only
  have h : ∀ i, (∑ j ∈ range (P*B), f (i/P,j/P)) = P*∑ j ∈ range B, f (i/P,j) :=
    fun i => coarse_total hp B (fun j => f (i/P,j))
  simp only [h,← mul_sum]
  rw [coarse_total hp B (fun i => ∑ j ∈ range B, f (i,j)),sq,mul_assoc]

theorem pad_mass {P B : ℕ} (hp : 0 < P) (hb : 0 < B) (R : ℕ)
    (A : Finset (ℕ × ℕ)) (ha : A ⊆ lattice B) :
    (∑ x ∈ lattice (P*B), padded P R A x)/((P*B:ℕ):ℝ)^2 ≤
      A.card/(B:ℝ)^2 + 4*R/P := by
  let f := fun p => if p ∈ A then (1:ℝ) else 0
  let g := fun i => if edge P R i then (1:ℝ) else 0
  have h : ∀ x : ℕ × ℕ, padded P R A x ≤ f (x.1/P,x.2/P) + (g x.1+g x.2) := by
    intro x
    unfold padded f g
    split_ifs <;> norm_num; tauto
  have hf := coarse_pairs hp B f
  have hf' : (∑ p ∈ lattice B, f p) = (A.card:ℝ) := by
    unfold f
    rw [sum_boole,show (lattice B).filter (· ∈ A) = A by
      ext p; simp only [mem_filter]; exact and_iff_right_of_imp (fun h => ha h)]
  rw [hf'] at hf
  have hg : (∑ x ∈ lattice (P*B), (g x.1+g x.2)) =
      2*((P*B:ℕ):ℝ)*(∑ i ∈ range (P*B), g i) := by
    rw [lattice,sum_product]
    simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,← mul_sum]
    ring
  rw [div_le_iff₀ (by positivity)]
  apply (sum_le_sum (s:=lattice (P*B)) (fun i _ => h i)).trans
  rw [sum_add_distrib,hf,hg]
  apply (add_le_add le_rfl (mul_le_mul_of_nonneg_left (edge_mass P B R) (by positivity :
    (0:ℝ) ≤ 2*((P*B:ℕ):ℝ)))).trans
  push_cast
  exact le_of_eq (by field_simp;ring)
end
end AuxNiceness.C3

/- Fejer -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def farK (M H R i : ℕ) := if R < min i (M-i) then kernel M H i else 0

theorem far_pos (M H R i : ℕ) : 0 ≤ farK M H R i := by
  unfold farK
  split
  · exact kernel_pos _ _ _
  · exact le_rfl

theorem far_budget {M H R : ℕ} (hm : 0 < M) (hp : 0 < H) (hr : 0 < R) :
    ∑ i ∈ range M, farK M H R i ≤ 48*(M:ℝ)/(R*H) := by
  have h : ∀ i, farK M H R i = spill M H R i / ((M:ℝ)*H) := by
    intro i
    unfold farK spill kernel
    split <;> simp
  simp only [h,div_eq_mul_inv,← sum_mul]
  apply (mul_le_mul_of_nonneg_right (fejer_tail hm hr H)
    (by positivity : 0 ≤ ((M:ℝ)*H)⁻¹)).trans
  exact le_of_eq (by field_simp)

theorem smoothed_cover {P B H R : ℕ} (hp : 0 < P) (hh : H < P*B) (hu : 0 < H)
    (hr : 0 < R) (A : Finset (ℕ × ℕ)) (n : ℕ) :
    (if offsets P B n ∈ A then (1:ℝ) else 0) ≤
      smooth (P*B) H (padded P R A) (n^2,n^3) + 96*((P*B:ℕ):ℝ)/(R*H) := by
  let M := P*B
  let d := if offsets P B n ∈ A then (1:ℝ) else 0
  let K := kernel M H
  let E := farK M H R
  have hm : 0 < M := by unfold M;omega
  have hs : ∑ i ∈ range M, K i = 1 := kernel_sum hm hh.le hu
  have h : ∀ y ∈ lattice M, massK M H y*d ≤
      massK M H y*padded P R A (shiftFine M (n^2,n^3) y) +
        (E y.1*K y.2+K y.1*E y.2) := by
    rintro ⟨i,j⟩ hy
    obtain ⟨hi,hj⟩ := mem_product.mp hy
    have h₁ : 0 ≤ K i := kernel_pos _ _ _
    have h₂ : 0 ≤ K j := kernel_pos _ _ _
    have h₃ : 0 ≤ E i := far_pos _ _ _ _
    have h₄ : 0 ≤ E j := far_pos _ _ _ _
    have h₅ := (padded_bounds P R A (shiftFine M (n^2,n^3) (i,j))).1
    change K i*K j*d ≤ K i*K j*_ + (E i*K j+K i*E j)
    unfold d
    split
    · next hx =>
      rw [mul_one]
      by_cases he : R < min i (M-i)
      · rw [show E i = K i from ite_eq_left he]
        exact le_add_of_nonneg_of_le (by positivity) (le_add_of_nonneg_right (by positivity))
      by_cases he' : R < min j (M-j)
      · rw [show E j = K j from ite_eq_left he']
        exact le_add_of_nonneg_of_le (by positivity) (le_add_of_nonneg_left (by positivity))
      have ht := inner_cover hp A n hx (mem_range.mp hi) (mem_range.mp hj)
        (le_of_not_gt he) (le_of_not_gt he')
      change padded P R A (shiftFine M (n^2,n^3) (i,j)) = 1 at ht
      rw [ht,mul_one]
      exact le_add_of_nonneg_right (by positivity)
    · rw [mul_zero]; positivity
  have ht := sum_le_sum h
  have hk : (∑ y ∈ lattice M, massK M H y) = 1 := by
    rw [lattice,sum_product]
    change (∑ i ∈ range M, ∑ j ∈ range M, K i*K j) = 1
    rw [← sum_mul_sum,hs,mul_one]
  have he : (∑ y ∈ lattice M, (E y.1*K y.2+K y.1*E y.2)) =
      2*∑ i ∈ range M, E i := by
    rw [sum_add_distrib,lattice,sum_product,sum_product,← sum_mul_sum,← sum_mul_sum,
      hs,mul_one,one_mul,two_mul]
  rw [← sum_mul,hk,one_mul,sum_add_distrib,he] at ht
  apply ht.trans
  apply add_le_add le_rfl
  apply (mul_le_mul_of_nonneg_left (far_budget hm hu hr) (by norm_num : (0:ℝ) ≤ 2)).trans
  unfold M
  exact le_of_eq (by ring)
end
end AuxNiceness.C3

/- Majorize -/
namespace AuxNiceness.C3
open Finset
noncomputable section
def padError (P B H R : ℕ) : ℝ := 4*R/(P:ℝ) + 96*((P*B:ℕ):ℝ)/(R*H)

theorem fejer_majorants {P B H R : ℕ} (hp : 0 < P) (hb : 0 < B)
    (hh : H < P*B) (hu : 0 < H) (hr : 0 < R) (Y : ℕ) :
    Majorants P B Y (rectangle (P*B) H) (padError P B H R) := by
  intro A ha
  refine ⟨tapered (P*B) H (padded P R A),tapered_bound hh hu _ (padded_bounds P R A),?_⟩
  intro w _ y _
  have h := smoothed_cover hp hh hu hr A (w+B*y)
  rw [smooth_band hh hu] at h
  apply h.trans
  let c := tapered (P*B) H (padded P R A)
  have he : (∑ p ∈ rectangle (P*B) H, c p * wave (P*B) p ((w+B*y)^2,(w+B*y)^3)).re =
      bandTest P B (rectangle (P*B) H) c w y := rfl
  unfold c at he
  rw [he]
  unfold padError
  linarith only [pad_mass hp hb R A ha]

theorem fejer_tv {P B Y H R : ℕ} (hp : 0 < P) (hb : 0 < B)
    (hy : 0 < Y) (hyp : Y < P) (hh : H < P*B) (hu : 0 < H) (hr : 0 < R) :
    (∑ x ∈ range P, offsetTV P B Y x) ≤
      P*padError P B H R + Real.sqrt (P*energyCap P Y H)/Y := by
  apply (smoothed_tv hb hy (fejer_majorants hp hb hh hu hr Y)).trans
  apply add_le_add le_rfl
  exact div_le_div_of_nonneg_right (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left
    (rectangle_energy hp hb hyp hh) (by positivity))) (by positivity)

/-- The low pair estimate with no approximation or distribution assumptions. -/
theorem low_pair_bound {P Y H R e k a : ℕ} (ha : 2*a+1 ≤ k) (hp : 0 < P)
    (hy : 0 < Y) (hd : 2^e ∣ P) (hyp : Y < P) (hh : H < P*2^e)
    (hu : 0 < H) (hr : 0 < R)
    {f : ℕ × ℕ → ℂ} (hf : fiberZero (2^e) (2^k) f)
    (h : ∀ c ∈ lattice (2^e), ‖f c‖ ≤ 1)
    (w : ℕ → ℂ) (hw : ∀ x ∈ range P, ‖w x‖ ≤ 1) :
    ‖∑ x ∈ range P, w x * actualLine P (2^e) x f‖^2 ≤
      P * ((2:ℝ)^e*Y + (P*padError P (2^e) H R + Real.sqrt (P * energyCap P Y H)/Y)
        + P*(2/(2:ℝ)^a)) :=
  dyadic_transfer_bound ha hp hy hd hyp hh hf h w hw
    (fejer_majorants hp (by positivity) hh hu hr Y)
end
end AuxNiceness.C3

/- WordsGrid -/
namespace AuxNiceness.C3
open Finset

def paired (b k : ℕ) (x : ℕ × ℕ) := lowDigits b x.1 k ++ lowDigits b x.2 k

theorem low_reduce {b : ℕ} (hb : 0 < b) (n k : ℕ) :
    lowDigits b (n%b^k) k = lowDigits b n k := by
  unfold lowDigits
  apply List.map_congr_left
  intro i hi
  have h := List.mem_range.mp hi
  conv => rhs; rw [← Nat.mod_add_div n (b^k)]
  exact (digit_shift hb h _ _).symm

theorem low_cat (b n r k : ℕ) :
    lowDigits b n (r+k) = lowDigits b n r ++ lowDigits b (n/b^r) k := by
  unfold lowDigits
  rw [List.range_add,List.map_append,List.map_map]
  congr 1
  apply List.map_congr_left
  intro i _
  simp [dig,pow_add,Nat.div_div_eq_div_mul]

theorem pair_len (b k : ℕ) (x : ℕ × ℕ) : (paired b k x).length = 2*k := by
  simp [paired,lowDigits,two_mul]

theorem pair_cat {b : ℕ} (hb : 0 < b) (x : ℕ × ℕ) (r k : ℕ) :
    (paired b (r+k) x).Perm (paired b r (residue (b^r) x) ++
      paired b k (x.1/b^r,x.2/b^r)) := by
  simp only [paired,residue,low_reduce hb, low_cat b _ r k,List.append_assoc]
  apply List.Perm.append_left
  exact List.perm_append_comm_assoc _ _ _

theorem pass_perm {u v : List ℕ} (D : Finset ℕ) (h : u.Perm v) :
    pass D u = pass D v := by
  have he : u.toFinset = v.toFinset := by ext a; simp only [List.mem_toFinset,h.mem_iff]
  simp only [pass,test,he,h.nodup_iff]

theorem digit_enumerate {b : ℕ} (hb : 0 < b) (k : ℕ) (F : List ℕ → ℕ) :
    (∑ x ∈ range (b^k), F (lowDigits b x k)) = wordSum b k F := by
  induction k generalizing F with
  | zero => simp [wordSum,lowDigits]
  | succ k ih =>
    rw [pow_succ',range_blocks,sum_comm,wordSum]
    apply sum_congr rfl
    intro i hi
    rw [← ih (fun w => F (i::w))]
    apply sum_congr rfl
    intro x _
    rw [show k+1=1+k by omega,low_cat,pow_one,add_comm (b*x),Nat.add_mul_div_left _ _ hb,
      Nat.div_eq_of_lt (mem_range.mp hi),zero_add]
    simp [lowDigits,dig,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (mem_range.mp hi)]

theorem pair_average {b : ℕ} (hb : 0 < b) (D : Finset ℕ) (hd : D ⊆ range b)
    (v : List ℕ) (k : ℕ) :
    (∑ x ∈ lattice (b^k), pass D (v++paired b k x)) =
      ((b^k:ℕ):ℝ)^2 * (fill b (D.card-v.length) (2*k) * pass D v) := by
  have h : ∀ u, (∑ y ∈ range (b^k), test D (u++lowDigits b y k)) =
      (D.card-u.length).descFactorial k * test D u := by
    intro u
    rw [digit_enumerate hb k (fun w => test D (u++w)),append_count D hd]
  have ht : (∑ x ∈ lattice (b^k), test D (v++paired b k x)) =
      (D.card-v.length).descFactorial (2*k)*test D v := by
    rw [lattice,sum_product]
    simp only [paired,← List.append_assoc,h,List.length_append]
    have hl : ∀ n, (lowDigits b n k).length=k := by simp [lowDigits]
    simp only [hl,← mul_sum,h]
    rw [← mul_assoc,mul_comm _ ((D.card-v.length).descFactorial k),← Nat.sub_sub]
    by_cases hs : 2*k ≤ D.card-v.length
    · rw [two_mul] at *
      rw [join_desc hs]
    · have hz : (D.card-v.length).descFactorial (2*k) = 0 :=
        Nat.eq_zero_of_not_pos (fun h' => hs (Nat.descFactorial_pos.mp h'))
      by_cases hk : k ≤ D.card-v.length
      · have h' : (D.card-v.length-k).descFactorial k = 0 :=
          Nat.eq_zero_of_not_pos (fun h'' => by have := Nat.descFactorial_pos.mp h'';omega)
        rw [h',hz,mul_zero]
      · have h' : (D.card-v.length).descFactorial k = 0 :=
          Nat.eq_zero_of_not_pos (fun h'' => hk (Nat.descFactorial_pos.mp h''))
        rw [h',hz,zero_mul]
  unfold pass fill
  rw [← Nat.cast_sum,ht,Nat.cast_mul,Nat.cast_pow,mul_comm 2 k,pow_mul]
  field_simp
end AuxNiceness.C3

/- CenterWords -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def highPart (K : ℕ) (x : ℕ × ℕ) := (x.1/K,x.2/K)

theorem fiber_sum {K : ℕ} (hk : 0 < K) (V : ℕ) {r : ℕ × ℕ} (hr : r ∈ lattice K)
    (f : ℕ × ℕ → ℝ) :
    (∑ x ∈ (lattice (K*V)).filter (fun x => residue K x = r), f (highPart K x)) =
      ∑ y ∈ lattice V, f y := by
  have h : ∀ j i, i < K → (K*j+i)/K=j ∧ (K*j+i)%K=i := by
    intro j i hi
    rw [add_comm,Nat.add_mul_div_left _ _ hk,Nat.div_eq_of_lt hi,zero_add,
      Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi]
    simp
  simp only [lattice,mem_product,mem_range] at hr
  apply sum_bij' (fun x _ => highPart K x) (fun y _ => (K*y.1+r.1,K*y.2+r.2))
  · intro x hx
    simp only [highPart,mem_filter,lattice,mem_product,mem_range,Nat.div_lt_iff_lt_mul hk] at hx ⊢
    rw [mul_comm V K]
    exact hx.1
  · intro y hy
    apply mem_filter.mpr
    refine ⟨?_,?_⟩
    case refine_2 => simp only [residue,(h _ _ hr.1).2,(h _ _ hr.2).2,Prod.mk.eta]
    simp only [lattice,mem_product,mem_range] at hy ⊢
    exact ⟨by nlinarith [Nat.mul_le_mul_left K (show y.1+1 ≤ V from hy.1)],
      by nlinarith [Nat.mul_le_mul_left K (show y.2+1 ≤ V from hy.2)]⟩
  · intro x hx
    rw [← (mem_filter.mp hx).2]
    simp only [highPart,residue, Nat.div_add_mod,Prod.mk.eta]
  · intro y _
    simp only [highPart,(h _ _ hr.1).1,(h _ _ hr.2).1,Prod.mk.eta]
  · intros; rfl

def fluct (b k t : ℕ) (D : Finset ℕ) (x : ℕ × ℕ) :=
  let v := paired b k (residue (b^k) x)
  pass D (v++paired b t (highPart (b^k) x)) -
    fill b (D.card-v.length) (2*t)*pass D v

theorem pass_bounds (D : Finset ℕ) (u : List ℕ) : 0 ≤ pass D u ∧ pass D u ≤ 1 := by
  unfold pass test
  split <;> simp

theorem fluct_bound {b : ℕ} (hb : 0 < b) {D : Finset ℕ} (hd : D ⊆ range b)
    (k t : ℕ) (x : ℕ × ℕ) : ‖(fluct b k t D x:ℂ)‖ ≤ 1 := by
  rw [Complex.norm_real,Real.norm_eq_abs,abs_le]
  let v := paired b k (residue (b^k) x)
  have h₁ := pass_bounds D (v++paired b t (highPart (b^k) x))
  have h₂ := pass_bounds D v
  have h₃ := fill_nonneg b (D.card-v.length) (2*t)
  have hc : D.card ≤ b := (card_le_card hd).trans (le_of_eq (card_range b))
  have h₄ := fill_le_one (2*t) hb ((Nat.sub_le D.card v.length).trans hc)
  change -1 ≤ pass D (v++paired b t (highPart (b^k) x)) - fill b (D.card-v.length) (2*t)*pass D v ∧ _
  constructor
  · linarith [mul_le_of_le_one_right h₃ h₂.2]
  · exact (sub_le_self _ (mul_nonneg h₃ h₂.1)).trans h₁.2

theorem fluct_centered {b : ℕ} (hb : 0 < b) {D : Finset ℕ} (hd : D ⊆ range b)
    (k t : ℕ) : fiberZero (b^(k+t)) (b^k) (fun x => (fluct b k t D x:ℂ)) := by
  intro r hr
  rw [← Complex.ofReal_sum,pow_add]
  let v := paired b k r
  let F := fun y => pass D (v++paired b t y) - fill b (D.card-v.length) (2*t)*pass D v
  have he : (∑ x ∈ (lattice (b^k*b^t)).filter (fun x => residue (b^k) x = r),
      fluct b k t D x) = ∑ y ∈ lattice (b^t), F y := by
    rw [← fiber_sum (by positivity : 0 < b^k) _ hr F]
    apply sum_congr rfl
    intro x hx
    simp only [fluct,(mem_filter.mp hx).2,F,v]
  rw [he]
  unfold F
  rw [sum_sub_distrib,pair_average hb D hd,sum_const,nsmul_eq_mul,lattice,card_product,
    card_range,Nat.cast_mul,← sq,sub_self,Complex.ofReal_zero]
end
end AuxNiceness.C3

/- Layout -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def lowWord (b d n : ℕ) := paired b d (n^2,n^3)
def lowKeep (b r k t n : ℕ) :=
  paired b k (residue (b^k) (offsets (b^r) (b^(k+t)) n))
def lowFree (b r k t n : ℕ) :=
  paired b t (highPart (b^k) (offsets (b^r) (b^(k+t)) n))

theorem pair_reduce {b : ℕ} (hb : 0 < b) (x : ℕ × ℕ) (k : ℕ) :
    paired b k (residue (b^k) x) = paired b k x := by
  simp only [paired,residue,low_reduce hb]

theorem low_layout {b : ℕ} (hb : 0 < b) (r k t n : ℕ) :
    (lowWord b (r+k+t) n).Perm
      ((lowWord b r n ++ lowKeep b r k t n) ++ lowFree b r k t n) ∧
    (lowWord b (r+k) n).Perm (lowWord b r n ++ lowKeep b r k t n) := by
  let z := (n^2/b^r,n^3/b^r)
  have hc : ∀ m, (lowWord b (r+m) n).Perm (lowWord b r n ++ paired b m z) := by
    intro m
    have h := pair_cat hb (n^2,n^3) r m
    rw [pair_reduce hb] at h
    exact h
  have h₁ := pair_cat hb (offsets (b^r) (b^(k+t)) n) k t
  have he : offsets (b^r) (b^(k+t)) n = residue (b^(k+t)) z := rfl
  conv at h₁ => lhs; rw [he,pair_reduce hb]
  constructor
  · rw [add_assoc,List.append_assoc]
    exact (hc (k+t)).trans (List.Perm.append_left _ h₁)
  · have h₂ : residue (b^k) (offsets (b^r) (b^(k+t)) n) = residue (b^k) z := by
      rw [he]
      simp only [residue,Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow b (show k ≤ k+t by omega))]
    rw [lowKeep,h₂,pair_reduce hb]
    exact hc k

theorem low_period {b : ℕ} (hb : 0 < b) (D : Finset ℕ) (r x z : ℕ) :
    pass D (lowWord b r (b^r*z+x)) = pass D (lowWord b r x) := by
  rw [add_comm]
  have he : ∀ n, pass D (lowWord b r n) = pass D (bottom b n r) :=
    fun n => pass_perm D (bottom_perm b n r).symm
  rw [he,he,bottom_shift hb]

def lowTotal (b d : ℕ) (D : Finset ℕ) :=
  ∑ n ∈ range (b^d), pass D (lowWord b d n)
def survival (b d : ℕ) (D : Finset ℕ) :=
  (lowTotal b d D / fill b D.card (2*d)) / (b:ℝ)^d

theorem repeat_low {b : ℕ} (hb : 0 < b) (D : Finset ℕ) (r k t : ℕ) :
    (∑ n ∈ range (b^(r+k+t)), pass D (lowWord b (r+k) n)) =
      (b:ℝ)^t * lowTotal b (r+k) D := by
  rw [pow_add,real_blocks]
  simp only [low_period hb,sum_const,card_range,nsmul_eq_mul,Nat.cast_pow,lowTotal]
end
end AuxNiceness.C3

/- RealLift -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def lowErr (b r k t : ℕ) (D S : Finset ℕ) (n : ℕ) :=
  signError b (2*t) D S (lowWord b r n) (lowKeep b r k t n) (lowFree b r k t n)

theorem block_sum {b : ℕ} (hb : 0 < b) (r k t : ℕ) (D S : Finset ℕ) :
    ((∑ n ∈ range (b^(r+k+t)), lowErr b r k t D S n : ℝ):ℂ) =
    (b:ℂ)^(k+t) * ∑ x ∈ range (b^r), (pass S (lowWord b r x):ℂ) *
      actualLine (b^r) (b^(k+t)) x (fun c => (fluct b k t (D \ S) c:ℂ)) := by
  have hn : (b:ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  rw [add_assoc r k t,pow_add b r,real_blocks,sum_comm,Complex.ofReal_sum,mul_sum]
  apply sum_congr rfl
  intro x _
  unfold actualLine
  rw [Nat.cast_pow,mul_left_comm,mul_div_cancel₀ _ (by positivity),mul_sum,Complex.ofReal_sum]
  apply sum_congr rfl
  intro z _
  unfold lowErr signError
  rw [low_period hb,add_comm (b^r*z),Complex.ofReal_mul]
  rfl

def mixCost (P B Y H R a : ℕ) : ℝ :=
  Real.sqrt (P*((B:ℝ)*Y + (P*padError P B H R + Real.sqrt (P*energyCap P Y H)/Y)
    + P*(2/(2:ℝ)^a)))

theorem low_word_mix {b r k t Y H R e j a : ℕ} (hb : 0 < b)
    (he : b^(k+t) = 2^e) (hj : b^k = 2^j) (ha : 2*a+1 ≤ j)
    (ht : k+t ≤ r) (hy : 0 < Y) (hyp : Y < b^r) (hh : H < b^r*b^(k+t))
    (hu : 0 < H) (hr : 0 < R) {D : Finset ℕ} (hd : D ⊆ range b) (S : Finset ℕ) :
    |∑ n ∈ range (b^(r+k+t)), lowErr b r k t D S n| ≤
      (b:ℝ)^(k+t)*mixCost (b^r) (b^(k+t)) Y H R a := by
  have hs : D \ S ⊆ range b := sdiff_subset.trans hd
  have hz := fluct_centered hb hs k t
  rw [he,hj] at hz
  have hf : ∀ c ∈ lattice (2^e), ‖(fluct b k t (D \ S) c:ℂ)‖ ≤ 1 := fun c _ =>
    fluct_bound hb hs k t c
  have hw : ∀ x ∈ range (b^r), ‖(pass S (lowWord b r x):ℂ)‖ ≤ 1 := by
    intro x _
    have h := pass_bounds S (lowWord b r x)
    rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg h.1]
    exact h.2
  have h₁ := low_pair_bound ha (by positivity : 0 < b^r) hy
    (by rw [← he]; exact Nat.pow_dvd_pow b ht : 2^e ∣ b^r) hyp
    (by rwa [← he] : H < b^r*2^e) hu hr hz hf _ hw
  have he' : (2:ℝ)^e = ((b^(k+t):ℕ):ℝ) := by exact_mod_cast he.symm
  rw [he',← he] at h₁
  have h₂ := Real.le_sqrt_of_sq_le h₁
  rw [← Real.norm_eq_abs,← Complex.norm_real,block_sum hb,norm_mul,Complex.norm_pow,
    Complex.norm_natCast]
  exact mul_le_mul_of_nonneg_left h₂ (by positivity)
end
end AuxNiceness.C3

/- LowTransfer -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem low_step_bound {b r k t Y H R e j a : ℕ} (hb : 0 < b)
    (he : b^(k+t) = 2^e) (hj : b^k = 2^j) (ha : 2*a+1 ≤ j)
    (ht : k+t ≤ r) (hy : 0 < Y) (hyp : Y < b^r) (hh : H < b^r*b^(k+t))
    (hu : 0 < H) (hr : 0 < R) (D : Finset ℕ) (hd : D ⊆ range b)
    (hs : b ≤ 10*(D.card-2*(r+k+t))) :
    |survival b (r+k+t) D - survival b (r+k) D| ≤
      20^(2*(r+k+t)) * (mixCost (b^r) (b^(k+t)) Y H R a / (b:ℝ)^r) := by
  have hl : ∀ n ∈ range (b^(r+k+t)), (lowWord b r n ++ lowKeep b r k t n).length =
      2*(r+k) := by
    intros
    rw [List.length_append, lowWord,lowKeep,pair_len,pair_len,mul_add]
  have hf : ∀ n ∈ range (b^(r+k+t)), (lowFree b r k t n).length = 2*t :=
    fun n _ => pair_len _ _ _
  have hc : 0 ≤ mixCost (b^r) (b^(k+t)) Y H R a := Real.sqrt_nonneg _
  have h := normalized_transfer D hd (range (b^(r+k+t))) (fun _ => 1)
    (lowWord b r) (lowKeep b r k t) (lowFree b r k t) hl hf hb
    (by rw [← mul_add];exact hs)
    (by positivity : 0 ≤ (b:ℝ)^(k+t)*mixCost (b^r) (b^(k+t)) Y H R a)
    (by
      intro S _
      simp only [one_mul]
      exact low_word_mix hb he hj ha ht hy hyp hh hu hr hd S)
  have h₁ := fun n => pass_perm D (low_layout hb r k t n).1.symm
  have h₂ := fun n => pass_perm D (low_layout hb r k t n).2.symm
  simp only [one_mul,h₁,h₂,← mul_add] at h
  rw [repeat_low hb D r k t] at h
  change |lowTotal b (r+k+t) D / fill b D.card (2*(r+k+t)) -
    (b:ℝ)^t * lowTotal b (r+k) D / fill b D.card (2*(r+k))| ≤ _ at h
  let L := (b:ℝ)^(r+k+t)
  have hL : 0 < L := by unfold L;positivity
  apply le_of_mul_le_mul_left _ hL
  rw [← abs_of_pos hL, ← abs_mul,abs_of_pos hL,mul_sub,survival,survival,
    mul_div_cancel₀ _ hL.ne']
  have h₃ : L * (lowTotal b (r+k) D / fill b D.card (2*(r+k)) / (b:ℝ)^(r+k)) =
      (b:ℝ)^t * lowTotal b (r+k) D / fill b D.card (2*(r+k)) := by
    unfold L
    rw [pow_add]
    field_simp
  rw [h₃]
  apply h.trans
  unfold L
  rw [add_assoc r k t,pow_add (b:ℝ) r]
  exact le_of_eq (by field_simp)
end
end AuxNiceness.C3

/- EnergyRate -/
namespace AuxNiceness.C3
noncomputable section

theorem cap_algebra {x p τ : ℝ} (hx : 1 ≤ x) (hp : x^80 ≤ p)
    (ht : 0 ≤ τ) (ht' : τ ≤ x) :
    (2*(2*x^18+1)*x^18*(x^48*p+2*(x^48)^2*Real.sqrt (6*p)*τ^2) +
      2*x^18*x^48*p*(1+4*x^18))*x^2 ≤ 64*p*(x^48)^2 := by
  have hx' : 0 < x := by linarith
  have hp' : 0 < p := lt_of_lt_of_le (by positivity) hp
  have h₀ : x^40*Real.sqrt (6*p) ≤ 3*p := by
    rw [← sq_le_sq₀ (by positivity) (by positivity),mul_pow,Real.sq_sqrt (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right hp hp'.le, sq_nonneg p]
  have h₁ : 1 ≤ x^18 := one_le_pow₀ hx
  have h₂ : x^86 ≤ x^96 := pow_le_pow_right₀ hx (by decide)
  have h₃ := mul_le_mul_of_nonneg_right h₂ hp'.le
  have h₄ := mul_le_mul_of_nonneg_left h₀ (show 0 ≤ x^96 by positivity)
  have h₅ := pow_le_pow_left₀ ht ht' 2
  have h₆ : 2*(2*x^18+1)*x^18 ≤ 6*x^36 := by
    linarith only [mul_le_mul_of_nonneg_right h₁ (show 0 ≤ x^18 by positivity)]
  have h₇ : 1+4*x^18 ≤ 5*x^18 := by linarith
  apply (mul_le_mul_of_nonneg_right (add_le_add
    (mul_le_mul_of_nonneg_right h₆ (by positivity))
    (mul_le_mul_of_nonneg_left h₇ (by positivity))) (by positivity)).trans
  have h₈ := mul_le_mul_of_nonneg_left h₅
    (show 0 ≤ x^134 * Real.sqrt (6*p) by positivity)
  linarith only [h₃,h₄,h₈,show 0 ≤ x^96*p by positivity]

theorem cap_rate {X P : ℕ} (hx : 1 ≤ X) (hp : X^80 ≤ P)
    (ht : (divisorsOf P).card ≤ X) :
    Real.sqrt (P*energyCap P (X^48) (X^18))/((X^48:ℕ):ℝ) ≤ 8*(P:ℝ)/X := by
  have hX : (1:ℝ) ≤ X := by exact_mod_cast hx
  have hP : 0 < P := lt_of_lt_of_le (by positivity) hp
  have h := cap_algebra hX (by exact_mod_cast hp : (X:ℝ)^80 ≤ P)
    (Nat.cast_nonneg (α:=ℝ) _) (Nat.cast_le.mpr ht)
  rw [div_le_iff₀ (by positivity),Real.sqrt_le_iff]
  refine ⟨by positivity,?_⟩
  unfold energyCap
  push_cast
  rw [div_mul_eq_mul_div,div_pow,le_div_iff₀ (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α:=ℝ) P)]
end
end AuxNiceness.C3

/- MixRate -/
namespace AuxNiceness.C3
noncomputable section

theorem pad_rate {X P R : ℕ} (hx : 0 < X) (hr : 0 < R) (hp : P=X*R) :
    padError P (X^16) (X^18) R = 100/(X:ℝ) := by
  rw [hp,padError]
  push_cast
  field_simp
  ring

theorem cost_square {X P R a : ℕ} (hx : 1 ≤ X) (hp : X^80 ≤ P)
    (ht : (divisorsOf P).card ≤ X) (hr : 0 < R) (he : P=X*R)
    (ha : 2^a=X) :
    mixCost P (X^16) (X^48) (X^18) R a ^ 2 * (X:ℝ) ≤ 111*(P:ℝ)^2 := by
  have hP : 0 < P := lt_of_lt_of_le (by positivity) hp
  have h₁ := cap_rate hx hp ht
  have h₂ : ((X^16:ℕ):ℝ)*(X^48:ℕ) ≤ (P:ℝ)/X := by
    rw [le_div_iff₀ (by positivity)]
    exact_mod_cast (show X^16*X^48*X ≤ P by
      rw [← pow_add,← pow_succ]
      exact (Nat.pow_le_pow_right hx (by decide : 16+48+1 ≤ 80)).trans hp)
  have h₃ : (2:ℝ)^a=X := by exact_mod_cast ha
  unfold mixCost
  rw [pad_rate hx hr he,h₃,Real.sq_sqrt]
  · rw [mul_assoc]
    have h₄ : ((X^16:ℕ):ℝ)*(X^48:ℕ) +
        ((P:ℝ)*(100/X)+Real.sqrt (P*energyCap P (X^48) (X^18))/((X^48:ℕ):ℝ)) +
        P*(2/(X:ℝ)) ≤ 111*P/X := by
      simp only [div_eq_mul_inv] at h₁ h₂ ⊢
      linarith only [h₁,h₂]
    have h₅ := (le_div_iff₀ (by positivity : (0:ℝ)<X)).mp h₄
    linarith only [mul_le_mul_of_nonneg_left h₅ (Nat.cast_nonneg (α:=ℝ) P)]
  · positivity

theorem absorb_signs {s d u : ℕ} (hs : 8192 ≤ s) (hu : 12 ≤ u) (hd : d ≤ 192*u) :
    111*20^(4*d)*((2:ℕ)^s)^6 ≤ ((2:ℕ)^s)^u := by
  have h₁ : 111 ≤ 2^7 := by decide
  have h₂ : 20^(4*d) ≤ (2^5)^(4*d) := Nat.pow_le_pow_left (by decide) _
  apply (Nat.mul_le_mul_right _ (Nat.mul_le_mul h₁ h₂)).trans
  rw [← pow_mul,← pow_mul,← pow_mul,← pow_add,← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  nlinarith [Nat.mul_le_mul_right (u-6) hs,show s*(u-6)=s*u-s*6 by rw [Nat.mul_sub]]

theorem rate_step {X P R a b d : ℕ} (hx : 1 ≤ X) (hp : X^80 ≤ P)
    (ht : (divisorsOf P).card ≤ X) (hr : 0 < R) (he : P=X*R)
    (ha : 2^a=X) (hb : 0 < b) (hs : 111*20^(4*d)*b^6 ≤ X) :
    20^(2*d)*(mixCost P (X^16) (X^48) (X^18) R a/(P:ℝ)) ≤ 1/(b:ℝ)^3 := by
  have hP : 0 < P := lt_of_lt_of_le (by positivity) hp
  let C := mixCost P (X^16) (X^48) (X^18) R a
  have h₀ : 0 ≤ C := Real.sqrt_nonneg _
  have h₁ : C^2*(X:ℝ) ≤ 111*(P:ℝ)^2 := cost_square hx hp ht hr he ha
  have h₂ : 111*(20:ℝ)^(4*d)*(b:ℝ)^6 ≤ X := by exact_mod_cast hs
  have h₃ := (mul_le_mul_of_nonneg_left h₂ (sq_nonneg C)).trans h₁
  change 20^(2*d)*(C/(P:ℝ)) ≤ _
  rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by positivity),
    ← sq_le_sq₀ (by positivity) (by positivity), mul_pow,mul_pow,← pow_mul,
    show 2*d*2=4*d by omega]
  linarith only [h₃]
end
end AuxNiceness.C3

/- DyadicStep -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem tau_linear (n : ℕ) (hn : 16 ≤ n) : 192*n+1 ≤ 2^n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ j hj ih => rw [pow_succ]; omega

theorem block_divisors {s u r : ℕ} (hs : 8192 ≤ s) (hu : 12 ≤ u) (hr : r ≤ 192*u) :
    (divisorsOf ((2^s)^r)).card ≤ ((2:ℕ)^s)^u := by
  rw [← pow_mul,dyadic_divisors,← pow_mul]
  apply le_trans _ (tau_linear _ (by nlinarith))
  nlinarith [Nat.mul_le_mul_left s hr]

theorem block_step {b s r u k : ℕ} (hs : 8192 ≤ s) (he : b=2^s)
    (hu : 12 ≤ u) (hr : 80*u ≤ r) (hr' : r+16*u ≤ 192*u) (hk : k+1=16*u)
    (D : Finset ℕ) (hd : D ⊆ range b) (hsize : b ≤ 10*(D.card-2*(r+k+1))) :
    |survival b (r+k+1) D - survival b (r+k) D| ≤ 1/(b:ℝ)^3 := by
  have hb : 1 < b := by rw [he]; exact Nat.one_lt_pow (by omega) (by decide)
  let X := b^u
  let P := b^r
  let R := b^(r-u)
  have hx : 1 < X := Nat.one_lt_pow (by omega) hb
  have hp : X^80 ≤ P := by
    unfold X P
    rw [← pow_mul]
    exact Nat.pow_le_pow_right (by omega) (by omega)
  have ht : (divisorsOf P).card ≤ X := by
    unfold P X
    rw [he]
    exact block_divisors hs hu (by omega)
  have hR : 0 < R := by unfold R;positivity
  have hP : P = X*R := by
    unfold P X R
    rw [← pow_add,Nat.add_sub_of_le (by omega : u ≤ r)]
  have ha : 2^(s*u)=X := by unfold X;rw [he,pow_mul]
  have hsmall := absorb_signs hs hu (show r+k+1 ≤ 192*u by omega)
  rw [← he] at hsmall
  have hcost := rate_step hx.le hp ht hR hP ha (by omega : 0 < b) hsmall
  have hm : b^(k+1) = X^16 := by unfold X;rw [← pow_mul,show k+1=u*16 by omega]
  have h₁ : b^(k+1) = 2^(s*(k+1)) := by rw [he,pow_mul]
  have h₂ : b^k = 2^(s*k) := by rw [he,pow_mul]
  have h₃ : 2*(s*u)+1 ≤ s*k := by nlinarith [Nat.mul_le_mul_left s (show 2*u+1 ≤ k by omega)]
  have h₄ : X^48 < b^r := (Nat.pow_lt_pow_right hx (by decide : 48 < 80)).trans_le hp
  have h₅ : X^18 < b^r*b^(k+1) := by
    apply (Nat.pow_lt_pow_right hx (by decide : 18 < 48)).trans
    exact h₄.trans_le (Nat.le_mul_of_pos_right _ (by positivity))
  have h := low_step_bound (by omega : 0 < b) h₁ h₂ h₃
    (by omega : k+1 ≤ r) (by positivity) h₄ h₅ (by positivity) hR D hd
    hsize
  rw [hm,← Nat.cast_pow] at h
  exact h.trans hcost
end
end AuxNiceness.C3

/- LowTheorem -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem low_adjacent {b s d : ℕ} (hs : 8192 ≤ s) (he : b=2^s)
    (hd : 1152 ≤ d+1) (D : Finset ℕ) (hD : D ⊆ range b)
    (hsize : b ≤ 10*(D.card-2*(d+1))) :
    |survival b (d+1) D - survival b d D| ≤ 1/(b:ℝ)^3 := by
  let u := (d+1)/96
  let k := 16*u-1
  let r := d-k
  have h₀ : 12 ≤ u := by unfold u; omega
  have h₁ : r+k=d := by unfold r k u; omega
  have h₂ : k+1=16*u := by unfold k;omega
  have h₃ : 80*u ≤ r := by unfold r k u;omega
  have h₄ : r+16*u ≤ 192*u := by unfold r k u;omega
  rw [← h₁] at hsize ⊢
  exact block_step hs he h₀ h₃ h₄ h₂ D hD hsize

/-- Uniform low-digit transfer for an arbitrary allowed alphabet D.
The normalization is the independent sampling probability. -/
theorem low_survival {b s T d : ℕ} (hs : 8192 ≤ s) (he : b=2^s)
    (hT : 1152 ≤ T) (ht : T ≤ d) (D : Finset ℕ) (hD : D ⊆ range b)
    (hsize : b ≤ 10*(D.card-2*d)) :
    |survival b d D - survival b T D| ≤ 1/(b:ℝ)^2 := by
  have hb : 0 < b := by rw [he];positivity
  have hc : D.card ≤ b := (card_le_card hD).trans (le_of_eq (card_range b))
  have hj : d+1 ≤ b := by omega
  apply (descent (fun j => survival b j D) (fun _ => 1/(b:ℝ)^3) T d ht
    (fun _ => by positivity) ?_).trans
  · rw [sum_const,card_range,nsmul_eq_mul]
    apply (mul_le_mul_of_nonneg_right (Nat.cast_le (α:=ℝ) |>.mpr hj)
      (by positivity : 0 ≤ 1/(b:ℝ)^3)).trans
    exact le_of_eq (by field_simp)
  intro j hj' hj''
  cases j with
  | zero => omega
  | succ i =>
    exact ⟨i,by omega,by omega,low_adjacent hs he (by omega) D hD (by omega)⟩

theorem lowCount_error {b s T d : ℕ} (hs : 8192 ≤ s) (he : b=2^s)
    (hT : 1152 ≤ T) (ht : T ≤ d) (D : Finset ℕ) (hD : D ⊆ range b)
    (hsize : b ≤ 10*(D.card-2*d)) :
    |lowTotal b d D/(b:ℝ)^d - fill b D.card (2*d)*survival b T D| ≤
      fill b D.card (2*d)/(b:ℝ)^2 := by
  have hb : 0 < b := by rw [he];positivity
  have hf : 0 < fill b D.card (2*d) := fill_positive hb (by omega)
  have h := mul_le_mul_of_nonneg_left (low_survival hs he hT ht D hD hsize) hf.le
  rw [← abs_of_pos hf,← abs_mul,abs_of_pos hf,mul_sub,survival,
    ← mul_div_assoc,mul_div_cancel₀ _ hf.ne',← mul_div_assoc,mul_one] at h
  exact h
end
end AuxNiceness.C3

/- Multiplicity -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem speed_shift {B : ℕ} (p : ℕ × ℕ) {x t : ℕ} (ht : t < B)
    (he : speed p x % B = speed p t % B) :
    B ∣ speed (p.1+3*p.2*t,p.2) ((x+(B-t))%B) := by
  let u := (x+(B-t))%B
  have h : Nat.ModEq B (t+u) x := by
    unfold Nat.ModEq u
    rw [Nat.add_mod_mod,show t+(x+(B-t))=x+B by omega,Nat.add_mod_right]
  have hh : Nat.ModEq B (speed p (t+u)) (speed p t) :=
    ((h.mul_left (2*p.1)).add ((h.pow 2).mul_left (3*p.2))).trans he
  have hi : speed p (t+u) = speed p t + speed (p.1+3*p.2*t,p.2) u := by
    unfold speed
    dsimp only
    ring
  rw [hi] at hh
  apply Nat.modEq_zero_iff_dvd.mp
  apply Nat.ModEq.add_left_cancel' (speed p t)
  rw [add_zero]
  exact hh

theorem speed_multiplicity {e k a : ℕ} (ha : 2*a+1 ≤ k) (p : ℕ × ℕ)
    (h : ¬ (2^e ∣ p.1*2^k ∧ 2^e ∣ p.2*2^k)) (v : ℕ) :
    2^a * ((range (2^e)).filter (fun x => speed p x % 2^e = v)).card ≤ 2^e*2 := by
  let s := (range (2^e)).filter (fun x => speed p x % 2^e = v)
  by_cases hs : s.Nonempty
  · obtain ⟨t,ht⟩ := hs
    obtain ⟨ht,he⟩ := mem_filter.mp ht
    have ht' := mem_range.mp ht
    let q := (p.1+3*p.2*t,p.2)
    have hq : ¬(2^e ∣ q.1*2^k ∧ 2^e ∣ q.2*2^k) := by
      rintro ⟨h₁,h₂⟩
      apply h
      refine ⟨?_,h₂⟩
      change 2^e ∣ (p.1+3*p.2*t)*2^k at h₁
      rw [add_mul,show 3*p.2*t*2^k = p.2*2^k*(3*t) by ring] at h₁
      exact (Nat.dvd_add_iff_left (dvd_mul_of_dvd_left h₂ (3*t))).mpr h₁
    apply le_trans _ (active_count ha q hq)
    apply Nat.mul_le_mul_left
    apply card_le_card_of_injOn (fun x => (x+(2^e-t))%2^e)
    · intro x hx
      exact mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ (by positivity)),
        speed_shift p ht' ((mem_filter.mp hx).2.trans he.symm)⟩
    · intro i hi j hj hij
      exact short_mod (mem_range.mp (mem_filter.mp hi).1) (mem_range.mp (mem_filter.mp hj).1)
        (dvd_refl _) (Nat.ModEq.add_right_cancel' (2^e-t) hij)
  · change 2^a*s.card ≤ _
    rw [not_nonempty_iff_eq_empty.mp hs,card_empty,mul_zero]
    exact Nat.zero_le _
end
end AuxNiceness.C3

/- ScalarFourier -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def polySum (B : ℕ) (S : Finset ℕ) (z : ℕ → ℕ) (c : ℕ → ℂ) (v : ℕ) :=
  ∑ i ∈ S, c i * rootZ B ^ (z i*v)

theorem scalar_parseval {B : ℕ} (hb : 0 < B) (c : ℕ → ℂ) :
    (∑ v ∈ range B, normSq (polySum B (range B) id c v)) =
    (B:ℝ) * ∑ i ∈ range B, normSq (c i) := by
  apply Complex.ofReal_injective
  unfold polySum
  rw [Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_sum]
  simp only [Complex.ofReal_natCast,← Complex.mul_conj,map_sum,sum_mul_sum,id_eq]
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro i hi
  rw [sum_comm]
  calc
    _ = ∑ j ∈ range B, if i=j then (B:ℂ)*(c i*(starRingEnd ℂ) (c i)) else 0 := by
      apply sum_congr rfl
      intro j hj
      calc
        _ = c i * (starRingEnd ℂ) (c j) *
            ∑ x ∈ range B, rootZ B^(i*x) * (starRingEnd ℂ) (rootZ B^(j*x)) := by
          rw [mul_sum]
          apply sum_congr rfl
          intro v _
          rw [map_mul]
          ring
        _ = _ := by
          rw [root_orthogonal hb (mem_range.mp hi) (mem_range.mp hj)]
          split
          · next he => subst j; ring
          · simp
    _ = _ := by simp [hi]

theorem complex_cauchy (S : Finset ℕ) (c : ℕ → ℂ) :
    normSq (∑ i ∈ S, c i) ≤ S.card * ∑ i ∈ S, normSq (c i) := by
  rw [Complex.normSq_eq_norm_sq]
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le S c) 2).trans
  simpa [Complex.sq_norm] using
    sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => ‖c i‖)

theorem poly_energy {B L : ℕ} (hb : 0 < B) (S : Finset ℕ) (z : ℕ → ℕ) (c : ℕ → ℂ)
    (hz : ∀ v, (S.filter (fun i => z i%B=v)).card ≤ L) :
    (∑ v ∈ range B, normSq (polySum B S z c v)) ≤
    (B:ℝ)*L * ∑ i ∈ S, normSq (c i) := by
  let g := fun i => z i%B
  let d := fun j => ∑ i ∈ S.filter (fun i => g i=j), c i
  have hg : ∀ i ∈ S, g i ∈ range B := fun i _ => mem_range.mpr (Nat.mod_lt _ hb)
  have h : ∀ v, polySum B S z c v = polySum B (range B) id d v := by
    intro v
    unfold polySum
    rw [← sum_fiberwise_of_maps_to hg]
    apply sum_congr rfl
    intro j _
    unfold d
    rw [sum_mul]
    apply sum_congr rfl
    intro i hi
    rw [id_eq,← (mem_filter.mp hi).2]
    unfold g
    rw [pow_mul,pow_mul _ (z i%B),root_period hb]
  simp only [h,scalar_parseval hb]
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← sum_fiberwise_of_maps_to hg (fun i => normSq (c i)),mul_sum]
  apply sum_le_sum
  intro j _
  apply (complex_cauchy (S.filter (fun i => g i=j)) c).trans
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (hz j)) (sum_nonneg (fun _ _ => normSq_nonneg _))
end
end AuxNiceness.C3

/- MovingMode -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem slope_energy {e k a L : ℕ} (ha : 2*a+1 ≤ k) (p : ℕ × ℕ)
    (h : ¬ (2^e ∣ p.1*2^k ∧ 2^e ∣ p.2*2^k))
    (S : Finset ℕ) (z : ℕ → ℕ) (c : ℕ → ℂ)
    (hz : ∀ v, (S.filter (fun i => z i%2^e=v)).card ≤ L) :
    (2:ℝ)^a * (∑ x ∈ range (2^e), normSq (polySum (2^e) S z c (speed p x))) ≤
      ((2:ℕ)^e:ℕ)*2*(((2:ℕ)^e:ℕ)*(L:ℝ) * ∑ i ∈ S, normSq (c i)) := by
  let B := 2^e
  have hb : 0 < B := by unfold B; positivity
  let g := fun x => speed p x%B
  let F := polySum B S z c
  have h₁ : ∀ x, F (speed p x) = F (g x) := by
    intro x
    unfold F polySum g
    apply sum_congr rfl
    intro i _
    rw [mul_comm (z i),mul_comm (z i),pow_mul,pow_mul _ (speed p x%B),root_period hb]
  have h₂ : ∀ x ∈ range B, g x ∈ range B := fun _ _ => mem_range.mpr (Nat.mod_lt _ hb)
  change (2:ℝ)^a * (∑ x ∈ range B, normSq (F (speed p x))) ≤ _
  simp only [h₁]
  rw [← sum_fiberwise_of_maps_to h₂,mul_sum]
  apply le_trans _ (mul_le_mul_of_nonneg_left (poly_energy hb S z c hz)
    (by positivity : (0:ℝ) ≤ (B:ℝ)*2))
  rw [mul_sum]
  apply sum_le_sum
  intro v _
  have hh : (2:ℝ)^a * ((range B).filter (fun x => g x=v)).card ≤ (B:ℝ)*2 := by
    exact_mod_cast speed_multiplicity ha p h v
  have he : (∑ x ∈ (range B).filter (fun x => g x=v), normSq (F (g x))) =
      ((range B).filter (fun x => g x=v)).card * normSq (F v) := by
    rw [← nsmul_eq_mul,← sum_const]
    exact sum_congr rfl (fun x hx => by rw [(mem_filter.mp hx).2])
  rw [he,← mul_assoc]
  exact mul_le_mul_of_nonneg_right hh (normSq_nonneg _)

def moving (B : ℕ) (S : Finset ℕ) (z : ℕ → ℕ)
    (f : ℕ → ℕ × ℕ → ℂ) (a : ℕ) (c : ℕ × ℕ) :=
  ∑ i ∈ S, f i (move B a (z i) c)

theorem moving_identity {B : ℕ} (hb : 0 < B) (S : Finset ℕ) (z : ℕ → ℕ)
    (f : ℕ → ℕ × ℕ → ℂ) (a : ℕ) :
    moving B S z f a =
      synth B (fun p => polySum B S z (fun i => coeff B (f i) p) (speed p a)) := by
  funext c
  unfold moving synth polySum
  simp only [sum_mul]
  rw [sum_comm (s:=lattice B)]
  apply sum_congr rfl
  intro i _
  have hm : move B a (z i) c ∈ lattice B :=
    mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ hb),mem_range.mpr (Nat.mod_lt _ hb)⟩
  rw [← grid_inversion hb (f i) hm]
  unfold synth
  apply sum_congr rfl
  intro p _
  rw [wave_move hb,← pow_mul,mul_comm (speed p a)]
  ring
end
end AuxNiceness.C3

/- MovingGrid -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem varying_mode {e k a L : ℕ} (ha : 2*a+1 ≤ k) (p : ℕ × ℕ)
    (S : Finset ℕ) (z : ℕ → ℕ) (f : ℕ → ℕ × ℕ → ℂ)
    (hz : ∀ v, (S.filter (fun i => z i%2^e=v)).card ≤ L)
    (hf : ∀ i ∈ S, fiberZero (2^e) (2^k) (f i)) :
    (2:ℝ)^a * (∑ x ∈ range (2^e), normSq (polySum (2^e) S z
      (fun i => coeff (2^e) (f i) p) (speed p x))) ≤
      (2:ℝ)^e*2*((2:ℝ)^e*L * ∑ i ∈ S, normSq (coeff (2^e) (f i) p)) := by
  by_cases h : 2^e ∣ p.1*2^k ∧ 2^e ∣ p.2*2^k
  · have ht : ∀ x, polySum (2^e) S z (fun i => coeff (2^e) (f i) p) (speed p x) = 0 := by
      intro x
      apply sum_eq_zero
      intro i hi
      dsimp only
      rw [coarse_zero (by positivity) (by positivity) (hf i hi) h,zero_mul]
    simp only [ht,normSq_zero,sum_const_zero,mul_zero]
    exact mul_nonneg (by positivity) (mul_nonneg (by positivity)
      (sum_nonneg (fun _ _ => normSq_nonneg _)))
  · simpa only [Nat.cast_pow,Nat.cast_ofNat] using
      slope_energy ha p h S z (fun i => coeff (2^e) (f i) p) hz

theorem varying_grid {e k a L : ℕ} (ha : 2*a+1 ≤ k)
    (S : Finset ℕ) (z : ℕ → ℕ) (f : ℕ → ℕ × ℕ → ℂ)
    (hz : ∀ v, (S.filter (fun i => z i%2^e=v)).card ≤ L)
    (hf : ∀ i ∈ S, fiberZero (2^e) (2^k) (f i)) :
    (2:ℝ)^a * (∑ x ∈ range (2^e), energy (2^e) (moving (2^e) S z f x)) ≤
      (2:ℝ)^e*2*((2:ℝ)^e*L * ∑ i ∈ S, energy (2^e) (f i)) := by
  have hb : 0 < (2:ℕ)^e := by positivity
  have he : ∀ i, energy (2^e) (f i) = ((2:ℝ)^e) ^ (1:ℕ) *
      ((2:ℝ)^e * energy (2^e) (coeff (2^e) (f i))) := by
    intro i
    have h := grid_parseval hb (coeff (2^e) (f i))
    push_cast at h
    rw [pow_one,← mul_assoc,← sq,← h]
    apply sum_congr rfl
    intro y hy
    rw [grid_inversion hb _ hy]
  have hu := sum_le_sum (s:=lattice (2^e)) (fun p _ => varying_mode ha p S z f hz hf)
  simp only [← mul_sum] at hu
  rw [sum_comm,sum_comm (s:=lattice (2^e)) (t:=S)] at hu
  simp only [moving_identity hb,grid_parseval hb,Nat.cast_pow,Nat.cast_ofNat,he,pow_one,← mul_sum]
  unfold energy at *
  linarith only [mul_le_mul_of_nonneg_left hu (show 0 ≤ ((2:ℝ)^e)^2 by positivity)]
end
end AuxNiceness.C3

/- Progression -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

theorem progression_multiplicity {B d : ℕ} (_hb : 0 < B) (hd : Nat.Coprime B d)
    (N l v : ℕ) :
    ((range N).filter (fun i => (l+d*i)%B=v)).card ≤ N/B+1 := by
  conv => rhs; rw [← card_range (N/B+1)]
  apply card_le_card_of_injOn (fun i => i/B)
  · intro i hi
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right
      (mem_range.mp (mem_filter.mp hi).1).le))
  intro i hi j hj he
  have hm : Nat.ModEq B (l+d*i) (l+d*j) :=
    ((mem_filter.mp hi).2.trans (mem_filter.mp hj).2.symm)
  have h := Nat.ModEq.cancel_left_of_coprime hd (Nat.ModEq.add_left_cancel' l hm)
  unfold Nat.ModEq at h
  change i/B=j/B at he
  have hu := Nat.mod_add_div i B
  rw [h,he,Nat.mod_add_div] at hu
  exact hu.symm

theorem moving_energy_bound {B : ℕ} (f : ℕ × ℕ → ℂ)
    (h : ∀ c ∈ lattice B, ‖f c‖ ≤ 1) : energy B f ≤ (B:ℝ)^2 := by
  apply (sum_le_card_nsmul (lattice B) (fun c => normSq (f c)) 1 ?_).trans
  · simp [lattice,sq]
  intro c hc
  rw [normSq_eq_norm_sq]
  exact pow_le_one₀ (norm_nonneg _) (h c hc)

theorem progression_energy {e k a N d : ℕ} (ha : 2*a+1 ≤ k)
    (hd : Nat.Coprime (2^e) d) (hN : 2^e ≤ N) (l : ℕ) (f : ℕ → ℕ × ℕ → ℂ)
    (hf : ∀ i ∈ range N, fiberZero (2^e) (2^k) (f i))
    (hu : ∀ i ∈ range N, ∀ c ∈ lattice (2^e), ‖f i c‖ ≤ 1) :
    (2:ℝ)^a * (∑ x ∈ range (2^e), energy (2^e)
      (moving (2^e) (range N) (fun i => l+d*i) f x)) ≤
      4*((2:ℝ)^e)^3 * (N:ℝ)^2 := by
  have hb : 0 < (2:ℕ)^e := by positivity
  have h := varying_grid ha (range N) (fun i => l+d*i) f
    (progression_multiplicity hb hd N l) hf
  have ht : (2:ℝ)^e * ((N/2^e+1:ℕ):ℝ) ≤ 2*N := by
    exact_mod_cast (show 2^e*(N/2^e+1) ≤ 2*N by
      rw [Nat.mul_succ]
      have := Nat.mul_div_le N (2^e)
      omega)
  have hs : (∑ i ∈ range N, energy (2^e) (f i)) ≤ N*((2:ℝ)^e)^2 := by
    simpa using sum_le_card_nsmul (range N) (fun i => energy (2^e) (f i))
      (((2^e:ℕ):ℝ)^2) (fun i hi => moving_energy_bound _ (hu i hi))
  apply h.trans
  apply (mul_le_mul_of_nonneg_left
    (mul_le_mul ht hs (sum_nonneg (fun _ _ => sum_nonneg (fun _ _ => normSq_nonneg _)))
      (by positivity)) (by positivity : (0:ℝ) ≤ 2^e*2)).trans
  exact le_of_eq (by ring)
end
end AuxNiceness.C3

/- Selector -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section

def progMean (B N d l : ℕ) (f : ℕ → ℕ × ℕ → ℂ) (x : ℕ) (c : ℕ × ℕ) :=
  ‖moving B (range N) (fun i => l+d*i) f x c‖ / (N:ℝ)

theorem prog_unit {B N : ℕ} (hb : 0 < B) (hn : 0 < N) (d l : ℕ)
    (f : ℕ → ℕ × ℕ → ℂ) (hu : ∀ i ∈ range N, ∀ c ∈ lattice B, ‖f i c‖ ≤ 1)
    (x : ℕ) (c : ℕ × ℕ) : progMean B N d l f x c ≤ 1 := by
  unfold progMean moving
  rw [div_le_one (by positivity)]
  apply (norm_sum_le _ _).trans
  apply (sum_le_card_nsmul _ _ 1 ?_).trans
  · simp
  intro i hi
  exact hu i hi _ (mem_product.mpr
    ⟨mem_range.mpr (Nat.mod_lt _ hb),mem_range.mpr (Nat.mod_lt _ hb)⟩)

theorem prog_square {e k a N d : ℕ} (ha : 2*a+1 ≤ k)
    (hd : Nat.Coprime (2^e) d) (hN : 2^e ≤ N) (l : ℕ) (f : ℕ → ℕ × ℕ → ℂ)
    (hf : ∀ i ∈ range N, fiberZero (2^e) (2^k) (f i))
    (hu : ∀ i ∈ range N, ∀ c ∈ lattice (2^e), ‖f i c‖ ≤ 1) :
    (∑ z ∈ range (2^e) ×ˢ lattice (2^e), (progMean (2^e) N d l f z.1 z.2)^2) ≤
      4*((2:ℝ)^e)^3 / (2:ℝ)^a := by
  have h := progression_energy ha hd hN l f hf hu
  have hn : 0 < N := lt_of_lt_of_le (by positivity) hN
  rw [sum_product]
  simp only [progMean,div_pow,Complex.sq_norm]
  simp only [div_eq_mul_inv,← sum_mul]
  rw [← div_eq_mul_inv,← div_eq_mul_inv,div_le_div_iff₀ (by positivity) (by positivity),mul_comm _ ((2:ℝ)^a)]
  exact h

theorem select_grid {α : Type} (s : Finset α) (J : Finset ℕ)
    (F : ℕ → α → ℝ) (G : α → ℝ) {V : ℝ}
    (hf : ∀ j ∈ J, (∑ x ∈ s, (F j x)^2) ≤ V)
    (hg : ∀ x ∈ s, 0 ≤ G x ∧ ∃ j ∈ J, G x ≤ F j x) :
    ∑ x ∈ s, G x ≤ Real.sqrt (s.card * (J.card * V)) := by
  have h : ∀ x ∈ s, G x ^2 ≤ ∑ j ∈ J, F j x ^2 := by
    intro x hx
    obtain ⟨h₀,j,hj,hu⟩ := hg x hx
    exact (pow_le_pow_left₀ h₀ hu 2).trans
      (single_le_sum (f:=fun i => F i x ^2) (fun _ _ => sq_nonneg _) hj)
  have h₁ := sum_le_sum h
  rw [sum_comm (s:=s) (t:=J)] at h₁
  have ht := h₁.trans (sum_le_card_nsmul J _ V hf)
  rw [nsmul_eq_mul] at ht
  apply Real.le_sqrt_of_sq_le
  have h₂ := sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) G
  simp only [one_mul,one_pow,sum_const,nsmul_eq_mul,mul_one] at h₂
  exact h₂.trans (mul_le_mul_of_nonneg_left ht (by positivity))

theorem progressions_max {e k a d : ℕ} (ha : 2*a+1 ≤ k)
    (hd : Nat.Coprime (2^e) d) (J : Finset ℕ) (N l : ℕ → ℕ)
    (f : ℕ → ℕ → ℕ × ℕ → ℂ) (G : ℕ → ℕ × ℕ → ℝ)
    (hN : ∀ j ∈ J, 2^e ≤ N j)
    (hf : ∀ j ∈ J, ∀ i ∈ range (N j), fiberZero (2^e) (2^k) (f j i))
    (hu : ∀ j ∈ J, ∀ i ∈ range (N j), ∀ c ∈ lattice (2^e), ‖f j i c‖ ≤ 1)
    (hg : ∀ x ∈ range (2^e), ∀ c ∈ lattice (2^e),
      0 ≤ G x c ∧ ∃ j ∈ J, G x c ≤ progMean (2^e) (N j) d (l j) (f j) x c) :
    (∑ x ∈ range (2^e), ∑ c ∈ lattice (2^e), G x c) ≤
      ((2:ℝ)^e)^3 * Real.sqrt (4*J.card/(2:ℝ)^a) := by
  have ht := select_grid (range (2^e) ×ˢ lattice (2^e)) J
    (fun j z => progMean (2^e) (N j) d (l j) (f j) z.1 z.2)
    (fun z => G z.1 z.2) (fun j hj => prog_square ha hd (hN j hj) _ _ (hf j hj) (hu j hj))
    (fun z hz => hg z.1 (mem_product.mp hz).1 z.2 (mem_product.mp hz).2)
  rw [sum_product,card_product,lattice,card_product,card_range] at ht
  push_cast at ht
  apply ht.trans
  rw [Real.sqrt_le_iff]
  refine ⟨by positivity,?_⟩
  rw [mul_pow,Real.sq_sqrt (by positivity)]
  exact le_of_eq (by ring)
end
end AuxNiceness.C3

/- Joint -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem grouped_grid {P B : ℕ} (hb : 0 < B) (hd : B ∣ P)
    (G : ℕ → ℕ → ℕ × ℕ → ℝ) {E : ℝ}
    (h : ∀ j, (∑ a ∈ range B, ∑ c ∈ lattice B, G j a c) ≤ (B:ℝ)^3*E) :
    (∑ w ∈ range P, (∑ c ∈ lattice B, G (w/B) (w%B) c)/(B:ℝ)^2) ≤ P*E := by
  obtain ⟨n,rfl⟩ := hd
  rw [real_blocks]
  have hu : ∀ j ∈ range n, (∑ i ∈ range B, (∑ c ∈ lattice B,
      G ((B*j+i)/B) ((B*j+i)%B) c)/(B:ℝ)^2) ≤ (B:ℝ)*E := by
    intro j _
    have h₁ : ∀ i ∈ range B, (B*j+i)/B = j ∧ (B*j+i)%B = i := by
      intro i hi
      rw [add_comm,Nat.add_mul_div_left _ _ hb,Nat.add_mul_mod_self_left,
        Nat.div_eq_of_lt (mem_range.mp hi),Nat.mod_eq_of_lt (mem_range.mp hi),zero_add]
      simp
    calc
      _ = ∑ i ∈ range B, (∑ c ∈ lattice B, G j i c)/(B:ℝ)^2 := by
        apply sum_congr rfl
        intro i hi
        rw [(h₁ i hi).1,(h₁ i hi).2]
      _ ≤ _ := by
        simp only [div_eq_mul_inv,← sum_mul]
        rw [← div_eq_mul_inv,div_le_iff₀ (by positivity)]
        exact (h j).trans (le_of_eq (by ring))
  apply (sum_le_sum hu).trans
  rw [sum_const,nsmul_eq_mul,card_range,Nat.cast_mul]
  exact le_of_eq (by ring)

theorem empirical_grid {P B Y H R : ℕ} (hp : 0 < P) (hb : 0 < B) (hd : B ∣ P)
    (hy : 0 < Y) (hyp : Y < P) (hh : H < P*B) (hu : 0 < H) (hr : 0 < R)
    (G : ℕ → ℕ → ℕ × ℕ → ℝ) {E : ℝ}
    (hg : ∀ j a c, 0 ≤ G j a c ∧ G j a c ≤ 1)
    (h : ∀ j, (∑ a ∈ range B, ∑ c ∈ lattice B, G j a c) ≤ (B:ℝ)^3*E) :
    (∑ w ∈ range P, ∑ y ∈ range Y, G (w/B) (w%B) (offsets P B (w+B*y))) ≤
      Y*(P*E + (P*padError P B H R + Real.sqrt (P*energyCap P Y H)/Y)) := by
  have h₁ := sum_le_sum (s:=range P)
    (fun w _ => offset_tv (P:=P) hb hy w _ (hg (w/B) (w%B)))
  rw [← mul_sum,sum_add_distrib] at h₁
  exact h₁.trans (mul_le_mul_of_nonneg_left (add_le_add (grouped_grid hb hd G h)
    (fejer_tv hp hb hy hyp hh hu hr)) (by positivity))

/-- Family and tests may depend on the frozen quotient. The selected
index may also depend on the translated root and the actual offsets. -/
theorem selected_progressions {P e k a Y H R d : ℕ} (hp : 0 < P)
    (hd : 2^e ∣ P) (hy : 0 < Y) (hyp : Y < P) (hh : H < P*2^e)
    (hu : 0 < H) (hr : 0 < R) (ha : 2*a+1 ≤ k) (hc : Nat.Coprime (2^e) d)
    (J : Finset ℕ) (hJ : J.Nonempty) (N l : ℕ → ℕ)
    (f : ℕ → ℕ → ℕ → ℕ × ℕ → ℂ)
    (hN : ∀ j ∈ J, 2^e ≤ N j)
    (hf : ∀ q, ∀ j ∈ J, ∀ i ∈ range (N j), fiberZero (2^e) (2^k) (f q j i))
    (hb : ∀ q, ∀ j ∈ J, ∀ i ∈ range (N j), ∀ c ∈ lattice (2^e), ‖f q j i c‖ ≤ 1)
    (pick : ℕ → ℕ → ℕ) (hs : ∀ w ∈ range P, ∀ y ∈ range Y, pick w y ∈ J) :
    let B := 2^e
    (∑ w ∈ range P, ∑ y ∈ range Y,
      progMean B (N (pick w y)) d (l (pick w y)) (f (w/B) (pick w y))
        (w%B) (offsets P B (w+B*y))) ≤
      Y*(P*Real.sqrt (4*J.card/(2:ℝ)^a) +
        (P*padError P B H R + Real.sqrt (P*energyCap P Y H)/Y)) := by
  let B := 2^e
  have hB : 0 < B := by unfold B;positivity
  let F := fun q x c j => progMean B (N j) d (l j) (f q j) x c
  choose m hm hmax using (fun q x c => exists_max_image J (F q x c) hJ)
  let G := fun q x c => F q x c (m q x c)
  have hg : ∀ q x c, 0 ≤ G q x c ∧ G q x c ≤ 1 := by
    intro q x c
    refine ⟨by unfold G F progMean; positivity,?_⟩
    exact prog_unit hB (hB.trans_le (hN _ (hm q x c))) d _ _ (hb q _ (hm q x c)) x c
  have ht : ∀ q, (∑ x ∈ range B, ∑ c ∈ lattice B, G q x c) ≤
      (B:ℝ)^3 * Real.sqrt (4*J.card/(2:ℝ)^a) := by
    intro q
    have h := progressions_max ha hc J N l (f q) (G q) hN (hf q) (hb q)
      (fun x _ c _ => ⟨(hg q x c).1,m q x c,hm q x c,le_rfl⟩)
    simpa only [B,Nat.cast_pow,Nat.cast_ofNat] using h
  apply le_trans _ (empirical_grid hp hB hd hy hyp hh hu hr G hg ht)
  apply sum_le_sum
  intro w hw
  apply sum_le_sum
  intro y hy'
  exact hmax _ _ _ _ (hs w hw y hy')
end
end AuxNiceness.C3

/- JointRate -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem translated_pair {B P : ℕ} (hp : 0 < P) (hd : B ∣ P) (w y z : ℕ) :
    move B (w%B) z (offsets P B (w+B*y)) = offsets P B (w+B*y+P*z) := by
  let x := w+B*y
  have h : Nat.ModEq B x (w%B) := by
    unfold Nat.ModEq x
    rw [Nat.add_mul_mod_self_left,Nat.mod_mod]
  have h' : ∀ n, Nat.ModEq B n (n%B) := by intro n; unfold Nat.ModEq; simp
  symm
  change offsets P B (x+P*z) = move B (w%B) z (offsets P B x)
  unfold offsets move
  dsimp only
  rw [square_lift hp hd,cube_lift hp hd]
  exact Prod.ext ((h' _).add ((h.mul_left 2).mul_right z))
    ((h' _).add (((h.pow 2).mul_left 3).mul_right z))

def translatedMean (P B d N l w y : ℕ) (f : ℕ → ℕ × ℕ → ℂ) :=
  ‖∑ i ∈ range N, f i (offsets P B (w+B*y+P*(l+d*i)))‖ / (N:ℝ)

theorem joint_numeric {P X R a m : ℕ} (hx : 1 ≤ X) (hp : X^80 ≤ P)
    (ht : (divisorsOf P).card ≤ X) (hr : 0 < R) (he : P=X*R)
    (ha : 2^a=X^3) (hm : m ≤ X) :
    P*Real.sqrt (4*m/(2:ℝ)^a) +
        (P*padError P (X^16) (X^18) R + Real.sqrt (P*energyCap P (X^48) (X^18))/((X^48:ℕ):ℝ)) ≤
      110*P/X := by
  have hs : Real.sqrt (4*m/(2:ℝ)^a) ≤ 2/X := by
    rw [show (2:ℝ)^a=(X:ℝ)^3 by exact_mod_cast ha,Real.sqrt_le_iff]
    refine ⟨by positivity,?_⟩
    rw [div_pow,div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right (Nat.cast_le (α:=ℝ) |>.mpr hm)
      (sq_nonneg (X:ℝ))]
  rw [pad_rate hx hr he]
  apply (add_le_add (mul_le_mul_of_nonneg_left hs (Nat.cast_nonneg (α:=ℝ) P))
    (add_le_add le_rfl (cap_rate hx hp ht))).trans
  exact le_of_eq (by ring)

theorem joint_transfer {P X R u d : ℕ} (hX : X=2^u) (hx : 1 < X)
    (hp : X^80 ≤ P) (ht : (divisorsOf P).card ≤ X) (hr : 0 < R) (he : P=X*R)
    (hd : X^16 ∣ P) (hc : Nat.Coprime (X^16) d)
    (J : Finset ℕ) (hJ : J.Nonempty) (hsize : J.card ≤ X) (N l : ℕ → ℕ)
    (f : ℕ → ℕ → ℕ → ℕ × ℕ → ℂ)
    (hN : ∀ j ∈ J, X^16 ≤ N j)
    (hf : ∀ q, ∀ j ∈ J, ∀ i ∈ range (N j), fiberZero (X^16) (X^8) (f q j i))
    (hb : ∀ q, ∀ j ∈ J, ∀ i ∈ range (N j), ∀ c ∈ lattice (X^16), ‖f q j i c‖ ≤ 1)
    (pick : ℕ → ℕ → ℕ) (hs : ∀ w ∈ range P, ∀ y ∈ range (X^48), pick w y ∈ J) :
    (∑ w ∈ range P, ∑ y ∈ range (X^48),
      translatedMean P (X^16) d (N (pick w y)) (l (pick w y)) w y (f (w/X^16) (pick w y))) ≤
      ((X^48:ℕ):ℝ)*(110*P/X) := by
  have hP : 0 < P := lt_of_lt_of_le (by positivity) hp
  have h₁ : X^48 < P := (Nat.pow_lt_pow_right hx (by decide : 48 < 80)).trans_le hp
  have h₂ : X^18 < P*X^16 := (Nat.pow_lt_pow_right hx (by decide : 18 < 48)).trans
    (h₁.trans_le (Nat.le_mul_of_pos_right _ (by positivity)))
  have hu : 0 < u := Nat.pos_of_ne_zero (by intro h;rw [hX,h,pow_zero] at hx;omega)
  have hu₁ : 2^(u*16)=X^16 := by rw [hX,pow_mul]
  have hu₂ : 2^(u*8)=X^8 := by rw [hX,pow_mul]
  have hu₃ : 2^(u*3)=X^3 := by rw [hX,pow_mul]
  have h := selected_progressions (e:=u*16) hP (by rwa [hu₁])
    (by positivity) h₁ (by rwa [hu₁] : X^18 < P*2^(u*16)) (by positivity) hr
    (by omega : 2*(u*3)+1 ≤ u*8) (by rwa [hu₁] : Nat.Coprime (2^(u*16)) d) J hJ N l f
    (by rwa [hu₁]) (by rwa [hu₁,hu₂]) (by rwa [hu₁]) pick hs
  rw [hu₁] at h
  simp only [progMean,moving,translated_pair hP hd] at h
  exact h.trans (mul_le_mul_of_nonneg_left (joint_numeric hx.le hp ht hr he hu₃ hsize)
    (by positivity))
end
end AuxNiceness.C3

/- Unequal -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem word_join (b t u : ℕ) (F : List ℕ → ℕ) :
    wordSum b t (fun v => wordSum b u (fun w => F (v++w))) = wordSum b (t+u) F := by
  induction t generalizing F with
  | zero => simp [wordSum]
  | succ t ih =>
    rw [Nat.succ_add,wordSum,wordSum]
    apply sum_congr rfl
    intro i _
    exact ih (fun w => F (i::w))

theorem short_words {b : ℕ} (hb : 0 < b) (t u : ℕ) (hu : u ≤ t) (F : List ℕ → ℕ) :
    (∑ x ∈ range (b^t), F (lowDigits b x u)) =
      b^(t-u) * wordSum b u F := by
  have he : ∀ i j, lowDigits b (b^u*j+i) u = lowDigits b i u := by
    intro i j
    rw [← low_reduce hb (b^u*j+i),add_comm,Nat.add_mul_mod_self_left,low_reduce hb]
  conv => lhs; arg 1; arg 1; rw [← Nat.add_sub_of_le hu,pow_add]
  rw [range_blocks]
  simp only [he,digit_enumerate hb,sum_const,card_range,smul_eq_mul]

def partialPair (b t u : ℕ) (x : ℕ × ℕ) :=
  lowDigits b x.1 t ++ lowDigits b x.2 u

theorem partial_average {b : ℕ} (hb : 0 < b) (D : Finset ℕ) (hd : D ⊆ range b)
    (v : List ℕ) (t u : ℕ) (hu : u ≤ t) :
    (∑ x ∈ lattice (b^t), pass D (v++partialPair b t u x)) =
      ((b^t:ℕ):ℝ)^2 * (fill b (D.card-v.length) (t+u) * pass D v) := by
  let F := fun w => test D (v++w)
  have ht : (∑ x ∈ lattice (b^t), test D (v++partialPair b t u x)) =
      b^(t-u) * ((D.card-v.length).descFactorial (t+u)*test D v) := by
    rw [lattice,sum_product]
    have h : ∀ i, (∑ j ∈ range (b^t), test D (v++partialPair b t u (i,j))) =
        b^(t-u)*wordSum b u (fun w => F (lowDigits b i t++w)) :=
      fun i => short_words hb t u hu (fun w => F (lowDigits b i t++w))
    simp only [h,← mul_sum]
    rw [digit_enumerate hb t (fun x => wordSum b u (fun w => F (x++w))),
      word_join,append_count D hd]
  unfold pass fill
  rw [← Nat.cast_sum,ht,Nat.cast_mul,Nat.cast_mul,Nat.cast_pow,Nat.cast_pow,
    ← pow_mul,show t*2=(t-u)+(t+u) by omega,pow_add (b:ℝ) (t-u)]
  field_simp

def uneven (b k t u : ℕ) (D : Finset ℕ) (x : ℕ × ℕ) :=
  let v := paired b k (residue (b^k) x)
  pass D (v++partialPair b t u (highPart (b^k) x)) -
    fill b (D.card-v.length) (t+u)*pass D v

theorem uneven_bound {b : ℕ} (hb : 0 < b) {D : Finset ℕ} (hd : D ⊆ range b)
    (k t u : ℕ) (x : ℕ × ℕ) : ‖(uneven b k t u D x:ℂ)‖ ≤ 1 := by
  rw [Complex.norm_real,Real.norm_eq_abs,abs_le]
  let v := paired b k (residue (b^k) x)
  have h₁ := pass_bounds D (v++partialPair b t u (highPart (b^k) x))
  have h₂ := pass_bounds D v
  have h₃ := fill_nonneg b (D.card-v.length) (t+u)
  have hc : D.card ≤ b := (card_le_card hd).trans (le_of_eq (card_range b))
  have h₄ := fill_le_one (t+u) hb ((Nat.sub_le D.card v.length).trans hc)
  change -1 ≤ pass D (v++partialPair b t u (highPart (b^k) x)) - fill b (D.card-v.length) (t+u)*pass D v ∧ _
  constructor
  · linarith [mul_le_of_le_one_right h₃ h₂.2]
  · exact (sub_le_self _ (mul_nonneg h₃ h₂.1)).trans h₁.2

theorem uneven_centered {b : ℕ} (hb : 0 < b) {D : Finset ℕ} (hd : D ⊆ range b)
    (k t u : ℕ) (hu : u ≤ t) :
    fiberZero (b^(k+t)) (b^k) (fun x => (uneven b k t u D x:ℂ)) := by
  intro r hr
  rw [← Complex.ofReal_sum,pow_add]
  let v := paired b k r
  let F := fun y => pass D (v++partialPair b t u y) - fill b (D.card-v.length) (t+u)*pass D v
  have he : (∑ x ∈ (lattice (b^k*b^t)).filter (fun x => residue (b^k) x = r),
      uneven b k t u D x) = ∑ y ∈ lattice (b^t), F y := by
    rw [← fiber_sum (by positivity : 0 < b^k) _ hr F]
    apply sum_congr rfl
    intro x hx
    simp only [uneven,(mem_filter.mp hx).2,F,v]
  rw [he]
  unfold F
  rw [sum_sub_distrib,partial_average hb D hd _ t u hu,sum_const,nsmul_eq_mul,lattice,card_product,
    card_range,Nat.cast_mul,← sq,sub_self,Complex.ofReal_zero]
end
end AuxNiceness.C3

/- JointDigits -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem inventory_budget {b X : ℕ} (hb : 0 < b) (hX : 2^(32*b) ≤ X) :
    (1+2^b)*(b-1) ≤ X ∧ (110:ℝ)/X ≤ Real.exp (-10*(b:ℝ)) := by
  have hn : 0 < X := lt_of_lt_of_le (by positivity) hX
  constructor
  · have hh : 1+2^b ≤ 2^(b+1) := by
      rw [pow_succ]
      have : 0 < 2^b := by positivity
      omega
    have ht : b-1 ≤ 2^b := le_trans (Nat.sub_le _ _) Nat.lt_two_pow_self.le
    apply (Nat.mul_le_mul hh ht).trans
    rw [← pow_add]
    exact (Nat.pow_le_pow_right (by decide) (by omega : b+1+b ≤ 32*b)).trans hX
  · have he : Real.exp 1 ≤ 4 := by
      have h : Real.exp (1/2) ≤ 2 := by
        apply (Real.exp_bound_div_one_sub_of_interval (by norm_num : (0:ℝ) ≤ 1/2)
          (by norm_num)).trans
        norm_num
      rw [show (1:ℝ)=1/2+1/2 by norm_num,Real.exp_add]
      nlinarith [Real.exp_pos (1/2)]
    rw [neg_mul,Real.exp_neg,← one_div,div_le_div_iff₀ (by positivity) (Real.exp_pos _),one_mul]
    have h : Real.exp (10*b) ≤ (2:ℝ)^(2*(10*b)) := by
      rw [pow_mul,show 10*(b:ℝ) = ((10*b:ℕ):ℝ)*1 by push_cast;ring,Real.exp_nat_mul]
      exact pow_le_pow_left₀ (Real.exp_pos _).le (by norm_num; exact he) _
    apply (mul_le_mul (by norm_num : (110:ℝ) ≤ 2^7) h (Real.exp_pos _).le (by positivity)).trans
    rw [← pow_add]
    exact_mod_cast (Nat.pow_le_pow_right (by decide : 0 < 2)
      (by omega : 7+2*(10*b) ≤ 32*b)).trans hX

theorem wide_divisors {b s r X : ℕ} (he : b=2^s) (hr : r ≤ b)
    (hX : 2^(32*b) ≤ X) : (divisorsOf (b^r)).card ≤ X := by
  conv => lhs; rw [he,← pow_mul,dyadic_divisors]
  have hs : s < b := by rw [he];exact Nat.lt_two_pow_self
  have hh : s*r < 2^b * 2^b := Nat.mul_lt_mul_of_lt_of_le
    (hs.trans Nat.lt_two_pow_self) (hr.trans Nat.lt_two_pow_self.le) (by positivity)
  rw [← pow_add] at hh
  exact le_trans hh ((Nat.pow_le_pow_right (by decide) (by omega : b+b ≤ 32*b)).trans hX)

def digitTest (b u v : ℕ) (D : ℕ → ℕ → ℕ → Finset ℕ) (q j i : ℕ) (c : ℕ × ℕ) : ℂ :=
  uneven b (8*u) (8*u) v (D q j i) c

theorem joint_digits {b s r u v : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (J : Finset ℕ) (hJ : J.Nonempty) (hsize : J.card ≤ (1+2^b)*(b-1))
    (N l : ℕ → ℕ) (hN : ∀ j ∈ J, b^(16*u) ≤ N j)
    (D : ℕ → ℕ → ℕ → Finset ℕ) (hd : ∀ q j i, D q j i ⊆ range b)
    (pick : ℕ → ℕ → ℕ) (hs : ∀ w ∈ range (b^r), ∀ y ∈ range (b^(48*u)), pick w y ∈ J) :
    (∑ w ∈ range (b^r), ∑ y ∈ range (b^(48*u)),
      translatedMean (b^r) (b^(16*u)) (b-1) (N (pick w y)) (l (pick w y)) w y
        (digitTest b u v D (w/b^(16*u)) (pick w y))) ≤
      ((b^(48*u):ℕ):ℝ)*((b^r:ℕ):ℝ)*Real.exp (-10*(b:ℝ)) := by
  have hp : 0 < b := by omega
  have hw : ∀ a : ℕ, (b^u)^a = b^(a*u) := by intro a; rw [← pow_mul,mul_comm u]
  have hd' : (b^u)^16 ∣ b^r := by rw [hw]; exact Nat.pow_dvd_pow b (by omega)
  have ht : (b^u)^80 ≤ b^r := by rw [hw]; exact Nat.pow_le_pow_right hp hr
  have hc : Nat.Coprime ((b^u)^16) (b-1) :=
    (((Nat.coprime_self_sub_right hp).mpr (Nat.coprime_one_right b)).pow_left u).pow_left 16
  have h₁ : ∀ q j i, fiberZero ((b^u)^16) ((b^u)^8) (digitTest b u v D q j i) := by
    intro q j i
    rw [hw,hw,show 16*u=8*u+8*u by omega]
    exact uneven_centered hp (hd q j i) _ _ _ hv
  have h₂ := joint_transfer (by rw [he,pow_mul] : b^u=2^(s*u))
    (Nat.one_lt_pow hu.ne' hb) ht (wide_divisors he hr' hX)
    (by positivity : 0 < b^(r-u)) (by rw [← pow_add,Nat.add_sub_of_le (by omega : u ≤ r)])
    hd' hc J hJ (hsize.trans (inventory_budget hp hX).1) N l (digitTest b u v D)
    (by rw [hw];exact hN) (fun q j _ i _ => h₁ q j i)
    (fun q j _ i _ c _ => uneven_bound hp (hd q j i) _ _ _ c) pick
    (by rw [hw];exact hs)
  rw [hw 48,hw 16] at h₂
  apply h₂.trans
  rw [mul_assoc,mul_comm (110:ℝ),mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (inventory_budget hp hX).2
    (by positivity)) (by positivity)
end
end AuxNiceness.C3

/- Classes -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def progLen (Z d l : ℕ) := (Z+(d-1)-l)/d

theorem prog_iff {Z d l : ℕ} (hd : 0 < d) (_hl : l < d) (i : ℕ) :
    i < progLen Z d l ↔ l+d*i < Z := by
  unfold progLen
  rw [Nat.lt_div_iff_mul_lt hd,mul_comm i]
  omega

theorem prog_size {Z d B l : ℕ} (hd : 0 < d) (hl : l < d)
    (hz : d*B ≤ Z) : B ≤ progLen Z d l ∧ progLen Z d l ≤ Z := by
  constructor
  · by_contra! h
    have h₁ := (prog_iff (Z:=Z) hd hl (progLen Z d l)).not.mp (lt_irrefl _)
    have h₂ := Nat.mul_le_mul_left d h
    rw [Nat.mul_succ] at h₂
    omega
  · by_contra! h
    have h₁ := (prog_iff hd hl Z).mp h
    nlinarith

theorem prog_sum {Z d l : ℕ} (hd : 0 < d) (hl : l < d) (f : ℕ → ℝ) :
    (∑ z ∈ (range Z).filter (fun z => z%d=l), f z) =
      ∑ i ∈ range (progLen Z d l), f (l+d*i) := by
  symm
  apply sum_bij' (fun i _ => l+d*i) (fun z _ => z/d)
  · intro i hi
    apply mem_filter.mpr
    exact ⟨mem_range.mpr ((prog_iff hd hl _).mp (mem_range.mp hi)),
      by rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hl]⟩
  · intro z hz
    obtain ⟨hz,he⟩ := mem_filter.mp hz
    apply mem_range.mpr
    rw [prog_iff hd hl,← he,Nat.mod_add_div]
    exact mem_range.mp hz
  · intro i _
    rw [Nat.add_mul_div_left _ _ hd,Nat.div_eq_of_lt hl,zero_add]
  · intro z hz
    rw [← (mem_filter.mp hz).2,Nat.mod_add_div]
  · intros; rfl

def classStart (d x c : ℕ) := (c+d-x%d)%d

theorem class_iff {b c : ℕ} (hb : 1 < b) (hc : c < b-1) (r x z : ℕ) :
    (x+b^r*z)%(b-1)=c ↔ z%(b-1)=classStart (b-1) x c := by
  let d := b-1
  have hd : 0 < d := by unfold d;omega
  have h₁ : Nat.ModEq d b 1 := by
    symm
    rw [Nat.modEq_iff_dvd' (by omega : 1 ≤ b)]
  have h₂ : Nat.ModEq d (x+b^r*z) (x+z) := by
    simpa only [one_pow,one_mul] using ((h₁.pow r).mul_right z).add_left x
  have h₃ : Nat.ModEq d (x+classStart d x c) c := by
    unfold Nat.ModEq classStart
    rw [Nat.add_mod_mod,← Nat.mod_add_mod,show x%d+(c+d-x%d)=c+d by
      have := Nat.mod_lt x hd;omega,Nat.add_mod_right]
  have h₄ : classStart d x c < d := Nat.mod_lt _ hd
  change (x+b^r*z)%d=c ↔ z%d=classStart d x c
  rw [show (x+b^r*z)%d=(x+z)%d from h₂]
  constructor
  · intro h
    have h' : Nat.ModEq d (x+z) c := by unfold Nat.ModEq; rwa [Nat.mod_eq_of_lt hc]
    have h'' := Nat.ModEq.add_left_cancel' x (h'.trans h₃.symm)
    exact h''.trans (Nat.mod_eq_of_lt h₄)
  · intro h
    have h' : Nat.ModEq d z (classStart d x c) := h.trans (Nat.mod_eq_of_lt h₄).symm
    exact Eq.trans ((h'.add_left x).trans h₃) (Nat.mod_eq_of_lt hc)
end
end AuxNiceness.C3

/- Histories -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem finite_codes {α : Type} (s : Finset α) (hs : s.Nonempty) :
    ∃ enc : α → ℕ, ∃ dec : ℕ → α, (∀ i, dec i ∈ s) ∧
      ∀ x ∈ s, enc x < s.card ∧ dec (enc x) = x := by
  classical
  obtain ⟨a,ha⟩ := hs
  let e := s.equivFin
  let enc := fun x => if hx : x ∈ s then (e ⟨x,hx⟩).val else 0
  let dec := fun i => if hi : i < s.card then (e.symm ⟨i,hi⟩).val else a
  refine ⟨enc,dec,?_,?_⟩
  · intro i
    unfold dec
    split
    · exact Subtype.property _
    · exact ha
  · intro x hx
    have h : (e ⟨x,hx⟩).val < s.card := Fin.isLt _
    simp [enc,dec,hx,h]

def historyError (b r u v c Z w y : ℕ) (D : ℕ → Finset ℕ)
    (G : ℕ → ℕ → Finset ℕ) : ℝ :=
  let B := b^(16*u)
  let x := w+B*y
  ∑ z ∈ (range Z).filter (fun z => (x+b^r*z)%(b-1) = c),
    uneven b (8*u) (8*u) v (D x ∩ G (w/B) z) (offsets (b^r) B (x+b^r*z))

theorem history_identity {b r u v c Z w y : ℕ} (hb : 1 < b) (hc : c < b-1)
    (D : ℕ → Finset ℕ) (G : ℕ → ℕ → Finset ℕ) :
    let B := b^(16*u)
    let x := w+B*y
    let l := classStart (b-1) x c
    let N := progLen Z (b-1) l
    ((historyError b r u v c Z w y D G):ℂ) =
      ∑ i ∈ range N, (uneven b (8*u) (8*u) v (D x ∩ G (w/B) (l+(b-1)*i))
        (offsets (b^r) B (x+b^r*(l+(b-1)*i))):ℂ) := by
  dsimp only [historyError]
  let x := w+b^(16*u)*y
  have he : (range Z).filter (fun z => (x+b^r*z)%(b-1)=c) =
      (range Z).filter (fun z => z%(b-1)=classStart (b-1) x c) := by
    ext z
    simp only [mem_filter,class_iff hb hc]
  have hl : classStart (b-1) x c < b-1 := Nat.mod_lt _ (by omega)
  rw [he,prog_sum (by omega) hl,Complex.ofReal_sum]

theorem history_estimate {b s r u v c Z : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : (b-1)*b^(16*u) ≤ Z)
    (D : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b)
    (G : ℕ → ℕ → Finset ℕ) :
    (∑ w ∈ range (b^r), ∑ y ∈ range (b^(48*u)), |historyError b r u v c Z w y D G|) ≤
      Z*(((b^(48*u):ℕ):ℝ)*((b^r:ℕ):ℝ)*Real.exp (-10*(b:ℝ))) := by
  let B := b^(16*u)
  let d := b-1
  have h₀ : 0 < d := by unfold d;omega
  let S := (range b).powerset ×ˢ range d
  have hn : S.Nonempty := ⟨(∅,0),mem_product.mpr
    ⟨mem_powerset.mpr (empty_subset _),mem_range.mpr h₀⟩⟩
  obtain ⟨enc,dec,hdec,henc⟩ := finite_codes S hn
  let J := range S.card
  let L := fun i => (dec i).2
  let N := fun i => progLen Z d (L i)
  let F := fun q j i => (dec j).1 ∩ G q (L j+d*i)
  let pair := fun w y => (D (w+B*y),classStart d (w+B*y) c)
  let pick := fun w y => enc (pair w y)
  have hJ : J.Nonempty := ⟨0,mem_range.mpr (card_pos.mpr hn)⟩
  have hsize : J.card ≤ (1+2^b)*(b-1) := by
    unfold J S d
    rw [card_range,card_product,card_powerset,card_range,card_range]
    exact Nat.mul_le_mul_right _ (by omega)
  have hL : ∀ j, L j < d := fun j => mem_range.mp (mem_product.mp (hdec j)).2
  have hN : ∀ j, B ≤ N j ∧ N j ≤ Z := fun j => prog_size h₀ (hL j) hz
  have hf : ∀ q j i, F q j i ⊆ range b := fun q j i =>
    inter_subset_left.trans (mem_powerset.mp (mem_product.mp (hdec j)).1)
  have hpair : ∀ w y, pair w y ∈ S := fun w y => mem_product.mpr
    ⟨mem_powerset.mpr (hd _),mem_range.mpr (Nat.mod_lt _ h₀)⟩
  have ht := joint_digits he hb hu hX hr hr' hv J hJ hsize N L
    (fun j _ => (hN j).1) F hf pick
    (fun w _ y _ => mem_range.mpr (henc _ (hpair w y)).1)
  apply le_trans _ (mul_le_mul_of_nonneg_left ht (by positivity : (0:ℝ) ≤ Z))
  rw [mul_sum]
  apply sum_le_sum
  intro w _
  rw [mul_sum]
  apply sum_le_sum
  intro y _
  have h₁ : dec (pick w y) = pair w y := (henc _ (hpair w y)).2
  have h₂ : 0 < N (pick w y) := lt_of_lt_of_le (by unfold B;positivity) (hN _).1
  have h₃ := (hN (pick w y)).2
  unfold translatedMean
  rw [← Real.norm_eq_abs,← Complex.norm_real,history_identity hb hc]
  apply le_trans _ (mul_le_mul_of_nonneg_right (Nat.cast_le (α:=ℝ) |>.mpr h₃) (by positivity))
  rw [mul_div_cancel₀ _ (by positivity : (N (pick w y):ℝ) ≠ 0)]
  simp only [digitTest,F,N,L,h₁,pair,B,d]
  exact le_rfl
end
end AuxNiceness.C3

/- Boundary -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def nearCuts (K : ℕ) (C : Finset ℕ) :=
  C.biUnion (fun c => Icc (c-K) (c+K))

theorem cut_count (K : ℕ) (C : Finset ℕ) :
    (nearCuts K C).card ≤ C.card*(2*K+1) := by
  apply card_biUnion_le.trans
  apply (sum_le_card_nsmul _ _ (2*K+1) ?_).trans
  · simp
  intro i _
  rw [Nat.card_Icc]
  omega

def cutList (U : ℕ → Finset ℕ) (M : ℕ) :=
  (range M).filter (fun i => U i ≠ U (i+1))

theorem away_constant {U : ℕ → Finset ℕ} {n K M : ℕ}
    (h : n ∉ nearCuts K (cutList U M)) (hn : n+K ≤ M)
    (i j : ℕ) (hi : n ≤ i+K) (hj : j ≤ n+K) (hij : i ≤ j) : U i = U j := by
  induction j,hij using Nat.le_induction with
  | base => rfl
  | succ j hij ih =>
    apply (ih (by omega)).trans
    by_contra hd
    exact h (mem_biUnion.mpr ⟨j,mem_filter.mpr ⟨mem_range.mpr (by omega),hd⟩,
      mem_Icc.mpr ⟨by omega,by omega⟩⟩)

theorem translated_cost (F : ℕ → ℝ) (h : ∀ i, |F i| ≤ 1) (M t : ℕ) :
    |(∑ i ∈ range M, F i) - ∑ i ∈ range M, F (i+t)| ≤ 2*t := by
  have hh := sum_range_add F M t
  rw [add_comm M t,sum_range_add F t M] at hh
  have he : (∑ i ∈ range M, F i) - ∑ i ∈ range M, F (i+t) =
      (∑ i ∈ range t, F i) - ∑ i ∈ range t, F (M+i) := by
    simp only [add_comm _ t]
    linarith only [hh]
  rw [he]
  apply (abs_sub _ _).trans
  have hs : ∀ g : ℕ → ℕ, |∑ i ∈ range t, F (g i)| ≤ t := by
    intro g
    apply (abs_sum_le_sum_abs _ _).trans
    simpa using (sum_le_card_nsmul (range t) (fun i => |F (g i)|) 1 (fun i _ => h _))
  rw [two_mul]
  exact add_le_add (hs id) (hs (fun i => M+i))

theorem compare_sums (F G : ℕ → ℝ) (M : ℕ) (S : Finset ℕ)
    (h : ∀ i ∈ range M, i ∉ S → F i = G i)
    (hf : ∀ i, |F i| ≤ 1) (hg : ∀ i, |G i| ≤ 1) :
    |(∑ i ∈ range M, F i) - ∑ i ∈ range M, G i| ≤ 2*S.card := by
  rw [← sum_sub_distrib]
  apply (abs_sum_le_sum_abs _ _).trans
  calc
    _ ≤ ∑ i ∈ range M, if i ∈ S then (2:ℝ) else 0 := by
      apply sum_le_sum
      intro i hi
      split
      · exact (abs_sub _ _).trans (by linarith [hf i,hg i])
      · next hn => rw [h i hi hn,sub_self,abs_zero]
    _ ≤ _ := by
      rw [← sum_filter,sum_const,nsmul_eq_mul,mul_comm]
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      exact Nat.cast_le.mpr (card_le_card (fun i hi => (mem_filter.mp hi).2))
end
end AuxNiceness.C3

/- Freeze -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def jointAt (b r u v c : ℕ) (D : ℕ → Finset ℕ) (n : ℕ) (A : Finset ℕ) :=
  if n%(b-1)=c then uneven b (8*u) (8*u) v (D n ∩ A)
    (offsets (b^r) (b^(16*u)) n) else 0

theorem joint_unit {b : ℕ} (hb : 0 < b) (r u v c : ℕ)
    (D : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b) (n : ℕ) (A : Finset ℕ) :
    |jointAt b r u v c D n A| ≤ 1 := by
  unfold jointAt
  split
  · rw [← Real.norm_eq_abs,← Complex.norm_real]
    exact uneven_bound hb (inter_subset_left.trans (hd n)) _ _ _ _
  · simp

def frozenAt (b r u v c : ℕ) (D U : ℕ → Finset ℕ) (y n : ℕ) :=
  let B := b^(16*u)
  jointAt b r u v c D (n+B*y) (U (B*(n/B)))

theorem freeze_cost {b : ℕ} (hb : 0 < b) (r u v c M Y : ℕ)
    (D U : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b) (y : ℕ) (hy : y < Y) :
    let K := b^(16*u)*Y
    |(∑ n ∈ range M, jointAt b r u v c D n (U n)) -
      ∑ n ∈ range M, frozenAt b r u v c D U y n| ≤
      2*(K:ℝ)+2*((cutList U (M+K)).card:ℝ)*(2*K+1) := by
  let B := b^(16*u)
  let K := B*Y
  have h₁ : B*y ≤ K := Nat.mul_le_mul_left B hy.le
  have h₂ : B ≤ K := Nat.le_mul_of_pos_right B (by omega : 0 < Y)
  let F := fun n => jointAt b r u v c D n (U n)
  have hf : ∀ n, |F n| ≤ 1 := fun n => joint_unit hb r u v c D hd n (U n)
  apply (abs_sub_le _ (∑ n ∈ range M, F (n+B*y)) _).trans
  apply add_le_add
  · exact (translated_cost F hf M _).trans (mul_le_mul_of_nonneg_left
      (Nat.cast_le.mpr h₁) (by norm_num))
  apply le_trans _ (show 2*((nearCuts K (cutList U (M+K))).card:ℝ) ≤
      2*((cutList U (M+K)).card:ℝ)*(2*K+1) by
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (by exact_mod_cast cut_count K (cutList U (M+K)))
          (by norm_num))
  apply compare_sums _ _ _ _ _ (fun i => hf _) (fun i => joint_unit hb r u v c D hd _ _)
  intro i hi hn
  have h₃ := Nat.mod_lt i (by unfold B;positivity : 0 < B)
  have h₄ := Nat.div_add_mod i B
  have he := away_constant hn (by have := mem_range.mp hi;omega)
    (B*(i/B)) (i+B*y) (by omega) (by omega) (by omega)
  exact congrArg (jointAt b r u v c D (i+B*y)) he.symm

theorem frozen_sum {b r u : ℕ} (hb : 0 < b) (hr : 16*u ≤ r)
    (v c Z y : ℕ) (D U : ℕ → Finset ℕ)
    (hd : ∀ n z, D (n+b^r*z) = D n) :
    let B := b^(16*u)
    (∑ n ∈ range (b^r*Z), frozenAt b r u v c D U y n) =
      ∑ w ∈ range (b^r), historyError b r u v c Z w y D
        (fun q z => U (B*q+b^r*z)) := by
  let B := b^(16*u)
  have hB : 0 < B := by unfold B;positivity
  have h : B ∣ b^r := Nat.pow_dvd_pow b hr
  rw [real_blocks,sum_comm]
  apply sum_congr rfl
  intro w _
  unfold historyError
  simp only [sum_filter]
  apply sum_congr rfl
  intro z _
  have he : B*((b^r*z+w)/B) = B*(w/B)+b^r*z := by
    obtain ⟨t,ht⟩ := h
    rw [ht,mul_assoc,add_comm _ w,Nat.add_mul_div_left _ _ hB,mul_add]
  unfold frozenAt jointAt
  dsimp only
  change (if (b^r*z+w+B*y)%(b-1)=c then uneven b (8*u) (8*u) v
    (D (b^r*z+w+B*y) ∩ U (B*((b^r*z+w)/B))) (offsets (b^r) B (b^r*z+w+B*y)) else 0) = _
  rw [he,show b^r*z+w+B*y=w+B*y+b^r*z by omega,hd]
end
end AuxNiceness.C3

/- Unfreeze -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem unfrozen_estimate {b s r u v c Z : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : (b-1)*b^(16*u) ≤ Z)
    (D U : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b)
    (hper : ∀ n z, D (n+b^r*z) = D n) :
    let K := b^(16*u)*b^(48*u)
    let M := b^r*Z
    |∑ n ∈ range M, jointAt b r u v c D n (U n)| ≤
      2*(K:ℝ)+2*((cutList U (M+K)).card:ℝ)*(2*K+1)+(M:ℝ)*Real.exp (-10*(b:ℝ)) := by
  let Y := b^(48*u)
  let P := b^r
  let B := b^(16*u)
  let M := P*Z
  let K := B*Y
  let G := fun q z => U (B*q+P*z)
  let F := ∑ n ∈ range M, jointAt b r u v c D n (U n)
  let E := 2*(K:ℝ)+2*((cutList U (M+K)).card:ℝ)*(2*K+1)
  change |F| ≤ E+(M:ℝ)*Real.exp (-10*(b:ℝ))
  have h₁ : ∀ y ∈ range Y, |F| ≤ E + ∑ w ∈ range P, |historyError b r u v c Z w y D G| := by
    intro y hy
    have h := freeze_cost (by omega:0<b) r u v c M Y D U hd y (mem_range.mp hy)
    have eq := frozen_sum (by omega:0<b) (by omega :16*u≤r) v c Z y D U hper
    change |F - ∑ n ∈ range (b^r*Z), frozenAt b r u v c D U y n| ≤ E at h
    dsimp only at eq
    rw [eq] at h
    have h' := abs_sub_le F (∑ w ∈ range P, historyError b r u v c Z w y D G) 0
    rw [sub_zero,sub_zero] at h'
    exact h'.trans (add_le_add h (abs_sum_le_sum_abs _ _))
  have hh := sum_le_sum h₁
  rw [sum_const,nsmul_eq_mul,card_range,sum_add_distrib,sum_const,nsmul_eq_mul,card_range,sum_comm] at hh
  have ht := history_estimate he hb hu hX hr hr' hv hc hz D hd G
  apply le_of_mul_le_mul_left _ (by unfold Y; positivity : (0:ℝ)<Y)
  apply hh.trans
  apply (add_le_add le_rfl ht).trans
  unfold M P Y
  push_cast
  exact le_of_eq (by ring)
end
end AuxNiceness.C3

/- PrefixCuts -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem count_transitions (U : ℕ → Finset ℕ) (f : ℕ → ℕ)
    (h : ∀ n, f n ≤ f (n+1)) (hs : ∀ n, U n ≠ U (n+1) → f n < f (n+1))
    (M : ℕ) : (cutList U M).card ≤ f M := by
  unfold cutList
  induction M with
  | zero => simp
  | succ i ih =>
    rw [range_add_one, filter_insert]
    split
    next hn =>
      rw [card_insert_of_notMem (by simp)]
      exact Nat.succ_le_of_lt (ih.trans_lt (hs i hn))
    next => exact ih.trans (h i)

def prefixGuard (b j k l t : ℕ) (H : ℕ → ℕ → Finset ℕ) (n : ℕ) :=
  if l ≤ n ∧ n < t then H (n^2/b^j) (n^3/b^k) else ∅

theorem prefix_cuts (b j k l t : ℕ) (H : ℕ → ℕ → Finset ℕ) (M : ℕ) :
    (cutList (prefixGuard b j k l t H) M).card ≤ M^2/b^j + M^3/b^k + 2 := by
  let f := fun n : ℕ => n^2/b^j
  let g := fun n : ℕ => n^3/b^k
  let p := fun n : ℕ => f n + g n + (if l ≤ n then 1 else 0) + (if t ≤ n then 1 else 0)
  have hf : Monotone f := fun _ _ h => Nat.div_le_div_right (Nat.pow_le_pow_left h _)
  have hg : Monotone g := fun _ _ h => Nat.div_le_div_right (Nat.pow_le_pow_left h _)
  apply (count_transitions _ p ?_ ?_ M).trans
  · change p M ≤ f M + g M + 2
    unfold p
    split_ifs <;> omega
  · intro n
    have h₁ : f n ≤ f (n+1) := hf (Nat.le_succ n)
    have h₂ : g n ≤ g (n+1) := hg (Nat.le_succ n)
    unfold p
    split_ifs <;> omega
  intro n hn
  have h₁ : f n ≤ f (n+1) := hf (Nat.le_succ n)
  have h₂ : g n ≤ g (n+1) := hg (Nat.le_succ n)
  by_contra! he
  unfold p at he
  have e : f n = f (n+1) ∧ g n = g (n+1) ∧ (l ≤ n ∧ n < t ↔ l ≤ n+1 ∧ n+1 < t) := by
    split_ifs at he <;> omega
  apply hn
  change (if l ≤ n ∧ n < t then H (f n) (g n) else ∅) =
    (if l ≤ n+1 ∧ n+1 < t then H (f (n+1)) (g (n+1)) else ∅)
  simp only [e.1,e.2.1,e.2.2]
end
end AuxNiceness.C3

/- Guarded -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def lowerGuard (b r : ℕ) (A : Finset ℕ) (n : ℕ) :=
  if (bottom b n r).Nodup then (unused b (bottom b n r)) \ A else ∅

theorem guarded_transfer {b s r u v c Z : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : (b-1)*b^(16*u) ≤ Z)
    (A : Finset ℕ) (j k l t : ℕ) (H : ℕ → ℕ → Finset ℕ) :
    let K := b^(16*u)*b^(48*u)
    let M := b^r*Z
    let C : ℕ := (M+K)^2/b^j + (M+K)^3/b^k + 2
    |∑ n ∈ range M, jointAt b r u v c (lowerGuard b r A) n (prefixGuard b j k l t H n)| ≤
      2*(K:ℝ)+2*(C:ℝ)*(2*K+1)+(M:ℝ)*Real.exp (-10*(b:ℝ)) := by
  have hd : ∀ x, lowerGuard b r A x ⊆ range b := by
    intro x
    unfold lowerGuard unused
    split
    · exact sdiff_subset.trans sdiff_subset
    · exact empty_subset _
  have hp : ∀ n z, lowerGuard b r A (n+b^r*z) = lowerGuard b r A n := by
    intro n z
    unfold lowerGuard
    rw [bottom_shift (by omega:0<b)]
  apply (unfrozen_estimate he hb hu hX hr hr' hv hc hz _ _ hd hp).trans
  apply add_le_add _ le_rfl
  apply add_le_add le_rfl
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (prefix_cuts _ _ _ _ _ _ _)) (by norm_num)
end
end AuxNiceness.C3

/- GuardRate -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem guard_size {b M K j k d : ℕ} (hb : 1 < b) (hk : K ≤ M)
    (hj : M^2 ≤ b^d*b^j) (hc : M^3 ≤ b^d*b^k) :
    (M+K)^2/b^j + (M+K)^3/b^k + 2 ≤ 14*b^d := by
  have h : M+K ≤ 2*M := by omega
  have h₁ : (M+K)^2/b^j ≤ 4*b^d := by
    apply Nat.div_le_of_le_mul
    calc
      _ ≤ (2*M)^2 := Nat.pow_le_pow_left h _
      _ = 4*M^2 := by ring
      _ ≤ 4*(b^d*b^j) := Nat.mul_le_mul_left _ hj
      _ = _ := by ring
  have h₂ : (M+K)^3/b^k ≤ 8*b^d := by
    apply Nat.div_le_of_le_mul
    calc
      _ ≤ (2*M)^3 := Nat.pow_le_pow_left h _
      _ = 8*M^3 := by ring
      _ ≤ 8*(b^d*b^k) := Nat.mul_le_mul_left _ hc
      _ = _ := by ring
  have : 0 < b^d := by positivity
  omega

theorem guard_error {b M K C d u : ℕ} (hb : 1 < b) (hk : 0 < K)
    (hC : C ≤ 14*b^d) (hs : b^d*K*b^u ≤ M) :
    2*(K:ℝ)+2*(C:ℝ)*(2*K+1) ≤ (M:ℝ)*(86/(b:ℝ)^u) := by
  have h₁ : (C:ℝ) ≤ 14*(b:ℝ)^d := by exact_mod_cast hC
  have h₂ : (b:ℝ)^d*K*(b:ℝ)^u ≤ (M:ℝ) := by exact_mod_cast hs
  have h₃ : (1:ℝ) ≤ K := by exact_mod_cast hk
  have h₄ : (1:ℝ) ≤ (b:ℝ)^d := one_le_pow₀ (by exact_mod_cast hb.le)
  rw [← mul_div_assoc,le_div_iff₀ (by positivity)]
  have h₅ : 2*(K:ℝ)+2*(C:ℝ)*(2*K+1) ≤ 86*((b:ℝ)^d*K) := by
    calc
      _ ≤ 2*((b:ℝ)^d*K)+2*(14*(b:ℝ)^d)*(2*K+K) := by
        gcongr
        exact le_mul_of_one_le_left (by positivity) h₄
      _ = _ := by ring
  nlinarith [mul_le_mul_of_nonneg_right h₅ (by positivity : 0 ≤ (b:ℝ)^u)]
end
end AuxNiceness.C3

/- JointStep -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem joint_step {b s r u v c L d j k : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : r+16*u+1 ≤ L) (hs : d+65*u ≤ L)
    (hj : 2*L ≤ d+j) (hk : 3*L ≤ d+k)
    (A : Finset ℕ) (l t : ℕ) (H : ℕ → ℕ → Finset ℕ) :
    |∑ n ∈ range (b^L), jointAt b r u v c (lowerGuard b r A) n (prefixGuard b j k l t H n)| ≤
      (b:ℝ)^L*(86/(b:ℝ)^u+Real.exp (-10*(b:ℝ))) := by
  have hZ : (b-1)*b^(16*u) ≤ b^(L-r) := by
    apply (Nat.mul_le_mul_right _ (Nat.sub_le b 1)).trans
    rw [mul_comm, ← pow_succ]
    exact Nat.pow_le_pow_right (by omega : 0 < b) (by omega)
  have h := guarded_transfer he hb hu hX hr hr' hv hc hZ A j k l t H
  dsimp only at h
  rw [← pow_add,show r+(L-r)=L by omega] at h
  apply h.trans
  rw [mul_add ((b:ℝ)^L),Nat.cast_pow]
  apply add_le_add _ le_rfl
  rw [← Nat.cast_pow]
  apply guard_error hb (by positivity)
  · apply guard_size hb
    · rw [← pow_add]
      exact Nat.pow_le_pow_right (by omega : 0 < b) (by omega)
    · rw [← pow_mul,← pow_add,mul_comm L]
      exact Nat.pow_le_pow_right (by omega : 0 < b) hj
    · rw [← pow_mul,← pow_add,mul_comm L]
      exact Nat.pow_le_pow_right (by omega : 0 < b) hk
  · simp only [← pow_add]
    exact Nat.pow_le_pow_right (by omega : 0 < b) (by omega)
end
end AuxNiceness.C3

/- Inventory -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def restSet (D : Finset ℕ) (w : List ℕ) :=
  if w.Nodup ∧ w.toFinset ⊆ D then D \ w.toFinset else ∅

theorem pass_nilset (w : List ℕ) (h : 0 < w.length) : pass ∅ w = 0 := by
  cases w with
  | nil => simp at h
  | cons a u => simp [pass,test_cons]

theorem pass_split (D : Finset ℕ) (w v : List ℕ) (hv : 0 < v.length) :
    pass (restSet D w) v = pass D (w++v) := by
  have he : v.toFinset ⊆ D \ w.toFinset ↔
      v.toFinset ⊆ D ∧ List.Disjoint w v := by
    simp only [subset_iff,mem_sdiff,List.mem_toFinset,List.disjoint_left]
    grind
  unfold restSet
  split
  next h =>
    simp only [pass,test,List.nodup_append,List.toFinset_append,union_subset_iff,he,h.1,h.2]
    congr 2
    apply propext
    rw [he]
    simp only [List.disjoint_iff_ne]
    tauto
  next h =>
    rw [pass_nilset _ hv]
    simp only [pass,test,List.nodup_append,List.toFinset_append,union_subset_iff]
    split <;> simp_all

theorem conditional_pass (D : Finset ℕ) (w v : List ℕ) (hv : 0 < v.length)
    (b t : ℕ) :
    fill b ((restSet D w).card-v.length) t * pass (restSet D w) v =
      fill b (D.card-(w.length+v.length)) t * pass D (w++v) := by
  by_cases h : w.Nodup ∧ w.toFinset ⊆ D
  · rw [pass_split _ _ _ hv,restSet,ite_eq_left h,card_sdiff_of_subset h.2,
      List.toFinset_card_of_nodup h.1,Nat.sub_sub]
  rw [← pass_split _ _ _ hv,restSet,ite_eq_right h,pass_nilset _ hv,mul_zero,mul_zero]

end
end AuxNiceness.C3

/- Rest -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem rest_empty (w : List ℕ) : restSet ∅ w = ∅ := by
  unfold restSet
  split <;> simp

theorem rest_append (D : Finset ℕ) (w v : List ℕ) :
    restSet D (w++v) = restSet (restSet D w) v := by
  have he : v.toFinset ⊆ D \ w.toFinset ↔
      v.toFinset ⊆ D ∧ List.Disjoint w v := by
    simp only [subset_iff,mem_sdiff,List.mem_toFinset,List.disjoint_left]
    grind
  have h : (w++v).Nodup ∧ (w++v).toFinset ⊆ D ↔
      (w.Nodup ∧ w.toFinset ⊆ D) ∧ (v.Nodup ∧ v.toFinset ⊆ D \ w.toFinset) := by
    rw [he,List.nodup_append,List.toFinset_append,union_subset_iff]
    simp only [List.disjoint_iff_ne]
    tauto
  by_cases hw : w.Nodup ∧ w.toFinset ⊆ D
  · unfold restSet
    simp only [h,hw, true_and,↓reduceIte]
    split
    · ext; simp; tauto
    · rfl
  rw [show restSet D w = ∅ by simp [restSet,hw],rest_empty]
  unfold restSet
  exact ite_eq_right (fun hh => hw (h.mp hh).1)

theorem bottom_range {b : ℕ} (hb : 0 < b) (n r : ℕ) :
    (bottom b n r).toFinset ⊆ range b := by
  induction r with
  | zero => simp [bottom]
  | succ i ih =>
    simp only [bottom,List.toFinset_cons,insert_subset_iff,mem_range]
    exact ⟨Nat.mod_lt _ hb,Nat.mod_lt _ hb,ih⟩

end
end AuxNiceness.C3

/- Cross -/
namespace AuxNiceness.C3.Cross
open Finset
noncomputable section

def combine (b : ℕ) (D A : Finset ℕ) :=
  if range b \ A ⊆ D then D ∩ A else ∅

theorem combine_sub (b : ℕ) (D A : Finset ℕ) : combine b D A ⊆ D := by
  unfold combine
  split
  · exact inter_subset_left
  · exact empty_subset _

def historyError (b r u v c Z w y : ℕ) (D : ℕ → Finset ℕ)
    (G : ℕ → ℕ → Finset ℕ) : ℝ :=
  let B := b^(16*u)
  let x := w+B*y
  ∑ z ∈ (range Z).filter (fun z => (x+b^r*z)%(b-1) = c),
    uneven b (8*u) (8*u) v (combine b (D x) (G (w/B) z)) (offsets (b^r) B (x+b^r*z))

theorem history_identity {b r u v c Z w y : ℕ} (hb : 1 < b) (hc : c < b-1)
    (D : ℕ → Finset ℕ) (G : ℕ → ℕ → Finset ℕ) :
    let B := b^(16*u)
    let x := w+B*y
    let l := classStart (b-1) x c
    let N := progLen Z (b-1) l
    ((historyError b r u v c Z w y D G):ℂ) =
      ∑ i ∈ range N, (uneven b (8*u) (8*u) v (combine b (D x) (G (w/B) (l+(b-1)*i)))
        (offsets (b^r) B (x+b^r*(l+(b-1)*i))):ℂ) := by
  dsimp only [historyError]
  let x := w+b^(16*u)*y
  have he : (range Z).filter (fun z => (x+b^r*z)%(b-1)=c) =
      (range Z).filter (fun z => z%(b-1)=classStart (b-1) x c) := by
    ext z
    simp only [mem_filter,class_iff hb hc]
  have hl : classStart (b-1) x c < b-1 := Nat.mod_lt _ (by omega)
  rw [he,prog_sum (by omega) hl,Complex.ofReal_sum]

theorem history_estimate {b s r u v c Z : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : (b-1)*b^(16*u) ≤ Z)
    (D : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b)
    (G : ℕ → ℕ → Finset ℕ) :
    (∑ w ∈ range (b^r), ∑ y ∈ range (b^(48*u)), |historyError b r u v c Z w y D G|) ≤
      Z*(((b^(48*u):ℕ):ℝ)*((b^r:ℕ):ℝ)*Real.exp (-10*(b:ℝ))) := by
  let B := b^(16*u)
  let d := b-1
  have h₀ : 0 < d := by unfold d;omega
  let S := (range b).powerset ×ˢ range d
  have hn : S.Nonempty := ⟨(∅,0),mem_product.mpr
    ⟨mem_powerset.mpr (empty_subset _),mem_range.mpr h₀⟩⟩
  obtain ⟨enc,dec,hdec,henc⟩ := finite_codes S hn
  let J := range S.card
  let L := fun i => (dec i).2
  let N := fun i => progLen Z d (L i)
  let F := fun q j i => combine b (dec j).1 (G q (L j+d*i))
  let pair := fun w y => (D (w+B*y),classStart d (w+B*y) c)
  let pick := fun w y => enc (pair w y)
  have hJ : J.Nonempty := ⟨0,mem_range.mpr (card_pos.mpr hn)⟩
  have hsize : J.card ≤ (1+2^b)*(b-1) := by
    unfold J S d
    rw [card_range,card_product,card_powerset,card_range,card_range]
    exact Nat.mul_le_mul_right _ (by omega)
  have hL : ∀ j, L j < d := fun j => mem_range.mp (mem_product.mp (hdec j)).2
  have hN : ∀ j, B ≤ N j ∧ N j ≤ Z := fun j => prog_size h₀ (hL j) hz
  have hf : ∀ q j i, F q j i ⊆ range b := fun q j i =>
    (combine_sub _ _ _).trans (mem_powerset.mp (mem_product.mp (hdec j)).1)
  have hpair : ∀ w y, pair w y ∈ S := fun w y => mem_product.mpr
    ⟨mem_powerset.mpr (hd _),mem_range.mpr (Nat.mod_lt _ h₀)⟩
  have ht := joint_digits he hb hu hX hr hr' hv J hJ hsize N L
    (fun j _ => (hN j).1) F hf pick
    (fun w _ y _ => mem_range.mpr (henc _ (hpair w y)).1)
  apply le_trans _ (mul_le_mul_of_nonneg_left ht (by positivity : (0:ℝ) ≤ Z))
  rw [mul_sum]
  apply sum_le_sum
  intro w _
  rw [mul_sum]
  apply sum_le_sum
  intro y _
  have h₁ : dec (pick w y) = pair w y := (henc _ (hpair w y)).2
  have h₂ : 0 < N (pick w y) := lt_of_lt_of_le (by unfold B;positivity) (hN _).1
  have h₃ := (hN (pick w y)).2
  unfold translatedMean
  rw [← Real.norm_eq_abs,← Complex.norm_real,history_identity hb hc]
  apply le_trans _ (mul_le_mul_of_nonneg_right (Nat.cast_le (α:=ℝ) |>.mpr h₃) (by positivity))
  rw [mul_div_cancel₀ _ (by positivity : (N (pick w y):ℝ) ≠ 0)]
  simp only [digitTest,F,N,L,h₁,pair,B,d]
  exact le_rfl
def jointAt (b r u v c : ℕ) (D : ℕ → Finset ℕ) (n : ℕ) (A : Finset ℕ) :=
  if n%(b-1)=c then uneven b (8*u) (8*u) v (combine b (D n) A)
    (offsets (b^r) (b^(16*u)) n) else 0

theorem joint_unit {b : ℕ} (hb : 0 < b) (r u v c : ℕ)
    (D : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b) (n : ℕ) (A : Finset ℕ) :
    |jointAt b r u v c D n A| ≤ 1 := by
  unfold jointAt
  split
  · rw [← Real.norm_eq_abs,← Complex.norm_real]
    exact uneven_bound hb ((combine_sub _ _ _).trans (hd n)) _ _ _ _
  · simp

def frozenAt (b r u v c : ℕ) (D U : ℕ → Finset ℕ) (y n : ℕ) :=
  let B := b^(16*u)
  jointAt b r u v c D (n+B*y) (U (B*(n/B)))

theorem freeze_cost {b : ℕ} (hb : 0 < b) (r u v c M Y : ℕ)
    (D U : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b) (y : ℕ) (hy : y < Y) :
    let K := b^(16*u)*Y
    |(∑ n ∈ range M, jointAt b r u v c D n (U n)) -
      ∑ n ∈ range M, frozenAt b r u v c D U y n| ≤
      2*(K:ℝ)+2*((cutList U (M+K)).card:ℝ)*(2*K+1) := by
  let B := b^(16*u)
  let K := B*Y
  have h₁ : B*y ≤ K := Nat.mul_le_mul_left B hy.le
  have h₂ : B ≤ K := Nat.le_mul_of_pos_right B (by omega : 0 < Y)
  let F := fun n => jointAt b r u v c D n (U n)
  have hf : ∀ n, |F n| ≤ 1 := fun n => joint_unit hb r u v c D hd n (U n)
  apply (abs_sub_le _ (∑ n ∈ range M, F (n+B*y)) _).trans
  apply add_le_add
  · exact (translated_cost F hf M _).trans (mul_le_mul_of_nonneg_left
      (Nat.cast_le.mpr h₁) (by norm_num))
  apply le_trans _ (show 2*((nearCuts K (cutList U (M+K))).card:ℝ) ≤
      2*((cutList U (M+K)).card:ℝ)*(2*K+1) by
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (by exact_mod_cast cut_count K (cutList U (M+K)))
          (by norm_num))
  apply compare_sums _ _ _ _ _ (fun i => hf _) (fun i => joint_unit hb r u v c D hd _ _)
  intro i hi hn
  have h₃ := Nat.mod_lt i (by unfold B;positivity : 0 < B)
  have h₄ := Nat.div_add_mod i B
  have he := away_constant hn (by have := mem_range.mp hi;omega)
    (B*(i/B)) (i+B*y) (by omega) (by omega) (by omega)
  exact congrArg (jointAt b r u v c D (i+B*y)) he.symm

theorem frozen_sum {b r u : ℕ} (hb : 0 < b) (hr : 16*u ≤ r)
    (v c Z y : ℕ) (D U : ℕ → Finset ℕ)
    (hd : ∀ n z, D (n+b^r*z) = D n) :
    let B := b^(16*u)
    (∑ n ∈ range (b^r*Z), frozenAt b r u v c D U y n) =
      ∑ w ∈ range (b^r), historyError b r u v c Z w y D
        (fun q z => U (B*q+b^r*z)) := by
  let B := b^(16*u)
  have hB : 0 < B := by unfold B;positivity
  have h : B ∣ b^r := Nat.pow_dvd_pow b hr
  rw [real_blocks,sum_comm]
  apply sum_congr rfl
  intro w _
  unfold historyError
  simp only [sum_filter]
  apply sum_congr rfl
  intro z _
  have he : B*((b^r*z+w)/B) = B*(w/B)+b^r*z := by
    obtain ⟨t,ht⟩ := h
    rw [ht,mul_assoc,add_comm _ w,Nat.add_mul_div_left _ _ hB,mul_add]
  unfold frozenAt jointAt
  dsimp only
  change (if (b^r*z+w+B*y)%(b-1)=c then uneven b (8*u) (8*u) v
    (combine b (D (b^r*z+w+B*y)) (U (B*((b^r*z+w)/B)))) (offsets (b^r) B (b^r*z+w+B*y)) else 0) = _
  rw [he,show b^r*z+w+B*y=w+B*y+b^r*z by omega,hd]
theorem unfrozen_estimate {b s r u v c Z : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : (b-1)*b^(16*u) ≤ Z)
    (D U : ℕ → Finset ℕ) (hd : ∀ x, D x ⊆ range b)
    (hper : ∀ n z, D (n+b^r*z) = D n) :
    let K := b^(16*u)*b^(48*u)
    let M := b^r*Z
    |∑ n ∈ range M, jointAt b r u v c D n (U n)| ≤
      2*(K:ℝ)+2*((cutList U (M+K)).card:ℝ)*(2*K+1)+(M:ℝ)*Real.exp (-10*(b:ℝ)) := by
  let Y := b^(48*u)
  let P := b^r
  let B := b^(16*u)
  let M := P*Z
  let K := B*Y
  let G := fun q z => U (B*q+P*z)
  let F := ∑ n ∈ range M, jointAt b r u v c D n (U n)
  let E := 2*(K:ℝ)+2*((cutList U (M+K)).card:ℝ)*(2*K+1)
  change |F| ≤ E+(M:ℝ)*Real.exp (-10*(b:ℝ))
  have h₁ : ∀ y ∈ range Y, |F| ≤ E + ∑ w ∈ range P, |historyError b r u v c Z w y D G| := by
    intro y hy
    have h := freeze_cost (by omega:0<b) r u v c M Y D U hd y (mem_range.mp hy)
    have eq := frozen_sum (by omega:0<b) (by omega :16*u≤r) v c Z y D U hper
    change |F - ∑ n ∈ range (b^r*Z), frozenAt b r u v c D U y n| ≤ E at h
    dsimp only at eq
    rw [eq] at h
    have h' := abs_sub_le F (∑ w ∈ range P, historyError b r u v c Z w y D G) 0
    rw [sub_zero,sub_zero] at h'
    exact h'.trans (add_le_add h (abs_sum_le_sum_abs _ _))
  have hh := sum_le_sum h₁
  rw [sum_const,nsmul_eq_mul,card_range,sum_add_distrib,sum_const,nsmul_eq_mul,card_range,sum_comm] at hh
  have ht := history_estimate he hb hu hX hr hr' hv hc hz D hd G
  apply le_of_mul_le_mul_left _ (by unfold Y; positivity : (0:ℝ)<Y)
  apply hh.trans
  apply (add_le_add le_rfl ht).trans
  unfold M P Y
  push_cast
  exact le_of_eq (by ring)
def lowerGuard (b r : ℕ) (A : Finset ℕ) (n : ℕ) := restSet (range b \ A) (bottom b n r)

theorem guarded_transfer {b s r u v c Z : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : (b-1)*b^(16*u) ≤ Z)
    (A : Finset ℕ) (j k l t : ℕ) (H : ℕ → ℕ → Finset ℕ) :
    let K := b^(16*u)*b^(48*u)
    let M := b^r*Z
    let C : ℕ := (M+K)^2/b^j + (M+K)^3/b^k + 2
    |∑ n ∈ range M, jointAt b r u v c (lowerGuard b r A) n (prefixGuard b j k l t H n)| ≤
      2*(K:ℝ)+2*(C:ℝ)*(2*K+1)+(M:ℝ)*Real.exp (-10*(b:ℝ)) := by
  have hd : ∀ x, lowerGuard b r A x ⊆ range b := by
    intro x
    unfold lowerGuard restSet
    split
    · exact sdiff_subset.trans sdiff_subset
    · exact empty_subset _
  have hp : ∀ n z, lowerGuard b r A (n+b^r*z) = lowerGuard b r A n := by
    intro n z
    unfold lowerGuard
    rw [bottom_shift (by omega:0<b)]
  apply (unfrozen_estimate he hb hu hX hr hr' hv hc hz _ _ hd hp).trans
  apply add_le_add _ le_rfl
  apply add_le_add le_rfl
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (prefix_cuts _ _ _ _ _ _ _)) (by norm_num)
theorem joint_step {b s r u v c L d j k : ℕ} (he : b=2^s) (hb : 1 < b) (hu : 0 < u)
    (hX : 2^(32*b) ≤ b^u) (hr : 80*u ≤ r) (hr' : r ≤ b) (hv : v ≤ 8*u)
    (hc : c < b-1) (hz : r+16*u+1 ≤ L) (hs : d+65*u ≤ L)
    (hj : 2*L ≤ d+j) (hk : 3*L ≤ d+k)
    (A : Finset ℕ) (l t : ℕ) (H : ℕ → ℕ → Finset ℕ) :
    |∑ n ∈ range (b^L), jointAt b r u v c (lowerGuard b r A) n (prefixGuard b j k l t H n)| ≤
      (b:ℝ)^L*(86/(b:ℝ)^u+Real.exp (-10*(b:ℝ))) := by
  have hZ : (b-1)*b^(16*u) ≤ b^(L-r) := by
    apply (Nat.mul_le_mul_right _ (Nat.sub_le b 1)).trans
    rw [mul_comm, ← pow_succ]
    exact Nat.pow_le_pow_right (by omega : 0 < b) (by omega)
  have h := guarded_transfer he hb hu hX hr hr' hv hc hZ A j k l t H
  dsimp only at h
  rw [← pow_add,show r+(L-r)=L by omega] at h
  apply h.trans
  rw [mul_add ((b:ℝ)^L),Nat.cast_pow]
  apply add_le_add _ le_rfl
  rw [← Nat.cast_pow]
  apply guard_error hb (by positivity)
  · apply guard_size hb
    · rw [← pow_add]
      exact Nat.pow_le_pow_right (by omega : 0 < b) (by omega)
    · rw [← pow_mul,← pow_add,mul_comm L]
      exact Nat.pow_le_pow_right (by omega : 0 < b) hj
    · rw [← pow_mul,← pow_add,mul_comm L]
      exact Nat.pow_le_pow_right (by omega : 0 < b) hk
  · simp only [← pow_add]
    exact Nat.pow_le_pow_right (by omega : 0 < b) (by omega)
end
end AuxNiceness.C3.Cross

/- Merge -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem cross_rest {b : ℕ} {D : Finset ℕ} (hd : D ⊆ range b) (w : List ℕ) :
    Cross.combine b D (restSet (range b) w) = restSet D w := by
  by_cases h : w.Nodup ∧ w.toFinset ⊆ range b
  · have he : range b \ (range b \ w.toFinset) = w.toFinset := by
      ext a
      simp only [mem_sdiff]
      have hh := @h.2 a
      tauto
    unfold Cross.combine restSet
    rw [ite_eq_left h,he]
    simp only [h.1,true_and]
    split
    · ext a
      simp only [mem_inter,mem_sdiff]
      have hh := @hd a
      tauto
    · rfl
  have hn : ¬(w.Nodup ∧ w.toFinset ⊆ D) := fun hw => h ⟨hw.1,hw.2.trans hd⟩
  unfold Cross.combine restSet
  rw [ite_eq_right h,ite_eq_right hn]
  split <;> simp


end
end AuxNiceness.C3

/- MixedLayout -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem low_shorten {b : ℕ} (hb : 0 < b) {i j : ℕ} (h : i ≤ j) (x : ℕ) :
    lowDigits b (x%b^j) i = lowDigits b x i := by
  rw [← low_reduce hb (x%b^j),Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow b h),low_reduce hb]

theorem partial_layout {b : ℕ} (hb : 0 < b) (r k t v n : ℕ) (hv : v ≤ t) :
    (partialPair b (r+k+t) (r+k+v) (n^2,n^3)).Perm
      (lowWord b (r+k) n ++ partialPair b t v
        (highPart (b^k) (offsets (b^r) (b^(k+t)) n))) := by
  simp only [partialPair,highPart,offsets,lowWord,paired,pow_add b k t,
    Nat.mod_mul_right_div_self,low_reduce hb,low_shorten hb hv,
    low_cat b _ (r+k),pow_add b r k,Nat.div_div_eq_div_mul,List.append_assoc]
  apply List.Perm.append_left
  exact List.perm_append_comm_assoc _ _ _

theorem layout_kept {b : ℕ} (hb : 0 < b) (r k t n : ℕ) (w : List ℕ) :
    (w ++ lowWord b (r+k) n).Perm
      ((bottom b n r ++ w) ++ lowKeep b r k t n) := by
  apply (List.Perm.append_left w (low_layout hb r k t n).2).trans
  rw [← List.append_assoc]
  exact (List.perm_append_comm.trans ((bottom_perm b n r).symm.append_right w)).append_right _

end
end AuxNiceness.C3

/- MixedPass -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem joint_identity {b u v : ℕ} (hb : 0 < b) (hu : 0 < u) (hv : v ≤ 8*u)
    (A : Finset ℕ) (n r : ℕ) (w : List ℕ) :
    let D := range b \ A
    let i := r+8*u
    uneven b (8*u) (8*u) v
      (Cross.combine b (Cross.lowerGuard b r A n) (restSet (range b) w))
      (offsets (b^r) (b^(16*u)) n) =
    pass D (w ++ partialPair b (i+8*u) (i+v) (n^2,n^3)) -
    fill b (D.card-(w.length+2*i)) (8*u+v) * pass D (w ++ lowWord b i n) := by
  let D := range b \ A
  let z := bottom b n r ++ w
  let p := lowKeep b r (8*u) (8*u) n
  let q := partialPair b (8*u) v (highPart (b^(8*u)) (offsets (b^r) (b^(8*u+8*u)) n))
  have hp : p.length = 2*(8*u) := pair_len _ _ _
  have hz : z.length = 2*r+w.length := by simp [z,bottom_length]
  have hd : Cross.lowerGuard b r A n ⊆ range b := by
    unfold Cross.lowerGuard restSet
    split
    · exact sdiff_subset.trans sdiff_subset
    · exact empty_subset _
  rw [cross_rest hd,Cross.lowerGuard,← rest_append,show 16*u=8*u+8*u by omega]
  change pass (restSet D z) (p++q) -
    fill b ((restSet D z).card-p.length) (8*u+v)*pass (restSet D z) p = _
  rw [pass_split _ _ _ (by rw [List.length_append];omega),
    conditional_pass _ _ _ (by omega),show z.length+p.length=w.length+2*(r+8*u) by omega]
  have h := layout_kept hb r (8*u) (8*u) n w
  have h' := List.Perm.append_left w (partial_layout hb r (8*u) (8*u) v n hv)
  rw [← List.append_assoc] at h'
  rw [pass_perm D (h'.trans (h.append_right _)),pass_perm D h,List.append_assoc z]

end
end AuxNiceness.C3

/- JointLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

structure Sieve where
  b : ℕ
  L : ℕ
  c : ℕ
  l : ℕ
  t : ℕ
  j : ℕ
  k : ℕ
  A : Finset ℕ
  H : ℕ → ℕ → List ℕ
  a : ℕ
  len : ∀ x y, (H x y).length = a

namespace Sieve
variable (S : Sieve)
def D := range S.b \ S.A
def upper (n : ℕ) := S.H (n^2/S.b^S.j) (n^3/S.b^S.k)
def success (i j n : ℕ) :=
  if n%(S.b-1)=S.c ∧ S.l ≤ n ∧ n < S.t then
    pass S.D (S.upper n ++ partialPair S.b i j (n^2,n^3)) else 0
def massAt (i j : ℕ) := (∑ n ∈ range (S.b^S.L), S.success i j n) / (S.b:ℝ)^S.L
def ratio (i j : ℕ) := S.massAt i j / fill S.b S.D.card (S.a+i+j)
def labels (x y : ℕ) := restSet (range S.b) (S.H x y)

theorem local_step {u v : ℕ} (hb : 0 < S.b) (hu : 0 < u) (hv : v ≤ 8*u)
    (r n : ℕ) :
    let i := r+8*u
    Cross.jointAt S.b r u v S.c (Cross.lowerGuard S.b r S.A) n
      (prefixGuard S.b S.j S.k S.l S.t S.labels n) =
    S.success (i+8*u) (i+v) n -
      fill S.b (S.D.card-(S.a+2*i)) (8*u+v)*S.success i i n := by
  dsimp only [Cross.jointAt,prefixGuard,success]
  by_cases hc : n%(S.b-1)=S.c
  · simp only [hc,true_and,↓reduceIte]
    split
    · have h := joint_identity hb hu hv S.A n r (S.upper n)
      rw [show (S.upper n).length=S.a from S.len _ _] at h
      exact h
    · simp only [mul_zero,sub_zero]
      have h : Cross.combine S.b (Cross.lowerGuard S.b r S.A n) ∅ = ∅ := by
        unfold Cross.combine
        split <;> simp
      rw [h]
      dsimp only [uneven]
      rw [pass_nilset _ (by rw [List.length_append,pair_len];omega),
        pass_nilset _ (by rw [pair_len];omega),mul_zero,sub_zero]
  · simp [hc]
end Sieve

end
end AuxNiceness.C3

/- SieveRate -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem joint_decay {b u m n : ℕ} (hb : 1 < b) (hX : 2^(32*b) ≤ b^u)
    (hm : b ≤ 10*(n-m)) (hn : n ≤ b) :
    (86/(b:ℝ)^u + Real.exp (-10*(b:ℝ))) / fill b n m ≤ 1/(2:ℝ)^(5*b) := by
  have hh := fill_floor (by omega : 0 < b) hm
  have h₁ : 86/(b:ℝ)^u ≤ 1/(2:ℝ)^(10*b) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
    apply le_trans _ (show (2:ℝ)^(32*b) ≤ (b:ℝ)^u by exact_mod_cast hX)
    calc
      _ ≤ (2:ℝ)^7 * 2^(10*b) := by gcongr;norm_num
      _ ≤ _ := by rw [← pow_add];gcongr <;> first | norm_num1; done | omega
  have h₂ : Real.exp (-10*(b:ℝ)) ≤ 1/(2:ℝ)^(10*b) := by
    rw [neg_mul,Real.exp_neg,one_div]
    simp only [← one_div]
    apply one_div_le_one_div_of_le (by positivity)
    rw [show (10:ℝ)*b=↑(10*b:ℕ)*1 by push_cast;ring,Real.exp_nat_mul]
    exact pow_le_pow_left₀ (by norm_num) (by linarith [Real.add_one_le_exp (1:ℝ)]) _
  have h₃ : 1/(2:ℝ)^(4*b) ≤ fill b n m := by
    apply le_trans _ hh
    rw [div_pow,one_pow, pow_mul (2:ℝ) 4]
    have hmb : m ≤ b := by omega
    apply one_div_le_one_div_of_le (by positivity)
    exact (pow_le_pow_left₀ (by norm_num) (by norm_num : (10:ℝ) ≤ 2^4) m).trans (pow_le_pow_right₀ (by norm_num) hmb)
  rw [div_le_iff₀ (by exact lt_of_lt_of_le (by positivity) h₃)]
  apply (add_le_add h₁ h₂).trans
  apply le_trans _ (mul_le_mul_of_nonneg_left h₃ (by positivity))
  rw [← add_div,div_mul_div_comm,one_mul,← pow_add]
  rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  rw [show (1:ℝ)+1=2 by norm_num, mul_comm,← pow_succ]
  gcongr <;> first | norm_num1; done | omega

end
end AuxNiceness.C3

/- SieveStep -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Sieve
variable (S : Sieve)
structure Scale (u : ℕ) : Prop where
  dyadic : ∃ s, S.b=2^s
  hb : 1 < S.b
  hu : 0 < u
  hX : 2^(32*S.b) ≤ S.b^u
  hc : S.c < S.b-1
  visible : ∃ d, d+65*u ≤ S.L ∧ 2*S.L ≤ d+S.j ∧ 3*S.L ≤ d+S.k

theorem ratio_step {u v r : ℕ} (h : S.Scale u) (hv : v ≤ 8*u)
    (hr : 80*u ≤ r) (hz : r+16*u+1 ≤ S.L)
    (hm : S.b ≤ 10*(S.D.card-(S.a+2*(r+8*u)+(8*u+v)))) :
    |S.ratio (r+8*u+8*u) (r+8*u+v) - S.ratio (r+8*u) (r+8*u)| ≤
      1/(2:ℝ)^(5*S.b) := by
  obtain ⟨s,hs⟩ := h.dyadic
  obtain ⟨d,hd,hj,hk⟩ := h.visible
  have hb := h.hb
  have hp : 0 < S.b := by omega
  have hn : S.D.card ≤ S.b := (card_le_card (show S.D ⊆ range S.b from sdiff_subset)).trans
    (card_range _).le
  have he := Cross.joint_step hs hb h.hu h.hX hr (by omega) hv h.hc hz hd hj hk
    S.A S.l S.t S.labels
  simp only [S.local_step hp h.hu hv,sum_sub_distrib,← mul_sum] at he
  unfold ratio
  rw [show S.a+(r+8*u+8*u)+(r+8*u+v)=S.a+2*(r+8*u)+(8*u+v) by omega,
    show S.a+(r+8*u)+(r+8*u)=S.a+2*(r+8*u) by omega]
  apply le_trans _ (joint_decay hb h.hX hm hn)
  apply normalize_step hp (by omega)
  unfold massAt
  rw [← mul_div_assoc,← sub_div,abs_div,abs_of_pos (by positivity : 0 < (S.b:ℝ)^S.L),
    div_le_iff₀ (by positivity),mul_comm _ ((S.b:ℝ)^S.L)]
  exact he
end Sieve

end
end AuxNiceness.C3

/- SieveIter -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Sieve
variable (S : Sieve)

theorem joint_iteration {u i j T : ℕ} (h : S.Scale u)
    (ht : 96*u ≤ T) (hi : T < i) (hj : i ≤ j+8*u) (hji : j ≤ i)
    (hz : i+1 ≤ S.L) (hm : S.b ≤ 10*(S.D.card-(S.a+i+j))) :
    ∃ p, p ≤ T ∧ T < p+8*u ∧ (i-p) % (8*u) = 0 ∧
      |S.ratio i j - S.ratio p p| ≤ (i:ℝ) / (2:ℝ)^(5*S.b) := by
  induction i using Nat.strong_induction_on generalizing j with
  | ind i ih =>
    have hu := h.hu
    let r := i-16*u
    let p := r+8*u
    let v := j-p
    have h₁ : i=p+8*u := by unfold p r;omega
    have h₂ : j=p+v := by unfold v;omega
    have h₃ : p < i := by omega
    have he := S.ratio_step (r:=r) (v:=v) h (by omega) (by unfold r;omega)
      (by unfold r;omega) (by unfold r;omega)
    change |S.ratio (p+8*u) (p+v)-S.ratio p p| ≤ _ at he
    rw [← h₁,← h₂] at he
    by_cases hs : p ≤ T
    · refine ⟨p,hs,by omega,by rw [show i-p=8*u by omega,Nat.mod_self],he.trans ?_⟩
      gcongr
      exact_mod_cast (show 1 ≤ i by omega)
    obtain ⟨q,hq,hq',hq'',hf⟩ := ih p h₃ (j:=p) (by omega) (by omega) le_rfl
      (by omega) (by omega)
    refine ⟨q,hq,hq',?_,(abs_sub_le _ (S.ratio p p) _).trans ((add_le_add he hf).trans ?_)⟩
    · rw [show i-q=p-q+8*u by omega,Nat.add_mod_right,hq'']
    rw [← add_div]
    gcongr
    exact_mod_cast (show 1+p ≤ i by omega)

theorem joint_transfer_complete {u i j T : ℕ} (h : S.Scale u)
    (ht : 96*u ≤ T) (hi : T < i) (hj : i ≤ j+8*u) (hji : j ≤ i)
    (hz : i+1 ≤ S.L) (hm : S.b ≤ 10*(S.D.card-(S.a+i+j))) :
    ∃ p, p ≤ T ∧ T < p+8*u ∧ (i-p) % (8*u) = 0 ∧
      |S.ratio i j - S.ratio p p| ≤ 1 / (2:ℝ)^(4*S.b) := by
  obtain ⟨p,hp,hp',hm',he⟩ := S.joint_iteration h ht hi hj hji hz hm
  refine ⟨p,hp,hp',hm',he.trans ?_⟩
  have hn : S.D.card ≤ S.b := (card_le_card (show S.D ⊆ range S.b from sdiff_subset)).trans
    (card_range _).le
  have hb := h.hb
  have hi' : (i:ℝ) ≤ (2:ℝ)^S.b := by
    exact_mod_cast (show i ≤ 2^S.b from (show i ≤ S.b by omega).trans
      (Nat.lt_two_pow_self).le)
  rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul,
    show 5*S.b=S.b+4*S.b by omega,pow_add]
  exact mul_le_mul_of_nonneg_right hi' (by positivity)
end Sieve

end
end AuxNiceness.C3

/- ExteriorSieve -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def exteriorSieve (b L c l t s₂ s₃ g v : ℕ) (A : Finset ℕ) : Sieve where
  b := b
  L := L
  c := c
  l := l
  t := t
  j := L+g-v
  k := 2*L+g
  A := A
  H := fun x y => partialPair b (s₂-(L+g-v)) (s₃-(2*L+g)) (x,y)
  a := s₂-(L+g-v)+(s₃-(2*L+g))
  len := by intros;simp [partialPair,lowDigits]

theorem exterior_iteration {b L s c s₂ s₃ g v u : ℕ} (he : b=2^s)
    (hb : 32 ≤ b) (hc : c < b-1) (h₂ : s₂ ≤ 2*L) (h₃ : s₃ ≤ 3*L)
    (hl : s₂+s₃=b) (hL : 5*L ≤ b+3)
    (hu : 0 < u) (hX : 2^(32*b) ≤ b^u)
    (hg : 192*u ≤ g) (hg' : 2*g ≤ L) (hv : v ≤ 8*u)
    (l t : ℕ) (A : Finset ℕ) (ha : 20*A.card ≤ b) :
    let S := exteriorSieve b L c l t s₂ s₃ g v A
    ∃ p, p ≤ g/2 ∧ g/2 < p+8*u ∧ (L-g+v-p) % (8*u) = 0 ∧
      |S.ratio (L-g+v) (L-g) - S.ratio p p| ≤ 1 / (2:ℝ)^(4*b) := by
  let S := exteriorSieve b L c l t s₂ s₃ g v A
  have hr : b ≤ S.D.card + A.card := by
    change b ≤ ((range b) \ A).card + A.card
    have hh : (range b).card ≤ ((range b) \ A).card + A.card := card_le_card_sdiff_add_card
    rwa [card_range] at hh
  have h : S.Scale u := by
    refine ⟨⟨s,he⟩,show 1 < b by omega,hu,hX,hc,L-g+v,?_,?_,?_⟩ <;>
      simp only [S,exteriorSieve] <;> omega
  apply S.joint_transfer_complete h (by omega) (by omega) (by omega) (by omega)
  · change L-g+v+1 ≤ L
    omega
  · change b ≤ 10*(S.D.card-(s₂-(L+g-v)+(s₃-(2*L+g))+(L-g+v)+(L-g)))
    omega

end
end AuxNiceness.C3

/- Rotation -/
namespace AuxNiceness.C3
open Finset
noncomputable section

open Complex
def turnZ (x : ℝ) := Complex.exp ((↑(2*Real.pi*x):ℂ)*Complex.I)
def cotWeight (x : ℝ) := Real.cos (Real.pi*x) / Real.sin (Real.pi*x)

theorem turn_norm (x : ℝ) : ‖turnZ x‖ = 1 := Complex.norm_exp_ofReal_mul_I _

theorem turn_add (x y : ℝ) : turnZ (x+y) = turnZ x * turnZ y := by
  simp only [turnZ,mul_add,ofReal_add,add_mul,Complex.exp_add]

theorem turn_int (m : ℤ) : turnZ m = 1 := by
  unfold turnZ
  convert Complex.exp_int_mul_two_pi_mul_I m using 2
  push_cast
  ring

theorem cot_sine {x η : ℝ} (h : η ≤ x) (h' : x ≤ 1-η) (hp : 0 < η) :
    η/2 ≤ Real.sin (Real.pi*x) := by
  have hpi := Real.two_le_pi
  by_cases hx : x ≤ 1/2
  · exact le_trans (by nlinarith) (sine_quarter (by nlinarith) (by nlinarith))
  rw [← Real.sin_pi_sub]
  exact le_trans (by nlinarith) (sine_quarter (by nlinarith) (by nlinarith))

theorem cot_bound {x η : ℝ} (h : η ≤ x) (h' : x ≤ 1-η) (hp : 0 < η) :
    |cotWeight x| ≤ 2/η := by
  have hs := cot_sine h h' hp
  rw [cotWeight,abs_div,abs_of_pos (show 0 < Real.sin (Real.pi*x) by linarith),
    div_le_div_iff₀ (by linarith) hp]
  nlinarith [Real.abs_cos_le_one (Real.pi*x)]

theorem cot_anti {x y η : ℝ} (h : η ≤ x) (h' : y ≤ 1-η) (hp : 0 < η)
    (he : x ≤ y) : cotWeight y ≤ cotWeight x := by
  have hx := cot_sine h (he.trans h') hp
  have hy := cot_sine (h.trans he) h' hp
  rw [cotWeight,cotWeight,div_le_div_iff₀ (by linarith) (by linarith)]
  have := Real.sin_nonneg_of_nonneg_of_le_pi
    (x:=Real.pi*y-Real.pi*x) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
  rw [Real.sin_sub] at this
  linarith

end
end AuxNiceness.C3

/- Cot -/
namespace AuxNiceness.C3
open Finset
noncomputable section

open Complex
def twist (x : ℝ) : ℂ := 1+Complex.I*(cotWeight x:ℂ)

theorem twist_identity {x η : ℝ} (h : η ≤ x) (h' : x ≤ 1-η) (hp : 0 < η) :
    (1-turnZ x)*twist x = 2 := by
  let c : ℂ := Real.cos (Real.pi*x)
  let s : ℂ := Real.sin (Real.pi*x)
  have hs : s ≠ 0 := by
    unfold s
    exact ofReal_ne_zero.mpr (by linarith [cot_sine h h' hp])
  have e : turnZ x = (c+s*Complex.I)^2 := by
    rw [turnZ,Complex.exp_mul_I,← ofReal_cos,← ofReal_sin,mul_assoc,
      Real.cos_two_mul',Real.sin_two_mul]
    unfold c s
    push_cast
    ring_nf
    rw [Complex.I_sq]
    ring
  have eq : s^2+c^2=1 := by
    unfold s c
    exact_mod_cast Real.sin_sq_add_cos_sq (Real.pi*x)
  rw [e,twist,cotWeight,ofReal_div]
  change (1-(c+s*Complex.I)^2)*(1+Complex.I*(c/s))=2
  field_simp
  ring_nf
  rw [Complex.I_sq,show Complex.I^3 = -Complex.I by rw [pow_succ,Complex.I_sq];ring]
  linear_combination (s-Complex.I*c)*eq

theorem twist_le {x η : ℝ} (h : η ≤ x) (h' : x ≤ 1-η) (hp : 0 < η) :
    ‖twist x‖ ≤ 1+2/η := by
  apply (norm_add_le _ _).trans
  simpa [norm_mul] using cot_bound h h' hp

theorem twist_diff {x y η : ℝ} (h : η ≤ x) (h' : y ≤ 1-η) (hp : 0 < η)
    (he : x ≤ y) : ‖twist y-twist x‖ = cotWeight x-cotWeight y := by
  rw [twist,twist,add_sub_add_left_eq_sub,← mul_sub,← ofReal_sub,norm_mul,
    Complex.norm_I,one_mul,norm_real,Real.norm_eq_abs,abs_sub_comm,
    abs_of_nonneg (sub_nonneg.mpr (cot_anti h h' hp he))]

end
end AuxNiceness.C3

/- Abel -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem turn_segment (f x : ℕ → ℝ) {η : ℝ} (hp : 0 < η) {a d : ℕ} (ha : a ≤ d)
    (h : ∀ i ∈ Icc a d, η ≤ x i ∧ x i ≤ 1-η ∧
      turnZ (f (i+1)) = turnZ (f i)*turnZ (x i))
    (hm : ∀ i ∈ Ico a d, x i ≤ x (i+1)) :
    ‖2*(∑ i ∈ Icc a d, turnZ (f i))+turnZ (f (d+1))*twist (x d)‖ ≤
      1+2/η+cotWeight (x a)-cotWeight (x d) := by
  have he : ∀ i ∈ Icc a d,
      2*turnZ (f i)+turnZ (f (i+1))*twist (x i)=turnZ (f i)*twist (x i) := by
    intro i hi
    obtain ⟨h₁,h₂,h₃⟩ := h i hi
    rw [h₃]
    linear_combination -turnZ (f i)*twist_identity h₁ h₂ hp
  induction d,ha using Nat.le_induction with
  | base =>
    obtain ⟨h₁,h₂,_⟩ := h a (by simp)
    rw [Icc_self,sum_singleton,he a (by simp),norm_mul,turn_norm,one_mul,add_sub_cancel_right]
    exact twist_le h₁ h₂ hp
  | succ d had ih =>
    have hi : ∀ i, i ∈ Icc a d → i ∈ Icc a (d+1) := by simp;omega
    have hh := ih (fun i hi' => h i (hi i hi'))
      (fun i hi' => hm i (by simp at *;omega)) (fun i hi' => he i (hi i hi'))
    have he' := he (d+1) (by simp;omega)
    have h₁ := (h d (by simp;omega)).1
    have h₂ := (h (d+1) (by simp;omega)).2.1
    have h₃ := hm d (by simp;omega)
    rw [show Icc a (d+1)=insert (d+1) (Icc a d) by ext; simp;omega,
      sum_insert (by simp),mul_add]
    rw [show ∀ z : ℂ, 2*turnZ (f (d+1))+z+turnZ (f (d+1+1))*twist (x (d+1)) =
      (z+turnZ (f (d+1))*twist (x d))+
        turnZ (f (d+1))*(twist (x (d+1))-twist (x d)) by intro z;linear_combination he']
    apply (norm_add_le _ _).trans
    rw [norm_mul,turn_norm,one_mul,twist_diff h₁ h₂ hp h₃]
    linarith

end
end AuxNiceness.C3

/- Kusmin -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem first_difference (f : ℕ → ℝ) (m : ℤ) {η : ℝ} (hp : 0 < η)
    {a d : ℕ} (ha : a ≤ d)
    (h : ∀ i ∈ Icc a d, (m:ℝ)+η ≤ f (i+1)-f i ∧ f (i+1)-f i ≤ m+1-η)
    (hm : ∀ i ∈ Ico a d, f (i+1)-f i ≤ f (i+1+1)-f (i+1)) :
    ‖∑ i ∈ Icc a d, turnZ (f i)‖ ≤ 1+4/η := by
  let x := fun i => f (i+1)-f i-(m:ℝ)
  have hx : ∀ i ∈ Icc a d, η ≤ x i ∧ x i ≤ 1-η ∧
      turnZ (f (i+1))=turnZ (f i)*turnZ (x i) := by
    intro i hi
    obtain ⟨h₁,h₂⟩ := h i hi
    refine ⟨by unfold x;linarith,by unfold x;linarith,?_⟩
    conv => lhs; rw [show f (i+1)=f i+x i+m by unfold x;ring,turn_add,turn_int,mul_one,turn_add]
  have he := turn_segment f x hp ha hx (fun i hi => by unfold x;linarith [hm i hi])
  obtain ⟨h₁,h₂,_⟩ := hx a (by simp [ha])
  obtain ⟨h₃,h₄,_⟩ := hx d (by simp [ha])
  have ht := norm_sub_le (2*(∑ i ∈ Icc a d, turnZ (f i))+turnZ (f (d+1))*twist (x d))
    (turnZ (f (d+1))*twist (x d))
  rw [add_sub_cancel_right,norm_mul,Complex.norm_ofNat,norm_mul (turnZ _),turn_norm,one_mul] at ht
  rw [show (4:ℝ)/η = 2*(2/η) by ring]
  linarith [(abs_le.mp (cot_bound h₁ h₂ hp)).2,(abs_le.mp (cot_bound h₃ h₄ hp)).1,
    twist_le h₃ h₄ hp]

def deltaF (f : ℕ → ℝ) (i : ℕ) := f (i+1)-f i

theorem increment_band (f : ℕ → ℝ) {N : ℕ} (m : ℤ) {η : ℝ} (hp : 0 < η)
    (hm : ∀ i ∈ range N, ∀ j ∈ range N, i ≤ j → deltaF f i ≤ deltaF f j) :
    ‖∑ i ∈ (range N).filter (fun i => (m:ℝ)+η ≤ deltaF f i ∧ deltaF f i ≤ m+1-η),
      turnZ (f i)‖ ≤ 1+4/η := by
  let s := (range N).filter (fun i => (m:ℝ)+η ≤ deltaF f i ∧ deltaF f i ≤ m+1-η)
  change ‖∑ i ∈ s, turnZ (f i)‖ ≤ _
  by_cases hs : s.Nonempty
  · let a := s.min' hs
    let d := s.max' hs
    have ha : a ∈ s := min'_mem s hs
    have hd : d ∈ s := max'_mem s hs
    obtain ⟨ha₁,ha₂⟩ := mem_filter.mp ha
    obtain ⟨hd₁,hd₂⟩ := mem_filter.mp hd
    have eq : s = Icc a d := by
      ext i
      constructor
      · intro hi
        exact mem_Icc.mpr ⟨min'_le _ _ hi,le_max' _ _ hi⟩
      intro hi
      obtain ⟨hl,hr⟩ := mem_Icc.mp hi
      have hn := mem_range.mpr (hr.trans_lt (mem_range.mp hd₁))
      exact mem_filter.mpr ⟨hn,ha₂.1.trans (hm a ha₁ i hn hl),(hm i hn d hd₁ hr).trans hd₂.2⟩
    rw [eq]
    apply first_difference f m hp (le_max' _ _ ha)
    · intro i hi
      rw [← eq] at hi
      exact (mem_filter.mp hi).2
    intro i hi
    have h₀ := mem_range.mp hd₁
    have hi' := mem_Ico.mp hi
    exact hm i (mem_range.mpr (by omega)) (i+1) (mem_range.mpr (by omega)) (by omega)
  rw [not_nonempty_iff_eq_empty.mp hs,sum_empty,norm_zero]
  positivity

end
end AuxNiceness.C3

/- SecondDiff -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def separatedInc (f : ℕ → ℝ) (N : ℕ) (σ : ℝ) :=
  ∀ i ∈ range N, ∀ j ∈ range N, i ≤ j → σ*((j:ℝ)-i) ≤ deltaF f j-deltaF f i

theorem short_inc {f : ℕ → ℝ} {N : ℕ} {η σ a : ℝ} (hp : 0 < η) (hs : 0 < σ)
    (h : separatedInc f N σ) (s : Finset ℕ) (hd : s ⊆ range N)
    (hr : ∀ i ∈ s, a ≤ deltaF f i ∧ deltaF f i ≤ a+η) :
    ‖∑ i ∈ s, turnZ (f i)‖ ≤ 1+η/σ := by
  apply (norm_sum_le _ _).trans
  simp only [turn_norm,sum_const,nsmul_eq_mul,mul_one]
  exact spaced_count s (deltaF f) hs hp.le
    (fun i hi j hj => h _ (hd hi) _ (hd hj))
    (fun i hi j hj _ => by linarith [(hr i hi).1,(hr j hj).2])

theorem unit_inc {f : ℕ → ℝ} {N : ℕ} {η σ : ℝ} (hp : 0 < η) (hs : 0 < σ)
    (h : separatedInc f N σ) (m : ℤ) :
    ‖∑ i ∈ (range N).filter (fun i => ⌊deltaF f i⌋=m), turnZ (f i)‖ ≤
      3+4/η+2*(η/σ) := by
  let s := (range N).filter (fun i => ⌊deltaF f i⌋=m)
  let p := fun i => (m:ℝ)+η ≤ deltaF f i ∧ deltaF f i ≤ m+1-η
  let q := fun i => deltaF f i < m+η
  have e : s.filter p = (range N).filter p := by
    ext i
    simp only [s,p,mem_filter,Int.floor_eq_iff]
    constructor
    · tauto
    rintro ⟨hi,h₁,h₂⟩
    exact ⟨⟨hi,by linarith,by linarith⟩,h₁,h₂⟩
  have hm : ∀ i ∈ range N, ∀ j ∈ range N, i ≤ j → deltaF f i ≤ deltaF f j := by
    intro i hi j hj he
    have : (i:ℝ) ≤ j := by exact_mod_cast he
    exact sub_nonneg.mp ((mul_nonneg hs.le (sub_nonneg.mpr this)).trans (h i hi j hj he))
  let t := s.filter (fun i => ¬ p i)
  have h₁ : ‖∑ i ∈ t.filter q, turnZ (f i)‖ ≤ 1+η/σ := by
    apply short_inc (a:=(m:ℝ)) hp hs h _ (by unfold t s; exact (filter_subset _ _).trans ((filter_subset _ _).trans (filter_subset _ _)))
    intro i hi
    simp only [t,s,q,mem_filter,Int.floor_eq_iff] at hi
    exact ⟨hi.1.1.2.1,hi.2.le⟩
  have h₂ : ‖∑ i ∈ t.filter (fun i => ¬ q i), turnZ (f i)‖ ≤ 1+η/σ := by
    apply short_inc (a:=(m:ℝ)+1-η) hp hs h _ (by unfold t s; exact (filter_subset _ _).trans ((filter_subset _ _).trans (filter_subset _ _)))
    intro i hi
    simp only [t,s,q,p,mem_filter,Int.floor_eq_iff] at hi
    exact ⟨le_of_not_ge (fun hh => hi.1.2 ⟨le_of_not_gt hi.2,hh⟩),by linarith [hi.1.1.2.2]⟩
  change ‖∑ i ∈ s, turnZ (f i)‖ ≤ _
  rw [← sum_filter_add_sum_filter_not s p,e,← sum_filter_add_sum_filter_not t q]
  apply (norm_add_le _ _).trans
  apply (add_le_add (increment_band f m hp hm) ((norm_add_le _ _).trans (add_le_add h₁ h₂))).trans
  exact le_of_eq (by ring)

end
end AuxNiceness.C3

/- VanDerCorput -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem second_difference_sum {f : ℕ → ℝ} {N : ℕ} {σ : ℝ} (hs : 0 < σ)
    (h : separatedInc f N σ) {R : ℕ} (hr : ∀ i ∈ range N, |deltaF f i| ≤ R) :
    ‖∑ i ∈ range N, turnZ (f i)‖ ≤
      (2*(R:ℝ)+1)*(3+6/Real.sqrt σ) := by
  have hh : ∀ i ∈ range N, ⌊deltaF f i⌋ ∈ Icc (-(R:ℤ)) R := by
    intro i hi
    obtain ⟨hl,hu⟩ := abs_le.mp (hr i hi)
    exact mem_Icc.mpr ⟨Int.le_floor.mpr (by push_cast;exact hl),
      by simpa using Int.floor_mono hu⟩
  have he : (Icc (-(R:ℤ)) R).card = 2*R+1 := by rw [Int.card_Icc];omega
  have hp := Real.sqrt_pos.mpr hs
  rw [← sum_fiberwise_of_maps_to hh]
  apply (norm_sum_le _ _).trans
  apply (sum_le_card_nsmul _ _ _ (fun m _ => unit_inc hp hs h m)).trans
  rw [he,nsmul_eq_mul]
  push_cast
  have e : Real.sqrt σ / σ = 1 / Real.sqrt σ := by
    rw [div_eq_div_iff hs.ne' hp.ne',one_mul,← sq,Real.sq_sqrt hs.le]
  rw [e]
  exact le_of_eq (by ring)

theorem inc_from_steps {f : ℕ → ℝ} {N : ℕ} {σ : ℝ}
    (h : ∀ i, i+1 < N → σ ≤ deltaF f (i+1)-deltaF f i) : separatedInc f N σ := by
  intro i _ j hj hij
  induction j,hij using Nat.le_induction with
  | base => simp
  | succ j _ ih =>
    have he := mem_range.mp hj
    have hh := ih (mem_range.mpr (by omega))
    push_cast
    linarith [h j he]

end
end AuxNiceness.C3

/- Curve -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def curvePhase (A B p : ℝ) (i : ℕ) :=
  (A*(p+i)+B)*Real.sqrt (p+i)

theorem curve_inc {x y A B : ℝ} (hx : 0 < x) (hy : 0 < y) (h : y^2=x^2+1) :
    (A*y^2+B)*y-(A*x^2+B)*x = A*y+(A*x^2+B)/(x+y) ∧
    (A*y^2+B)*y-(A*x^2+B)*x = A*x+(A*y^2+B)/(x+y) := by
  constructor
  · field_simp
    linear_combination (A*x^2+A*x*y+A*y^2+B)*h
  · field_simp
    linear_combination (A*x^2+A*x*y+A*y^2+B)*h

theorem curve_gap {x y z A B M : ℝ} (hx : 0 < x) (hy : x ≤ y) (hz : y ≤ z)
    (hm : z ≤ M) (ha : 0 < A) (hb : |B| ≤ A*y^2/2)
    (h : y^2=x^2+1) (h' : z^2=y^2+1) :
    A/(4*M) ≤ ((A*z^2+B)*z-(A*y^2+B)*y)-((A*y^2+B)*y-(A*x^2+B)*x) := by
  have hy' : 0 < y := by linarith
  have hz' : 0 < z := by linarith
  have hm' : 0 < M := by linarith
  rw [(curve_inc hy' hz' h').1,(curve_inc hx hy' h).2]
  have he : A*z+(A*y^2+B)/(y+z)-(A*x+(A*y^2+B)/(x+y)) =
      (z-x)*(A-(A*y^2+B)/((x+y)*(y+z))) := by field_simp; ring
  rw [he]
  have h₁ : 1/M ≤ z-x := by
    rw [div_le_iff₀ hm']
    nlinarith [mul_le_mul_of_nonneg_left (show z+x ≤ M+M by linarith) (show 0 ≤ z-x by linarith)]
  have h₂ : A/4 ≤ A-(A*y^2+B)/((x+y)*(y+z)) := by
    rw [le_sub_comm,div_le_iff₀ (by positivity)]
    have h₃ : 2*y^2 ≤ (x+y)*(y+z) := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left h₃ ha.le,(abs_le.mp hb).2]
  rw [show A/(4*M)=(1/M)*(A/4) by ring]
  exact mul_le_mul h₁ h₂ (by positivity) (by linarith)

end
end AuxNiceness.C3

/- CurveBound -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem curve_sum {N R : ℕ} {A B p M : ℝ} (hp : 0 < p) (ha : 0 < A)
    (hb : |B| ≤ A*p/2) (hm : Real.sqrt (p+N) ≤ M) (hr : 3*A*M ≤ R) :
    ‖∑ i ∈ range N, turnZ (curvePhase A B p i)‖ ≤
      (2*(R:ℝ)+1)*(3+6/Real.sqrt (A/(4*M))) := by
  let X := fun i : ℕ => Real.sqrt (p+i)
  have hx : ∀ i, 0 < X i := by intro i;unfold X;positivity
  have hs : ∀ i, (X i)^2=p+i := fun i => Real.sq_sqrt (by positivity)
  have ht : ∀ i, (X (i+1))^2=(X i)^2+1 := by intro i;rw [hs,hs];push_cast;ring
  have hX : Monotone X := by intro i j h;unfold X;gcongr
  have hM : 0 < M := (hx N).trans_le hm
  have he : ∀ i, deltaF (curvePhase A B p) i =
      (A*(X (i+1))^2+B)*X (i+1)-(A*(X i)^2+B)*X i := by
    intro i
    rw [hs,hs]
    rfl
  have hB : ∀ i, |B| ≤ A*(X i)^2/2 := by
    intro i
    rw [hs]
    exact hb.trans (by gcongr; simp)
  apply second_difference_sum (by positivity)
  · apply inc_from_steps
    intro i hi
    rw [he,he]
    exact curve_gap (hx i) (hX (Nat.le_succ _)) (hX (Nat.le_succ _))
      ((hX hi).trans hm) ha (hB (i+1)) (ht i) (ht (i+1))
  intro i hi
  have h₁ : X (i+1) ≤ M := (hX (mem_range.mp hi)).trans hm
  have h₂ : X i ≤ M := (hX (Nat.le_succ _)).trans h₁
  rw [he,(curve_inc (hx i) (hx (i+1)) (ht i)).1]
  have h₃ := hx i
  have h₄ := hx (i+1)
  apply (abs_add_le _ _).trans
  rw [abs_of_pos (mul_pos ha h₄),abs_div,abs_of_pos (add_pos h₃ h₄)]
  have h₅ : |A*(X i)^2+B|/(X i+X (i+1)) ≤ 2*A*M := by
    rw [div_le_iff₀ (by positivity)]
    apply (abs_add_le _ _).trans
    rw [abs_of_pos (by positivity : 0 < A*(X i)^2)]
    have h₆ : A*(X i)^2 ≤ A*(M*(X i+X (i+1))) := by gcongr;nlinarith
    nlinarith [hB i]
  linarith [mul_le_mul_of_nonneg_left h₁ ha.le]

end
end AuxNiceness.C3

/- CurveModes -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def modeCap (C M : ℝ) (H : ℕ) :=
  (6*C*M+3)*(3*H+6*Real.sqrt (4*M*H/C))

theorem curve_uniform {N H : ℕ} {C M p l B : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hl : 1 ≤ l) (hu : l ≤ H)
    (hb : |B| ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M) :
    ‖∑ i ∈ range N, turnZ (curvePhase (l*C) B p i)‖ ≤ modeCap C M H := by
  have hx : 0 < M := lt_of_lt_of_le (by positivity) hm
  have hy : 0 < l := by linarith
  let R := ⌈3*(l*C)*M⌉₊
  have hr : (R:ℝ) < 3*(l*C)*M+1 := Nat.ceil_lt_add_one (by positivity)
  have h₁ : 2*(R:ℝ)+1 ≤ (6*C*M+3)*l := by linarith
  have h₂ : l/Real.sqrt (l*C/(4*M)) ≤ Real.sqrt (4*M*H/C) := by
    apply Real.le_sqrt_of_sq_le
    rw [div_pow,Real.sq_sqrt (by positivity)]
    field_simp
    nlinarith
  have ha : C ≤ l*C := le_mul_of_one_le_left hc.le hl
  apply (curve_sum (N:=N) hp (by positivity : 0 < l*C)
    (hb.trans (by gcongr)) hm (Nat.le_ceil (3*(l*C)*M))).trans
  apply (mul_le_mul_of_nonneg_right h₁ (by positivity)).trans
  rw [mul_assoc]
  unfold modeCap
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [mul_add,← mul_div_assoc,mul_comm l 6,mul_div_assoc]
  linarith

theorem turn_neg (x : ℝ) : turnZ (-x) = (starRingEnd ℂ) (turnZ x) := by
  rw [turnZ,turnZ,← Complex.exp_conj]
  simp [show (starRingEnd ℂ) 2 = 2 by rw [show (2:ℂ)=1+1 by norm_num,map_add,map_one]]

theorem curve_signed {N H : ℕ} {C M p l B : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hl : 1 ≤ |l|) (hu : |l| ≤ H)
    (hb : |B| ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M) :
    ‖∑ i ∈ range N, turnZ (curvePhase (l*C) B p i)‖ ≤ modeCap C M H := by
  rcases le_total 0 l with h|h
  · rw [abs_of_nonneg h] at hl hu
    exact curve_uniform hp hc hl hu hb hm
  rw [abs_of_nonpos h] at hl hu
  have he : ∀ i, curvePhase (-l*C) (-B) p i = -curvePhase (l*C) B p i := by
    intro i;unfold curvePhase;ring
  have ht := curve_uniform hp hc hl hu (show |-B| ≤ C*p/2 by rwa [abs_neg]) hm
  simp only [he,turn_neg,← map_sum,Complex.norm_conj] at ht
  exact ht

end
end AuxNiceness.C3

/- RoundTurn -/
namespace AuxNiceness.C3
open Finset
noncomputable section

open Complex
theorem sin_linear (x : ℝ) : |Real.sin x| ≤ 2*|x| := by
  by_cases h : |x| ≤ 1
  · have h₁ := Real.sin_bound h
    have h₂ : |x|^5 ≤ |x| := pow_le_of_le_one (abs_nonneg _) h (by decide)
    have h₃ : |x|^3 ≤ |x| := pow_le_of_le_one (abs_nonneg _) h (by decide)
    have h₄ := abs_sub x (x^3/6)
    rw [abs_div,abs_pow,abs_of_pos (by norm_num : (0:ℝ)<6)] at h₄
    linarith [abs_sub_abs_le_abs_sub (Real.sin x) (x-x^3/6),abs_nonneg x]
  linarith [Real.abs_sin_le_one x]

theorem turn_lip (x y : ℝ) : ‖turnZ x-turnZ y‖ ≤ 16*|x-y| := by
  let t := (x-y)/2
  have he : turnZ x-turnZ y = turnZ ((x+y)/2)*(turnZ t-turnZ (-t)) := by
    rw [mul_sub,← turn_add,← turn_add,show (x+y)/2+t=x by unfold t;ring,
      show (x+y)/2+-t=y by unfold t;ring]
  have h : turnZ t-turnZ (-t)=2*(Real.sin (2*Real.pi*t):ℂ)*Complex.I := by
    rw [turnZ,turnZ,exp_mul_I,exp_mul_I,← ofReal_sin,mul_neg,ofReal_neg,
      Complex.cos_neg,Complex.sin_neg,← ofReal_sin]
    ring
  rw [he,h,norm_mul,turn_norm,one_mul,norm_mul,Complex.norm_I,mul_one,norm_mul,
    Complex.norm_ofNat,Complex.norm_real,Real.norm_eq_abs]
  apply (mul_le_mul_of_nonneg_left (sin_linear (2*Real.pi*t)) (by norm_num : (0:ℝ) ≤ 2)).trans
  rw [show 2*Real.pi*t=Real.pi*(x-y) by unfold t;ring,abs_mul,abs_of_pos Real.pi_pos]
  nlinarith [Real.pi_le_four,abs_nonneg (x-y)]

def tick (W : ℕ) (x : ℝ) := ⌊W*x⌋₊
def freq (W H i : ℕ) : ℝ := if i ≤ H then i else (i:ℝ)-W

theorem freq_bounds {W H i : ℕ} (hh : 2*H < W) (hi : i ∈ signedBand W H) :
    1 ≤ |freq W H i| ∧ |freq W H i| ≤ H ∧ i < W := by
  simp only [signedBand,mem_union,mem_image,mem_range] at hi
  rcases hi with ⟨j,hj,rfl⟩|⟨j,hj,rfl⟩
  · rw [freq,ite_eq_left (by omega),abs_of_nonneg (by positivity)]
    exact ⟨by exact_mod_cast (by omega : 1 ≤ j+1),by exact_mod_cast hj,by omega⟩
  rw [freq,ite_eq_right (by omega),Nat.cast_sub (by omega)]
  push_cast
  have h : (j:ℝ)+1 ≤ H := by exact_mod_cast hj
  rw [abs_of_nonpos (by linarith)]
  exact ⟨by linarith,by linarith,by omega⟩

theorem turn_tick {W : ℕ} (hw : 0 < W) (H i a : ℕ) :
    rootZ W^(i*a) = turnZ (freq W H i * (a/W)) := by
  have h : rootZ W^(i*a)=turnZ ((i:ℝ)*(a/W)) := by
    rw [rootZ,← Complex.exp_nat_mul,turnZ]
    push_cast
    congr 1
    ring
  rw [h,freq]
  split
  · rfl
  rw [show ((i:ℝ)-W)*(a/W) = i*(a/(W:ℝ))+↑(-(a:ℤ)) by push_cast;field_simp;ring,
    turn_add,turn_int,mul_one]

end
end AuxNiceness.C3

/- TickWave -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def tickPair (W : ℕ) (x y : ℝ) := (tick W x,tick W y)
theorem tick_error {W H : ℕ} (hw : 0 < W) {x a : ℝ} (hx : 0 ≤ x) (ha : |a| ≤ H) :
    |a*((tick W x:ℝ)/W)-a*x| ≤ H/(W:ℝ) := by
  have hl : (tick W x:ℝ) ≤ W*x := Nat.floor_le (by positivity)
  have hu : (W:ℝ)*x < tick W x + 1 := Nat.lt_floor_add_one _
  rw [← mul_sub,abs_mul,show (H:ℝ)/W=H*(1/(W:ℝ)) by ring]
  apply mul_le_mul ha _ (abs_nonneg _) (by positivity)
  rw [show (tick W x:ℝ)/W-x=(tick W x-W*x)/W by field_simp]
  rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<W)]
  exact div_le_div_of_nonneg_right (abs_le.mpr ⟨by linarith,by linarith⟩) (by positivity)

theorem tick_wave {W H : ℕ} (hw : 0 < W) {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (i j : ℕ) (hi : |freq W H i| ≤ H) (hj : |freq W H j| ≤ H) :
    ‖wave W (i,j) (tickPair W x y) - turnZ (freq W H i*x+freq W H j*y)‖ ≤
      32*H/(W:ℝ) := by
  simp only [wave,tickPair,pow_add,turn_tick hw H,← turn_add]
  apply (turn_lip _ _).trans
  rw [add_sub_add_comm]
  have h := (abs_add_le _ _).trans (add_le_add (tick_error hw hx hi) (tick_error hw hy hj))
  exact (mul_le_mul_of_nonneg_left h (by norm_num : (0:ℝ) ≤ 16)).trans (le_of_eq (by ring))

end
end AuxNiceness.C3

/- HeadModes -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def slopeTick (W : ℕ) (D p : ℝ) (i : ℕ) := tick W (D*Real.sqrt (p+i))
def graphTick (W : ℕ) (C D p : ℝ) (i : ℕ) :=
  tickPair W (D*Real.sqrt (p+i)) (C*(p+i)*Real.sqrt (p+i))

theorem graph_mode {N H W : ℕ} {C D M p : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hd : 0 ≤ D) (hh : 2*H < W)
    (hb : H*D ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M)
    {z : ℕ × ℕ} (hz : z ∈ rectangle W H) (hn : z.2 ≠ 0) :
    ‖∑ i ∈ range N, wave W z (graphTick W C D p i)‖ ≤
      modeCap C M H + N*(32*H/(W:ℝ)) := by
  obtain ⟨a,l⟩ := z
  have h : a ∈ insert 0 (signedBand W H) ∧ l ∈ signedBand W H := by
    simp only [rectangle,mem_union,mem_product,mem_singleton] at hz
    exact hz.resolve_right (fun h => hn h.2)
  have ha : |freq W H a| ≤ H := by
    rcases mem_insert.mp h.1 with rfl|h'
    · simp [freq]
    exact (freq_bounds hh h').2.1
  obtain ⟨h₁,h₂,_⟩ := freq_bounds hh h.2
  let f := curvePhase (freq W H l*C) (freq W H a*D) p
  have ht := curve_signed hp hc h₁ h₂
    (show |freq W H a*D| ≤ C*p/2 by
      rw [abs_mul,abs_of_nonneg hd];exact (mul_le_mul_of_nonneg_right ha hd).trans hb) hm
  have he : ∀ i, ‖wave W (a,l) (graphTick W C D p i)-turnZ (f i)‖ ≤ 32*H/(W:ℝ) := by
    intro i
    have e : f i = freq W H a*(D*Real.sqrt (p+i)) +
        freq W H l*(C*(p+i)*Real.sqrt (p+i)) := by unfold f curvePhase;ring
    rw [e]
    exact tick_wave (by omega) (by positivity) (by positivity) a l ha h₂
  let X := ∑ i ∈ range N, wave W (a,l) (graphTick W C D p i)
  let Y := ∑ i ∈ range N, turnZ (f i)
  have hxy : ‖X‖ ≤ ‖Y‖ + ‖X-Y‖ := by simpa using norm_add_le Y (X-Y)
  apply hxy.trans
  apply add_le_add ht
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  simpa using (sum_le_card_nsmul (range N)
    (fun i => ‖wave W (a,l) (graphTick W C D p i)-turnZ (f i)‖)
    (32*H/(W:ℝ)) (fun i _ => he i))

end
end AuxNiceness.C3

/- OffsetErase -/
namespace AuxNiceness.C3
open Finset
noncomputable section

open Complex
def eraseWave (W : ℕ) (z x : ℕ × ℕ) := if z.2=0 then (0:ℂ) else wave W z x

theorem wave_erase {W H : ℕ} (hh : 2*H < W) {z : ℕ × ℕ}
    (hz : z ∈ rectangle W H) (x : ℕ × ℕ) :
    wave W z x - (∑ y ∈ range W, wave W z (x.1,y))/(W:ℂ) = eraseWave W z x := by
  have hw : 0 < W := by omega
  have hw' : (W:ℂ) ≠ 0 := by exact_mod_cast hw.ne'
  unfold eraseWave
  split
  next h =>
    simp [wave,h,hw']
  next h =>
    have hl := (freq_bounds hh ((mem_product.mp ((mem_union.mp hz).resolve_right
      (fun e => h (mem_singleton.mp (mem_product.mp e).2)))).2)).2.2
    have hs := root_orthogonal hw hl (show 0 < W from hw)
    simp only [zero_mul,pow_zero,map_one,mul_one,ite_eq_right h] at hs
    simp only [wave,pow_add,← mul_sum,hs,Nat.cast_zero,mul_zero,zero_div,sub_zero]

theorem smooth_erase {W H : ℕ} (hh : 2*H < W) (hu : 0 < H)
    (f : ℕ × ℕ → ℝ) (x : ℕ × ℕ) :
    smooth W H f x - (∑ y ∈ range W, smooth W H f (x.1,y))/(W:ℝ) =
      (∑ z ∈ rectangle W H, tapered W H f z * eraseWave W z x).re := by
  have hw : 0 < W := by omega
  simp only [smooth_band (by omega : H < W) hu,sum_add_distrib,sum_const,
    card_range,nsmul_eq_mul,← Complex.re_sum]
  rw [add_div,mul_div_cancel_left₀ _ (by positivity : (W:ℝ) ≠ 0),add_sub_add_left_eq_sub,
    ← Complex.div_ofReal_re,← Complex.sub_re]
  push_cast
  congr 1
  rw [sum_comm (s:=range W),div_eq_mul_inv,sum_mul,← sum_sub_distrib]
  apply sum_congr rfl
  intro z hz
  rw [← mul_sum, mul_assoc, ← div_eq_mul_inv,← mul_sub,wave_erase hh hz]

end
end AuxNiceness.C3

/- GraphSmooth -/
namespace AuxNiceness.C3
open Finset
noncomputable section

open Complex
theorem band_size (W H : ℕ) : (rectangle W H).card ≤ (2*H+1)^2 := by
  have h : (signedBand W H).card ≤ H+H := by
    unfold signedBand
    exact (card_union_le _ _).trans (add_le_add (card_image_le.trans (card_range H).le)
      (card_image_le.trans (card_range H).le))
  let s := insert 0 (signedBand W H)
  have hs : s.card ≤ 2*H+1 := (card_insert_le _ _).trans (by omega)
  rw [sq]
  apply le_trans _ (Nat.mul_le_mul hs hs)
  rw [← card_product]
  apply card_le_card
  intro z hz
  simp only [rectangle,s,mem_union,mem_product,mem_singleton,mem_insert] at *
  tauto

theorem graph_smoothing {N H W : ℕ} {C D M p : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hd : 0 ≤ D) (hh : 2*H < W) (hu : 0 < H)
    (hb : H*D ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M)
    (f : ℕ × ℕ → ℝ) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    |∑ i ∈ range N, (smooth W H f (graphTick W C D p i) -
      (∑ y ∈ range W, smooth W H f (slopeTick W D p i,y))/(W:ℝ))| ≤
    (2*(H:ℝ)+1)*(modeCap C M H + N*(32*H/(W:ℝ))) := by
  let J := rectangle W H
  let T := modeCap C M H + N*(32*H/(W:ℝ))
  let g := graphTick W C D p
  let a := tapered W H f
  have hM : 0 < M := lt_of_lt_of_le (by positivity) hm
  have ht : 0 ≤ T := by unfold T modeCap;positivity
  have h : ∀ z ∈ J, ‖∑ i ∈ range N, eraseWave W z (g i)‖ ≤ T := by
    intro z hz
    by_cases hn : z.2=0
    · simpa [eraseWave,hn] using ht
    simpa only [eraseWave,ite_eq_right hn] using graph_mode hp hc hd hh hb hm hz hn
  change |∑ i ∈ range N, (smooth W H f (g i) -
    (∑ y ∈ range W, smooth W H f ((g i).1,y))/(W:ℝ))| ≤ (2*(H:ℝ)+1)*T
  simp only [smooth_erase hh hu,← Complex.re_sum]
  rw [sum_comm]
  apply (Complex.abs_re_le_norm _).trans
  apply (norm_sum_le _ _).trans
  simp only [← mul_sum,norm_mul]
  apply le_of_sq_le_sq _ (by positivity)
  apply (sum_mul_sq_le_sq_mul_sq J (fun z => ‖a z‖)
    (fun z => ‖∑ i ∈ range N, eraseWave W z (g i)‖)).trans
  rw [mul_pow]
  apply (mul_le_of_le_one_left (sum_nonneg (fun _ _ => sq_nonneg _))
    (show (∑ z ∈ J, ‖a z‖^2) ≤ 1 by
      simp only [Complex.sq_norm];exact tapered_bound (by omega) hu f hf)).trans
  apply (sum_le_card_nsmul _ _ (T^2) (fun z hz => pow_le_pow_left₀ (norm_nonneg _) (h z hz) 2)).trans
  rw [nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast band_size W H) (sq_nonneg T)

end
end AuxNiceness.C3

/- Marginal -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem smooth_total {W H : ℕ} (hh : H < W) (hu : 0 < H)
    (f : ℕ × ℕ → ℝ) :
    (∑ x ∈ lattice W, smooth W H f x) = ∑ x ∈ lattice W, f x := by
  have hw : 0 < W := by omega
  have he : ∀ z ∈ rectangle W H, ∑ x ∈ lattice W, wave W z x = 0 := by
    intro z hz
    have hn : z ≠ (0,0) := by rintro rfl;exact (rectangle_inside hh).2 hz
    have h := wave_orthogonal hw ((rectangle_inside hh).1 hz)
      (show (0,0) ∈ lattice W by simp [lattice,hw])
    simp only [wave,zero_mul,add_zero,pow_zero,map_one,mul_one,ite_eq_right hn] at h
    simpa only [wave] using h
  simp only [smooth_band hh hu,sum_add_distrib,sum_const,nsmul_eq_mul,← Complex.re_sum]
  rw [sum_comm]
  have h : (∑ z ∈ rectangle W H, ∑ x ∈ lattice W, tapered W H f z * wave W z x) = 0 :=
    sum_eq_zero (fun z hz => by rw [← mul_sum,he _ hz,mul_zero])
  rw [h,Complex.zero_re,add_zero]
  simp only [lattice,card_product,card_range,Nat.cast_mul]
  field_simp

theorem slope_fibers {N W : ℕ} {D p M : ℝ} (hp : 0 < p) (hd : 0 < D)
    (hw : 0 < W) (hm : Real.sqrt (p+N) ≤ M) (a : ℕ) :
    (((range N).filter (fun i => slopeTick W D p i = a)).card:ℝ) ≤
      1+1/((W:ℝ)*D/(2*M)) := by
  let X := fun i : ℕ => Real.sqrt (p+i)
  let F := fun i : ℕ => W*(D*X i)
  have hM : 0 < M := lt_of_lt_of_le (by positivity) hm
  have hx : ∀ i ∈ range N, X i ≤ M := by
    intro i hi
    apply le_trans _ hm
    unfold X
    gcongr;exact (mem_range.mp hi).le
  have h : ∀ i ∈ (range N).filter (fun i => slopeTick W D p i = a),
      (a:ℝ) ≤ F i ∧ F i < a+1 := by
    intro i hi
    rw [← (mem_filter.mp hi).2]
    exact ⟨Nat.floor_le (by positivity),Nat.lt_floor_add_one _⟩
  apply spaced_count _ F (by positivity) (by norm_num)
  · intro i hi j hj hij
    have hi' := hx i (mem_filter.mp hi).1
    have hj' := hx j (mem_filter.mp hj).1
    have hh : X i ≤ X j := by unfold X;gcongr
    have he : (j:ℝ)-i=(X j-X i)*(X j+X i) := by
      rw [mul_comm (X j-X i),← sq_sub_sq,show (X j)^2=p+j from Real.sq_sqrt (by positivity),
        show (X i)^2=p+i from Real.sq_sqrt (by positivity)]
      ring
    rw [he]
    unfold F
    field_simp
    nlinarith [mul_nonneg (sub_nonneg.mpr hh) (show 0 ≤ 2*M-(X j+X i) by linarith)]
  intro i hi j hj _
  linarith [(h i hi).1,(h j hj).2]

end
end AuxNiceness.C3

/- GraphAverage -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def graphLoss (N W H : ℕ) (C M : ℝ) :=
  (2*(H:ℝ)+1)*(modeCap C M H + N*(32*H/(W:ℝ)))
def densityCap (W : ℕ) (D M : ℝ) := 1+1/((W:ℝ)*D/(2*M))

theorem graph_average {N H W : ℕ} {C D M p : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hd : 0 < D) (hh : 2*H < W) (hu : 0 < H)
    (hb : H*D ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M) (hdm : D*M < 1)
    (f : ℕ × ℕ → ℝ) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    (∑ i ∈ range N, smooth W H f (graphTick W C D p i)) ≤
    densityCap W D M * (∑ x ∈ lattice W, f x)/W + graphLoss N W H C M := by
  have hw : 0 < W := by omega
  have h := (abs_le.mp (graph_smoothing hp hc hd.le hh hu hb hm f hf)).2
  rw [sum_sub_distrib] at h
  apply (sub_le_iff_le_add'.mp h).trans
  apply add_le_add _ le_rfl
  let F := fun a => ∑ y ∈ range W, smooth W H f (a,y)
  have hn : ∀ a, 0 ≤ F a := by
    intro a
    exact sum_nonneg (fun _ _ => sum_nonneg (fun z _ =>
      mul_nonneg (mul_nonneg (kernel_pos _ _ _) (kernel_pos _ _ _)) (hf _).1))
  have ht : ∀ i ∈ range N, slopeTick W D p i ∈ range W := by
    intro i hi
    apply mem_range.mpr
    apply Nat.floor_lt (by positivity) |>.mpr
    have he : Real.sqrt (p+i) ≤ M := by
      apply le_trans _ hm
      gcongr;exact (mem_range.mp hi).le
    exact mul_lt_of_lt_one_right (by positivity) ((mul_le_mul_of_nonneg_left he hd.le).trans_lt hdm)
  simp only [div_eq_mul_inv,← sum_mul]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  rw [← smooth_total (by omega : H < W) hu f]
  change (∑ i ∈ range N, F (slopeTick W D p i)) ≤ _
  rw [← sum_fiberwise_of_maps_to ht, lattice,sum_product,mul_sum]
  apply sum_le_sum
  intro a _
  calc
    _ = ∑ _i ∈ (range N).filter (fun i => slopeTick W D p i=a), F a := by
      apply sum_congr rfl
      intro i hi
      rw [(mem_filter.mp hi).2]
    _ ≤ _ := by
      rw [sum_const,nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (slope_fibers hp hd hw hm a) (hn a)

end
end AuxNiceness.C3

/- LineSampling -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem abs_segment (f : ℕ → ℝ) (h : ∀ i, |f i| ≤ 1) (n : ℕ) :
    |∑ i ∈ range n, f i| ≤ n := by
  apply (abs_sum_le_sum_abs _ _).trans
  simpa using sum_le_card_nsmul (range n) (fun i => |f i|) 1 (fun i _ => h i)

theorem segment_gap (f : ℕ → ℝ) (h : ∀ i, |f i| ≤ 1) {m n : ℕ} (he : m ≤ n) :
    |(∑ i ∈ range n, f i) - ∑ i ∈ range m, f i| ≤ (n:ℝ)-m := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le he
  rw [sum_range_add,add_sub_cancel_left,Nat.cast_add,add_sub_cancel_left]
  exact abs_segment _ (fun _ => h _) k

theorem sample_error (f V : ℕ → ℝ)
    (h : ∀ i j, i ≤ j → |f j-f i| ≤ V j-V i) (A d : ℕ) :
    |d*(∑ a ∈ range A, f (d*a)) - ∑ i ∈ range (d*A), f i| ≤
      d*(V (d*A)-V 0) := by
  rw [real_blocks,mul_sum,← sum_sub_distrib]
  apply (abs_sum_le_sum_abs _ _).trans
  have ht : ∀ a ∈ range A,
      |(d:ℝ)*f (d*a)-(∑ i ∈ range d, f (d*a+i))| ≤
        d*(V (d*(a+1))-V (d*a)) := by
    intro a _
    rw [← nsmul_eq_mul,← card_range d,← sum_const,card_range,← sum_sub_distrib]
    apply (abs_sum_le_sum_abs _ _).trans
    rw [← nsmul_eq_mul,← card_range d,← sum_const,card_range]
    apply sum_le_sum
    intro i hi
    have h₁ : d*a+i ≤ d*(a+1) := by rw [Nat.mul_succ];have := mem_range.mp hi;omega
    rw [abs_sub_comm]
    apply (h (d*a) (d*a+i) (by omega)).trans
    linarith [h _ _ h₁,abs_nonneg (f (d*(a+1))-f (d*a+i))]
  apply (sum_le_sum ht).trans
  rw [← mul_sum,sum_range_sub (fun a => V (d*a)),mul_zero]

end
end AuxNiceness.C3

/- Strips -/
namespace AuxNiceness.C3
open Finset
noncomputable section

structure Strip where
  m : ℕ
  K : ℕ
  A : ℕ
  W : ℕ
  F : ℕ
  G : ℕ → ℕ → ℝ
  hf : 0 < F
  hw : 0 < W
  bound : ∀ i y, |G i y| ≤ 1
  periodic : ∀ i y, G i (y%W) = G i y
  fine : ∀ i y z, y/F = z/F → G i y = G i z
  V : ℕ
  hv : A*(m*K) ≤ V*F
  L : ℕ
  hl : 0 < L
  centered : ∀ k < K, ∀ q, (∑ j ∈ range m, ∑ y ∈ range L, G (m*k+j) (L*q+y)) = 0

namespace Strip
variable (S : Strip)
def P := S.m*S.K
def row (i y : ℕ) := fun t => S.G i (y+t)
def variation (y t : ℕ) := 2*(((y+t)/S.F:ℕ):ℝ)

theorem monotone_cost (i y u v : ℕ) (h : u ≤ v) :
    |S.row i y v - S.row i y u| ≤ S.variation y v - S.variation y u := by
  unfold variation row
  have he := Nat.div_le_div_right (Nat.add_le_add_left h y) (c:=S.F)
  rcases he.eq_or_lt with he|he
  · rw [S.fine i _ _ he,he,sub_self,abs_zero,sub_self]
  have h₁ : (((y+u)/S.F:ℕ):ℝ)+1 ≤ ((y+v)/S.F:ℕ) := by exact_mod_cast he
  linarith [abs_sub (S.G i (y+v)) (S.G i (y+u)),S.bound i (y+v),S.bound i (y+u)]

theorem row_cost (i y d : ℕ) (hd : d ≤ S.P) :
    |d*(∑ a ∈ range S.A, S.row i y (d*a)) - ∑ q ∈ range (d*S.A), S.row i y q| ≤
      (S.P:ℝ)*(2*S.V) := by
  apply (sample_error _ _ (S.monotone_cost i y) S.A d).trans
  have h : (y+d*S.A)/S.F ≤ y/S.F+S.V := by
    rw [← Nat.add_mul_div_right _ _ S.hf]
    apply Nat.div_le_div_right
    rw [mul_comm d]
    exact Nat.add_le_add_left ((Nat.mul_le_mul_left S.A hd).trans S.hv) _
  have he : S.variation y (d*S.A)-S.variation y 0 ≤ 2*S.V := by
    unfold variation
    rw [add_zero]
    have hh : (((y+d*S.A)/S.F:ℕ):ℝ) ≤ (y/S.F:ℕ)+(S.V:ℝ) := by exact_mod_cast h
    linarith
  apply (mul_le_mul_of_nonneg_left he (Nat.cast_nonneg d)).trans
  gcongr
end Strip

end
end AuxNiceness.C3

/- StripCancel -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)

theorem prefix_cancel {k : ℕ} (hk : k < S.K) (n : ℕ) :
    |∑ j ∈ range S.m, ∑ z ∈ range n, S.G (S.m*k+j) z| ≤ S.m*(S.L:ℝ) := by
  let T := S.L*(n/S.L)
  have he : (∑ j ∈ range S.m, ∑ z ∈ range T, S.G (S.m*k+j) z) = 0 := by
    unfold T
    simp only [real_blocks (n/S.L) S.L]
    rw [sum_comm]
    exact sum_eq_zero (fun q _ => S.centered k hk q)
  rw [← sub_zero (∑ j ∈ range S.m, ∑ z ∈ range n, S.G (S.m*k+j) z),← he,← sum_sub_distrib]
  apply (abs_sum_le_sum_abs _ _).trans
  rw [← nsmul_eq_mul,← card_range S.m,← sum_const,card_range]
  apply sum_le_sum
  intro j _
  apply (segment_gap _ (S.bound _) (show T ≤ n from Nat.mul_div_le _ _)).trans
  rw [sub_le_iff_le_add]
  exact_mod_cast (show n ≤ S.L+T by
    have := Nat.div_add_mod n S.L
    have := Nat.mod_lt n S.hl
    unfold T;omega)

theorem cancel {k : ℕ} (hk : k < S.K) (y n : ℕ) :
    |∑ j ∈ range S.m, ∑ z ∈ range n, S.row (S.m*k+j) y z| ≤ 2*(S.m*(S.L:ℝ)) := by
  have h := S.prefix_cancel hk (y+n)
  simp only [sum_range_add _ y n,sum_add_distrib] at h
  rw [two_mul]
  unfold row
  have h' := S.prefix_cancel hk y
  rw [abs_le] at h h' ⊢
  constructor <;> linarith

def blockLoss : ℝ := 2*S.P*(S.V:ℝ) + 2*S.m*(S.A:ℝ) + 2*S.L

theorem adjusted (i y d j : ℕ) (hd : d+j ≤ S.P) (hj : j < S.m) :
    |d*(∑ a ∈ range S.A, S.row i y ((d+j)*a)) - ∑ q ∈ range (d*S.A), S.row i y q| ≤
      2*S.P*(S.V:ℝ) + 2*S.m*(S.A:ℝ) := by
  let X := ∑ a ∈ range S.A, S.row i y ((d+j)*a)
  let Y := fun r => ∑ q ∈ range (r*S.A), S.row i y q
  have hx : |X| ≤ S.A := abs_segment _ (fun _ => S.bound _ _) _
  have h₁ : |((d+j:ℕ):ℝ)*X-Y (d+j)| ≤ S.P*(2*(S.V:ℝ)) := S.row_cost i y _ hd
  have h₂ : |Y (d+j)-Y d| ≤ (((d+j)*S.A:ℕ):ℝ)-(d*S.A:ℕ) :=
    segment_gap _ (fun _ => S.bound _ _) (Nat.mul_le_mul_right _ (by omega))
  have h₃ : |(j:ℝ)*X| ≤ (S.m:ℝ)*S.A := by rw [abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ j)];gcongr
  change |(d:ℝ)*X-Y d| ≤ _
  push_cast at h₁ h₂
  have h₄ : (j:ℝ)*S.A ≤ (S.m:ℝ)*S.A := by gcongr
  rw [abs_le] at h₁ h₂ h₃ ⊢
  constructor <;> linarith
end Strip

end
end AuxNiceness.C3

/- StripFan -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def block (k a c : ℕ) := ∑ j ∈ range S.m, S.G (S.m*k+j) (c+(S.m*k+j)*a)

theorem fan {k i : ℕ} (hk : k < S.K) (hi : i ≤ S.m*k) (y : ℕ) :
    let d := S.m*k-i
    |(d:ℝ)*(∑ a ∈ range S.A, ∑ j ∈ range S.m,
      S.row (S.m*k+j) y ((d+j)*a))| ≤ S.m*S.blockLoss := by
  let d := S.m*k-i
  let Z := fun j => ∑ a ∈ range S.A, S.row (S.m*k+j) y ((d+j)*a)
  let Y := fun j => ∑ z ∈ range (d*S.A), S.row (S.m*k+j) y z
  have ht : ∀ j ∈ range S.m, |(d:ℝ)*Z j-Y j| ≤
      2*S.P*(S.V:ℝ)+2*S.m*(S.A:ℝ) := by
    intro j hj
    have h' := Nat.mul_le_mul_left S.m hk
    rw [Nat.mul_succ] at h'
    exact S.adjusted _ _ _ j (by have := mem_range.mp hj;unfold d P;omega) (mem_range.mp hj)
  have hh := (abs_sum_le_sum_abs _ _).trans (sum_le_card_nsmul _ _ _ ht)
  rw [sum_sub_distrib,← mul_sum,card_range,nsmul_eq_mul] at hh
  have hy : |∑ j ∈ range S.m, Y j| ≤ 2*(S.m*(S.L:ℝ)) := S.cancel hk y _
  dsimp only
  rw [sum_comm]
  change |(d:ℝ)*(∑ j ∈ range S.m, Z j)| ≤ _
  unfold blockLoss
  rw [abs_le] at hh hy ⊢
  constructor <;> linarith

theorem cyclic (f : ℕ → ℝ) (h : ∀ y, f (y%S.W) = f y) (t : ℕ) :
    ∑ y ∈ range S.W, f (y+t) = ∑ y ∈ range S.W, f y := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hh := sum_range_sub (fun y => f (y+t)) S.W
    rw [sum_sub_distrib,← h (S.W+t),Nat.add_mod_left,h] at hh
    simp only [add_right_comm _ 1 t,zero_add] at hh
    simp only [← add_assoc]
    linarith

theorem block_bound (k a c : ℕ) : |S.block k a c| ≤ S.m :=
  abs_segment _ (fun _ => S.bound _ _) _
end Strip

end
end AuxNiceness.C3

/- StripCorr -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def corr (i k : ℕ) :=
  ∑ a ∈ range S.A, ∑ c ∈ range S.W, S.G i (c+i*a) * S.block k a c

theorem corr_eq {i k : ℕ} (hi : i ≤ S.m*k) :
    S.corr i k =
    ∑ y ∈ range S.W, S.G i y * (∑ a ∈ range S.A, ∑ j ∈ range S.m,
      S.row (S.m*k+j) y ((S.m*k-i+j)*a)) := by
  unfold corr
  simp only [mul_sum]
  conv => rhs; rw [sum_comm]
  apply sum_congr rfl
  intro a _
  let f := fun y => S.G i y * (∑ j ∈ range S.m, S.row (S.m*k+j) y ((S.m*k-i+j)*a))
  have hf : ∀ y, f (y%S.W) = f y := by
    intro y
    unfold f
    rw [S.periodic]
    congr 1
    apply sum_congr rfl
    intro j _
    unfold row
    rw [← S.periodic _ (y%S.W+_),Nat.mod_add_mod,S.periodic]
  simp only [← mul_sum]
  rw [← S.cyclic f hf (i*a)]
  apply sum_congr rfl
  intro c _
  unfold f block
  congr 1
  apply sum_congr rfl
  intro j _
  unfold row
  rw [add_assoc,← add_mul,show i+(S.m*k-i+j)=S.m*k+j by omega]

theorem corr_le {i k R : ℕ} (hk : k < S.K) (hr : 0 < R) (hi : i+R ≤ S.m*k) :
    |S.corr i k| ≤ S.W*(S.m*S.blockLoss)/R := by
  let d := S.m*k-i
  have hd : R ≤ d := by unfold d;omega
  rw [le_div_iff₀ (by positivity)]
  apply (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hd) (abs_nonneg _)).trans
  rw [← abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) d),← abs_mul,mul_comm,
    S.corr_eq (by omega),mul_sum]
  apply (abs_sum_le_sum_abs _ _).trans
  rw [← nsmul_eq_mul,← card_range S.W,← sum_const,card_range]
  apply sum_le_sum
  intro y _
  rw [mul_left_comm,abs_mul]
  exact (mul_le_of_le_one_left (abs_nonneg _) (S.bound i y)).trans (S.fan hk (by omega) y)

def dot (l k : ℕ) :=
  ∑ a ∈ range S.A, ∑ c ∈ range S.W, S.block l a c * S.block k a c

theorem dot_far {l k R : ℕ} (hk : k < S.K) (hr : 0 < R)
    (hi : S.m*(l+1)+R ≤ S.m*k) :
    |S.dot l k| ≤ S.m*(S.W*(S.m*S.blockLoss)/R) := by
  have he : S.dot l k = ∑ j ∈ range S.m, S.corr (S.m*l+j) k := by
    unfold dot corr
    conv => rhs; rw [sum_comm]
    apply sum_congr rfl
    intro a _
    rw [sum_comm (s:=range S.m)]
    simp only [block,sum_mul]
  rw [he]
  apply (abs_sum_le_sum_abs _ _).trans
  rw [← nsmul_eq_mul,← card_range S.m,← sum_const,card_range]
  apply sum_le_sum
  intro j hj
  rw [Nat.mul_succ] at hi
  exact S.corr_le hk hr (by have := mem_range.mp hj;omega)
end Strip

end
end AuxNiceness.C3

/- StripSquare -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def nearCap := S.A*(S.W*((S.m:ℝ)^2))
def farCap (R : ℕ) := S.m*(S.W*(S.m*S.blockLoss)/R)
def totalCap (r : ℕ) := S.K*((2*(r:ℝ)+1)*S.nearCap + S.K*S.farCap (S.m*r))

theorem dot_bound (l k : ℕ) : |S.dot l k| ≤ S.nearCap := by
  apply (abs_sum_le_sum_abs _ _).trans
  have h : ∀ a ∈ range S.A,
      |∑ c ∈ range S.W, S.block l a c * S.block k a c| ≤ S.W*((S.m:ℝ)^2) := by
    intro a _
    apply (abs_sum_le_sum_abs _ _).trans
    rw [← nsmul_eq_mul,← card_range S.W,← sum_const,card_range]
    apply sum_le_sum
    intro c _
    rw [abs_mul,sq]
    exact mul_le_mul (S.block_bound _ _ _) (S.block_bound _ _ _) (abs_nonneg _) (by positivity)
  simpa [nearCap] using sum_le_card_nsmul _ _ _ h

theorem row_square {r : ℕ} (hm : 0 < S.m) (hr : 0 < r)
    {J : Finset ℕ} (hj : J ⊆ range S.K) {l : ℕ} (hl : l ∈ J) :
    (∑ k ∈ J, S.dot l k) ≤ (2*(r:ℝ)+1)*S.nearCap + S.K*S.farCap (S.m*r) := by
  let B := Icc (l-r) (l+r)
  have hn : 0 ≤ S.nearCap := by unfold nearCap;positivity
  have hf : 0 ≤ S.farCap (S.m*r) := by unfold farCap blockLoss;positivity
  have hh : ∀ k ∈ J, S.dot l k ≤ (if k ∈ B then S.nearCap else 0)+S.farCap (S.m*r) := by
    intro k hk
    apply (le_abs_self _).trans
    split
    · exact (S.dot_bound _ _).trans (le_add_of_nonneg_right hf)
    next he =>
      rw [zero_add]
      simp only [B,mem_Icc] at he
      rcases (show l+1+r ≤ k ∨ k+1+r ≤ l by omega) with h|h
      · exact S.dot_far (mem_range.mp (hj hk)) (Nat.mul_pos hm hr)
          (by rw [← mul_add];exact Nat.mul_le_mul_left _ h)
      rw [show S.dot l k = S.dot k l by unfold dot; simp only [mul_comm]]
      exact S.dot_far (mem_range.mp (hj hl)) (Nat.mul_pos hm hr)
        (by rw [← mul_add];exact Nat.mul_le_mul_left _ h)
  apply (sum_le_sum hh).trans
  rw [sum_add_distrib,← sum_filter,sum_const,sum_const,nsmul_eq_mul,nsmul_eq_mul]
  apply add_le_add
  · apply mul_le_mul_of_nonneg_right _ hn
    have h : (J.filter (fun k => k ∈ B)).card ≤ B.card := card_le_card
      (fun _ he => (mem_filter.mp he).2)
    unfold B at h
    rw [Nat.card_Icc] at h
    exact_mod_cast (show (J.filter (fun k => k ∈ B)).card ≤ 2*r+1 by unfold B;omega)
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((card_le_card hj).trans (card_range _).le)) hf

def lineSum (J : Finset ℕ) (a c : ℕ) := ∑ k ∈ J, S.block k a c

theorem strip_square {r : ℕ} (hm : 0 < S.m) (hr : 0 < r)
    {J : Finset ℕ} (hj : J ⊆ range S.K) :
    (∑ a ∈ range S.A, ∑ c ∈ range S.W, (S.lineSum J a c)^2) ≤ S.totalCap r := by
  have he : (∑ a ∈ range S.A, ∑ c ∈ range S.W, (S.lineSum J a c)^2) =
      ∑ l ∈ J, ∑ k ∈ J, S.dot l k := by
    unfold dot lineSum
    simp only [sq,sum_mul_sum]
    simp only [← sum_product' J J]
    rw [sum_comm (s:=J ×ˢ J)]
    apply sum_congr rfl
    intro a _
    rw [sum_comm]
  rw [he]
  apply (sum_le_card_nsmul _ _ _ (fun l hl => S.row_square hm hr hj hl)).trans
  rw [nsmul_eq_mul]
  apply mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((card_le_card hj).trans (card_range _).le))
  unfold nearCap farCap blockLoss
  positivity
end Strip

end
end AuxNiceness.C3

/- StripMax -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def rays := range S.A ×ˢ range S.W
def ray (x : ℕ × ℕ) (i : ℕ) := S.G i (x.2+i*x.1)
def prim (x : ℕ × ℕ) (n : ℕ) := ∑ i ∈ range n, S.ray x i
def mesh (t Q : ℕ) (x : ℕ × ℕ) := ∑ q ∈ range (Q+1), (S.prim x (S.m*(t*q)))^2

theorem prim_square {r k : ℕ} (hm : 0 < S.m) (hr : 0 < r) (hk : k ≤ S.K) :
    (∑ x ∈ S.rays, (S.prim x (S.m*k))^2) ≤ S.totalCap r := by
  simp only [rays,sum_product,prim,ray,real_blocks k S.m]
  exact S.strip_square hm hr (range_mono hk)

theorem mesh_energy {r t Q : ℕ} (hm : 0 < S.m) (hr : 0 < r) (he : t*Q ≤ S.K) :
    (∑ x ∈ S.rays, S.mesh t Q x) ≤ ((Q:ℝ)+1)*S.totalCap r := by
  unfold mesh
  rw [sum_comm]
  have h : ∀ q ∈ range (Q+1), (∑ x ∈ S.rays, (S.prim x (S.m*(t*q)))^2) ≤
      S.totalCap r := fun q hq => S.prim_square hm hr
        ((Nat.mul_le_mul_left t (Nat.le_of_lt_succ (mem_range.mp hq))).trans he)
  simpa using sum_le_card_nsmul _ _ _ h

theorem prim_mesh {t : ℕ} (ht : 0 < t) (hm : 0 < S.m) (x : ℕ × ℕ)
    {n : ℕ} (hn : n ≤ S.P) :
    |S.prim x n| ≤ Real.sqrt (S.mesh t (S.K/t) x) + S.m*(t:ℝ) := by
  let q := n/(S.m*t)
  have hq : q ∈ range (S.K/t+1) := by
    apply mem_range.mpr
    apply Nat.lt_succ_of_le
    unfold q
    rw [← Nat.div_div_eq_div_mul]
    apply Nat.div_le_div_right
    apply (Nat.div_le_div_right hn).trans
    rw [P,Nat.mul_div_cancel_left _ hm]
  have h₁ : |S.prim x (S.m*(t*q))| ≤ Real.sqrt (S.mesh t (S.K/t) x) := by
    apply Real.le_sqrt_of_sq_le
    rw [sq_abs]
    exact single_le_sum (f:=fun i => (S.prim x (S.m*(t*i)))^2) (fun _ _ => sq_nonneg _) hq
  have h₂ : S.m*(t*q) ≤ n := by rw [← mul_assoc];exact Nat.mul_div_le _ _
  have h₃ : |S.prim x n-S.prim x (S.m*(t*q))| ≤ S.m*(t:ℝ) := by
    apply (segment_gap _ (fun _ => S.bound _ _) h₂).trans
    rw [sub_le_iff_le_add]
    exact_mod_cast (show n ≤ S.m*t+S.m*(t*q) by
      rw [← mul_assoc];unfold q;have := Nat.div_add_mod n (S.m*t)
      have := Nat.mod_lt n (Nat.mul_pos hm ht);omega)
  rw [abs_le] at h₁ h₃ ⊢
  constructor <;> linarith
end Strip

end
end AuxNiceness.C3

/- StripTest -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def testLine (x : ℕ × ℕ) (l h : ℕ) := |S.prim x h-S.prim x l|/(S.P:ℝ)
def lineBudget (r t : ℕ) :=
  (2*Real.sqrt ((S.A:ℝ)*S.W*((((S.K/t:ℕ):ℝ)+1)*S.totalCap r))+
    (S.A:ℝ)*S.W*(2*S.m*t))/S.P

theorem line_unit (x : ℕ × ℕ) {l h : ℕ} (hl : l ≤ h) (hh : h ≤ S.P) :
    0 ≤ S.testLine x l h ∧ S.testLine x l h ≤ 1 := by
  unfold testLine
  refine ⟨by positivity,?_⟩
  have he : |S.prim x h - S.prim x l| ≤ S.P := by
    apply (segment_gap _ (fun _ => S.bound _ _) hl).trans
    exact (sub_le_self _ (Nat.cast_nonneg l)).trans (Nat.cast_le.mpr hh)
  exact div_le_one_of_le₀ he (by positivity)

theorem line_maximal {r t : ℕ} (hm : 0 < S.m) (hr : 0 < r) (ht : 0 < t)
    (l h : ℕ × ℕ → ℕ) (hl : ∀ x, l x ≤ S.P) (hh : ∀ x, h x ≤ S.P) :
    (∑ x ∈ S.rays, S.testLine x (l x) (h x)) ≤ S.lineBudget r t := by
  have h₀ : (S.rays.card:ℝ) = (S.A:ℝ)*S.W := by simp [rays]
  have he := sum_sqrt_bound S.rays (S.mesh t (S.K/t))
    (fun x _ => sum_nonneg (fun _ _ => sq_nonneg _))
  rw [h₀] at he
  have h₁ : ∀ x ∈ S.rays, |S.prim x (h x)-S.prim x (l x)| ≤
      2*Real.sqrt (S.mesh t (S.K/t) x)+2*S.m*t := by
    intro x _
    linarith [abs_sub (S.prim x (h x)) (S.prim x (l x)),S.prim_mesh ht hm x (hl x),
      S.prim_mesh ht hm x (hh x)]
  unfold testLine lineBudget
  simp only [div_eq_mul_inv,← sum_mul]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply (sum_le_sum h₁).trans
  rw [sum_add_distrib,← mul_sum,sum_const,nsmul_eq_mul,h₀]
  apply add_le_add _ le_rfl
  apply mul_le_mul_of_nonneg_left (he.trans _) (by norm_num)
  exact Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left
    (S.mesh_energy hm hr (Nat.mul_div_le S.K t)) (by positivity))

def lifted (U : ℕ) (l h : ℕ × ℕ → ℕ) (x : ℕ × ℕ) :=
  let z := (x.1/U,x.2)
  S.testLine z (l z) (h z)

theorem lift_total {U : ℕ} (hu : 0 < U) (hw : S.W = U*S.A) (l h : ℕ × ℕ → ℕ) :
    (∑ x ∈ lattice S.W, S.lifted U l h x) =
      U*(∑ x ∈ S.rays, S.testLine x (l x) (h x)) := by
  rw [lattice,rays,sum_product,sum_product]
  conv => lhs; arg 1; rw [hw]
  exact coarse_total hu S.A (fun a => ∑ y ∈ range S.W, S.testLine (a,y) (l (a,y)) (h (a,y)))
end Strip

end
end AuxNiceness.C3

/- StripStable -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem rising_cost (f : ℕ → ℝ) (n j : ℕ) (h : Monotone f) :
    (∑ i ∈ range n, (f (i+j)-f i)) ≤ j*(f (n+j)-f 0) := by
  have he := sum_range_add f n j
  rw [add_comm n j,sum_range_add f j n] at he
  rw [sum_sub_distrib]
  have he' : (∑ i ∈ range n, f (i+j))-(∑ i ∈ range n, f i) =
      ∑ i ∈ range j, (f (n+i)-f i) := by
    rw [sum_sub_distrib]
    simp only [add_comm _ j]
    linarith
  rw [he']
  simpa using sum_le_card_nsmul (range j) (fun i => f (n+i)-f i) (f (n+j)-f 0)
    (fun i hi => by linarith [h (Nat.add_le_add_left (mem_range.mp hi).le n),h (Nat.zero_le i)])

namespace Strip
variable (S : Strip)
theorem envelope {i a y z : ℕ} (h : a ≤ y) (h' : a ≤ z) {d : ℕ}
    (hy : y ≤ d) (hz : z ≤ d) :
    |S.G i y - S.G i z| ≤ S.variation 0 d - S.variation 0 a := by
  have hm : Monotone (S.variation 0) := by
    intro u v huv;unfold variation;gcongr
  have he : ∀ u v, u ≤ v → |S.G i v - S.G i u| ≤ S.variation 0 v-S.variation 0 u := by
    intro u v huv
    simpa only [row,zero_add] using S.monotone_cost i 0 u v huv
  rcases le_total z y with hh|hh
  · linarith [he _ _ hh,hm h',hm hy]
  rw [abs_sub_comm]
  linarith [he _ _ hh,hm h,hm hz]

theorem stable_path {a c J : ℕ} (ha : a ≤ S.A) (hj : J ≤ S.P)
    (Y Z : ℕ → ℕ)
    (h : ∀ i < S.P, c+i*a ≤ Y i ∧ c+i*a ≤ Z i ∧
      Y i ≤ c+(i+J)*a ∧ Z i ≤ c+(i+J)*a) {n : ℕ} (hn : n ≤ S.P) :
    |(∑ i ∈ range n, S.G i (Y i))-(∑ i ∈ range n, S.G i (Z i))| ≤
      4*(J:ℝ)*S.V := by
  let f := fun i => S.variation 0 (c+i*a)
  have hm : Monotone f := by intro u v huv; unfold f variation;gcongr
  rw [← sum_sub_distrib]
  apply (abs_sum_le_sum_abs _ _).trans
  apply le_trans _ (show (∑ i ∈ range n, (f (i+J)-f i)) ≤ 4*(J:ℝ)*S.V from ?_)
  · apply sum_le_sum
    intro i hi
    obtain ⟨h₁,h₂,h₃,h₄⟩ := h i ((mem_range.mp hi).trans_le hn)
    exact S.envelope h₁ h₂ h₃ h₄
  apply (rising_cost f n J hm).trans
  have h₁ : (n+J)*a ≤ 2*S.V*S.F := by
    have hv : S.P*S.A ≤ S.V*S.F := by rw [mul_comm];exact S.hv
    rw [add_mul, mul_assoc]
    exact (Nat.add_le_add ((Nat.mul_le_mul hn ha).trans hv)
      ((Nat.mul_le_mul hj ha).trans hv)).trans (by omega)
  have h₂ : (c+(n+J)*a)/S.F ≤ c/S.F+2*S.V := by
    rw [← Nat.add_mul_div_right _ _ S.hf]
    exact Nat.div_le_div_right (Nat.add_le_add_left h₁ _)
  have h₃ : f (n+J)-f 0 ≤ 4*S.V := by
    simp only [f,variation,zero_mul,add_zero,zero_add]
    have h₄ : (((c+(n+J)*a)/S.F:ℕ):ℝ) ≤ (c/S.F:ℕ)+2*(S.V:ℝ) := by exact_mod_cast h₂
    linarith
  exact (mul_le_mul_of_nonneg_left h₃ (Nat.cast_nonneg J)).trans (le_of_eq (by ring))
end Strip

end
end AuxNiceness.C3

/- StripPeak -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def admissibleEnds := (range (S.P+1) ×ˢ range (S.P+1)).filter (fun w => w.1 ≤ w.2)

theorem pick_peak (x : ℕ × ℕ) :
    ∃ e ∈ S.admissibleEnds, ∀ w ∈ S.admissibleEnds,
      S.testLine x w.1 w.2 ≤ S.testLine x e.1 e.2 :=
  exists_max_image S.admissibleEnds (fun e => S.testLine x e.1 e.2)
    ⟨(0,0),by simp [admissibleEnds]⟩
def ends (x : ℕ × ℕ) := (S.pick_peak x).choose
def peak (x : ℕ × ℕ) := S.testLine x (S.ends x).1 (S.ends x).2
theorem end_ok (x : ℕ × ℕ) : (S.ends x).1 ≤ (S.ends x).2 ∧ (S.ends x).2 ≤ S.P := by
  have h : S.ends x ∈ S.admissibleEnds := (S.pick_peak x).choose_spec.1
  simp only [admissibleEnds,mem_filter,mem_product,mem_range] at h
  omega
theorem peak_unit (x : ℕ × ℕ) : 0 ≤ S.peak x ∧ S.peak x ≤ 1 :=
  S.line_unit x (S.end_ok x).1 (S.end_ok x).2

theorem peak_max (x : ℕ × ℕ) {l h : ℕ} (hl : l ≤ h) (hh : h ≤ S.P) :
    S.testLine x l h ≤ S.peak x :=
  (S.pick_peak x).choose_spec.2 (l,h) (by simp [admissibleEnds];omega)

def gridPeak (U : ℕ) (x : ℕ × ℕ) := S.peak (x.1/U,x.2)
theorem peak_total {U r t : ℕ} (hu : 0 < U) (hw : S.W = U*S.A)
    (hm : 0 < S.m) (hr : 0 < r) (ht : 0 < t) :
    (∑ x ∈ lattice S.W, S.gridPeak U x) ≤ U*S.lineBudget r t := by
  let l := fun x => (S.ends x).1
  let h := fun x => (S.ends x).2
  apply (S.lift_total hu hw l h).le.trans
  exact mul_le_mul_of_nonneg_left (S.line_maximal hm hr ht l h
    (fun x => (S.end_ok x).1.trans (S.end_ok x).2) (fun x => (S.end_ok x).2)) (by positivity)
end Strip

end
end AuxNiceness.C3

/- PathTest -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def pathTest (Y : ℕ → ℕ) (l h : ℕ) :=
  |(∑ i ∈ range h, S.G i (Y i)) - (∑ i ∈ range l, S.G i (Y i))| / (S.P:ℝ)

theorem path_unit (Y : ℕ → ℕ) {l h : ℕ} (hl : l ≤ h) (hh : h ≤ S.P) :
    S.pathTest Y l h ≤ 1 := by
  apply div_le_one_of_le₀ _ (by positivity)
  exact (segment_gap _ (fun i => S.bound _ _) hl).trans
    ((sub_le_self _ (Nat.cast_nonneg l)).trans (Nat.cast_le.mpr hh))

def shadow (J : ℕ) (Y : ℕ → ℕ) (x : ℕ × ℕ) :=
  ∃ a c : ℕ, a ≤ S.A ∧ ∃ Z : ℕ → ℕ,
    (∀ i, S.G i (Z i) = S.ray x i) ∧
    ∀ i < S.P, c+i*a ≤ Y i ∧ c+i*a ≤ Z i ∧
      Y i ≤ c+(i+J)*a ∧ Z i ≤ c+(i+J)*a

theorem path_peak {J l h : ℕ} (hj : J ≤ S.P) (hl : l ≤ h) (hh : h ≤ S.P)
    {Y : ℕ → ℕ} {x : ℕ × ℕ} (hs : S.shadow J Y x) :
    S.pathTest Y l h ≤ S.peak x + 8*(J:ℝ)*S.V/S.P := by
  obtain ⟨a,c,ha,Z,he,hs⟩ := hs
  have h₁ := S.stable_path ha hj Y Z hs hh
  have h₂ := S.stable_path ha hj Y Z hs (hl.trans hh)
  simp only [he] at h₁ h₂
  apply le_trans _ (add_le_add (S.peak_max x hl hh) le_rfl)
  unfold testLine prim pathTest
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [abs_le] at h₁ h₂ ⊢
  have h₃ := le_abs_self ((∑ i ∈ range h, S.ray x i)-(∑ i ∈ range l, S.ray x i))
  have h₄ := neg_le_abs ((∑ i ∈ range h, S.ray x i)-(∑ i ∈ range l, S.ray x i))
  constructor <;> linarith
end Strip

end
end AuxNiceness.C3

/- Cover -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem smooth_local {M H R : ℕ} (hm : 0 < M) (hh : H < M) (hu : 0 < H)
    (hr : 0 < R) (x : ℕ × ℕ) (f : ℕ × ℕ → ℝ) (hf : ∀ i, 0 ≤ f i)
    {d : ℝ} (hd : d ≤ 1)
    (cover : ∀ i j, i < M → j < M → min i (M-i) ≤ R → min j (M-j) ≤ R →
      d ≤ f (shiftFine M x (i,j))) :
    d ≤ smooth M H f x + 96*(M:ℝ)/(R*H) := by
  let K := kernel M H
  let E := farK M H R
  have hs : ∑ i ∈ range M, K i = 1 := kernel_sum hm hh.le hu
  have h : ∀ y ∈ lattice M, massK M H y*d ≤
      massK M H y*f (shiftFine M x y) +
        (E y.1*K y.2+K y.1*E y.2) := by
    rintro ⟨i,j⟩ hy
    obtain ⟨hi,hj⟩ := mem_product.mp hy
    have h₁ : 0 ≤ K i := kernel_pos _ _ _
    have h₂ : 0 ≤ K j := kernel_pos _ _ _
    have h₃ : 0 ≤ E i := far_pos _ _ _ _
    have h₄ : 0 ≤ E j := far_pos _ _ _ _
    have h₅ := hf (shiftFine M x (i,j))
    change K i*K j*d ≤ K i*K j*_ + (E i*K j+K i*E j)
    by_cases he : R < min i (M-i)
    · rw [show E i = K i from ite_eq_left he]
      nlinarith only [mul_le_mul_of_nonneg_left hd (mul_nonneg h₁ h₂),
        mul_nonneg (mul_nonneg h₁ h₂) h₅,mul_nonneg h₁ h₄]
    by_cases he' : R < min j (M-j)
    · rw [show E j = K j from ite_eq_left he']
      nlinarith only [mul_le_mul_of_nonneg_left hd (mul_nonneg h₁ h₂),
        mul_nonneg (mul_nonneg h₁ h₂) h₅,mul_nonneg h₃ h₂]
    have ht := cover i j (mem_range.mp hi) (mem_range.mp hj)
      (le_of_not_gt he) (le_of_not_gt he')
    exact (mul_le_mul_of_nonneg_left ht (mul_nonneg h₁ h₂)).trans
      (le_add_of_nonneg_right (by positivity))
  have ht := sum_le_sum h
  have hk : (∑ y ∈ lattice M, massK M H y) = 1 := by
    rw [lattice,sum_product]
    change (∑ i ∈ range M, ∑ j ∈ range M, K i*K j) = 1
    rw [← sum_mul_sum,hs,mul_one]
  have he : (∑ y ∈ lattice M, (E y.1*K y.2+K y.1*E y.2)) =
      2*∑ i ∈ range M, E i := by
    rw [sum_add_distrib,lattice,sum_product,sum_product,← sum_mul_sum,← sum_mul_sum,
      hs,mul_one,one_mul,two_mul]
  rw [← sum_mul,hk,one_mul,sum_add_distrib,he] at ht
  apply ht.trans
  apply add_le_add le_rfl
  apply (mul_le_mul_of_nonneg_left (far_budget hm hu hr) (by norm_num : (0:ℝ) ≤ 2)).trans
  exact le_of_eq (by ring)
end
end AuxNiceness.C3

/- Wrap -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem wrap_slope {x i W R : ℕ} (hl : R ≤ x) (hr : x+R < W)
    (hi : i < W) (he : min i (W-i) ≤ R) :
    (x+i)%W ≤ x+R ∧ x ≤ (x+i)%W+R := by
  by_cases h : i ≤ R
  · rw [Nat.mod_eq_of_lt (by omega : x+i<W)];omega
  rw [Nat.mod_eq_sub_mod (by omega : W ≤ x+i),Nat.mod_eq_of_lt (by omega : x+i-W<W)]
  omega

theorem wrap_offset {y j W R : ℕ} (hj : j < W) (he : min j (W-j) ≤ R) :
    ∃ z, z%W = (y+j)%W ∧ z ≤ y+W+R ∧ y+W ≤ z+R := by
  by_cases h : j ≤ R
  · exact ⟨y+j+W,Nat.add_mod_right _ _,by omega,by omega⟩
  exact ⟨y+j,rfl,by omega,by omega⟩

theorem quotient_gap {x y R U : ℕ} (hu : 0 < U) (h : y ≤ x+R) :
    y/U ≤ x/U+(R/U+1) := by
  have hx := Nat.div_add_mod x U
  have hy := Nat.div_add_mod y U
  have hr := Nat.div_add_mod R U
  have h₁ := Nat.mod_lt x hu
  have h₂ := Nat.mod_lt R hu
  by_contra! he
  have h' := Nat.mul_le_mul_left U he
  simp only [Nat.mul_succ,mul_add] at h'
  omega

namespace Strip
variable (S : Strip)
def anchor (U : ℕ) (x : ℕ × ℕ) (i : ℕ) := x.2+S.W+i*(x.1/U)

theorem shifted_shadow {U R J : ℕ} (hu : 0 < U) (hw : S.W=U*S.A)
    (x : ℕ × ℕ) (hl : R ≤ x.1) (hr : x.1+R < S.W)
    (hsmall : R+S.P*(R/U+1) ≤ S.W) (he : 2*(R+S.P*(R/U+1)) ≤ J*(x.1/U))
    (i j : ℕ) (hi : i < S.W) (hj : j < S.W) (h₁ : min i (S.W-i) ≤ R)
    (h₂ : min j (S.W-j) ≤ R) :
    let z := shiftFine S.W x (i,j)
    S.shadow J (S.anchor U x) (z.1/U,z.2) := by
  let a := x.1/U
  let b := ((x.1+i)%S.W)/U
  let E := R+S.P*(R/U+1)
  have ha : a ≤ S.A := by
    apply (Nat.div_le_div_right (show x.1 ≤ S.W by omega) (c:=U)).trans
    rw [hw,Nat.mul_div_cancel_left _ hu]
  have hE : E ≤ S.W := hsmall
  obtain ⟨z,hz,hz₁,hz₂⟩ := wrap_offset (y:=x.2) hj h₂
  refine ⟨a,x.2+S.W-E,ha,fun q => z+q*b,?_,?_⟩
  · intro q
    unfold ray
    dsimp only [shiftFine]
    rw [← hz,← S.periodic _ (z%S.W+_),Nat.mod_add_mod,S.periodic]
  intro q hq
  have h := wrap_slope hl hr hi h₁
  have h₃ : q*b ≤ q*a+S.P*(R/U+1) := by
    apply (Nat.mul_le_mul_left q (quotient_gap hu h.1)).trans
    rw [mul_add];exact Nat.add_le_add_left (Nat.mul_le_mul_right _ hq.le) _
  have h₄ : q*a ≤ q*b+S.P*(R/U+1) := by
    apply (Nat.mul_le_mul_left q (quotient_gap hu h.2)).trans
    rw [mul_add];exact Nat.add_le_add_left (Nat.mul_le_mul_right _ hq.le) _
  change 2*E ≤ J*a at he
  change x.2+S.W-E+q*a ≤ x.2+S.W+q*a ∧ x.2+S.W-E+q*a ≤ z+q*b ∧
    x.2+S.W+q*a ≤ x.2+S.W-E+(q+J)*a ∧ z+q*b ≤ x.2+S.W-E+(q+J)*a
  rw [add_mul]
  unfold E at *
  omega
end Strip

end
end AuxNiceness.C3

/- HeadMix -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)
def noiseLoss (R H J : ℕ) := 96*(S.W:ℝ)/(R*H)+8*(J:ℝ)*S.V/S.P

theorem line_local {U R H J : ℕ} (hu : 0 < U) (hw : S.W=U*S.A)
    (hh : H < S.W) (hh' : 0 < H) (hr : 0 < R) (hj : J ≤ S.P)
    (hs : R+S.P*(R/U+1) ≤ S.W)
    (x : ℕ × ℕ) (hl : R ≤ x.1) (hx : x.1+R < S.W)
    (he : 2*(R+S.P*(R/U+1)) ≤ J*(x.1/U)) :
    S.gridPeak U x ≤ smooth S.W H (S.gridPeak U) x + S.noiseLoss R H J := by
  let a := (x.1/U,x.2)
  let l := (S.ends a).1
  let h := (S.ends a).2
  have h₁ : S.peak a = S.pathTest (S.anchor U x) l h := by
    have eq : ∀ i, S.G i (S.anchor U x i) = S.ray a i := by
      intro i
      unfold anchor
      rw [add_right_comm,← S.periodic _ (_+S.W),Nat.add_mod_right,S.periodic]
      rfl
    simp only [pathTest,eq]
    rfl
  unfold noiseLoss
  rw [← add_assoc,← sub_le_iff_le_add]
  apply smooth_local S.hw hh hh' hr x _ (fun i => (S.peak_unit _).1)
    ((sub_le_self _ (by positivity)).trans (S.peak_unit a).2)
  intro i j hi hj' h₁' h₂'
  rw [sub_le_iff_le_add,h₁]
  exact S.path_peak hj (S.end_ok a).1 (S.end_ok a).2
    (S.shifted_shadow hu hw x hl hx hs he i j hi hj' h₁' h₂')

def mixLoss (N H U R J r t : ℕ) (C D M : ℝ) :=
  densityCap S.W D M*(U*S.lineBudget r t)/S.W + graphLoss N S.W H C M +
    N*S.noiseLoss R H J

theorem leading_grid_mixing {N H U R J r t : ℕ} {C D M p : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hd : 0 < D) (hh : 2*H < S.W) (hh' : 0 < H)
    (hb : H*D ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M) (hdm : D*M < 1)
    (hu : 0 < U) (hw : S.W=U*S.A) (hr : 0 < R) (hj : J ≤ S.P)
    (hs : R+S.P*(R/U+1) ≤ S.W)
    (hm' : 0 < S.m) (hr' : 0 < r) (ht : 0 < t)
    (h : ∀ i ∈ range N, R ≤ slopeTick S.W D p i ∧ slopeTick S.W D p i+R < S.W ∧
      2*(R+S.P*(R/U+1)) ≤ J*(slopeTick S.W D p i/U)) :
    (∑ i ∈ range N, S.gridPeak U (graphTick S.W C D p i)) ≤
      S.mixLoss N H U R J r t C D M := by
  have h₁ := sum_le_sum (s:=range N) (fun i hi =>
    S.line_local hu hw (by omega : H < S.W) hh' hr hj hs (graphTick S.W C D p i)
      (h i hi).1 (h i hi).2.1 (h i hi).2.2)
  rw [sum_add_distrib,sum_const,nsmul_eq_mul,card_range] at h₁
  apply h₁.trans
  apply add_le_add _ le_rfl
  apply (graph_average hp hc hd hh hh' hb hm hdm (S.gridPeak U) (fun x => S.peak_unit _)).trans
  apply add_le_add _ le_rfl
  have hM : 0 < M := lt_of_lt_of_le (by positivity) hm
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact mul_le_mul_of_nonneg_left (S.peak_total hu hw hm' hr' ht) (by unfold densityCap;positivity)
end Strip

end
end AuxNiceness.C3

/- Tangent -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def arc (C x : ℝ) := C*x*Real.sqrt x

theorem arc_remainder {C x u : ℝ} (hc : 0 < C) (hx : 0 < x)
    (hu : 0 ≤ u) (hu' : u ≤ 1) :
    let e := arc C (x+u) - (arc C x + 3*C/2*Real.sqrt x*u)
    0 ≤ e ∧ e ≤ C/Real.sqrt x := by
  let a := Real.sqrt x
  let b := Real.sqrt (x+u)
  have ha : 0 < a := Real.sqrt_pos.mpr hx
  have hab : a ≤ b := Real.sqrt_le_sqrt (by linarith)
  have hb : 0 < b := ha.trans_le hab
  have h₁ : a^2=x := Real.sq_sqrt hx.le
  have h₂ : b^2=x+u := Real.sq_sqrt (by linarith)
  have h₃ : u=b^2-a^2 := by linarith
  have h₄ : arc C (x+u) - (arc C x + 3*C/2*Real.sqrt x*u) =
      C*((b-a)^2*(b+a/2)) := by
    change C*(x+u)*b-(C*x*a+3*C/2*a*u)=_
    rw [← h₂,← h₁,h₃]
    ring
  dsimp only
  rw [h₄]
  refine ⟨by positivity,?_⟩
  rw [le_div_iff₀ ha,mul_assoc]
  apply mul_le_of_le_one_right hc.le
  calc
    _ ≤ (b-a)^2*(b+a)^2 := by rw [mul_assoc];apply mul_le_mul_of_nonneg_left _ (sq_nonneg _);nlinarith
    _ = u^2 := by rw [h₃];ring
    _ ≤ 1 := by nlinarith

theorem tick_bracket {W : ℕ} {x : ℝ} (hx : 0 ≤ x) :
    (tick W x:ℝ) ≤ W*x ∧ (W:ℝ)*x < tick W x + 1 :=
  ⟨Nat.floor_le (by positivity),Nat.lt_floor_add_one _⟩

end
end AuxNiceness.C3

/- TangentTick -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem arc_tick {W P U j : ℕ} {C D x : ℝ}
    (hc : 0 < C) (hd : 0 < D) (hx : 0 < x) (hu : 0 < U)
    (hj : j < P) (he : D*P=3*C/2*U) (hb : W*C ≤ P*Real.sqrt x) :
    let z := tick W (arc C x)+j*(tick W (D*Real.sqrt x)/U)
    z ≤ tick W (arc C (x+j/(P:ℝ))) ∧ tick W (arc C (x+j/(P:ℝ))) ≤ z+P+P+2 := by
  have hp : (0:ℝ) < P := by exact_mod_cast (by omega : 0 < P)
  let t := (j:ℝ)/P
  have ht : 0 ≤ t := by unfold t;positivity
  have ht' : t ≤ 1 := (div_le_one hp).mpr (by exact_mod_cast hj.le)
  let a := tick W (D*Real.sqrt x)/U
  have h₁ : (U:ℝ)*a ≤ W*(D*Real.sqrt x) :=
    le_trans (by exact_mod_cast Nat.mul_div_le (tick W (D*Real.sqrt x)) U)
      (tick_bracket (by positivity)).1
  have h₂ : W*(D*Real.sqrt x) < (U:ℝ)*(a+1) := by
    apply (tick_bracket (by positivity)).2.trans_le
    exact_mod_cast (show tick W (D*Real.sqrt x)+1 ≤ U*(a+1) by
      unfold a;rw [Nat.mul_succ];have := Nat.div_add_mod (tick W (D*Real.sqrt x)) U
      have := Nat.mod_lt (tick W (D*Real.sqrt x)) hu;omega)
  let L := W*(3*C/2*Real.sqrt x*t)
  have h₃ : L*U=j*(W*(D*Real.sqrt x)) := by
    unfold L t
    field_simp
    linear_combination -2*W*j*he
  have h₄ : (j:ℝ)*a ≤ L := by
    apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<U)
    rw [h₃]
    linarith [mul_le_mul_of_nonneg_left h₁ (Nat.cast_nonneg (α:=ℝ) j)]
  have h₅ : L ≤ j*(a+1:ℝ) := by
    apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<U)
    rw [h₃]
    linarith [mul_le_mul_of_nonneg_left h₂.le (Nat.cast_nonneg (α:=ℝ) j)]
  obtain ⟨h₆,h₇⟩ := arc_remainder hc hx ht ht'
  have h₈ : W*(C/Real.sqrt x) ≤ (P:ℝ) := by
    rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    exact hb
  obtain ⟨h₉,h₁₀⟩ := tick_bracket (W:=W) (x:=arc C x) (by unfold arc;positivity)
  obtain ⟨h₁₁,h₁₂⟩ := tick_bracket (W:=W) (x:=arc C (x+t)) (by unfold arc;positivity)
  have h₁₃ := mul_le_mul_of_nonneg_left h₇ (Nat.cast_nonneg (α:=ℝ) W)
  have h₁₄ := mul_nonneg (Nat.cast_nonneg (α:=ℝ) W) h₆
  have hj' : (j:ℝ) < P := by exact_mod_cast hj
  unfold L at h₄ h₅
  change tick W (arc C x)+j*a ≤ tick W (arc C (x+t)) ∧
    tick W (arc C (x+t)) ≤ tick W (arc C x)+j*a+P+P+2
  constructor
  · by_contra! hn
    have he' : (tick W (arc C (x+t)):ℝ)+1 ≤ tick W (arc C x)+(j:ℝ)*a := by exact_mod_cast hn
    linarith
  · exact_mod_cast (show (tick W (arc C (x+t)):ℝ) ≤ tick W (arc C x)+(j:ℝ)*a+P+P+2 by linarith)

end
end AuxNiceness.C3

/- ArcMix -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Strip
variable (S : Strip)

def arcPath (C p : ℝ) (i j : ℕ) := tick S.W (arc C (p+i+j/(S.P:ℝ)))

theorem arc_shadow {U J : ℕ} {C D p : ℝ} (hp : 0 < p) (hc : 0 < C)
    (hd : 0 < D) (hu : 0 < U) (hw : S.W=U*S.A)
    (he : D*S.P=3*C/2*U) (hb : S.W*C ≤ S.P*Real.sqrt p)
    (i : ℕ) (ha : slopeTick S.W D p i < S.W)
    (hj : S.P+S.P+2 ≤ J*(slopeTick S.W D p i/U)) :
    S.shadow J (S.arcPath C p i) (slopeTick S.W D p i/U,tick S.W (arc C (p+i))) := by
  let a := slopeTick S.W D p i/U
  let c := tick S.W (arc C (p+i))
  have h : a ≤ S.A := by
    apply (Nat.div_le_div_right ha.le (c:=U)).trans
    rw [hw,Nat.mul_div_cancel_left _ hu]
  refine ⟨a,c,h,fun j => c+j*a,fun _ => rfl,?_⟩
  intro j h'
  have h₁ := arc_tick (W:=S.W) (P:=S.P) (x:=p+i) hc hd (by positivity) hu h' he
    (hb.trans (by gcongr; simp))
  change c+j*a ≤ S.arcPath C p i j ∧ S.arcPath C p i j ≤ c+j*a+S.P+S.P+2 at h₁
  change S.P+S.P+2 ≤ J*a at hj
  rw [add_mul j J]
  dsimp only
  omega

theorem leading_curve_mixing {N H U R J r t : ℕ} {C D M p : ℝ}
    (hp : 0 < p) (hc : 0 < C) (hd : 0 < D) (hh : 2*H < S.W) (hh' : 0 < H)
    (hb : H*D ≤ C*p/2) (hm : Real.sqrt (p+N) ≤ M) (hdm : D*M < 1)
    (hu : 0 < U) (hw : S.W=U*S.A) (hr : 0 < R) (hj : J ≤ S.P)
    (hs : R+S.P*(R/U+1) ≤ S.W)
    (hm' : 0 < S.m) (hr' : 0 < r) (ht : 0 < t)
    (h : ∀ i ∈ range N, R ≤ slopeTick S.W D p i ∧ slopeTick S.W D p i+R < S.W ∧
      2*(R+S.P*(R/U+1)) ≤ J*(slopeTick S.W D p i/U))
    (he : D*S.P=3*C/2*U) (hv : S.W*C ≤ S.P*Real.sqrt p)
    (l q : ℕ → ℕ) (hl : ∀ i ∈ range N, l i ≤ q i ∧ q i ≤ S.P) :
    (∑ i ∈ range N, S.pathTest (S.arcPath C p i) (l i) (q i)) ≤
      S.mixLoss N H U R J r t C D M + N*(8*(J:ℝ)*S.V/S.P) := by
  have h₁ : ∀ i ∈ range N, S.pathTest (S.arcPath C p i) (l i) (q i) ≤
      S.gridPeak U (graphTick S.W C D p i)+8*(J:ℝ)*S.V/S.P := by
    intro i hi
    obtain ⟨_,ha,hj'⟩ := h i hi
    have hh₁ := Nat.mul_le_mul_left S.P (Nat.le_add_left 1 (R/U))
    rw [mul_one] at hh₁
    exact S.path_peak hj (hl i hi).1 (hl i hi).2
      (S.arc_shadow (J:=J) hp hc hd hu hw he hv i (by omega) (by omega))
  apply (sum_le_sum h₁).trans
  rw [sum_add_distrib,sum_const,nsmul_eq_mul,card_range]
  exact add_le_add (S.leading_grid_mixing hp hc hd hh hh' hb hm hdm hu hw hr hj hs
    hm' hr' ht h) le_rfl
end Strip

end
end AuxNiceness.C3

/- HeadGrid -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def headFluct (b k t : ℕ) (D : Finset ℕ) (x y : ℕ) :=
  let v := paired b k (highPart (b^t) (x,y))
  let w := paired b t (x,y)
  pass D (v++w) - fill b (D.card-v.length) (2*t)*pass D v

theorem head_unit {b : ℕ} (hb : 0 < b) (k t : ℕ) {D : Finset ℕ} (hd : D ⊆ range b)
    (x y : ℕ) : |headFluct b k t D x y| ≤ 1 := by
  let v := paired b k (highPart (b^t) (x,y))
  let w := paired b t (x,y)
  have h₁ := pass_bounds D (v++w)
  have h₂ := pass_bounds D v
  have h₃ := fill_nonneg b (D.card-v.length) (2*t)
  have hc : D.card ≤ b := (card_le_card hd).trans (le_of_eq (card_range b))
  have h₄ := fill_le_one (2*t) hb ((Nat.sub_le D.card v.length).trans hc)
  change |pass D (v++w) - fill b (D.card-v.length) (2*t)*pass D v| ≤ 1
  rw [abs_le]
  constructor <;> nlinarith

theorem head_period {b : ℕ} (hb : 0 < b) (k t : ℕ) (D : Finset ℕ) (x y : ℕ) :
    headFluct b k t D x (y%(b^t*b^k)) = headFluct b k t D x y := by
  have h : lowDigits b (y%(b^t*b^k)) t = lowDigits b y t := by
    rw [← pow_add]
    exact low_shorten hb (by omega) _
  simp only [headFluct,paired,highPart,Nat.mod_mul_right_div_self,low_reduce hb,h]

theorem head_center {b : ℕ} (hb : 0 < b) (k t : ℕ) {D : Finset ℕ} (hd : D ⊆ range b)
    (x y : ℕ) :
    (∑ i ∈ range (b^t), ∑ j ∈ range (b^t), headFluct b k t D (b^t*x+i) (b^t*y+j)) = 0 := by
  let v := paired b k (x,y)
  let g := fun z => pass D (v++partialPair b t t z)-fill b (D.card-v.length) (2*t)*pass D v
  have he : ∀ a i, i < b^t → (b^t*a+i)/b^t = a ∧
      lowDigits b (b^t*a+i) t = lowDigits b i t := by
    intro a i hi
    rw [add_comm,Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt hi,zero_add]
    rw [← low_reduce hb (i+b^t*a),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi]
    exact ⟨rfl,rfl⟩
  have hg : ∑ z ∈ lattice (b^t), g z = 0 := by
    unfold g
    rw [sum_sub_distrib,partial_average hb D hd v t t le_rfl,sum_const,nsmul_eq_mul,
      lattice,card_product,card_range,Nat.cast_mul,two_mul,sq,sub_self]
  rw [← hg,lattice,sum_product]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  obtain ⟨h₁,h₂⟩ := he x i (mem_range.mp hi)
  obtain ⟨h₃,h₄⟩ := he y j (mem_range.mp hj)
  simp only [headFluct,highPart,h₁,h₃,g,v,paired,partialPair,h₂,h₄]

end
end AuxNiceness.C3

/- DigitStrip -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem repeat_cell {D : ℕ} (hd : 0 < D) (T k : ℕ) (f : ℕ → ℝ) :
    (∑ j ∈ range (D*T), f ((D*T*k+j)/D)) =
      D*(∑ i ∈ range T, f (T*k+i)) := by
  simp only [mul_assoc D T, add_comm (D*(T*k)),Nat.add_mul_div_left _ _ hd]
  simpa only [add_comm (T*k)] using coarse_total hd T (fun i => f (T*k+i))

def digitStrip {b : ℕ} (hb : 0 < b) (k t : ℕ) {D : Finset ℕ} (hd : D ⊆ range b)
    {X F : ℕ} (hx : 0 < X) (hf : 0 < F) (A V : ℕ)
    (hv : A*(X*b^t*b^k) ≤ V*F) : Strip where
  m := X*b^t
  K := b^k
  A := A
  W := F*(b^t*b^k)
  F := F
  G := fun i y => headFluct b k t D (i/X) (y/F)
  hf := hf
  hw := by positivity
  bound := fun _ _ => head_unit hb k t hd _ _
  periodic := by intros;rw [Nat.mod_mul_right_div_self,head_period hb]
  fine := by intros;congr 1
  V := V
  hv := hv
  L := F*b^t
  hl := by positivity
  centered := by
    intro a _ q
    simp only [repeat_cell hf _ q (headFluct b k t D _),← mul_sum]
    rw [repeat_cell hx (b^t) a (fun z => ∑ i ∈ range (b^t), headFluct b k t D z (b^t*q+i)),
      head_center hb k t hd,mul_zero,mul_zero]

end
end AuxNiceness.C3

/- ArcWeight -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def variationBudget (w : ℕ → ℝ) (P : ℕ) :=
  |w P| + ∑ i ∈ range P, |w (i+1)-w i|

theorem weight_abel (w f : ℕ → ℝ) (P : ℕ) {E : ℝ}
    (h : ∀ n ≤ P, |∑ j ∈ range n, f j| ≤ E) :
    |∑ i ∈ range P, w i*f i| ≤ variationBudget w P * E := by
  let F := fun n => ∑ j ∈ range n, f j
  have he : ∀ i, w i*f i = (w (i+1)*F (i+1)-w i*F i) -
      (w (i+1)-w i)*F (i+1) := by
    intro i
    unfold F
    rw [sum_range_succ];ring
  simp only [he]
  rw [sum_sub_distrib,sum_range_sub (fun i => w i*F i),show F 0=0 by simp [F],mul_zero,sub_zero,
    variationBudget,add_mul]
  apply (abs_sub _ _).trans
  apply add_le_add
  · rw [abs_mul];exact mul_le_mul_of_nonneg_left (h P le_rfl) (abs_nonneg _)
  apply (abs_sum_le_sum_abs _ _).trans
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (h _ (mem_range.mp hi)) (abs_nonneg _)

namespace Strip
variable (S : Strip)

theorem weighted_path {N : ℕ} (C p : ℝ) (w : ℕ → ℕ → ℝ) {Z E : ℝ}
    (hw : ∀ i ∈ range N, variationBudget (w i) S.P ≤ Z) (hz : 0 ≤ Z)
    (h : ∀ q : ℕ → ℕ, (∀ i ∈ range N, q i ≤ S.P) →
      (∑ i ∈ range N, S.pathTest (S.arcPath C p i) 0 (q i)) ≤ E) :
    |∑ i ∈ range N, ∑ j ∈ range S.P, w i j * S.G j (S.arcPath C p i j)| ≤
      Z*(S.P:ℝ)*E := by
  let g := fun i n => |∑ j ∈ range n, S.G j (S.arcPath C p i j)|
  have hh : ∀ i, ∃ n ∈ range (S.P+1), ∀ m ∈ range (S.P+1), g i m ≤ g i n :=
    fun i => exists_max_image _ _ ⟨0,by simp⟩
  choose q hq he using hh
  have hq' : ∀ i ∈ range N, q i ≤ S.P := fun i _ => Nat.le_of_lt_succ (mem_range.mp (hq i))
  apply (abs_sum_le_sum_abs _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_left (h q hq') (by positivity))
  rw [mul_sum]
  apply sum_le_sum
  intro i hi
  apply (weight_abel _ _ _ (fun n hn => he i n (mem_range.mpr (by omega)))).trans
  by_cases hp : S.P=0
  · have h₁ : q i = 0 := by have := hq' i hi;omega
    simp [g,h₁,hp]
  simp only [pathTest,range_zero,sum_empty,sub_zero]
  rw [mul_assoc,mul_div_cancel₀ _ (by positivity : (S.P:ℝ) ≠ 0)]
  exact mul_le_mul_of_nonneg_right (hw i hi) (abs_nonneg _)
end Strip

end
end AuxNiceness.C3

/- HeadSample -/
namespace AuxNiceness.C3
open Finset
noncomputable section

structure HeadSample where
  b : ℕ
  k : ℕ
  t : ℕ
  X : ℕ
  F : ℕ
  A : ℕ
  V : ℕ
  N : ℕ
  H : ℕ
  U : ℕ
  R : ℕ
  J : ℕ
  r : ℕ
  q : ℕ
  C : ℝ
  D : ℝ
  M : ℝ
  p : ℝ
  hb : 0 < b
  hx : 0 < X
  hf : 0 < F
  hv : A*(X*b^t*b^k) ≤ V*F

namespace HeadSample
variable (s : HeadSample)
def P := s.X*s.b^s.t*s.b^s.k
def W := s.F*(s.b^s.t*s.b^s.k)
def strip {D : Finset ℕ} (hd : D ⊆ range s.b) :=
  digitStrip s.hb s.k s.t hd s.hx s.hf s.A s.V s.hv

structure Regular : Prop where
  hp : 0 < s.p
  hc : 0 < s.C
  hd : 0 < s.D
  hh : 2*s.H < s.W
  hh' : 0 < s.H
  hb : s.H*s.D ≤ s.C*s.p/2
  hm : Real.sqrt (s.p+s.N) ≤ s.M
  hdm : s.D*s.M < 1
  hu : 0 < s.U
  hw : s.W=s.U*s.A
  hr : 0 < s.R
  hj : s.J ≤ s.P
  hs : s.R+s.P*(s.R/s.U+1) ≤ s.W
  hr' : 0 < s.r
  ht : 0 < s.q
  h : ∀ i ∈ range s.N, s.R ≤ slopeTick s.W s.D s.p i ∧
    slopeTick s.W s.D s.p i+s.R < s.W ∧
    2*(s.R+s.P*(s.R/s.U+1)) ≤ s.J*(slopeTick s.W s.D s.p i/s.U)
  he : s.D*s.P=3*s.C/2*s.U
  hv : s.W*s.C ≤ s.P*Real.sqrt s.p

def loss :=
  (s.strip (empty_subset _)).mixLoss s.N s.H s.U s.R s.J s.r s.q s.C s.D s.M +
    s.N*(8*(s.J:ℝ)*s.V/s.P)
def point (i j : ℕ) :=
  (j/s.X, tick s.W (arc s.C (s.p+i+j/(s.P:ℝ)))/s.F)
def kept (i j : ℕ) := paired s.b s.k (highPart (s.b^s.t) (s.point i j))
def free (i j : ℕ) := paired s.b s.t (s.point i j)

theorem test_mix (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ → ℕ → ℝ) {Z : ℝ}
    (hw : ∀ i ∈ range s.N, variationBudget (w i) s.P ≤ Z) (hz : 0 ≤ Z) :
    |∑ i ∈ range s.N, ∑ j ∈ range s.P,
      w i j * headFluct s.b s.k s.t D (s.point i j).1 (s.point i j).2| ≤
      Z*(s.P:ℝ)*s.loss := by
  have hm : 0 < (s.strip hd).m := Nat.mul_pos s.hx (pow_pos s.hb _)
  apply (s.strip hd).weighted_path s.C s.p w hw hz
  intro q hq
  exact (s.strip hd).leading_curve_mixing h.hp h.hc h.hd h.hh h.hh' h.hb h.hm h.hdm
    h.hu h.hw h.hr h.hj h.hs hm h.hr' h.ht h.h h.he h.hv (fun _ => 0) q
    (fun i hi => ⟨Nat.zero_le _,hq i hi⟩)
end HeadSample

end
end AuxNiceness.C3

/- HeadLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace HeadSample
variable (s : HeadSample)
def samples := range s.N ×ˢ range s.P
def law (D : Finset ℕ) (w : ℕ × ℕ → ℝ) (u : ℕ × ℕ → List ℕ) (m : ℕ) :=
  (∑ z ∈ s.samples, w z * pass D (u z)) / fill s.b D.card m
def retain (u : ℕ × ℕ → List ℕ) (z : ℕ × ℕ) := u z ++ s.kept z.1 z.2
def extend (u : ℕ × ℕ → List ℕ) (z : ℕ × ℕ) := s.retain u z ++ s.free z.1 z.2

theorem leading_step (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ × ℕ → ℝ) (u : ℕ × ℕ → List ℕ) {m : ℕ}
    (hm : ∀ z ∈ s.samples, (u z).length=m) {Z : ℝ} (hz : 0 ≤ Z)
    (hw : ∀ A ∈ D.powerset, ∀ i ∈ range s.N,
      variationBudget (fun j => w (i,j)*pass A (u (i,j))) s.P ≤ Z)
    (hs : s.b ≤ 10*(D.card-(m+2*s.k+2*s.t))) :
    |s.law D w (s.extend u) (m+2*s.k+2*s.t) -
      s.law D w (s.retain u) (m+2*s.k)| ≤
        20^(m+2*s.k+2*s.t)*(Z*s.P*s.loss) := by
  have h₁ : ∀ z ∈ s.samples, (u z ++ s.kept z.1 z.2).length=m+2*s.k := by
    intro z hz'
    rw [List.length_append,hm _ hz',kept,pair_len]
  have h₂ : ∀ z ∈ s.samples, (s.free z.1 z.2).length=2*s.t :=
    fun _ _ => pair_len _ _ _
  have he : ∀ A ∈ D.powerset, |∑ z ∈ s.samples, w z *
      signError s.b (2*s.t) D A (u z) (s.kept z.1 z.2) (s.free z.1 z.2)| ≤
      Z*s.P*s.loss := by
    intro A ha
    rw [samples,sum_product]
    have hh := s.test_mix h (show D \ A ⊆ range s.b from sdiff_subset.trans hd)
      (fun i j => w (i,j)*pass A (u (i,j))) (hw A ha) hz
    simp only [signError,← mul_assoc]
    exact hh
  have hn : 0 ≤ Z*s.P*s.loss :=
    (abs_nonneg _).trans (he ∅ (mem_powerset.mpr (empty_subset _)))
  exact normalized_transfer D hd s.samples w u (fun z => s.kept z.1 z.2)
    (fun z => s.free z.1 z.2) h₁ h₂ s.hb hs hn he
end HeadSample

end
end AuxNiceness.C3

/- HeadHistory -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem history_variation (w : ℕ → ℝ) (g : ℕ → ℕ) (f : ℕ → ℝ) (P : ℕ)
    (hw : Antitone w) (hn : ∀ i, 0 ≤ w i) (hg : Monotone g)
    (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    variationBudget (fun j => w j*f (g j)) P ≤ w 0*(1+((g P:ℝ)-g 0)) := by
  let V := fun j => w 0*(g j:ℝ)-w j
  have he : ∀ j ∈ range P, |w (j+1)*f (g (j+1))-w j*f (g j)| ≤ V (j+1)-V j := by
    intro j _
    have h₁ := hw (show j ≤ j+1 by omega)
    have h₂ := hw (Nat.zero_le j)
    have h₃ := hn (j+1)
    unfold V
    rw [abs_le]
    rcases (hg (show j ≤ j+1 by omega)).eq_or_lt with h|h
    · rw [h]
      constructor <;> nlinarith [(hf (g (j+1))).1,(hf (g (j+1))).2]
    have h₄ : (g j:ℝ)+1 ≤ g (j+1) := by exact_mod_cast h
    have h₅ := mul_le_mul_of_nonneg_left h₄ (hn 0)
    have hu : ∀ i, 0 ≤ w i*f (g i) ∧ w i*f (g i) ≤ w i := fun i =>
      ⟨mul_nonneg (hn _) (hf _).1,mul_le_of_le_one_right (hn _) (hf _).2⟩
    constructor <;> linarith [hu j,hu (j+1)]
  have hh := sum_le_sum he
  rw [sum_range_sub] at hh
  unfold variationBudget
  rw [abs_of_nonneg (mul_nonneg (hn _) (hf _).1)]
  unfold V at hh
  linarith [mul_le_of_le_one_right (hn P) (hf (g P)).2]

theorem arc_mono {C x y : ℝ} (hc : 0 < C) (hx : 0 ≤ x) (he : x ≤ y) :
    arc C x ≤ arc C y := by have hy := hx.trans he; unfold arc;gcongr

namespace HeadSample
variable (s : HeadSample)
def cell (i j : ℕ) := arc s.C (s.p+i+j/(s.P:ℝ))
def history (r a : ℕ) (z : ℕ × ℕ) :=
  paired s.b r (a+z.1,⌊s.cell z.1 z.2⌋₊)
def parentLoss := 2+3*s.C/2*s.M+s.C/Real.sqrt s.p

theorem cell_variation (h : s.Regular) {i : ℕ} (hi : i ∈ range s.N) :
    1+((⌊s.cell i s.P⌋₊:ℝ)-⌊s.cell i 0⌋₊) ≤ s.parentLoss := by
  have hc := h.hc
  have hp := h.hp
  have hP : 0 < s.P := Nat.mul_pos (Nat.mul_pos s.hx (pow_pos s.hb _)) (pow_pos s.hb _)
  have h₁ := Nat.floor_le (show 0 ≤ s.cell i s.P by unfold cell arc;positivity)
  have h₂ := Nat.lt_floor_add_one (s.cell i 0)
  have hx : Real.sqrt (s.p+i) ≤ s.M :=
    (Real.sqrt_le_sqrt (add_le_add le_rfl (show (i:ℝ) ≤ s.N by exact_mod_cast (mem_range.mp hi).le))).trans h.hm
  have ht := (arc_remainder h.hc (show 0 < s.p+i by positivity)
    (by norm_num : (0:ℝ) ≤ 1) le_rfl).2
  have h₃ : s.C/Real.sqrt (s.p+i) ≤ s.C/Real.sqrt s.p := by gcongr; simp
  simp only [cell,div_self (by positivity : (s.P:ℝ) ≠ 0),Nat.cast_zero,zero_div,add_zero] at h₁ h₂ ⊢
  unfold parentLoss
  linarith [mul_le_mul_of_nonneg_left hx (by positivity : 0 ≤ 3*s.C/2)]
end HeadSample

end
end AuxNiceness.C3

/- HeadParent -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace HeadSample
variable (s : HeadSample)
theorem parent_step (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ × ℕ → ℝ) (r a : ℕ) {Z : ℝ} (hz : 0 ≤ Z)
    (hw : ∀ i ∈ range s.N, Antitone (fun j => w (i,j)) ∧
      (∀ j, 0 ≤ w (i,j)) ∧ w (i,0) ≤ Z)
    (hs : s.b ≤ 10*(D.card-(2*r+2*s.k+2*s.t))) :
    |s.law D w (s.extend (s.history r a)) (2*r+2*s.k+2*s.t) -
      s.law D w (s.retain (s.history r a)) (2*r+2*s.k)| ≤
        20^(2*r+2*s.k+2*s.t)*(Z*s.parentLoss*s.P*s.loss) := by
  have hc := h.hc
  have hp := h.hp
  have hm : 0 < s.M := lt_of_lt_of_le (by positivity) h.hm
  have hl : 0 ≤ s.parentLoss := by unfold parentLoss;positivity
  apply s.leading_step h hd _ _ (fun _ _ => pair_len _ _ _) (mul_nonneg hz hl) _ hs
  intro A _ i hi
  obtain ⟨ha,hn,hb⟩ := hw i hi
  let g := fun j => ⌊s.cell i j⌋₊
  have hg : Monotone g := by
    intro j k hj
    apply Nat.floor_mono
    unfold cell
    apply arc_mono hc (by positivity)
    gcongr
  let f := fun z => pass A (paired s.b r (a+i,z))
  apply (history_variation _ _ f s.P ha hn hg (fun _ => pass_bounds _ _)).trans
  apply (mul_le_mul_of_nonneg_left (s.cell_variation h hi) (hn 0)).trans
  exact mul_le_mul_of_nonneg_right hb hl
end HeadSample

end
end AuxNiceness.C3

/- ArcDigits -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem tick_div {F : ℕ} (hf : 0 < F) (B : ℕ) {x : ℝ} (hx : 0 ≤ x) :
    tick (F*B) x / F = tick B x := by
  obtain ⟨h₁,h₂⟩ := tick_bracket (W:=B) hx
  obtain ⟨h₃,h₄⟩ := tick_bracket (W:=F*B) hx
  rw [Nat.cast_mul,mul_assoc] at h₃ h₄
  apply le_antisymm
  · apply Nat.le_of_lt_succ
    rw [Nat.div_lt_iff_lt_mul hf,mul_comm (tick B x + 1) F]
    exact_mod_cast h₃.trans_lt (mul_lt_mul_of_pos_left h₂ (by positivity : (0:ℝ)<F))
  · rw [Nat.le_div_iff_mul_le hf,mul_comm]
    by_contra! hn
    have ht : (tick (F*B) x:ℝ)+1 ≤ (F:ℝ)*tick B x := by exact_mod_cast hn
    linarith [mul_le_mul_of_nonneg_left h₁ (Nat.cast_nonneg (α:=ℝ) F)]

theorem head_perm {b : ℕ} (hb : 0 < b) (r k t : ℕ) (z : ℕ × ℕ) :
    (paired b (r+k+t) z).Perm
      ((paired b r (highPart (b^k) (highPart (b^t) z)) ++
        paired b k (highPart (b^t) z)) ++ paired b t z) := by
  have he : ∀ x i j, (paired b (i+j) x).Perm
      (paired b i (highPart (b^j) x) ++ paired b j x) := by
    intro x i j
    rw [add_comm i j]
    have h := pair_cat hb x j i
    rw [pair_reduce hb] at h
    exact h.trans List.perm_append_comm
  exact (he z _ t).trans ((he _ _ _).append_right _)

namespace HeadSample
variable (s : HeadSample)
def coords (a : ℕ) (z : ℕ × ℕ) :=
  ((↑(a+z.1:ℕ):ℝ)+z.2/s.P,s.cell z.1 z.2)
def digitsAt (a d r : ℕ) (z : ℕ × ℕ) :=
  paired s.b (r+d) (tick (s.b^d) (s.coords a z).1,tick (s.b^d) (s.coords a z).2)

end HeadSample
end
end AuxNiceness.C3

/- CoordMap -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace HeadSample
variable (s : HeadSample)
def sampled (a d : ℕ) (z : ℕ × ℕ) :=
  (tick (s.b^d) (s.coords a z).1,tick (s.b^d) (s.coords a z).2)

theorem x_tick (a : ℕ) (z : ℕ × ℕ) :
    (s.sampled a (s.k+s.t) z).1 = z.2/s.X + s.b^(s.k+s.t)*(a+z.1) := by
  have he : s.X*s.b^(s.k+s.t) = s.P := by unfold P;rw [add_comm s.k,pow_add,mul_assoc]
  have hp : 0 < s.P := he ▸ Nat.mul_pos s.hx (pow_pos s.hb _)
  have ht := tick_div s.hx (s.b^(s.k+s.t)) (by positivity : 0 ≤ (z.2:ℝ)/s.P)
  rw [he,show tick s.P (z.2/s.P) = z.2 by unfold tick;rw [mul_div_cancel₀ _ (by positivity)];simp] at ht
  change tick _ ((↑(a+z.1:ℕ):ℝ)+z.2/s.P) = _
  rw [ht]
  unfold tick
  rw [mul_add,add_comm,← Nat.cast_mul,Nat.floor_add_natCast (by positivity)]

theorem y_tick (h : s.Regular) (a : ℕ) (z : ℕ × ℕ) :
    (s.sampled a (s.k+s.t) z).2 = (s.point z.1 z.2).2 := by
  have hc := h.hc
  have hp := h.hp
  have ht := tick_div s.hf (s.b^s.t*s.b^s.k) (by unfold cell arc;positivity : 0 ≤ s.cell z.1 z.2)
  unfold sampled
  rw [add_comm s.k s.t,pow_add]
  exact ht.symm

theorem sample_parent (h : s.Regular) (a : ℕ) {z : ℕ × ℕ} (hz : z ∈ s.samples) :
    highPart (s.b^s.k) (highPart (s.b^s.t) (s.sampled a (s.k+s.t) z)) =
      (a+z.1,⌊s.cell z.1 z.2⌋₊) := by
  have hc := h.hc
  have hp := h.hp
  have hb := s.hb
  have hj := mem_range.mp (mem_product.mp hz).2
  have ht : z.2/s.X < s.b^(s.k+s.t) := by
    rw [Nat.div_lt_iff_lt_mul s.hx,add_comm s.k,pow_add,mul_comm _ s.X,← mul_assoc]
    exact hj
  simp only [highPart,Nat.div_div_eq_div_mul,← pow_add,add_comm s.t s.k,s.x_tick]
  rw [Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt ht,zero_add]
  have hu := tick_div (show 0 < s.b^(s.k+s.t) by positivity) 1
    (by unfold cell arc;positivity : 0 ≤ s.cell z.1 z.2)
  simp only [mul_one,tick,Nat.cast_one,one_mul] at hu
  exact Prod.ext rfl hu
end HeadSample

end
end AuxNiceness.C3

/- HeadLayout -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace HeadSample
variable (s : HeadSample)
theorem sample_words (h : s.Regular) (a : ℕ) (z : ℕ × ℕ) :
    let x := s.sampled a (s.k+s.t) z
    paired s.b s.k (highPart (s.b^s.t) x) = s.kept z.1 z.2 ∧
    paired s.b s.t x = s.free z.1 z.2 := by
  have hb := s.hb
  have ht : (s.sampled a (s.k+s.t) z).1 =
      (s.point z.1 z.2).1+s.b^s.t*(s.b^s.k*(a+z.1)) := by
    rw [s.x_tick,add_comm s.k,pow_add,mul_assoc]
    rfl
  have he : ∀ n j q, lowDigits s.b (n+s.b^j*q) j=lowDigits s.b n j := by
    intro n j q
    rw [← low_reduce hb (n+s.b^j*q),Nat.add_mul_mod_self_left,low_reduce hb]
  simp only [paired,kept,free,highPart,s.y_tick h,ht,Nat.add_mul_div_left _ _ (pow_pos hb _),he,and_self]

theorem sample_short (h : s.Regular) (a : ℕ) (z : ℕ × ℕ) :
    highPart (s.b^s.t) (s.sampled a (s.k+s.t) z) = s.sampled a s.k z := by
  have hp := h.hp
  have hc := h.hc
  have hb := s.hb
  unfold highPart sampled
  rw [add_comm s.k,pow_add,tick_div (pow_pos hb _) _ (by unfold coords;dsimp;positivity),
    tick_div (pow_pos hb _) _ (by unfold coords cell arc;dsimp;positivity)]

theorem head_layout (h : s.Regular) (a r : ℕ) {z : ℕ × ℕ} (hz : z ∈ s.samples) :
    (s.digitsAt a (s.k+s.t) r z).Perm (s.extend (s.history r a) z) ∧
    (s.digitsAt a s.k r z).Perm (s.retain (s.history r a) z) := by
  have he := head_perm s.hb r s.k s.t (s.sampled a (s.k+s.t) z)
  obtain ⟨h₁,h₂⟩ := s.sample_words h a z
  rw [s.sample_parent h a hz,h₁,h₂,add_assoc] at he
  refine ⟨he,?_⟩
  have hh := pair_cat s.hb (s.sampled a s.k z) s.k r
  rw [pair_reduce s.hb,add_comm s.k r] at hh
  apply hh.trans
  apply List.perm_append_comm.trans
  change (paired _ _ (highPart _ (s.sampled a s.k z)) ++ paired _ _ (s.sampled a s.k z)).Perm _
  rw [← s.sample_short h,s.sample_parent h a hz,h₁]
  exact List.Perm.refl _
end HeadSample

end
end AuxNiceness.C3

/- LeadingLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace HeadSample
variable (s : HeadSample)

def leadingRatio (D : Finset ℕ) (w : ℕ × ℕ → ℝ) (a r d : ℕ) :=
  s.law D w (s.digitsAt a d r) (2*(r+d))

theorem prefix_survival (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ × ℕ → ℝ) (r a : ℕ) {Z : ℝ} (hz : 0 ≤ Z)
    (hw : ∀ i ∈ range s.N, Antitone (fun j => w (i,j)) ∧
      (∀ j, 0 ≤ w (i,j)) ∧ w (i,0) ≤ Z)
    (hs : s.b ≤ 10*(D.card-2*(r+s.k+s.t))) :
    |s.leadingRatio D w a r (s.k+s.t) - s.leadingRatio D w a r s.k| ≤
        20^(2*(r+s.k+s.t))*(Z*s.parentLoss*s.P*s.loss) := by
  have hu := s.parent_step h hd w r a hz hw (by omega)
  have he : ∀ m (u v : ℕ × ℕ → List ℕ), (∀ z ∈ s.samples, (u z).Perm (v z)) →
      s.law D w u m = s.law D w v m := by
    intro m u v hh
    unfold law
    congr 1
    apply sum_congr rfl
    intro z hz'
    rw [pass_perm D (hh z hz')]
  unfold leadingRatio
  rw [he _ _ _ (fun z hz' => (s.head_layout h a r hz').1),
    he _ _ _ (fun z hz' => (s.head_layout h a r hz').2),
    show 2*(r+(s.k+s.t))=2*r+2*s.k+2*s.t by omega,
    show 2*(r+s.k)=2*r+2*s.k by omega,
    show 2*(r+s.k+s.t)=2*r+2*s.k+2*s.t by omega]
  exact hu
end HeadSample

end
end AuxNiceness.C3

/- ScalePlan -/
namespace AuxNiceness.C3
open Finset
noncomputable section

structure Plan where
  b : ℕ
  u : ℕ
  v : ℕ
  N : ℕ
  p : ℕ
  C : ℝ
  hb : 2 ≤ b
  hu : 0 < u
  hx : 16*b^4 ≤ b^u
  hp : 0 < p
  low : b^(128*u+v) ≤ b^2*p
  high : p+N ≤ b^(128*u+v)
  lower : 1 ≤ (b:ℝ)^2*(C*Real.sqrt ((b:ℝ)^(128*u+v)))
  upper : C*Real.sqrt ((b:ℝ)^(128*u+v)) ≤ (b:ℝ)^2

namespace Plan
variable (g : Plan)
def x := g.b^g.u
def Y := g.b^g.v
def W := g.x^128*g.Y
def M := Real.sqrt g.W
def D := 3*g.C/2/g.x
theorem bw : g.W = g.b^(128*g.u+g.v) := by
  unfold W x Y
  rw [← pow_mul,mul_comm g.u,← pow_add]
theorem big : 16 ≤ g.x := by
  have h := g.hb
  exact (Nat.le_mul_of_pos_right _ (by positivity : 0 < g.b^4)).trans g.hx
theorem xp : 0 < g.x := lt_of_lt_of_le (by decide) g.big
theorem yp : 0 < g.Y := by have := g.hb;unfold Y;positivity
theorem wp : 0 < g.W := Nat.mul_pos (pow_pos g.xp _) g.yp
theorem mp : 0 < g.M := Real.sqrt_pos.mpr (by exact_mod_cast g.wp)
theorem cp : 0 < g.C := by
  have h := g.lower
  have hb := g.hb
  by_contra! hn
  have ht := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg (g.b:ℝ))
    (mul_nonpos_of_nonpos_of_nonneg hn (Real.sqrt_nonneg ((g.b:ℝ)^(128*g.u+g.v))))
  linarith
theorem powers (k : ℕ) : g.b^(k*g.u) = g.x^k := by rw [mul_comm,pow_mul];rfl

def sample : HeadSample where
  b := g.b
  k := 16*g.u
  t := 16*g.u
  X := g.x^8
  F := g.x^96*g.Y
  A := g.x^89*g.Y
  V := g.x^33
  N := g.N
  H := g.x^40
  U := g.x^39
  R := g.x^90*g.Y
  J := g.x^6
  r := g.x^8
  q := g.x^12
  C := g.C
  D := g.D
  M := g.M
  p := g.p
  hb := by have := g.hb;omega
  hx := pow_pos g.xp _
  hf := Nat.mul_pos (pow_pos g.xp _) g.yp
  hv := by rw [g.powers];exact le_of_eq (by ring)
theorem width : g.sample.W = g.W := by
  change g.x^96*g.Y*(g.b^(16*g.u)*g.b^(16*g.u))=g.x^128*g.Y
  rw [g.powers];ring
theorem mesh : g.sample.P = g.x^40 := by
  change g.x^8*g.b^(16*g.u)*g.b^(16*g.u)=_
  rw [g.powers];ring
end Plan

end
end AuxNiceness.C3

/- ScaleNat -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem power_room {x y : ℕ} (hx : 16 ≤ x) {c i j : ℕ} (hc : c ≤ 16) (h : i < j) :
    c*(x^i*y) ≤ x^j*y := by
  rw [← mul_assoc]
  apply Nat.mul_le_mul_right
  apply (Nat.mul_le_mul_right _ (hc.trans hx)).trans
  rw [← pow_succ']
  exact Nat.pow_le_pow_right (by omega) h

namespace Plan
variable (g : Plan)
theorem noise : g.sample.R+g.sample.P*(g.sample.R/g.sample.U+1) ≤ 3*(g.x^91*g.Y) := by
  rw [g.mesh]
  change g.x^90*g.Y+g.x^40*((g.x^90*g.Y)/g.x^39+1) ≤ _
  have hx := g.xp
  have hy := g.yp
  rw [show g.x^90*g.Y=g.x^39*(g.x^51*g.Y) by ring,Nat.mul_div_cancel_left _ (by positivity)]
  have h := Nat.mul_le_mul_right g.Y (Nat.pow_le_pow_right hx (by decide : 90 ≤ 91))
  have h' := (Nat.pow_le_pow_right hx (by decide : 40 ≤ 91)).trans
    (Nat.le_mul_of_pos_right _ hy)
  linarith only [h,h']
theorem noise_small : g.sample.R+g.sample.P*(g.sample.R/g.sample.U+1) ≤ g.W :=
  g.noise.trans (power_room g.big (by decide) (by decide))
theorem noise_lower {z : ℕ} (hz : g.x^126*g.Y ≤ z) :
    2*(g.sample.R+g.sample.P*(g.sample.R/g.sample.U+1)) ≤ g.sample.J*(z/g.sample.U) := by
  have hx := g.xp
  have h : g.x^87*g.Y ≤ z/g.x^39 := by
    rw [Nat.le_div_iff_mul_le (by positivity),show g.x^87*g.Y*g.x^39=g.x^126*g.Y by ring]
    exact hz
  have h' := power_room (y:=g.Y) g.big (by decide : 6 ≤ 16) (by decide : 91 < 93)
  apply le_trans _ (Nat.mul_le_mul_left (g.x^6) h)
  rw [show g.x^6*(g.x^87*g.Y)=g.x^93*g.Y by ring]
  linarith only [g.noise,h']
theorem kernel_fits : 2*g.x^40 < g.W := by
  have hx := g.xp
  have h := power_room (y:=g.Y) g.big (by decide : 3 ≤ 16) (by decide : 40 < 128)
  exact lt_of_lt_of_le (by
    have h' := Nat.le_mul_of_pos_right (g.x^40) g.yp
    have : 0 < g.x^40 := by positivity
    omega) h
end Plan

end
end AuxNiceness.C3

/- ScaleReal -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
theorem sp : g.M ≤ g.b*Real.sqrt g.p := by
  have h : (g.W:ℝ) ≤ (g.b:ℝ)^2*g.p := by rw [g.bw];exact_mod_cast g.low
  unfold M
  rw [← Real.sqrt_sq (Nat.cast_nonneg (α:=ℝ) g.b),← Real.sqrt_mul (by positivity)]
  exact Real.sqrt_le_sqrt h

theorem cm : 1 ≤ (g.b:ℝ)^2*(g.C*g.M) ∧ g.C*g.M ≤ (g.b:ℝ)^2 := by
  unfold M
  rw [g.bw,Nat.cast_pow]
  exact ⟨g.lower,g.upper⟩

theorem bigR : 16*(g.b:ℝ)^4 ≤ g.x := by exact_mod_cast g.hx

theorem dp : 0 < g.D := by
  have := g.xp
  have := g.cp
  unfold D;positivity

theorem sizeR : 16*(g.b:ℝ)^3 ≤ g.x ∧ 16*(g.b:ℝ)^2 ≤ g.x := by
  have h : 1 ≤ (g.b:ℝ) := by exact_mod_cast (show 1 ≤ g.b by have := g.hb;omega)
  constructor <;> apply le_trans _ g.bigR <;> gcongr <;> norm_num

theorem dm : g.D*g.M ≤ 1/2 := by
  have hx := g.xp
  rw [D,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
  linarith only [g.cm.2,g.sizeR.2,sq_nonneg (g.b:ℝ)]

theorem dlow : 1 ≤ (g.x:ℝ)^2*(g.D*Real.sqrt g.p) := by
  have hx := g.xp
  have hc := g.cp
  have ht : 1 ≤ (g.b:ℝ)^3*(g.C*Real.sqrt g.p) := by
    apply g.cm.1.trans
    rw [show (g.b:ℝ)^3*(g.C*Real.sqrt g.p)=g.b^2*(g.C*(g.b*Real.sqrt g.p)) by ring]
    gcongr
    exact g.sp
  rw [D,show (g.x:ℝ)^2*(3*g.C/2/g.x*Real.sqrt g.p)=
      3/2*g.x*(g.C*Real.sqrt g.p) by field_simp]
  apply ht.trans
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  linarith [g.sizeR.1,Nat.cast_nonneg (α:=ℝ) g.x]

theorem slope_range {i : ℕ} (hi : i < g.N) :
    g.x^126*g.Y ≤ slopeTick g.W g.D g.p i ∧
      2*slopeTick g.W g.D g.p i ≤ g.W := by
  have hd := g.dp
  have h₁ : Real.sqrt (g.p+i:ℝ) ≤ g.M := by
    apply Real.sqrt_le_sqrt
    exact_mod_cast (show g.p+i ≤ g.W by rw [g.bw];have := g.high;omega)
  constructor
  · apply Nat.le_floor
    have h₂ := (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt
      (show (g.p:ℝ) ≤ g.p+i by simp)) hd.le)
    have h₃ := g.dlow.trans (mul_le_mul_of_nonneg_left h₂ (sq_nonneg _))
    have h₄ := mul_le_mul_of_nonneg_left h₃ (Nat.cast_nonneg (α:=ℝ) (g.x^126*g.Y))
    unfold W
    push_cast at *
    linarith only [h₄]
  · have h := Nat.floor_le (show 0 ≤ (g.W:ℝ)*(g.D*Real.sqrt (g.p+i:ℝ)) by positivity)
    have h' := (mul_le_mul_of_nonneg_left h₁ hd.le).trans g.dm
    unfold slopeTick tick
    apply Nat.cast_le (α:=ℝ) |>.mp
    rw [Nat.cast_mul,Nat.cast_ofNat]
    linarith [mul_le_mul_of_nonneg_left h' (Nat.cast_nonneg (α:=ℝ) g.W)]
end Plan

end
end AuxNiceness.C3

/- Regular -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
theorem regular : g.sample.Regular := by
  have hx := g.xp
  have hy := g.yp
  have hb := g.hb
  have hc := g.cp
  have hp := g.hp
  have h₀ : 3*g.x^40 ≤ g.p := by
    have h : g.b^2 ≤ g.x := by
      have := g.hx
      have h' := Nat.pow_le_pow_right (by omega : 0 < g.b) (by decide : 2 ≤ 4)
      unfold x;omega
    apply Nat.le_of_mul_le_mul_left _ (by positivity : 0 < g.b^2)
    apply le_trans _ g.low
    rw [← g.bw]
    apply (Nat.mul_le_mul_right _ h).trans
    apply le_trans _ (power_room (y:=g.Y) g.big (by decide : 3 ≤ 16) (by decide : 41 < 128))
    rw [show g.x*(3*g.x^40)=3*g.x^41 by ring]
    exact Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_right _ hy)
  have h₁ : 3*(g.x:ℝ)^40 ≤ g.p := by exact_mod_cast h₀
  have h₂ : g.sample.U=g.x^39 := rfl
  have h₃ : 3*g.sample.R ≤ g.W := power_room g.big (by decide) (by decide)
  constructor
  · change 0 < (g.p:ℝ);positivity
  · exact hc
  · exact g.dp
  · rw [g.width];exact g.kernel_fits
  · exact pow_pos hx _
  · change ((g.x^40:ℕ):ℝ)*g.D ≤ g.C*g.p/2
    rw [Nat.cast_pow,D,← mul_div_assoc,div_le_iff₀ (by positivity)]
    have h₄ : 1 ≤ (g.x:ℝ) := by exact_mod_cast hx
    linarith only [mul_le_mul_of_nonneg_left h₁ hc.le,
      mul_le_mul_of_nonneg_left h₄ (show 0 ≤ g.C*g.p by positivity)]
  · apply Real.sqrt_le_sqrt
    change (g.p:ℝ)+g.N ≤ g.W
    rw [g.bw];exact_mod_cast g.high
  · exact g.dm.trans_lt (by norm_num)
  · exact pow_pos hx _
  · rw [g.width,h₂];change g.x^128*g.Y=g.x^39*(g.x^89*g.Y);ring
  · exact Nat.mul_pos (pow_pos hx _) hy
  · rw [g.mesh];exact Nat.pow_le_pow_right hx (by decide : 6 ≤ 40)
  · rw [g.width];exact g.noise_small
  · exact pow_pos hx _
  · exact pow_pos hx _
  · intro i hi
    rw [g.width]
    obtain ⟨hl,hu⟩ := g.slope_range (i:=i) (mem_range.mp hi)
    have hr : g.sample.R ≤ g.x^126*g.Y :=
      Nat.mul_le_mul_right _ (Nat.pow_le_pow_right hx (by decide : 90 ≤ 126))
    have h₄ : 0 < g.sample.R := Nat.mul_pos (pow_pos hx _) hy
    exact ⟨hr.trans hl,by change slopeTick g.W g.D g.p i+g.sample.R < g.W;omega,g.noise_lower hl⟩
  · rw [g.mesh,h₂]
    change g.D*((g.x^40:ℕ):ℝ)=3*g.C/2*((g.x^39:ℕ):ℝ)
    rw [D,Nat.cast_pow,Nat.cast_pow]
    field_simp
  · rw [g.mesh,g.width]
    change (g.W:ℝ)*g.C ≤ ((g.x^40:ℕ):ℝ)*Real.sqrt g.p
    have ht : (g.b:ℝ)^3 ≤ ((g.x^40:ℕ):ℝ) := by
      apply le_trans _ (Nat.cast_le.mpr (Nat.pow_le_pow_right hx (by decide : 1 ≤ 40)))
      rw [pow_one]
      linarith [g.sizeR.1,Nat.cast_nonneg (α:=ℝ) g.x]
    calc
      _ = g.C*g.M*g.M := by rw [mul_assoc,← sq,M,Real.sq_sqrt (by positivity),mul_comm]
      _ ≤ (g.b:ℝ)^2*(g.b*Real.sqrt g.p) :=
        mul_le_mul g.cm.2 g.sp g.mp.le (sq_nonneg _)
      _ = (g.b:ℝ)^3*Real.sqrt g.p := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right ht (by positivity)
end Plan

end
end AuxNiceness.C3

/- BandScale -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def curveCoeff (b a c : ℕ) := (b:ℝ)^a * Real.sqrt ((b:ℝ)^a) / (b:ℝ)^c

theorem band_coefficient {b a c r : ℕ} (hb : 2 ≤ b)
    (h : 2*c ≤ 3*a+r+4) (h' : 3*a+r ≤ 2*c+4) :
    1 ≤ (b:ℝ)^2*(curveCoeff b a c*Real.sqrt ((b:ℝ)^r)) ∧
      curveCoeff b a c*Real.sqrt ((b:ℝ)^r) ≤ (b:ℝ)^2 := by
  have hb' : (1:ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have he : (curveCoeff b a c*Real.sqrt ((b:ℝ)^r))^2 =
      (b:ℝ)^(3*a+r)/(b:ℝ)^(2*c) := by
    rw [curveCoeff,mul_pow,Real.sq_sqrt (by positivity),div_pow,mul_pow,
      Real.sq_sqrt (by positivity),pow_add,mul_comm 3 a,pow_mul,mul_comm 2 c,pow_mul]
    ring
  constructor
  · apply le_of_sq_le_sq _ (by unfold curveCoeff;positivity)
    rw [mul_pow,he,one_pow,← mul_div_assoc,le_div_iff₀ (by positivity),one_mul,
      ← pow_mul,← pow_add,add_comm]
    exact pow_le_pow_right₀ hb' h
  apply le_of_sq_le_sq _ (sq_nonneg _)
  rw [he,div_le_iff₀ (by positivity),← pow_mul,← pow_add,add_comm]
  exact pow_le_pow_right₀ hb' (by omega)

def bandPlan {b u v p N L a c : ℕ} (hb : 2 ≤ b) (hu : 0 < u)
    (hx : 16*b^4 ≤ b^u) (hp : 0 < p) (hl : b^(128*u+v) ≤ b^2*p)
    (hh : p+N ≤ b^(128*u+v))
    (h₂ : a+(128*u+v) ≤ 2*L) (h₂' : 2*L ≤ a+(128*u+v)+1)
    (h₃ : c+(128*u+v) ≤ 3*L) (h₃' : 3*L ≤ c+(128*u+v)+2) : Plan where
  b := b
  u := u
  v := v
  p := p
  N := N
  C := curveCoeff b a c
  hb := hb
  hu := hu
  hx := hx
  hp := hp
  low := hl
  high := hh
  lower := (band_coefficient (a:=a) (c:=c) (r:=128*u+v) hb (by omega) (by omega)).1
  upper := (band_coefficient (a:=a) (c:=c) (r:=128*u+v) hb (by omega) (by omega)).2

theorem inside_band {b r n a : ℕ} (hb : 2 ≤ b) (hr : 0 < r)
    (hn : b^(a+r-1) ≤ n^2) (hn' : n^2 < b^(a+r)) :
    0 < n^2/b^a ∧ b^r ≤ b^2*(n^2/b^a) ∧ n^2/b^a < b^r := by
  have h : b^(r-1) ≤ n^2/b^a := by
    rw [Nat.le_div_iff_mul_le (by positivity),← pow_add,show r-1+a=a+r-1 by omega]
    exact hn
  refine ⟨lt_of_lt_of_le (by positivity) h,?_,?_⟩
  · apply le_trans _ (Nat.mul_le_mul_left (b^2) h)
    rw [← pow_add];exact Nat.pow_le_pow_right (by omega) (by omega)
  rw [Nat.div_lt_iff_lt_mul (by positivity),← pow_add,add_comm r]
  exact hn'

end
end AuxNiceness.C3

/- RoundLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem bin_error (T : ℕ → ℝ) (J : ℕ → ℕ) (g f : ℕ → ℝ)
    (V : ℕ → ℕ) (Z : ℝ) (q : ℕ)
    (hz : 0 ≤ Z) (ht : T (q+1)-T q ≤ Z)
    (hj : J q ≤ J (q+1)) (hv : V q ≤ V (q+1))
    (he : ∀ i, 0 ≤ (J i:ℝ)-T i ∧ (J i:ℝ)-T i ≤ 1)
    (hg : ∀ i, 0 ≤ g i ∧ g i ≤ 1) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1)
    (hc : V q = V (q+1) → f q = f (q+1) ∧ ∀ i ∈ Ico (J q) (J (q+1)), g i=f q) :
    |(∑ i ∈ Ico (J q) (J (q+1)), g i) - (T (q+1)-T q)*f q -
      (((J (q+1):ℝ)-T (q+1))*f (q+1)-((J q:ℝ)-T q)*f q)| ≤
      (Z+2)*((V (q+1):ℝ)-V q) := by
  rcases hv.eq_or_lt with h|h
  · obtain ⟨h₁,h₂⟩ := hc h
    rw [sum_congr rfl h₂,sum_const,nsmul_eq_mul,Nat.card_Ico,Nat.cast_sub hj,h,← h₁]
    ring_nf
    simp
  let I := Ico (J q) (J (q+1))
  have ha : (V q:ℝ)+1 ≤ V (q+1) := by exact_mod_cast h
  have hm : 1 ≤ (V (q+1):ℝ)-V q := by linarith
  apply le_trans _ (le_mul_of_one_le_right (by positivity) hm)
  have h₁ : (∑ i ∈ I, g i) ≤ (J (q+1):ℝ)-J q := by
    apply (sum_le_card_nsmul _ _ 1 (fun i _ => (hg i).2)).trans
    rw [nsmul_eq_mul,mul_one,Nat.card_Ico,Nat.cast_sub hj]
  have h₂ : 0 ≤ ∑ i ∈ I, g i := sum_nonneg (fun i _ => (hg i).1)
  have h₃ : 0 ≤ (J (q+1):ℝ)-J q := sub_nonneg.mpr (by exact_mod_cast hj)
  have h₄ := he (q+1)
  have h₅ := he q
  have h₆ := mul_le_of_le_one_right h₃ (hf q).2
  have h₇ := mul_nonneg h₃ (hf q).1
  have h₈ : ∀ j, 0 ≤ ((J (q+1):ℝ)-T (q+1))*f j ∧
      ((J (q+1):ℝ)-T (q+1))*f j ≤ 1 :=
    fun j => ⟨mul_nonneg h₄.1 (hf j).1,(mul_le_of_le_one_right h₄.1 (hf j).2).trans h₄.2⟩
  unfold I at h₁ h₂
  rw [abs_le]
  constructor <;> linarith [h₈ q,h₈ (q+1)]

end
end AuxNiceness.C3

/- LawSum -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem law_sum (T : ℕ → ℝ) (J : ℕ → ℕ) (g f : ℕ → ℝ)
    (V : ℕ → ℕ) (Z : ℝ) (n : ℕ)
    (hz : 0 ≤ Z) (ht : ∀ q, T (q+1)-T q ≤ Z)
    (hj : Monotone J) (hv : Monotone V)
    (he : ∀ i, 0 ≤ (J i:ℝ)-T i ∧ (J i:ℝ)-T i ≤ 1)
    (hg : ∀ i, 0 ≤ g i ∧ g i ≤ 1) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1)
    (hc : ∀ q, V q = V (q+1) → f q = f (q+1) ∧
      ∀ i ∈ Ico (J q) (J (q+1)), g i=f q) :
    |(∑ i ∈ Ico (J 0) (J n), g i) - ∑ q ∈ range n, (T (q+1)-T q)*f q| ≤
      (Z+2)*((V n:ℝ)-V 0)+1 := by
  let E := fun q => ((J q:ℝ)-T q)*f q
  have h₁ : ∀ q, 0 ≤ E q ∧ E q ≤ 1 := fun q =>
    ⟨mul_nonneg (he q).1 (hf q).1,(mul_le_of_le_one_right (he q).1 (hf q).2).trans (he q).2⟩
  have h₂ := (abs_sum_le_sum_abs _ _).trans (sum_le_sum (s:=range n) (fun q _ =>
    bin_error T J g f V Z q hz (ht q) (hj (Nat.le_succ q)) (hv (Nat.le_succ q)) he hg hf (hc q)))
  rw [sum_sub_distrib,sum_range_sub E,sum_sub_distrib,← mul_sum,
    sum_range_sub (fun q => (V q:ℝ))] at h₂
  have h₃ : (∑ q ∈ range n, ∑ i ∈ Ico (J q) (J (q+1)), g i) =
      ∑ i ∈ Ico (J 0) (J n), g i := by
    simp only [sum_Ico_eq_sub (f:=g) (hj (Nat.le_succ _))]
    rw [sum_range_sub (fun q => ∑ i ∈ range (J q), g i),sum_Ico_eq_sub g (hj (Nat.zero_le n))]
  rw [h₃,abs_le] at h₂
  rw [abs_le]
  constructor <;> linarith [h₁ 0,h₁ n]

end
end AuxNiceness.C3

/- RootMesh -/
namespace AuxNiceness.C3
open Finset
noncomputable section

structure RootMesh where
  b : ℕ
  a : ℕ
  c : ℕ
  p : ℕ
  P : ℕ
  step : ℕ
  off : ℕ
  hb : 1 < b
  hp : 0 < p
  hP : 0 < P
  hs : 0 < step
  ho : off < step

namespace RootMesh
variable (s : RootMesh)
def y (q : ℕ) := (s.p:ℝ)+q/s.P
def scale := Real.sqrt ((s.b:ℝ)^s.a)
def root (q : ℕ) := s.scale*Real.sqrt (s.y q)
def point (i : ℕ) := s.off+s.step*i
def T (q : ℕ) := (s.root q-s.off)/s.step
def J (q : ℕ) := ⌈s.T q⌉₊
def mass (q : ℕ) := s.T (q+1)-s.T q
def Z := s.scale/(s.step*(s.P:ℝ)*Real.sqrt s.p)
def C := curveCoeff s.b s.a s.c
theorem posY (q : ℕ) : 0 < s.y q := by have := s.hp;unfold y;positivity
theorem posS : 0 < s.scale := by have := s.hb;unfold scale;positivity
theorem posC : 0 < s.C := by have := s.hb;unfold C curveCoeff;positivity
theorem monoY : Monotone s.y := by intro i j hij;unfold y;gcongr
theorem monoT : Monotone s.T := by
  have := s.posS
  intro i j hij;unfold T root;gcongr;exact s.monoY hij
theorem monoJ : Monotone s.J := fun _ _ h => Nat.ceil_mono (s.monoT h)
theorem ceil_error (q : ℕ) : 0 ≤ (s.J q:ℝ)-s.T q ∧ (s.J q:ℝ)-s.T q ≤ 1 := by
  refine ⟨sub_nonneg.mpr (Nat.le_ceil _),?_⟩
  by_cases h : 0 ≤ s.T q
  · unfold J;linarith [Nat.ceil_lt_add_one h]
  have hs := s.hs
  have ho : (s.off:ℝ) < s.step := by exact_mod_cast s.ho
  have hr : 0 ≤ s.root q := mul_nonneg s.posS.le (Real.sqrt_nonneg _)
  have ht : -1 ≤ s.T q := by
    rw [T,le_div_iff₀ (by positivity)];linarith
  have hj : s.J q = 0 := Nat.eq_zero_of_le_zero (Nat.ceil_le.mpr (by simp;linarith))
  rw [hj,Nat.cast_zero];linarith

theorem mass_formula (i : ℕ) :
    s.mass i = s.scale/(s.step*(s.P:ℝ)*(Real.sqrt (s.y (i+1))+Real.sqrt (s.y i))) := by
  have hp := s.hP
  have hs := s.hs
  have hy := s.posY i
  have hz := s.posY (i+1)
  have hh : (Real.sqrt (s.y (i+1))-Real.sqrt (s.y i))*
      (Real.sqrt (s.y (i+1))+Real.sqrt (s.y i)) = 1/(s.P:ℝ) := by
    rw [mul_comm,← sq_sub_sq,Real.sq_sqrt hz.le,Real.sq_sqrt hy.le]
    unfold y;push_cast;ring
  rw [mass,T,T,root,root,← sub_div,sub_sub_sub_cancel_right,← mul_sub,
    div_eq_div_iff (by positivity) (by positivity)]
  calc
    _ = s.scale*s.step*s.P*((Real.sqrt (s.y (i+1))-Real.sqrt (s.y i))*
        (Real.sqrt (s.y (i+1))+Real.sqrt (s.y i))) := by ring
    _ = _ := by rw [hh];field_simp

theorem mass_anti : Antitone s.mass := by
  intro i j hij
  have := s.posS
  rw [s.mass_formula,s.mass_formula]
  have hs := s.hs; have hp := s.hP; have hi := s.posY i
  gcongr <;> exact s.monoY (by omega)

theorem mass_bound (q : ℕ) : 0 ≤ s.mass q ∧ s.mass q ≤ s.Z := by
  refine ⟨sub_nonneg.mpr (s.monoT (Nat.le_succ q)),?_⟩
  have := s.posS
  rw [s.mass_formula,Z]
  have hs := s.hs; have hp := s.hP; have hi := s.hp
  gcongr
  apply le_add_of_nonneg_of_le (Real.sqrt_nonneg _)
  apply Real.sqrt_le_sqrt
  unfold y;simp;positivity
end RootMesh

end
end AuxNiceness.C3

/- RootExact -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem tick_fraction {b a d : ℕ} (hb : 1 < b) (hd : d ≤ a) (n : ℕ) :
    tick (b^d) ((n:ℝ)/b^a) = n/b^(a-d) := by
  have h := tick_div (by positivity : 0 < b^(a-d)) (b^d) (by positivity : 0 ≤ (n:ℝ)/b^a)
  rw [← pow_add,Nat.sub_add_cancel hd] at h
  rw [← h,tick,Nat.cast_pow,mul_div_cancel₀ _ (by positivity),Nat.floor_natCast]

namespace RootMesh
variable (s : RootMesh)
def realY (i : ℕ) := ((s.point i:ℝ)^2)/(s.b:ℝ)^s.a
def pairAt (d : ℕ) (x : ℝ) := (tick (s.b^d) x,tick (s.b^d) (arc s.C x))
def rootsAt (d i : ℕ) := ((s.point i)^2/s.b^(s.a-d),(s.point i)^3/s.b^(s.c-d))
theorem bin_start (q i : ℕ) : s.J q ≤ i ↔ s.y q ≤ s.realY i := by
  have hs := s.hs
  have hb := s.hb
  rw [J,Nat.ceil_le,T,div_le_iff₀ (by positivity),sub_le_iff_le_add]
  have ht : (i:ℝ)*s.step+s.off = s.point i := by unfold point;push_cast;ring
  rw [ht,root,scale,← Real.sqrt_mul (by positivity)]
  nth_rw 1 [← Real.sqrt_sq (Nat.cast_nonneg (α:=ℝ) (s.point i))]
  rw [Real.sqrt_le_sqrt_iff (by positivity),realY,le_div_iff₀ (by positivity),mul_comm]
theorem arc_exact (i : ℕ) : arc s.C (s.realY i)=(s.point i:ℝ)^3/(s.b:ℝ)^s.c := by
  have hb := s.hb
  have h : 0 < Real.sqrt ((s.b:ℝ)^s.a) := by positivity
  rw [arc,C,curveCoeff,realY,Real.sqrt_div (by positivity),Real.sqrt_sq (by positivity)]
  field_simp
theorem pair_exact {d : ℕ} (ha : d ≤ s.a) (hc : d ≤ s.c) (i : ℕ) :
    s.pairAt d (s.realY i) = s.rootsAt d i := by
  rw [pairAt,s.arc_exact,realY,← Nat.cast_pow,← Nat.cast_pow (s.point i) 3,
    tick_fraction s.hb ha,tick_fraction s.hb hc]
  rfl

def indexSum (d : ℕ) (q : ℕ) := (s.pairAt d (s.y q)).1 + (s.pairAt d (s.y q)).2
theorem pair_mono (d : ℕ) {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) :
    s.pairAt d x ≤ s.pairAt d y := by
  exact ⟨Nat.floor_mono (mul_le_mul_of_nonneg_left h (by positivity)),
    Nat.floor_mono (mul_le_mul_of_nonneg_left (arc_mono s.posC hx h) (by positivity))⟩
theorem index_mono (d : ℕ) : Monotone (s.indexSum d) := by
  intro i j hij
  have h := s.pair_mono d (s.posY i).le (s.monoY hij)
  exact Nat.add_le_add h.1 h.2
end RootMesh

end
end AuxNiceness.C3

/- RootCompare -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace RootMesh
variable (s : RootMesh)
def exactMass (d n : ℕ) (f : ℕ × ℕ → ℝ) :=
  ∑ i ∈ Ico (s.J 0) (s.J n), f (s.rootsAt d i)
def sampleMass (d n : ℕ) (f : ℕ × ℕ → ℝ) :=
  ∑ q ∈ range n, s.mass q * f (s.pairAt d (s.y q))

theorem compare {d : ℕ} (ha : d ≤ s.a) (hc : d ≤ s.c) (n : ℕ)
    (f : ℕ × ℕ → ℝ) (hf : ∀ z, 0 ≤ f z ∧ f z ≤ 1) :
    |s.exactMass d n f-s.sampleMass d n f| ≤
      (s.Z+2)*((s.indexSum d n:ℝ)-s.indexSum d 0)+1 := by
  have hz := (s.mass_bound 0).1.trans (s.mass_bound 0).2
  apply law_sum s.T s.J (fun i => f (s.rootsAt d i)) (fun q => f (s.pairAt d (s.y q)))
    (s.indexSum d) s.Z n hz (fun q => (s.mass_bound q).2) s.monoJ (s.index_mono _)
    s.ceil_error (fun _ => hf _) (fun _ => hf _)
  intro q hq
  have h₁ := s.pair_mono d (s.posY q).le (s.monoY (show q ≤ q+1 by omega))
  have h₂ : s.pairAt d (s.y q) = s.pairAt d (s.y (q+1)) := by
    unfold indexSum at hq
    have := h₁.1;have := h₁.2
    exact Prod.ext (by omega) (by omega)
  refine ⟨congrArg f h₂,?_⟩
  intro i hi
  obtain ⟨hl,hr⟩ := mem_Ico.mp hi
  rw [s.bin_start] at hl
  have hu : s.realY i < s.y (q+1) := lt_of_not_ge
    (fun he => (Nat.not_le_of_lt hr) ((s.bin_start _ _).mpr he))
  rw [← s.pair_exact ha hc]
  apply congrArg f
  apply le_antisymm
  · rw [h₂]
    exact s.pair_mono d ((s.posY q).le.trans hl) hu.le
  exact s.pair_mono d (s.posY q).le hl

theorem rank_bound {d n r : ℕ} (hy : s.y n ≤ (s.b:ℝ)^r)
    (hz : arc s.C (s.y n) ≤ (s.b:ℝ)^r) :
    s.indexSum d n ≤ 2*s.b^(r+d) := by
  have hn : ∀ x : ℝ, 0 ≤ x → x ≤ (s.b:ℝ)^r → tick (s.b^d) x ≤ s.b^(r+d) := by
    intro x hx h
    have he := Nat.floor_le (show 0 ≤ ((s.b^d:ℕ):ℝ)*x by positivity)
    apply Nat.cast_le (α:=ℝ) |>.mp
    apply he.trans
    rw [Nat.cast_pow,Nat.cast_pow,pow_add,mul_comm _ ((s.b:ℝ)^d)]
    gcongr
  rw [two_mul]
  have hp := s.posY n
  have hc := s.posC
  exact Nat.add_le_add (hn _ hp.le hy) (hn _ (by unfold arc;positivity) hz)
end RootMesh

end
end AuxNiceness.C3

/- MeshBridge -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace RootMesh
variable (s : RootMesh)
def aligns (g : HeadSample) := g.b=s.b ∧ g.P=s.P ∧ g.p=s.p ∧ g.C=s.C
def weights (z : ℕ × ℕ) := s.mass (s.P*z.1+z.2)
def testPair (D : Finset ℕ) (r d : ℕ) (z : ℕ × ℕ) :=
  pass D (paired s.b (r+d) z)
def integerRatio (N : ℕ) (D : Finset ℕ) (r d : ℕ) :=
  s.exactMass d (s.P*N) (s.testPair D r d) / fill s.b D.card (2*(r+d))
def rounding (N : ℕ) (D : Finset ℕ) (r d : ℕ) :=
  ((s.Z+2)*((s.indexSum d (s.P*N):ℝ)-s.indexSum d 0)+1)/fill s.b D.card (2*(r+d))

theorem y_block (i j : ℕ) :
    s.y (s.P*i+j) = (s.p:ℝ)+i+j/s.P := by
  have := s.hP
  rw [y,Nat.cast_add,Nat.cast_mul,add_div,mul_div_cancel_left₀ _ (by positivity),add_assoc]

theorem sample_eq {g : HeadSample} (h : s.aligns g) (D : Finset ℕ) (r d : ℕ) :
    s.sampleMass d (s.P*g.N) (s.testPair D r d) / fill s.b D.card (2*(r+d)) =
      g.leadingRatio D s.weights s.p r d := by
  obtain ⟨hb,hP,hp,hc⟩ := h
  unfold HeadSample.leadingRatio HeadSample.law HeadSample.samples sampleMass
  rw [real_blocks,sum_product,hb,hP]
  congr 1
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  simp only [weights,testPair,pairAt,y_block,HeadSample.digitsAt,HeadSample.coords,
    HeadSample.cell,hb,hP,hp,hc,Nat.cast_add]

theorem ratio_error {g : HeadSample} (h : s.aligns g) (D : Finset ℕ) (r d : ℕ)
    (ha : d ≤ s.a) (hc : d ≤ s.c) :
    |s.integerRatio g.N D r d - g.leadingRatio D s.weights s.p r d| ≤
      s.rounding g.N D r d := by
  rw [← s.sample_eq h,integerRatio,← sub_div,abs_div,
    abs_of_nonneg (fill_nonneg _ _ _)]
  exact div_le_div_of_nonneg_right (s.compare ha hc _ _ (fun _ => pass_bounds _ _))
    (fill_nonneg _ _ _)

theorem integer_step {g : HeadSample} (h : s.aligns g) (hg : g.Regular)
    (D : Finset ℕ) (hd : D ⊆ range s.b) (r : ℕ)
    (ha : g.k+g.t ≤ s.a) (hc : g.k+g.t ≤ s.c)
    (hs : s.b ≤ 10*(D.card-2*(r+g.k+g.t))) :
    |s.integerRatio g.N D r (g.k+g.t)-s.integerRatio g.N D r g.k| ≤
      s.rounding g.N D r (g.k+g.t) +
      20^(2*(r+g.k+g.t))*(s.Z*g.parentLoss*g.P*g.loss) + s.rounding g.N D r g.k := by
  have hw : ∀ i ∈ range g.N, Antitone (fun j => s.weights (i,j)) ∧
      (∀ j, 0 ≤ s.weights (i,j)) ∧ s.weights (i,0) ≤ s.Z := by
    intro i _
    exact ⟨fun _ _ he => s.mass_anti (Nat.add_le_add_left he _),
      fun j => (s.mass_bound _).1,(s.mass_bound _).2⟩
  have hb := h.1
  have he := g.prefix_survival hg (show D ⊆ range g.b by rwa [hb]) s.weights r s.p
    ((s.mass_bound 0).1.trans (s.mass_bound 0).2) hw (by rwa [hb])
  apply (abs_sub_le _ (g.leadingRatio D s.weights s.p r g.k) _).trans
  apply add_le_add
  · exact (abs_sub_le _ _ _).trans (add_le_add (s.ratio_error h D r _ ha hc) he)
  rw [abs_sub_comm]
  exact s.ratio_error h D r _ (by omega) (by omega)
end RootMesh

end
end AuxNiceness.C3

/- BudgetStrip -/
namespace AuxNiceness.C3
open Finset
noncomputable section
set_option maxRecDepth 4096 in

theorem strip_rate (S : Strip) {x y : ℕ} (hx : 1 ≤ x) (hy : 1 ≤ y)
    (hm : S.m=x^24) (hk : S.K=x^16) (ha : S.A=x^89*y)
    (hw : S.W=x^128*y) (hv : S.V=x^33) (hl : S.L=x^112*y) :
    S.lineBudget (x^8) (x^12) ≤ 12*(x:ℝ)^215*y^2 := by
  have hxr : (1:ℝ) ≤ x := by exact_mod_cast hx
  have hyr : (1:ℝ) ≤ y := by exact_mod_cast hy
  have hp : S.P=x^40 := by rw [Strip.P,hm,hk];ring
  have h₁ : S.blockLoss ≤ 6*(x:ℝ)^113*y := by
    rw [Strip.blockLoss,hp,hv,hm,ha,hl]
    push_cast
    have h : (x:ℝ)^73 ≤ (x:ℝ)^113*y :=
      (pow_le_pow_right₀ hxr (by decide : 73 ≤ 113)).trans (le_mul_of_one_le_right (by positivity) hyr)
    have h' := mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hxr (by decide : 112 ≤ 113))
      (Nat.cast_nonneg (α:=ℝ) y)
    linarith only [h,h']
  have h₂ : S.farCap (S.m*x^8) ≤ 6*(x:ℝ)^257*y^2 := by
    rw [Strip.farCap,hm,hw]
    push_cast
    apply le_trans (b:= (x:ℝ)^24*(x^128*(y:ℝ)*(x^24*(6*x^113*(y:ℝ)))/(x^24*x^8)))
    · gcongr
    exact le_of_eq (by field_simp)
  have h₃ : S.nearCap=(x:ℝ)^265*y^2 := by
    rw [Strip.nearCap,ha,hw,hm];push_cast;ring
  have h₄ : S.totalCap (x^8) ≤ 9*(x:ℝ)^289*y^2 := by
    rw [Strip.totalCap,hk,h₃]
    push_cast
    have h : 2*(x:ℝ)^8+1 ≤ 3*(x:ℝ)^8 := by linarith [one_le_pow₀ hxr (n:=8)]
    apply le_trans (b:=(x:ℝ)^16*(3*x^8*((x:ℝ)^265*y^2)+x^16*(6*x^257*(y:ℝ)^2)))
    · gcongr
    exact le_of_eq (by ring)
  have h₅ : ((S.K/x^12:ℕ):ℝ)+1 ≤ 2*(x:ℝ)^4 := by
    rw [hk,show x^16=x^4*x^12 by ring,Nat.mul_div_cancel _ (by positivity),Nat.cast_pow]
    linarith [one_le_pow₀ hxr (n:=4)]
  rw [Strip.lineBudget,ha,hw,hm,hp]
  push_cast
  rw [div_le_iff₀ (by positivity)]
  have hh : Real.sqrt ((x:ℝ)^89*y*(x^128*y)*((((S.K/x^12:ℕ):ℝ)+1)*S.totalCap (x^8))) ≤
      5*(x:ℝ)^255*y^2 := by
    rw [Real.sqrt_le_iff]
    refine ⟨by positivity,?_⟩
    apply le_trans (b:=(x:ℝ)^89*y*(x^128*y)*(2*x^4*(9*x^289*(y:ℝ)^2)))
    · gcongr
      unfold Strip.totalCap Strip.farCap Strip.blockLoss Strip.nearCap;positivity
    linarith only [show 0 ≤ (x:ℝ)^510*y^4 by positivity]
  have hh' := mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hxr (by decide : 253 ≤ 255))
    (sq_nonneg (y:ℝ))
  linarith only [hh,hh']

end
end AuxNiceness.C3

/- BudgetGraph -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
theorem nW : (g.N:ℝ) ≤ g.W := by
  rw [g.bw];exact_mod_cast (by have := g.high;omega : g.N ≤ g.b^(128*g.u+g.v))
theorem xone : (1:ℝ) ≤ g.x := by exact_mod_cast g.xp
theorem yone : (1:ℝ) ≤ g.Y := by exact_mod_cast g.yp
theorem bone : (1:ℝ) ≤ g.b := by exact_mod_cast (by have := g.hb;omega : 1 ≤ g.b)
theorem msq : g.M^2 = (g.W:ℝ) := Real.sq_sqrt (by positivity)
theorem mode_rate : modeCap g.C g.M (g.x^40) ≤ 135*(g.b:ℝ)^3*g.x^84*g.Y := by
  have hc := g.cp
  have hm := g.mp
  have hh : Real.sqrt (4*g.M*(g.x:ℝ)^40/g.C) ≤ 2*g.b*(g.x:ℝ)^84*g.Y := by
    rw [Real.sqrt_le_iff]
    refine ⟨by positivity,?_⟩
    have he : 1/g.C ≤ (g.b:ℝ)^2*g.M := by
      rw [div_le_iff₀ hc];linarith only [g.cm.1]
    rw [div_eq_mul_one_div]
    apply (mul_le_mul_of_nonneg_left he (by positivity)).trans
    rw [show 4*g.M*(g.x:ℝ)^40*((g.b:ℝ)^2*g.M) =
      4*g.M^2*g.x^40*g.b^2 by ring,g.msq,W]
    push_cast
    have h : (g.Y:ℝ) ≤ (g.Y:ℝ)^2 := by nlinarith [g.yone]
    linarith only [mul_le_mul_of_nonneg_left h
      (show 0 ≤ (g.x:ℝ)^168*g.b^2 by positivity)]
  have he : (g.x:ℝ)^40 ≤ g.b*(g.x:ℝ)^84*g.Y := by
    exact (pow_le_pow_right₀ g.xone (by decide : 40 ≤ 84)).trans
      ((le_mul_of_one_le_left (by positivity) g.bone).trans
        (le_mul_of_one_le_right (by positivity) g.yone))
  rw [modeCap,Nat.cast_pow]
  apply le_trans (b:=9*(g.b:ℝ)^2*(15*g.b*(g.x:ℝ)^84*g.Y))
  · apply mul_le_mul _ _ (by positivity) (by positivity)
    · linarith [g.cm.2,one_le_pow₀ g.bone (n:=2)]
    linarith only [he,hh]
  exact le_of_eq (by ring)

set_option maxRecDepth 4096 in
theorem graph_rate : graphLoss g.N g.W (g.x^40) g.C g.M ≤
    501*(g.b:ℝ)^3*g.x^124*g.Y := by
  have hw := g.wp
  have hm := g.mp
  have hc := g.cp
  have he : (g.N:ℝ)*(32*g.x^40/(g.W:ℝ)) ≤ 32*g.b^3*(g.x:ℝ)^84*g.Y := by
    apply (mul_le_mul_of_nonneg_right g.nW (by positivity)).trans
    rw [mul_div_cancel₀ _ (by positivity : (g.W:ℝ) ≠ 0)]
    rw [mul_assoc,mul_assoc]
    gcongr
    exact (pow_le_pow_right₀ g.xone (by decide : 40 ≤ 84)).trans
      ((le_mul_of_one_le_right (by positivity) g.yone).trans
        (le_mul_of_one_le_left (by positivity) (one_le_pow₀ g.bone)))
  have ht := g.mode_rate
  rw [graphLoss,Nat.cast_pow]
  apply le_trans (b:=3*(g.x:ℝ)^40*(167*g.b^3*(g.x:ℝ)^84*g.Y))
  · apply mul_le_mul _ _ (by unfold modeCap; positivity) (by positivity)
    · linarith [one_le_pow₀ g.xone (n:=40)]
    linarith only [ht,he]
  exact le_of_eq (by ring)
end Plan

end
end AuxNiceness.C3

/- BudgetDensity -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
theorem density_rate : densityCap g.W g.D g.M ≤ 3*g.x*(g.b:ℝ)^2 := by
  have hd := g.dp
  have hm := g.mp
  have hx := g.xp
  have hw := g.wp
  have h : 1/((g.W:ℝ)*g.D/(2*g.M)) ≤ 2*g.x*(g.b:ℝ)^2 := by
    rw [div_le_iff₀ (by positivity),← g.msq,D]
    field_simp
    linarith only [g.cm.1]
  rw [densityCap]
  have he : 1 ≤ (g.x:ℝ)*g.b^2 := one_le_mul_of_one_le_of_one_le g.xone (one_le_pow₀ g.bone)
  linarith only [he,h]

def grid := g.sample.strip (empty_subset _)
theorem line_rate : g.grid.lineBudget (g.x^8) (g.x^12) ≤ 12*(g.x:ℝ)^215*g.Y^2 := by
  apply strip_rate _ g.xp g.yp
  · change g.x^8*g.b^(16*g.u)=_
    rw [g.powers];ring
  · exact g.powers 16
  · rfl
  · exact g.width
  · rfl
  · change g.x^96*g.Y*g.b^(16*g.u)=_
    rw [g.powers];ring

theorem line_mass : densityCap g.W g.D g.M *
    (g.x^39*g.grid.lineBudget (g.x^8) (g.x^12))/g.W ≤
      36*g.b^2*(g.x:ℝ)^127*g.Y := by
  have hw := g.wp
  have hd := g.dp
  have hm := g.mp
  have ht := g.line_rate
  apply le_trans (b:=3*g.x*(g.b:ℝ)^2*(g.x^39*(12*(g.x:ℝ)^215*g.Y^2))/g.W)
  · apply div_le_div_of_nonneg_right _ (by positivity)
    apply mul_le_mul _ _ _ (by positivity)
    · exact g.density_rate
    · gcongr
    unfold Strip.lineBudget
    positivity
  rw [div_le_iff₀ (by positivity),W]
  push_cast
  exact le_of_eq (by ring)
end Plan

end
end AuxNiceness.C3

/- BudgetTotal -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
theorem noise_rate : g.grid.noiseLoss (g.x^90*g.Y) (g.x^40) (g.x^6) +
    8*((g.x^6:ℕ):ℝ)*(g.x^33:ℕ)/(g.grid.P:ℝ) ≤ 112/(g.x:ℝ) := by
  have hx := g.xp
  have hy := g.yp
  have hp : g.grid.P=g.x^40 := g.mesh
  have hw : g.grid.W=g.x^128*g.Y := g.width
  have hv : g.grid.V=g.x^33 := rfl
  rw [Strip.noiseLoss,hp,hw,hv]
  push_cast
  field_simp
  linarith [g.xone]

theorem loss_split : g.sample.loss =
    densityCap g.W g.D g.M * (g.x^39*g.grid.lineBudget (g.x^8) (g.x^12))/g.W +
    graphLoss g.N g.W (g.x^40) g.C g.M +
    g.N*(g.grid.noiseLoss (g.x^90*g.Y) (g.x^40) (g.x^6) +
      8*((g.x^6:ℕ):ℝ)*(g.x^33:ℕ)/(g.grid.P:ℝ)) := by
  rw [mul_add (g.N:ℝ),← add_assoc]
  unfold HeadSample.loss Strip.mixLoss
  have hw : (g.sample.strip (empty_subset _)).W = g.W := g.width
  rw [hw]
  rw [← Nat.cast_pow g.x 39]
  rfl

set_option maxRecDepth 4096 in
theorem loss_rate : g.sample.loss ≤ 650*g.b^3*(g.x:ℝ)^127*g.Y := by
  have hx := g.xp
  have h₁ := (mul_le_mul_of_nonneg_left g.noise_rate (Nat.cast_nonneg (α:=ℝ) g.N)).trans
    (mul_le_mul_of_nonneg_right g.nW (by positivity))
  have he : (g.W:ℝ)*(112/g.x) = 112*(g.x:ℝ)^127*g.Y := by
    rw [W];push_cast;field_simp
  rw [he] at h₁
  have h₂ : (g.b:ℝ)^2*g.x^127*g.Y ≤ (g.b:ℝ)^3*g.x^127*g.Y := by
    gcongr;exact g.bone;norm_num
  have h₃ : (g.b:ℝ)^3*g.x^124*g.Y ≤ (g.b:ℝ)^3*g.x^127*g.Y := by
    gcongr;exact g.xone;norm_num
  have h₄ := mul_le_mul_of_nonneg_right (one_le_pow₀ g.bone (n:=3))
    (show 0 ≤ (g.x:ℝ)^127*g.Y by positivity)
  rw [g.loss_split]
  linarith only [h₁,h₂,h₃,h₄,g.graph_rate,g.line_mass,show 0 ≤ (g.b:ℝ)^3*g.x^127*g.Y by positivity]

theorem parent_rate : g.sample.parentLoss ≤ 5*(g.b:ℝ)^2 := by
  have hp := g.hp
  have hc := g.cp
  have h₁ : 1 ≤ Real.sqrt g.p := by
    simpa using Real.sqrt_le_sqrt (show (1:ℝ) ≤ g.p by exact_mod_cast hp)
  have h₂ : 1 ≤ g.M := by simpa [M] using Real.sqrt_le_sqrt (show (1:ℝ) ≤ g.W by exact_mod_cast g.wp)
  have h₃ := (div_le_self hc.le h₁).trans ((le_mul_of_one_le_right hc.le h₂).trans g.cm.2)
  change 2+3*g.C/2*g.M+g.C/Real.sqrt g.p ≤ _
  linarith only [h₃,g.cm.2,one_le_pow₀ g.bone (n:=2)]
end Plan

end
end AuxNiceness.C3

/- BudgetRoot -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
def depth := 128*g.u+g.v
def matchRoot (s : RootMesh) := s.aligns g.sample ∧ s.p=g.p
theorem prefix_count {s : RootMesh} (h : g.matchRoot s) {d : ℕ} (hd : d ≤ 32*g.u) :
    (s.indexSum d (s.P*g.N):ℝ) ≤ 2*(g.b:ℝ)^2*g.W*g.x^32 := by
  have hb : g.b=s.b := h.1.1
  have hc : g.C=s.C := h.1.2.2.2
  have hp := s.hP
  have hy : s.y (s.P*g.N) ≤ g.W := by
    rw [RootMesh.y,h.2,Nat.cast_mul,mul_div_cancel_left₀ _ (by positivity),g.bw]
    exact_mod_cast g.high
  have ht : arc s.C (s.y (s.P*g.N)) ≤ (g.b:ℝ)^2*g.W := by
    apply (arc_mono s.posC (s.posY _).le hy).trans
    rw [arc,← hc,mul_right_comm]
    exact mul_le_mul_of_nonneg_right g.cm.2 (by positivity)
  have h₁ : (g.W:ℝ) ≤ (g.b:ℝ)^2*g.W :=
    le_mul_of_one_le_left (by positivity) (one_le_pow₀ g.bone)
  have h₂ : ∀ z : ℝ, 0 ≤ z → z ≤ (g.b:ℝ)^2*g.W →
      (tick (s.b^d) z:ℝ) ≤ (g.b:ℝ)^2*g.W*g.x^32 := by
    intro z hz hu
    apply (tick_bracket hz).1.trans
    rw [mul_comm _ ((g.x:ℝ)^32),← hb,← Nat.cast_pow g.x,← g.powers]
    gcongr
    have := g.hb;omega
  rw [RootMesh.indexSum,Nat.cast_add,mul_assoc,mul_assoc,two_mul]
  have he := h₂ _ (s.posY _).le (hy.trans h₁)
  have h₃ := h₂ _ (mul_nonneg (mul_nonneg s.posC.le (s.posY _).le) (Real.sqrt_nonneg _)) ht
  unfold RootMesh.pairAt
  dsimp only
  unfold arc
  linarith only [he,h₃]

def mainSize (s : RootMesh) := s.scale*g.M/s.step
theorem weight_size {s : RootMesh} (h : g.matchRoot s) :
    s.Z*s.P*g.W ≤ g.b*g.mainSize s := by
  have hp := s.hP
  have hs := s.hs
  have hq := g.hp
  have h₁ := s.posS
  have h₂ := g.mp
  rw [RootMesh.Z,h.2,mainSize,← g.msq]
  field_simp
  rw [mul_comm];exact g.sp
end Plan

end
end AuxNiceness.C3

/- BudgetLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)

theorem round_size {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s) {d : ℕ} (hd : d ≤ 32*g.u) :
    (s.Z+2)*((s.indexSum d (s.P*g.N):ℝ)-s.indexSum d 0)+1 ≤
      7*(g.b:ℝ)^3*g.mainSize s/g.x := by
  have hz := (s.mass_bound 0).1.trans (s.mass_bound 0).2
  have hx := g.xp
  have hb := g.bone
  have hw : 1 ≤ (g.W:ℝ) := by exact_mod_cast g.wp
  have h₀ : (s.P:ℝ)=(g.x:ℝ)^40 := by
    have e := h.1.2.1
    rw [← e,g.mesh,Nat.cast_pow]
  have ht := g.weight_size h
  rw [h₀] at ht
  have h₁ : s.Z*g.W*(g.x:ℝ)^33 ≤ g.b*g.mainSize s := by
    apply le_trans _ ht
    rw [mul_right_comm s.Z (g.W:ℝ)]
    gcongr
    exact g.xone
    norm_num
  have h₂ : (g.W:ℝ)*g.x^33 ≤ g.b*g.mainSize s :=
    fit.trans (le_mul_of_one_le_left (by unfold mainSize;have := g.mp;have := s.posS;positivity) hb)
  have h₃ : (g.x:ℝ) ≤ g.b*g.mainSize s :=
    (show (g.x:ℝ) ≤ (g.W:ℝ)*g.x^33 from
      (show (g.x:ℝ) ≤ (g.x:ℝ)^33 by simpa using (pow_le_pow_right₀ g.xone (by decide : 1 ≤ 33))).trans
      (le_mul_of_one_le_left (by positivity) hw)).trans h₂
  have h₄ : (g.x:ℝ) ≤ (g.b:ℝ)^2*(g.b*g.mainSize s) :=
    h₃.trans (le_mul_of_one_le_left ((Nat.cast_nonneg _).trans h₃) (one_le_pow₀ hb))
  have h₅ := (sub_le_self (s.indexSum d (s.P*g.N):ℝ)
    (Nat.cast_nonneg (α:=ℝ) (s.indexSum d 0))).trans (g.prefix_count h hd)
  apply (add_le_add (mul_le_mul_of_nonneg_left h₅ (by positivity : 0 ≤ s.Z+2)) le_rfl).trans
  rw [le_div_iff₀ (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left h₁ (sq_nonneg (g.b:ℝ)),
    mul_le_mul_of_nonneg_left h₂ (sq_nonneg (g.b:ℝ)),h₄]

theorem mix_size {s : RootMesh} (h : g.matchRoot s) :
    s.Z*g.sample.parentLoss*g.sample.P*g.sample.loss ≤
      3250*(g.b:ℝ)^6*g.mainSize s/g.x := by
  have hz := (s.mass_bound 0).1.trans (s.mass_bound 0).2
  have hx := g.xp
  have hp : 0 ≤ g.sample.parentLoss := by
    change 0 ≤ 2+3*g.C/2*g.M+g.C/Real.sqrt g.p
    have := g.cp;have := g.mp;positivity
  rw [h.1.2.1]
  apply (mul_le_mul_of_nonneg_left g.loss_rate (by positivity :
    0 ≤ s.Z*g.sample.parentLoss*s.P)).trans
  apply (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left g.parent_rate hz) (Nat.cast_nonneg (α:=ℝ) s.P))
    (by positivity)).trans
  rw [le_div_iff₀ (by positivity)]
  have ht := mul_le_mul_of_nonneg_left (g.weight_size h) (show 0 ≤ (g.b:ℝ)^5 by positivity)
  rw [W,Nat.cast_mul,Nat.cast_pow] at ht
  linarith only [ht]
end Plan

end
end AuxNiceness.C3

/- UniformPrefix -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
def full := g.depth+32*g.u
def keptDepth := g.depth+16*g.u

theorem cost_nonneg (s : RootMesh) : 0 ≤ g.mainSize s := by
  have := s.posS;have := g.mp;unfold mainSize;positivity

theorem round_rate {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s) {D : Finset ℕ}
    (hs : s.b ≤ 10*(D.card-2*g.full)) {d : ℕ} (hd : d ≤ 32*g.u) :
    s.rounding g.N D g.depth d ≤
      20^(2*g.full)*(7*(g.b:ℝ)^3*g.mainSize s/g.x) := by
  have hh : 2*(g.depth+d) ≤ 2*g.full := by unfold full;omega
  have hb := s.hb
  have hm := fill_floor (by omega : 0 < s.b)
    (show s.b ≤ 10*(D.card-2*(g.depth+d)) by omega)
  rw [div_pow,one_pow] at hm
  have hx := g.xp
  have hz := g.cost_nonneg s
  unfold RootMesh.rounding
  apply (div_le_div_of_nonneg_right (g.round_size h fit hd) (fill_nonneg _ _ _)).trans
  rw [div_le_iff₀ (lt_of_lt_of_le (by positivity) hm)]
  apply le_trans _ (mul_le_mul_of_nonneg_left hm (by positivity))
  rw [← mul_div_assoc,mul_one,le_div_iff₀ (by positivity),mul_comm _ (10^_)]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  exact (pow_le_pow_left₀ (by norm_num) (by norm_num : (10:ℝ) ≤ 20) _).trans (pow_le_pow_right₀ (by norm_num) hh)

theorem uniform_prefix_step {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s)
    (ha : 32*g.u ≤ s.a) (hc : 32*g.u ≤ s.c)
    {D : Finset ℕ} (hd : D ⊆ range s.b) (hs : s.b ≤ 10*(D.card-2*g.full)) :
    |s.integerRatio g.N D g.depth (32*g.u)-s.integerRatio g.N D g.depth (16*g.u)| ≤
      20^(2*g.full)*(3264*(g.b:ℝ)^6*g.mainSize s/g.x) := by
  have he : g.sample.k+g.sample.t=32*g.u := by change 16*g.u+16*g.u=_;omega
  have he' : g.depth+g.sample.k+g.sample.t=g.full := by rw [add_assoc,he];rfl
  have ht := s.integer_step h.1 g.regular D hd g.depth (by rwa [he]) (by rwa [he])
    (by rwa [he'])
  rw [he',he] at ht
  apply ht.trans
  apply (add_le_add (add_le_add (g.round_rate h fit hs le_rfl)
    (mul_le_mul_of_nonneg_left (g.mix_size h) (by positivity : (0:ℝ) ≤ 20^(2*g.full))))
    (g.round_rate h fit hs (by change 16*g.u ≤ _;omega))).trans
  have hh := mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
      (pow_le_pow_right₀ g.bone (by decide : 3 ≤ 6)) (g.cost_nonneg s))
      (Nat.cast_nonneg (α:=ℝ) g.x)) (show (0:ℝ) ≤ 20^(2*g.full) by positivity)
  simp only [div_eq_mul_inv] at hh ⊢
  linarith only [hh]
end Plan

end
end AuxNiceness.C3

/- Trim -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem trim_count {a l t b : ℕ} (ha : a ≤ l) (hl : l ≤ t) (ht : t ≤ b)
    (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    |(∑ i ∈ Ico a b, f i) - ∑ i ∈ Ico l t, f i| ≤
      ((l:ℝ)-a)+((b:ℝ)-t) := by
  have h : ∀ m n : ℕ, m ≤ n → |∑ i ∈ Ico m n, f i| ≤ (n:ℝ)-m := by
    intro m n hmn
    rw [sum_Ico_eq_sub f hmn]
    exact segment_gap f (fun i => by rw [abs_of_nonneg (hf i).1];exact (hf i).2) hmn
  rw [← sum_Ico_consecutive f (ha.trans hl) ht,← sum_Ico_consecutive f ha hl,
    add_right_comm,add_sub_cancel_right]
  exact (abs_add_le _ _).trans (add_le_add (h _ _ ha) (h _ _ ht))

namespace RootMesh
variable (s : RootMesh)
def window (N l t : ℕ) :=
  s.J 0 ≤ l ∧ l ≤ s.J s.P ∧ s.J (s.P*N) ≤ t+(s.J (s.P*N)-s.J (s.P*(N-1))) ∧
  t ≤ s.J (s.P*N)

theorem cell_width (q : ℕ) :
    (s.J (q+s.P):ℝ)-s.J q ≤ s.P*s.Z+1 := by
  have he := sum_le_card_nsmul (range s.P) (fun j => s.mass (q+j)) s.Z
    (fun j _ => (s.mass_bound _).2)
  rw [card_range,nsmul_eq_mul] at he
  have ht : (∑ j ∈ range s.P, s.mass (q+j))=s.T (q+s.P)-s.T q := by
    simp only [mass,add_assoc]
    rw [sum_range_sub (fun j => s.T (q+j)),add_zero]
  rw [ht] at he
  linarith [(s.ceil_error (q+s.P)).2,(s.ceil_error q).1]

theorem window_error {N l t : ℕ} (hn : 0 < N) (hl : l ≤ t) (hw : s.window N l t)
    (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) :
    |(∑ i ∈ Ico (s.J 0) (s.J (s.P*N)), f i) - ∑ i ∈ Ico l t, f i| ≤
      2*(s.P*s.Z+1) := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hw
  have ha := s.cell_width 0
  have hb := s.cell_width (s.P*(N-1))
  rw [zero_add] at ha
  rw [← Nat.mul_succ, show (N-1).succ=N by omega] at hb
  have hm := s.monoJ (Nat.mul_le_mul_left s.P (Nat.sub_le N 1))
  have h₅ : (s.J (s.P*(N-1)):ℝ) ≤ t := by exact_mod_cast (by omega : s.J (s.P*(N-1)) ≤ t)
  apply (trim_count h₁ hl h₄ f hf).trans
  linarith [Nat.cast_le (α:=ℝ) |>.mpr h₂]
end RootMesh

end
end AuxNiceness.C3

/- Endpoints -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace RootMesh
variable (s : RootMesh)
theorem step_tick (j i : ℕ) :
    s.J (s.P*j) ≤ i ↔ s.p+j ≤ s.point i ^2/s.b^s.a := by
  have hb := s.hb
  have hp := s.hP
  rw [s.bin_start,y,Nat.cast_mul,mul_div_cancel_left₀ _ (by positivity),realY,
    le_div_iff₀ (by positivity),Nat.le_div_iff_mul_le (by positivity)]
  norm_cast

theorem cover_window {m n N : ℕ} (hm : s.point m ^2/s.b^s.a=s.p)
    (hn : s.point n ^2/s.b^s.a=s.p+N) : s.window (N+1) m (n+1) := by
  have h₀ := s.step_tick 0 m
  have h₁ := s.step_tick 1 m
  have h₂ := s.step_tick N n
  have h₃ := s.step_tick (N+1) n
  simp only [mul_zero,add_zero,hm] at h₀
  simp only [mul_one,hm] at h₁
  rw [hn] at h₂ h₃
  unfold window
  rw [Nat.add_sub_cancel]
  exact ⟨h₀.mpr le_rfl,by omega,by omega,by omega⟩
end RootMesh

def rootPrefix (b s₂ s₃ step off d i : ℕ) :=
  let n := off+step*i
  paired b d (n^2/b^(s₂-d),n^3/b^(s₃-d))
def prefixRatio (b s₂ s₃ step off l t : ℕ) (D : Finset ℕ) (d : ℕ) :=
  (∑ i ∈ Ico l t, pass D (rootPrefix b s₂ s₃ step off d i)) / fill b D.card (2*d)

namespace RootMesh
variable (s : RootMesh)
theorem edge_round {N l t : ℕ} (hn : 0 < N) (hl : l ≤ t) (hw : s.window N l t)
    (D : Finset ℕ) (r d : ℕ) :
    |s.integerRatio N D r d -
      prefixRatio s.b (s.a+r) (s.c+r) s.step s.off l t D (r+d)| ≤
      2*(s.P*s.Z+1)/fill s.b D.card (2*(r+d)) := by
  have hi : ∀ i, rootPrefix s.b (s.a+r) (s.c+r) s.step s.off (r+d) i =
      paired s.b (r+d) (s.rootsAt d i) := by
    intro i
    simp only [rootPrefix,rootsAt,point,show s.a+r-(r+d)=s.a-d by omega,
      show s.c+r-(r+d)=s.c-d by omega]
  simp only [integerRatio,exactMass,prefixRatio,hi]
  rw [← sub_div,abs_div,abs_of_nonneg (fill_nonneg _ _ _)]
  apply div_le_div_of_nonneg_right _ (fill_nonneg _ _ _)
  exact s.window_error hn hl hw (fun i => s.testPair D r d (s.rootsAt d i)) (fun _ => pass_bounds _ _)
end RootMesh

end
end AuxNiceness.C3

/- TrimmedStep -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace Plan
variable (g : Plan)
theorem edge_size {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s) :
    2*(s.P*s.Z+1) ≤ 4*(g.b:ℝ)^6*g.mainSize s/g.x := by
  have hx := g.xp
  have hz := (s.mass_bound 0).1.trans (s.mass_bound 0).2
  have hw : (g.x:ℝ) ≤ g.W := by
    unfold W
    exact_mod_cast (show g.x ≤ g.x^128*g.Y from
      (by simpa using Nat.pow_le_pow_right hx (by decide : 1 ≤ 128) : g.x ≤ g.x^128).trans
        (Nat.le_mul_of_pos_right _ g.yp))
  have h₁ : (g.x:ℝ) ≤ g.mainSize s :=
    (hw.trans (le_mul_of_one_le_right (by positivity) (one_le_pow₀ g.xone))).trans fit
  have h₂ := mul_le_mul_of_nonneg_right (pow_le_pow_right₀ g.bone (by decide : 1 ≤ 6))
    (g.cost_nonneg s)
  rw [pow_one] at h₂
  have h₃ := le_mul_of_one_le_left (g.cost_nonneg s) (one_le_pow₀ g.bone (n:=6))
  rw [le_div_iff₀ (by positivity)]
  linarith only [h₁,h₂,h₃,g.weight_size h,mul_le_mul_of_nonneg_left hw
    (by positivity : 0 ≤ s.Z*s.P)]

theorem trimmed_step {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s)
    (ha : 32*g.u ≤ s.a) (hc : 32*g.u ≤ s.c)
    {D : Finset ℕ} (hd : D ⊆ range s.b) (hs : s.b ≤ 10*(D.card-2*g.full))
    {l t : ℕ} (hn : 0 < g.N) (hl : l ≤ t) (hw : s.window g.N l t) :
    let F := prefixRatio s.b (s.a+g.depth) (s.c+g.depth) s.step s.off l t D
    |F g.full-F g.keptDepth| ≤
      20^(2*g.full)*(3272*(g.b:ℝ)^6*g.mainSize s/g.x) := by
  have he : ∀ d ≤ 32*g.u, |s.integerRatio g.N D g.depth d -
      prefixRatio s.b (s.a+g.depth) (s.c+g.depth) s.step s.off l t D (g.depth+d)| ≤
        20^(2*g.full)*(4*(g.b:ℝ)^6*g.mainSize s/g.x) := by
    intro d hd'
    have hh : 2*(g.depth+d) ≤ 2*g.full := by unfold full;omega
    have hb := s.hb
    have hm := fill_floor (by omega : 0 < s.b)
      (show s.b ≤ 10*(D.card-2*(g.depth+d)) by omega)
    rw [div_pow,one_pow] at hm
    have hz := g.cost_nonneg s
    apply (s.edge_round hn hl hw D g.depth d).trans
    apply (div_le_div_of_nonneg_right (g.edge_size h fit) (fill_nonneg _ _ _)).trans
    rw [div_le_iff₀ (lt_of_lt_of_le (by positivity) hm)]
    apply le_trans _ (mul_le_mul_of_nonneg_left hm (by positivity))
    rw [← mul_div_assoc,mul_one,le_div_iff₀ (by positivity),mul_comm _ (10^_)]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    exact (pow_le_pow_left₀ (by norm_num) (by norm_num : (10:ℝ) ≤ 20) _).trans
      (pow_le_pow_right₀ (by norm_num) hh)
  have he₁ := he _ le_rfl
  rw [abs_sub_comm] at he₁
  apply (abs_sub_le _ _ _).trans
  apply (add_le_add he₁ ((abs_sub_le _ _ _).trans (add_le_add
    (g.uniform_prefix_step h fit ha hc hd hs) (he (16*g.u) (by omega))))).trans
  exact le_of_eq (by ring)
end Plan

end
end AuxNiceness.C3

/- BandLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

structure LegalBand where
  b : ℕ
  L : ℕ
  s₂ : ℕ
  s₃ : ℕ
  step : ℕ
  off : ℕ
  l : ℕ
  n : ℕ
  hb : 2 ≤ b
  hs : 0 < step
  hs' : step ≤ b
  ho : off < step
  hl : l ≤ n
  h₂ : s₂ ≤ 2*L
  h₂' : 2*L ≤ s₂+1
  h₃ : s₃ ≤ 3*L
  h₃' : 3*L ≤ s₃+2
  first : b^(s₂-1) ≤ (off+step*l)^2
  last : (off+step*n)^2 < b^s₂

namespace LegalBand
variable (B : LegalBand)
def law := prefixRatio B.b B.s₂ B.s₃ B.step B.off B.l (B.n+1)
def volume := (B.b:ℝ)^B.L/B.step

theorem size_link {g : Plan} {s : RootMesh} (hb : B.b=g.b) (hb' : B.b=s.b)
    (hs : s.step=B.step) (ha : s.a+g.depth=B.s₂) :
    B.volume/B.b ≤ g.mainSize s ∧ g.mainSize s ≤ B.volume := by
  have hp := B.hb
  have ht := B.hs
  have he : g.mainSize s = Real.sqrt ((B.b:ℝ)^B.s₂)/B.step := by
    rw [Plan.mainSize,RootMesh.scale,Plan.M,g.bw,Nat.cast_pow,hs,← hb,← hb',
      ← Real.sqrt_mul (by positivity),← pow_add]
    exact congrArg (fun i : ℕ => Real.sqrt ((B.b:ℝ)^i)/B.step) ha
  rw [he,volume]
  have h₁ : Real.sqrt ((B.b:ℝ)^B.s₂) ≤ (B.b:ℝ)^B.L := by
    rw [Real.sqrt_le_iff,← pow_mul,mul_comm B.L]
    exact ⟨by positivity,pow_le_pow_right₀ (by exact_mod_cast (by omega : 1 ≤ B.b)) B.h₂⟩
  have h₂ : (B.b:ℝ)^B.L ≤ Real.sqrt ((B.b:ℝ)^B.s₂)*B.b := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,Real.sq_sqrt (by positivity),← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by exact_mod_cast (by omega : 1 ≤ B.b)) (by have := B.h₂';omega)
  constructor
  · rw [div_right_comm];exact div_le_div_of_nonneg_right ((div_le_iff₀ (by positivity)).mpr h₂) (by positivity)
  exact div_le_div_of_nonneg_right h₁ (by positivity)

theorem size_fit {g : Plan} {s : RootMesh} (hb : B.b=g.b) (hb' : B.b=s.b)
    (hs : s.step=B.step) (ha : s.a+g.depth=B.s₂) (hr : g.full+g.u+2 ≤ B.L) :
    (g.W:ℝ)*g.x^33 ≤ g.mainSize s := by
  apply le_trans _ (B.size_link hb hb' hs ha).1
  have hp := B.hb
  have ht := B.hs
  rw [volume,le_div_iff₀ (by positivity),le_div_iff₀ (by positivity)]
  apply (mul_le_mul_of_nonneg_left
    (show (B.step:ℝ) ≤ B.b by exact_mod_cast B.hs') (by positivity)).trans
  rw [g.bw,Plan.x,← hb,Nat.cast_pow,Nat.cast_pow,← pow_mul,← pow_add,← pow_succ,← pow_succ]
  apply pow_le_pow_right₀ (by exact_mod_cast (by omega : 1 ≤ B.b))
  unfold Plan.full Plan.depth at hr
  omega
end LegalBand

end
end AuxNiceness.C3

/- BandStep -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)

theorem band_step {d u : ℕ} (hu : 0 < u) (hx : 16*B.b^4 ≤ B.b^u)
    (hd : 160*u ≤ d) (hL : d+u+2 ≤ B.L)
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hs : B.b ≤ 10*(D.card-2*d)) :
    |B.law D d-B.law D (d-16*u)| ≤
      20^(2*d)*(3272*(B.b:ℝ)^6*B.volume/B.b^u) := by
  let v := d-160*u
  let r := 128*u+v
  let a := B.s₂-r
  let c := B.s₃-r
  have h₂ := B.h₂'
  have h₃ := B.h₃'
  have hr : r+32*u=d := by unfold r v;omega
  have hr' : 0 < r := by omega
  have ha : a+r=B.s₂ := by unfold a;omega
  have hc : c+r=B.s₃ := by unfold c;omega
  let x := B.off+B.step*B.l
  let y := B.off+B.step*B.n
  have hxy : x^2 ≤ y^2 := Nat.pow_le_pow_left
    (Nat.add_le_add_left (Nat.mul_le_mul_left B.step B.hl) _) _
  have he : B.b^(a+r-1) ≤ x^2 := by rw [ha];exact B.first
  have he' : y^2 < B.b^(a+r) := by rw [ha];exact B.last
  let p := x^2/B.b^a
  let q := y^2/B.b^a
  have hpq : p ≤ q := Nat.div_le_div_right hxy
  let N := q-p
  have hN : p+N=q := by unfold N;omega
  obtain ⟨hp,hlo,_⟩ := inside_band B.hb hr' he (hxy.trans_lt he')
  have hhi : p+(N+1) ≤ B.b^r := by
    rw [← add_assoc,hN]
    exact (inside_band B.hb hr' (he.trans hxy) he').2.2
  let g := bandPlan (L:=B.L) (a:=a) (c:=c) (p:=p) (u:=u) (v:=v) (N:=N+1)
    B.hb hu hx hp hlo hhi (show a+r ≤ 2*B.L by rw [ha];exact B.h₂)
    (show 2*B.L ≤ a+r+1 by omega) (show c+r ≤ 3*B.L by rw [hc];exact B.h₃)
    (show 3*B.L ≤ c+r+2 by omega)
  let s : RootMesh := ⟨B.b,a,c,p,g.sample.P,B.step,B.off,B.hb,hp,
    by rw [g.mesh];exact pow_pos g.xp _,B.hs,B.ho⟩
  have hmatch : g.matchRoot s := ⟨⟨rfl,rfl,rfl,rfl⟩,rfl⟩
  have hw : s.window g.N B.l (B.n+1) := s.cover_window (N:=N) rfl hN.symm
  have hfull : g.full=d := hr
  have hkeep : g.keptDepth=d-16*u := by change r+16*u=_;omega
  have hfit := B.size_fit (g:=g) (s:=s) rfl rfl rfl ha (by rw [hfull];exact hL)
  have ht := g.trimmed_step hmatch hfit (show 32*u ≤ a by omega) (show 32*u ≤ c by omega)
    hD (by rw [hfull];exact hs) (Nat.succ_pos N) (Nat.le_succ_of_le B.hl) hw
  dsimp only at ht
  rw [hfull,hkeep,show s.a+g.depth=B.s₂ from ha,show s.c+g.depth=B.s₃ from hc] at ht
  apply ht.trans
  change 20^(2*d)*(3272*(B.b:ℝ)^6*g.mainSize s/((B.b^u:ℕ):ℝ)) ≤ _
  rw [Nat.cast_pow]
  gcongr
  exact (B.size_link (g:=g) (s:=s) rfl rfl rfl ha).2
end LegalBand

end
end AuxNiceness.C3

/- HeadDrop -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def dropScale (L d : ℕ) := min (d/160) (L-d-2)

theorem drop_bounds {s L d A : ℕ} (hs : 8192 ≤ s) (hd : 320*(A+10) ≤ d)
    (hl : d+2*(A+10)+2 ≤ L) (hg : 24*d ≤ s*(L-d-2)) :
    let u := dropScale L d
    2*(A+10) ≤ u ∧ 160*u ≤ d ∧ d+u+2 ≤ L ∧
    12+10*d+s*(A+7) ≤ s*u := by
  let u := dropScale L d
  have h₁ : 2*(A+10) ≤ u := by unfold u dropScale;omega
  have h₂ : 24*d ≤ s*u := by
    unfold u dropScale
    rcases le_total (d/160) (L-d-2) with h|h
    · rw [min_eq_left h]
      have := Nat.mul_le_mul_right (d/160) hs
      omega
    rw [min_eq_right h];exact hg
  have h₃ := Nat.mul_le_mul_left s h₁
  have he : 2*(s*(A+7)) ≤ s*u := by
    apply le_trans _ h₃
    nlinarith
  exact ⟨h₁,by unfold dropScale;omega,by unfold dropScale;omega,by unfold u at *;omega⟩

theorem absorb_head {s u d A : ℕ} (hs : 12+10*d+s*(A+7) ≤ s*u) :
    20^(2*d)*(3272*((2:ℕ)^s)^6)*((2:ℕ)^s)^(A+1) ≤ ((2:ℕ)^s)^u := by
  apply le_trans (b:=(2^5)^(2*d)*(2^12*(2^s)^6)*(2^s)^(A+1))
  · exact Nat.mul_le_mul_right _ (Nat.mul_le_mul
      (Nat.pow_le_pow_left (by decide) _) (Nat.mul_le_mul_right _ (by decide)))
  simp only [← pow_mul,← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  linarith

namespace LegalBand
variable (B : LegalBand)

theorem one_drop {s d A : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hd : 320*(A+10) ≤ d) (hl : d+2*(A+10)+2 ≤ B.L)
    (hg : 24*d ≤ s*(B.L-d-2))
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hn : B.b ≤ 10*(D.card-2*d)) :
    |B.law D d-B.law D (d-16*dropScale B.L d)| ≤ B.volume/(B.b:ℝ)^(A+1) := by
  obtain ⟨hu,hd',hl',hc⟩ := drop_bounds hs hd hl hg
  let u := dropScale B.L d
  have hb := B.hb
  have hx : 16*B.b^4 ≤ B.b^u := by
    apply (Nat.mul_le_mul_right _ (show 16 ≤ B.b^4 from
      le_trans (by decide : 16 ≤ 2^4) (Nat.pow_le_pow_left hb 4))).trans
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by omega) (by unfold u;omega)
  apply (B.band_step (by unfold u;omega : 0 < u) hx hd' hl' hD hn).trans
  have h₁ : (20:ℝ)^(2*d)*(3272*(B.b:ℝ)^6)*B.b^(A+1) ≤ (B.b:ℝ)^u := by
    rw [he];exact_mod_cast absorb_head hc
  have hv : 0 ≤ B.volume := by unfold volume;positivity
  rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [mul_le_mul_of_nonneg_right h₁ hv]
end LegalBand

end
end AuxNiceness.C3

/- HeadDescent -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
theorem bounded_drop {s d A T : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hT : 320*(A+10) ≤ T) (hd : 9*T ≤ 10*d)
    (hl : d+2*(A+10)+2 ≤ B.L) (hg : 24*d ≤ s*(B.L-d-2))
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hn : B.b ≤ 10*(D.card-2*d)) :
    ∃ i, 9*T ≤ 10*i ∧ i ≤ T ∧ i ≤ d ∧
      |B.law D d-B.law D i| ≤ (d:ℝ)*(B.volume/(B.b:ℝ)^(A+1)) := by
  have hv : 0 ≤ B.volume/(B.b:ℝ)^(A+1) := by unfold volume;positivity
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    by_cases ht : d ≤ T
    · exact ⟨d,hd,ht,le_rfl,by rw [sub_self,abs_zero];positivity⟩
    let u := dropScale B.L d
    let p := d-16*u
    have h₁ : 0 < u ∧ 160*u ≤ d := by unfold u dropScale;omega
    have h₂ : p < d := by unfold p;omega
    have hp : 9*T ≤ 10*p := by unfold p;omega
    have h₃ : 24*p ≤ s*(B.L-p-2) :=
      (show 24*p ≤ 24*d by omega).trans (hg.trans (Nat.mul_le_mul_left _ (by omega)))
    obtain ⟨i,hi,hi',hi'',h⟩ := ih p h₂ hp (by omega) h₃ (by omega)
    refine ⟨i,hi,hi',by omega,(abs_sub_le _ (B.law D p) _).trans ?_⟩
    apply (add_le_add (B.one_drop he hs (by omega) hl hg hD hn) h).trans
    rw [← one_add_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show 1+p ≤ d by omega)) hv

theorem leading_transfer {s d A T : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hT : 320*(A+10) ≤ T) (hd : T ≤ d)
    (hl : d+2*(A+10)+2 ≤ B.L) (hg : 24*d ≤ s*(B.L-d-2))
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hn : B.b ≤ 10*(D.card-2*d)) :
    ∃ i, 9*T ≤ 10*i ∧ i ≤ T ∧
      |B.law D d-B.law D i| ≤ B.volume/(B.b:ℝ)^A := by
  obtain ⟨i,hi,hi',_,h⟩ := B.bounded_drop he hs hT (by omega) hl hg hD hn
  refine ⟨i,hi,hi',h.trans ?_⟩
  have hb := B.hb
  have h₁ := (card_le_card hD).trans (card_range _).le
  have h₂ : (d:ℝ) ≤ B.b := by exact_mod_cast (by omega : d ≤ B.b)
  have hv : 0 ≤ B.volume := by unfold volume;positivity
  apply (mul_le_mul_of_nonneg_right h₂ (by positivity)).trans
  rw [pow_succ]
  exact le_of_eq (by field_simp)
end LegalBand

end
end AuxNiceness.C3

/- SkipDigits -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def clipped (b t e f : ℕ) (x : ℕ × ℕ) :=
  (lowDigits b x.1 t).drop e ++ (lowDigits b x.2 t).drop f

theorem clip_len (b t e f : ℕ) (x : ℕ × ℕ) :
    (clipped b t e f x).length = (t-e)+(t-f) := by simp [clipped,lowDigits]

theorem clip_eq (b x : ℕ) {t e : ℕ} (he : e ≤ t) :
    (lowDigits b x t).drop e = lowDigits b (x/b^e) (t-e) := by
  have h := low_cat b x e (t-e)
  rw [Nat.add_sub_of_le he] at h
  rw [h,show e = (lowDigits b x e).length by simp [lowDigits]]
  simp [lowDigits]

theorem skip_words {b : ℕ} (hb : 0 < b) {t e : ℕ} (he : e ≤ t) (F : List ℕ → ℕ) :
    (∑ x ∈ range (b^t), F ((lowDigits b x t).drop e)) =
      b^e * wordSum b (t-e) F := by
  conv => lhs; arg 1; arg 1; rw [← Nat.add_sub_of_le he,pow_add]
  rw [range_blocks,← digit_enumerate hb, mul_sum]
  apply sum_congr rfl
  intro i _
  conv => rhs; rw [← smul_eq_mul,← card_range (b^e),← sum_const]
  apply sum_congr rfl
  intro j hj
  rw [clip_eq _ _ he,add_comm,Nat.add_mul_div_left _ _ (by positivity),
    Nat.div_eq_of_lt (mem_range.mp hj),zero_add]

theorem clip_average {b : ℕ} (hb : 0 < b) (D : Finset ℕ) (hd : D ⊆ range b)
    (v : List ℕ) {t e f : ℕ} (he : e ≤ t) (hf : f ≤ t) :
    (∑ x ∈ lattice (b^t), pass D (v++clipped b t e f x)) =
      ((b^t:ℕ):ℝ)^2*(fill b (D.card-v.length) ((t-e)+(t-f))*pass D v) := by
  let F := fun w => test D (v++w)
  have ht : (∑ x ∈ lattice (b^t), test D (v++clipped b t e f x)) =
      b^f*(b^e*(((D.card-v.length).descFactorial ((t-e)+(t-f)))*test D v)) := by
    rw [lattice,sum_product]
    have h : ∀ i, (∑ j ∈ range (b^t), test D (v++clipped b t e f (i,j))) =
        b^f*wordSum b (t-f) (fun w => F ((lowDigits b i t).drop e++w)) :=
      fun i => skip_words hb hf (fun w => F ((lowDigits b i t).drop e++w))
    simp only [h,← mul_sum]
    rw [skip_words hb he (fun x => wordSum b (t-f) (fun w => F (x++w))),
      word_join,append_count D hd]
  unfold pass fill
  rw [← Nat.cast_sum,ht]
  push_cast
  rw [← pow_mul,show t*2=f+e+((t-e)+(t-f)) by omega,pow_add (b:ℝ) (f+e),pow_add (b:ℝ) f]
  field_simp

end
end AuxNiceness.C3

/- ClipGrid -/
namespace AuxNiceness.C3
open Finset
noncomputable section
def clipFluct (b k t e f : ℕ) (D : Finset ℕ) (x y : ℕ) :=
  let v := paired b k (highPart (b^t) (x,y))
  let w := clipped b t e f (x,y)
  pass D (v++w) - fill b (D.card-v.length) ((t-e)+(t-f))*pass D v

theorem clip_unit {b : ℕ} (hb : 0 < b) (k t e f : ℕ) {D : Finset ℕ} (hd : D ⊆ range b)
    (x y : ℕ) : |clipFluct b k t e f D x y| ≤ 1 := by
  let v := paired b k (highPart (b^t) (x,y))
  let w := clipped b t e f (x,y)
  have h₁ := pass_bounds D (v++w)
  have h₂ := pass_bounds D v
  have h₃ := fill_nonneg b (D.card-v.length) ((t-e)+(t-f))
  have hc : D.card ≤ b := (card_le_card hd).trans (le_of_eq (card_range b))
  have h₄ := fill_le_one ((t-e)+(t-f)) hb ((Nat.sub_le D.card v.length).trans hc)
  change |pass D (v++w) - fill b (D.card-v.length) ((t-e)+(t-f))*pass D v| ≤ 1
  rw [abs_le]
  constructor <;> nlinarith

theorem clip_period {b : ℕ} (hb : 0 < b) (k t e f : ℕ) (D : Finset ℕ) (x y : ℕ) :
    clipFluct b k t e f D x (y%(b^t*b^k)) = clipFluct b k t e f D x y := by
  have h : lowDigits b (y%(b^t*b^k)) t = lowDigits b y t := by
    rw [← pow_add]
    exact low_shorten hb (by omega) _
  simp only [clipFluct,clipped,paired,highPart,Nat.mod_mul_right_div_self,low_reduce hb,h]

theorem clip_center {b : ℕ} (hb : 0 < b) (k t e f : ℕ) (he₀ : e ≤ t) (hf₀ : f ≤ t) {D : Finset ℕ} (hd : D ⊆ range b)
    (x y : ℕ) :
    (∑ i ∈ range (b^t), ∑ j ∈ range (b^t), clipFluct b k t e f D (b^t*x+i) (b^t*y+j)) = 0 := by
  let v := paired b k (x,y)
  let g := fun z => pass D (v++clipped b t e f z)-fill b (D.card-v.length) ((t-e)+(t-f))*pass D v
  have he : ∀ a i, i < b^t → (b^t*a+i)/b^t = a ∧
      lowDigits b (b^t*a+i) t = lowDigits b i t := by
    intro a i hi
    rw [add_comm,Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt hi,zero_add]
    rw [← low_reduce hb (i+b^t*a),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi]
    exact ⟨rfl,rfl⟩
  have hg : ∑ z ∈ lattice (b^t), g z = 0 := by
    unfold g
    rw [sum_sub_distrib,clip_average hb D hd v he₀ hf₀,sum_const,nsmul_eq_mul,
      lattice,card_product,card_range,Nat.cast_mul,sq,sub_self]
  rw [← hg,lattice,sum_product]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  obtain ⟨h₁,h₂⟩ := he x i (mem_range.mp hi)
  obtain ⟨h₃,h₄⟩ := he y j (mem_range.mp hj)
  simp only [clipFluct,highPart,h₁,h₃,g,v,paired,clipped,h₂,h₄]

def clipStrip {b : ℕ} (hb : 0 < b) (k t e f : ℕ) (he₀ : e ≤ t) (hf₀ : f ≤ t) {D : Finset ℕ} (hd : D ⊆ range b)
    {X F : ℕ} (hx : 0 < X) (hf : 0 < F) (A V : ℕ)
    (hv : A*(X*b^t*b^k) ≤ V*F) : Strip where
  m := X*b^t
  K := b^k
  A := A
  W := F*(b^t*b^k)
  F := F
  G := fun i y => clipFluct b k t e f D (i/X) (y/F)
  hf := hf
  hw := by positivity
  bound := fun _ _ => clip_unit hb k t e f hd _ _
  periodic := by intros;rw [Nat.mod_mul_right_div_self,clip_period hb]
  fine := by intros;congr 1
  V := V
  hv := hv
  L := F*b^t
  hl := by positivity
  centered := by
    intro a _ q
    simp only [repeat_cell hf _ q (clipFluct b k t e f D _),← mul_sum]
    rw [repeat_cell hx (b^t) a (fun z => ∑ i ∈ range (b^t), clipFluct b k t e f D z (b^t*q+i)),
      clip_center hb k t e f he₀ hf₀ hd,mul_zero,mul_zero]


end
end AuxNiceness.C3

/- ClipLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace HeadSample
variable (s : HeadSample)
def clipFree (e f i j : ℕ) := clipped s.b s.t e f (s.point i j)
def clipExtend (e f : ℕ) (u : ℕ × ℕ → List ℕ) (z : ℕ × ℕ) :=
  s.retain u z ++ s.clipFree e f z.1 z.2
theorem clip_mix {e f : ℕ} (he₀ : e ≤ s.t) (hf₀ : f ≤ s.t) (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ → ℕ → ℝ) {Z : ℝ}
    (hw : ∀ i ∈ range s.N, variationBudget (w i) s.P ≤ Z) (hz : 0 ≤ Z) :
    |∑ i ∈ range s.N, ∑ j ∈ range s.P,
      w i j * clipFluct s.b s.k s.t e f D (s.point i j).1 (s.point i j).2| ≤
      Z*(s.P:ℝ)*s.loss := by
  have hm : 0 < (clipStrip s.hb s.k s.t e f he₀ hf₀ hd s.hx s.hf s.A s.V s.hv).m := Nat.mul_pos s.hx (pow_pos s.hb _)
  apply (clipStrip s.hb s.k s.t e f he₀ hf₀ hd s.hx s.hf s.A s.V s.hv).weighted_path s.C s.p w hw hz
  intro q hq
  exact (clipStrip s.hb s.k s.t e f he₀ hf₀ hd s.hx s.hf s.A s.V s.hv).leading_curve_mixing h.hp h.hc h.hd h.hh h.hh' h.hb h.hm h.hdm
    h.hu h.hw h.hr h.hj h.hs hm h.hr' h.ht h.h h.he h.hv (fun _ => 0) q
    (fun i hi => ⟨Nat.zero_le _,hq i hi⟩)

theorem clip_step {e f : ℕ} (he₀ : e ≤ s.t) (hf₀ : f ≤ s.t) (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ × ℕ → ℝ) (u : ℕ × ℕ → List ℕ) {m : ℕ}
    (hm : ∀ z ∈ s.samples, (u z).length=m) {Z : ℝ} (hz : 0 ≤ Z)
    (hw : ∀ A ∈ D.powerset, ∀ i ∈ range s.N,
      variationBudget (fun j => w (i,j)*pass A (u (i,j))) s.P ≤ Z)
    (hs : s.b ≤ 10*(D.card-(m+2*s.k+((s.t-e)+(s.t-f))))) :
    |s.law D w (s.clipExtend e f u) (m+2*s.k+((s.t-e)+(s.t-f))) -
      s.law D w (s.retain u) (m+2*s.k)| ≤
        20^(m+2*s.k+((s.t-e)+(s.t-f)))*(Z*s.P*s.loss) := by
  have h₁ : ∀ z ∈ s.samples, (u z ++ s.kept z.1 z.2).length=m+2*s.k := by
    intro z hz'
    rw [List.length_append,hm _ hz',kept,pair_len]
  have h₂ : ∀ z ∈ s.samples, (s.clipFree e f z.1 z.2).length=((s.t-e)+(s.t-f)) :=
    fun _ _ => clip_len _ _ _ _ _
  have he : ∀ A ∈ D.powerset, |∑ z ∈ s.samples, w z *
      signError s.b (((s.t-e)+(s.t-f))) D A (u z) (s.kept z.1 z.2) (s.clipFree e f z.1 z.2)| ≤
      Z*s.P*s.loss := by
    intro A ha
    rw [samples,sum_product]
    have hh := s.clip_mix he₀ hf₀ h (show D \ A ⊆ range s.b from sdiff_subset.trans hd)
      (fun i j => w (i,j)*pass A (u (i,j))) (hw A ha) hz
    simp only [signError,← mul_assoc]
    exact hh
  have hn : 0 ≤ Z*s.P*s.loss :=
    (abs_nonneg _).trans (he ∅ (mem_powerset.mpr (empty_subset _)))
  exact normalized_transfer D hd s.samples w u (fun z => s.kept z.1 z.2)
    (fun z => s.clipFree e f z.1 z.2) h₁ h₂ s.hb hs hn he

theorem clip_parent {e f : ℕ} (he₀ : e ≤ s.t) (hf₀ : f ≤ s.t) (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ × ℕ → ℝ) (r a : ℕ) {Z : ℝ} (hz : 0 ≤ Z)
    (hw : ∀ i ∈ range s.N, Antitone (fun j => w (i,j)) ∧
      (∀ j, 0 ≤ w (i,j)) ∧ w (i,0) ≤ Z)
    (hs : s.b ≤ 10*(D.card-(2*r+2*s.k+((s.t-e)+(s.t-f))))) :
    |s.law D w (s.clipExtend e f (s.history r a)) (2*r+2*s.k+((s.t-e)+(s.t-f))) -
      s.law D w (s.retain (s.history r a)) (2*r+2*s.k)| ≤
        20^(2*r+2*s.k+((s.t-e)+(s.t-f)))*(Z*s.parentLoss*s.P*s.loss) := by
  have hc := h.hc
  have hp := h.hp
  have hm : 0 < s.M := lt_of_lt_of_le (by positivity) h.hm
  have hl : 0 ≤ s.parentLoss := by unfold parentLoss;positivity
  apply s.clip_step he₀ hf₀ h hd _ _ (fun _ _ => pair_len _ _ _) (mul_nonneg hz hl) _ hs
  intro A _ i hi
  obtain ⟨ha,hn,hb⟩ := hw i hi
  let g := fun j => ⌊s.cell i j⌋₊
  have hg : Monotone g := by
    intro j k hj
    apply Nat.floor_mono
    unfold cell
    apply arc_mono hc (by positivity)
    gcongr
  let f := fun z => pass A (paired s.b r (a+i,z))
  apply (history_variation _ _ f s.P ha hn hg (fun _ => pass_bounds _ _)).trans
  apply (mul_le_mul_of_nonneg_left (s.cell_variation h hi) (hn 0)).trans
  exact mul_le_mul_of_nonneg_right hb hl

end HeadSample
end
end AuxNiceness.C3

/- ClipLayout -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem clipped_cat (b m t e f : ℕ) (he : e ≤ t) (hf : f ≤ t) (z : ℕ × ℕ) :
    (clipped b (m+t) e f z).Perm
      (paired b m (highPart (b^t) z) ++ clipped b t e f z) := by
  rw [add_comm m t]
  have h₁ : e ≤ (lowDigits b z.1 t).length := by simpa [lowDigits]
  have h₂ : f ≤ (lowDigits b z.2 t).length := by simpa [lowDigits]
  simp only [clipped,paired,highPart,low_cat b _ t m,List.drop_append_of_le_length h₁,
    List.drop_append_of_le_length h₂]
  apply List.Perm.trans _ List.perm_append_comm
  simp only [List.append_assoc]
  apply List.Perm.append_left
  exact List.perm_append_comm_assoc _ _ _

namespace HeadSample
variable (s : HeadSample)
theorem clip_words (h : s.Regular) (a e f : ℕ) (z : ℕ × ℕ) :
    clipped s.b s.t e f (s.sampled a (s.k+s.t) z) =
      clipped s.b s.t e f (s.point z.1 z.2) := by
  have hb := s.hb
  have ht : (s.sampled a (s.k+s.t) z).1 =
      (s.point z.1 z.2).1+s.b^s.t*(s.b^s.k*(a+z.1)) := by
    rw [s.x_tick,add_comm s.k,pow_add,mul_assoc];rfl
  have he : ∀ n j q, lowDigits s.b (n+s.b^j*q) j=lowDigits s.b n j := by
    intro n j q
    rw [← low_reduce hb (n+s.b^j*q),Nat.add_mul_mod_self_left,low_reduce hb]
  simp only [clipped,s.y_tick h,ht,he]
end HeadSample

end
end AuxNiceness.C3

/- ClipSample -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace HeadSample
variable (s : HeadSample)
def clipRatio (D : Finset ℕ) (w : ℕ × ℕ → ℝ) (a r e f : ℕ) :=
  s.law D w (fun z => clipped s.b (r+s.k+s.t) e f (s.sampled a (s.k+s.t) z))
    (2*(r+s.k+s.t)-e-f)

theorem clip_sample {e f : ℕ} (he : e ≤ s.t) (hf : f ≤ s.t)
    (h : s.Regular) {D : Finset ℕ} (hd : D ⊆ range s.b)
    (w : ℕ × ℕ → ℝ) (r a : ℕ) {Z : ℝ} (hz : 0 ≤ Z)
    (hw : ∀ i ∈ range s.N, Antitone (fun j => w (i,j)) ∧
      (∀ j, 0 ≤ w (i,j)) ∧ w (i,0) ≤ Z)
    (hs : s.b ≤ 10*(D.card-2*(r+s.k+s.t))) :
    |s.clipRatio D w a r e f - s.leadingRatio D w a r s.k| ≤
        20^(2*(r+s.k+s.t)-e-f)*(Z*s.parentLoss*s.P*s.loss) := by
  have hu := s.clip_parent he hf h hd w r a hz hw (by omega)
  have h₁ : ∀ z ∈ s.samples, (clipped s.b (r+s.k+s.t) e f (s.sampled a (s.k+s.t) z)).Perm
      (s.clipExtend e f (s.history r a) z) := by
    intro z hz'
    have ht := clipped_cat s.b (r+s.k) s.t e f he hf (s.sampled a (s.k+s.t) z)
    rw [s.sample_short h,s.clip_words h] at ht
    exact ht.trans ((s.head_layout h a r hz').2.append_right _)
  have eq : ∀ m (u v : ℕ × ℕ → List ℕ), (∀ z ∈ s.samples, (u z).Perm (v z)) →
      s.law D w u m = s.law D w v m := by
    intro m u v hh
    unfold law
    congr 1
    apply sum_congr rfl
    intro z hz'
    rw [pass_perm D (hh z hz')]
  unfold clipRatio leadingRatio
  rw [eq _ _ _ h₁,eq _ _ _ (fun z hz' => (s.head_layout h a r hz').2),
    show 2*(r+s.k+s.t)-e-f=2*r+2*s.k+((s.t-e)+(s.t-f)) by omega,
    show 2*(r+s.k)=2*r+2*s.k by omega]
  exact hu
end HeadSample

end
end AuxNiceness.C3

/- ClipInteger -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace RootMesh
variable (s : RootMesh)
def clipTest (D : Finset ℕ) (r d e f : ℕ) (z : ℕ × ℕ) :=
  pass D (clipped s.b (r+d) e f z)
def clippedRatio (N : ℕ) (D : Finset ℕ) (r d e f : ℕ) :=
  s.exactMass d (s.P*N) (s.clipTest D r d e f) / fill s.b D.card (2*(r+d)-e-f)

theorem clip_eq_sample {g : HeadSample} (h : s.aligns g) (D : Finset ℕ) (r e f : ℕ) :
    s.sampleMass (g.k+g.t) (s.P*g.N) (s.clipTest D r (g.k+g.t) e f) /
      fill s.b D.card (2*(r+(g.k+g.t))-e-f) = g.clipRatio D s.weights s.p r e f := by
  obtain ⟨hb,hP,hp,hc⟩ := h
  unfold HeadSample.clipRatio HeadSample.law HeadSample.samples sampleMass
  rw [real_blocks,sum_product,hb,hP,add_assoc r]
  congr 1
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  simp only [weights,clipTest,pairAt,y_block,HeadSample.sampled,HeadSample.coords,
    HeadSample.cell,hb,hP,hp,hc,Nat.cast_add]

theorem clipped_error {g : HeadSample} (h : s.aligns g) (D : Finset ℕ) (r e f : ℕ)
    (ha : g.k+g.t ≤ s.a) (hc : g.k+g.t ≤ s.c) :
    |s.clippedRatio g.N D r (g.k+g.t) e f - g.clipRatio D s.weights s.p r e f| ≤
      ((s.Z+2)*((s.indexSum (g.k+g.t) (s.P*g.N):ℝ)-s.indexSum (g.k+g.t) 0)+1) /
      fill s.b D.card (2*(r+(g.k+g.t))-e-f) := by
  rw [← s.clip_eq_sample h,clippedRatio,← sub_div,abs_div,
    abs_of_nonneg (fill_nonneg _ _ _)]
  exact div_le_div_of_nonneg_right (s.compare ha hc _ _ (fun _ => pass_bounds _ _))
    (fill_nonneg _ _ _)

theorem clip_pass {d r e f : ℕ} (he : e ≤ d) (hf : f ≤ d) (i : ℕ) :
    clipped s.b (r+d) e f (s.rootsAt d i) =
    lowDigits s.b ((s.point i)^2/s.b^(s.a-d+e)) (r+d-e) ++
    lowDigits s.b ((s.point i)^3/s.b^(s.c-d+f)) (r+d-f) := by
  rw [clipped,clip_eq _ _ (by omega : e ≤ r+d),clip_eq _ _ (by omega : f ≤ r+d),
    rootsAt]
  simp only [Nat.div_div_eq_div_mul,pow_add]
end RootMesh

def splitRatio (b s₂ s₃ step off l t : ℕ) (D : Finset ℕ) (d e f : ℕ) :=
  (∑ i ∈ Ico l t, pass D
    (lowDigits b ((off+step*i)^2/b^(s₂-(d-e))) (d-e) ++
     lowDigits b ((off+step*i)^3/b^(s₃-(d-f))) (d-f))) / fill b D.card (2*d-e-f)

end
end AuxNiceness.C3

/- ClipRate -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem fill_rate {b m d n : ℕ} (hb : 0 < b) (hs : b ≤ 10*(n-d))
    (hm : m ≤ d) {x y : ℝ} (hx : x ≤ y) (hy : 0 ≤ y) :
    x/fill b n m ≤ 20^d*y := by
  have hh := fill_floor hb (show b ≤ 10*(n-m) by omega)
  rw [div_pow,one_pow] at hh
  apply (div_le_div_of_nonneg_right hx (fill_nonneg _ _ _)).trans
  rw [div_le_iff₀ (lt_of_lt_of_le (by positivity) hh)]
  apply le_trans _ (mul_le_mul_of_nonneg_left hh (by positivity))
  rw [← mul_div_assoc,mul_one,le_div_iff₀ (by positivity),mul_comm _ (10^_)]
  apply mul_le_mul_of_nonneg_right _ hy
  exact (pow_le_pow_left₀ (by norm_num) (by norm_num : (10:ℝ) ≤ 20) _).trans
    (pow_le_pow_right₀ (by norm_num) hm)

namespace Plan
variable (g : Plan)
theorem clip_inside {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s)
    (ha : 32*g.u ≤ s.a) (hc : 32*g.u ≤ s.c)
    {D : Finset ℕ} (hd : D ⊆ range s.b) (hs : s.b ≤ 10*(D.card-2*g.full))
    {e f : ℕ} (he : e ≤ 16*g.u) (hf : f ≤ 16*g.u) :
    |s.clippedRatio g.N D g.depth (32*g.u) e f-s.integerRatio g.N D g.depth (16*g.u)| ≤
      20^(2*g.full)*(3264*(g.b:ℝ)^6*g.mainSize s/g.x) := by
  have hsum : g.sample.k+g.sample.t=32*g.u := by change 16*g.u+16*g.u=_;omega
  have he' : g.depth+g.sample.k+g.sample.t=g.full := by rw [add_assoc,hsum];rfl
  have hb := s.hb
  have hz := g.cost_nonneg s
  have h₁ := s.clipped_error h.1 D g.depth e f (by rwa [hsum]) (by rwa [hsum])
  rw [hsum] at h₁
  have ht := h₁.trans (fill_rate (by omega : 0 < s.b) hs (by unfold full;omega)
    (g.round_size h fit le_rfl) (by positivity))
  have hw : ∀ i ∈ range g.sample.N, Antitone (fun j => s.weights (i,j)) ∧
      (∀ j, 0 ≤ s.weights (i,j)) ∧ s.weights (i,0) ≤ s.Z := by
    intro i _
    exact ⟨fun _ _ h' => s.mass_anti (Nat.add_le_add_left h' _),
      fun _ => (s.mass_bound _).1,(s.mass_bound _).2⟩
  have h₂ := g.sample.clip_sample (e:=e) (f:=f) he hf g.regular
    (show D ⊆ range g.sample.b by rw [h.1.1];exact hd) s.weights g.depth s.p
    ((s.mass_bound 0).1.trans (s.mass_bound 0).2) hw (by rw [he',h.1.1];exact hs)
  rw [he'] at h₂
  have h₃ := h₂.trans ((mul_le_mul_of_nonneg_left (g.mix_size h)
    (by positivity : (0:ℝ) ≤ 20^(2*g.full-e-f))).trans
    (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 20)
      (show 2*g.full-e-f ≤ 2*g.full by omega)) (by positivity)))
  have h₄ := (s.ratio_error h.1 D g.depth (16*g.u) (by omega) (by omega)).trans
    (g.round_rate h fit hs (by omega))
  rw [abs_sub_comm] at h₄
  apply (abs_sub_le _ _ _).trans
  apply (add_le_add ht ((abs_sub_le _ _ _).trans (add_le_add h₃ h₄))).trans
  have hh := mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
      (pow_le_pow_right₀ g.bone (by decide : 3 ≤ 6)) hz)
      (Nat.cast_nonneg (α:=ℝ) g.x)) (show (0:ℝ) ≤ 20^(2*g.full) by positivity)
  simp only [div_eq_mul_inv] at hh ⊢
  linarith only [hh]
end Plan

end
end AuxNiceness.C3

/- ClipEdges -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace RootMesh
variable (s : RootMesh)
theorem clip_edge {N l t : ℕ} (hn : 0 < N) (hl : l ≤ t) (hw : s.window N l t)
    (D : Finset ℕ) (r d e f : ℕ) (he : e ≤ d) (hf : f ≤ d)
    (ha : d ≤ s.a) (hc : d ≤ s.c) :
    |s.clippedRatio N D r d e f -
      splitRatio s.b (s.a+r) (s.c+r) s.step s.off l t D (r+d) e f| ≤
      2*(s.P*s.Z+1)/fill s.b D.card (2*(r+d)-e-f) := by
  have hh := s.window_error hn hl hw (fun i => s.clipTest D r d e f (s.rootsAt d i))
    (fun _ => pass_bounds _ _)
  rw [clippedRatio,exactMass,splitRatio,← sub_div,abs_div,abs_of_nonneg (fill_nonneg _ _ _)]
  apply div_le_div_of_nonneg_right _ (fill_nonneg _ _ _)
  simp only [clipTest,s.clip_pass he hf,point,
    show s.a+r-(r+d-e)=s.a-d+e by omega,show s.c+r-(r+d-f)=s.c-d+f by omega] at hh ⊢
  exact hh
end RootMesh

namespace Plan
variable (g : Plan)
theorem clip_trimmed {s : RootMesh} (h : g.matchRoot s)
    (fit : (g.W:ℝ)*g.x^33 ≤ g.mainSize s)
    (ha : 32*g.u ≤ s.a) (hc : 32*g.u ≤ s.c)
    {D : Finset ℕ} (hd : D ⊆ range s.b) (hs : s.b ≤ 10*(D.card-2*g.full))
    {l t : ℕ} (hn : 0 < g.N) (hl : l ≤ t) (hw : s.window g.N l t)
    {e f : ℕ} (he : e ≤ 16*g.u) (hf : f ≤ 16*g.u) :
    |splitRatio s.b (s.a+g.depth) (s.c+g.depth) s.step s.off l t D g.full e f -
      prefixRatio s.b (s.a+g.depth) (s.c+g.depth) s.step s.off l t D g.keptDepth| ≤
      20^(2*g.full)*(3272*(g.b:ℝ)^6*g.mainSize s/g.x) := by
  have hb := s.hb
  have hz := g.cost_nonneg s
  have h₁ := (s.clip_edge hn hl hw D g.depth (32*g.u) e f (by omega) (by omega) ha hc).trans
    (fill_rate (by omega : 0 < s.b) hs (by unfold full;omega)
      (g.edge_size h fit) (by positivity))
  have h₂ := (s.edge_round hn hl hw D g.depth (16*g.u)).trans
    (fill_rate (by omega : 0 < s.b) hs (by unfold full;omega)
      (g.edge_size h fit) (by positivity))
  rw [abs_sub_comm] at h₁
  apply (abs_sub_le _ _ _).trans
  apply (add_le_add h₁ ((abs_sub_le _ _ _).trans (add_le_add
    (g.clip_inside h fit ha hc hd hs he hf) h₂))).trans
  exact le_of_eq (by ring)
end Plan

end
end AuxNiceness.C3

/- SplitBand -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace LegalBand
variable (B : LegalBand)
def splitLaw := splitRatio B.b B.s₂ B.s₃ B.step B.off B.l (B.n+1)
theorem split_step {d u : ℕ} (hu : 0 < u) (hx : 16*B.b^4 ≤ B.b^u)
    (hd : 160*u ≤ d) (hL : d+u+2 ≤ B.L)
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hs : B.b ≤ 10*(D.card-2*d))
    {e f : ℕ} (he₀ : e ≤ 16*u) (hf₀ : f ≤ 16*u) :
    |B.splitLaw D d e f-B.law D (d-16*u)| ≤
      20^(2*d)*(3272*(B.b:ℝ)^6*B.volume/B.b^u) := by
  let v := d-160*u
  let r := 128*u+v
  let a := B.s₂-r
  let c := B.s₃-r
  have h₂ := B.h₂'
  have h₃ := B.h₃'
  have hr : r+32*u=d := by unfold r v;omega
  have hr' : 0 < r := by omega
  have ha : a+r=B.s₂ := by unfold a;omega
  have hc : c+r=B.s₃ := by unfold c;omega
  let x := B.off+B.step*B.l
  let y := B.off+B.step*B.n
  have hxy : x^2 ≤ y^2 := Nat.pow_le_pow_left
    (Nat.add_le_add_left (Nat.mul_le_mul_left B.step B.hl) _) _
  have he : B.b^(a+r-1) ≤ x^2 := by rw [ha];exact B.first
  have he' : y^2 < B.b^(a+r) := by rw [ha];exact B.last
  let p := x^2/B.b^a
  let q := y^2/B.b^a
  have hpq : p ≤ q := Nat.div_le_div_right hxy
  let N := q-p
  have hN : p+N=q := by unfold N;omega
  obtain ⟨hp,hlo,_⟩ := inside_band B.hb hr' he (hxy.trans_lt he')
  have hhi : p+(N+1) ≤ B.b^r := by
    rw [← add_assoc,hN]
    exact (inside_band B.hb hr' (he.trans hxy) he').2.2
  let g := bandPlan (L:=B.L) (a:=a) (c:=c) (p:=p) (u:=u) (v:=v) (N:=N+1)
    B.hb hu hx hp hlo hhi (show a+r ≤ 2*B.L by rw [ha];exact B.h₂)
    (show 2*B.L ≤ a+r+1 by omega) (show c+r ≤ 3*B.L by rw [hc];exact B.h₃)
    (show 3*B.L ≤ c+r+2 by omega)
  let s : RootMesh := ⟨B.b,a,c,p,g.sample.P,B.step,B.off,B.hb,hp,
    by rw [g.mesh];exact pow_pos g.xp _,B.hs,B.ho⟩
  have hmatch : g.matchRoot s := ⟨⟨rfl,rfl,rfl,rfl⟩,rfl⟩
  have hw : s.window g.N B.l (B.n+1) := s.cover_window (N:=N) rfl hN.symm
  have hfull : g.full=d := hr
  have hkeep : g.keptDepth=d-16*u := by change r+16*u=_;omega
  have hfit := B.size_fit (g:=g) (s:=s) rfl rfl rfl ha (by rw [hfull];exact hL)
  have ht := g.clip_trimmed hmatch hfit (show 32*u ≤ a by omega) (show 32*u ≤ c by omega)
    hD (by rw [hfull];exact hs) (Nat.succ_pos N) (Nat.le_succ_of_le B.hl) hw he₀ hf₀
  rw [hfull,hkeep,show s.a+g.depth=B.s₂ from ha,show s.c+g.depth=B.s₃ from hc] at ht
  apply ht.trans
  change 20^(2*d)*(3272*(B.b:ℝ)^6*g.mainSize s/((B.b^u:ℕ):ℝ)) ≤ _
  rw [Nat.cast_pow]
  gcongr
  exact (B.size_link (g:=g) (s:=s) rfl rfl rfl ha).2
theorem split_drop {s d A : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hd : 320*(A+10) ≤ d) (hl : d+2*(A+10)+2 ≤ B.L)
    (hg : 24*d ≤ s*(B.L-d-2))
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hn : B.b ≤ 10*(D.card-2*d))
    {e f : ℕ} (he₀ : e ≤ 16*dropScale B.L d) (hf₀ : f ≤ 16*dropScale B.L d) :
    |B.splitLaw D d e f-B.law D (d-16*dropScale B.L d)| ≤ B.volume/(B.b:ℝ)^(A+1) := by
  obtain ⟨hu,hd',hl',hc⟩ := drop_bounds hs hd hl hg
  let u := dropScale B.L d
  have hb := B.hb
  have hx : 16*B.b^4 ≤ B.b^u := by
    apply (Nat.mul_le_mul_right _ (show 16 ≤ B.b^4 from
      le_trans (by decide : 16 ≤ 2^4) (Nat.pow_le_pow_left hb 4))).trans
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by omega) (by unfold u;omega)
  apply (B.split_step (by unfold u;omega : 0 < u) hx hd' hl' hD hn he₀ hf₀).trans
  have h₁ : (20:ℝ)^(2*d)*(3272*(B.b:ℝ)^6)*B.b^(A+1) ≤ (B.b:ℝ)^u := by
    rw [he];exact_mod_cast absorb_head hc
  have hv : 0 ≤ B.volume := by unfold volume;positivity
  rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [mul_le_mul_of_nonneg_right h₁ hv]

end LegalBand
end
end AuxNiceness.C3

/- JointHead -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
theorem common_depth {s d A T : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hT : 320*(A+10) ≤ T) (hd : 9*T ≤ 10*d)
    (hl : d+2*(A+10)+2 ≤ B.L) (hg : 24*d ≤ s*(B.L-d-2)) :
    ∃ i, 9*T ≤ 10*i ∧ i ≤ T ∧ i ≤ d ∧
      ∀ D ⊆ range B.b, B.b ≤ 10*(D.card-2*d) →
      |B.law D d-B.law D i| ≤ (d:ℝ)*(B.volume/(B.b:ℝ)^(A+1)) := by
  have hv : 0 ≤ B.volume/(B.b:ℝ)^(A+1) := by unfold volume;positivity
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    by_cases ht : d ≤ T
    · exact ⟨d,hd,ht,le_rfl,fun _ _ _ => by rw [sub_self,abs_zero];positivity⟩
    let u := dropScale B.L d
    let p := d-16*u
    have h₁ : 0 < u ∧ 160*u ≤ d := by unfold u dropScale;omega
    have h₂ : p < d := by unfold p;omega
    have hp : 9*T ≤ 10*p := by unfold p;omega
    have h₃ : 24*p ≤ s*(B.L-p-2) :=
      (show 24*p ≤ 24*d by omega).trans (hg.trans (Nat.mul_le_mul_left _ (by omega)))
    obtain ⟨i,hi,hi',hi'',h⟩ := ih p h₂ hp (by omega) h₃
    refine ⟨i,hi,hi',by omega,?_⟩
    intro D hD hn
    apply (abs_sub_le _ (B.law D p) _).trans
    apply (add_le_add (B.one_drop he hs (by omega) hl hg hD hn) (h D hD (by omega))).trans
    rw [← one_add_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show 1+p ≤ d by omega)) hv

theorem unequal_transfer {s d A T : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hT : 320*(A+10) ≤ T) (hd : T ≤ d)
    (hl : d+2*(A+10)+2 ≤ B.L) (hg : 24*d ≤ s*(B.L-d-2)) :
    ∃ i, 9*T ≤ 10*i ∧ i ≤ T ∧
      ∀ D ⊆ range B.b, B.b ≤ 10*(D.card-2*d) →
      ∀ e ≤ 16*dropScale B.L d, ∀ f ≤ 16*dropScale B.L d,
      |B.splitLaw D d e f-B.law D i| ≤ B.volume/(B.b:ℝ)^A := by
  let u := dropScale B.L d
  let p := d-16*u
  have h₁ : 0 < u ∧ 160*u ≤ d := by unfold u dropScale;omega
  have h₂ : p < d := by unfold p;omega
  have hp : 9*T ≤ 10*p := by unfold p;omega
  have h₃ : 24*p ≤ s*(B.L-p-2) :=
    (show 24*p ≤ 24*d by omega).trans (hg.trans (Nat.mul_le_mul_left _ (by omega)))
  obtain ⟨i,hi,hi',_,h⟩ := B.common_depth he hs hT hp (by omega) h₃
  refine ⟨i,hi,hi',?_⟩
  intro D hD hn e he' f hf
  apply (abs_sub_le _ (B.law D p) _).trans
  apply (add_le_add (B.split_drop he hs (by omega) hl hg hD hn he' hf)
    (h D hD (by omega))).trans
  rw [← one_add_mul]
  have hb := B.hb
  have h₄ := (card_le_card hD).trans (card_range _).le
  have h₅ : 1+(p:ℝ) ≤ B.b := by exact_mod_cast (by omega : 1+p ≤ B.b)
  have hv : 0 ≤ B.volume := by unfold volume;positivity
  apply (mul_le_mul_of_nonneg_right h₅ (by positivity)).trans
  rw [pow_succ]
  exact le_of_eq (by field_simp)
end LegalBand

end
end AuxNiceness.C3

/- CycleMean -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem residue_sum {Q d : ℕ} (hq : 0 < Q) (hc : Nat.Coprime Q d)
    (x : ℕ) (f : ℕ → ℝ) :
    (∑ j ∈ range Q, f ((x+d*j)%Q)) = ∑ j ∈ range Q, f j := by
  let g := fun i => (x+d*i)%Q
  have hi : Set.InjOn g ↑(range Q) := by
    intro i h j h' he
    have ht : Nat.ModEq Q (x+d*i) (x+d*j) := he
    exact (Nat.ModEq.cancel_left_of_coprime hc
      (Nat.ModEq.add_left_cancel (Nat.ModEq.refl _) ht)).eq_of_lt_of_lt
        (mem_range.mp h) (mem_range.mp h')
  have he : (range Q).image g = range Q := by
    apply eq_of_subset_of_card_le
    · intro i hh
      obtain ⟨j,_,rfl⟩ := mem_image.mp hh
      exact mem_range.mpr (Nat.mod_lt _ hq)
    rw [card_image_of_injOn hi]
  exact (sum_image (f:=f) hi).symm.trans (by rw [he])

def residueMean (Q : ℕ) (f : ℕ → ℝ) := (∑ j ∈ range Q, f j)/(Q:ℝ)
def residueDrift (Q d x : ℕ) (f : ℕ → ℝ) (i : ℕ) :=
  f ((x+d*i)%Q)-residueMean Q f
def residueSum (Q d x : ℕ) (f : ℕ → ℝ) (n : ℕ) :=
  ∑ i ∈ range n, residueDrift Q d x f i

theorem drift_cap {Q d : ℕ} (hq : 0 < Q) (hc : Nat.Coprime Q d) (x : ℕ)
    (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i ∧ f i ≤ 1) (n : ℕ) :
    |residueSum Q d x f n| ≤ Q := by
  have hz : ∀ t, (∑ i ∈ range Q, residueDrift Q d x f (t+i))=0 := by
    intro t
    simp only [residueDrift,residueMean,sum_sub_distrib,sum_const,nsmul_eq_mul,card_range,
      mul_div_cancel₀ _ (by positivity : (Q:ℝ) ≠ 0),mul_add,← add_assoc]
    exact sub_eq_zero.mpr (residue_sum hq hc (x+d*t) f)
  have ht : (∑ i ∈ range (Q*(n/Q)), residueDrift Q d x f i) = 0 := by
    rw [real_blocks];exact sum_eq_zero (fun _ _ => hz _)
  have hm : 0 ≤ residueMean Q f ∧ residueMean Q f ≤ 1 := by
    unfold residueMean
    refine ⟨div_nonneg (sum_nonneg (fun i _ => (hf i).1)) (by positivity),?_⟩
    apply div_le_one_of_le₀ _ (by positivity)
    simpa using sum_le_card_nsmul (range Q) f 1 (fun i _ => (hf i).2)
  unfold residueSum
  conv => lhs; arg 1; arg 1; arg 1; rw [← Nat.div_add_mod n Q]
  rw [sum_range_add,ht,zero_add]
  apply le_trans _ (Nat.cast_le.mpr (Nat.mod_lt n hq).le)
  apply abs_segment
  intro i
  rw [residueDrift,abs_le]
  have h := hf ((x+d*(Q*(n/Q)+i))%Q)
  constructor <;> linarith

end
end AuxNiceness.C3

/- Independence -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem independent_residue {Q d : ℕ} (hq : 0 < Q) (hc : Nat.Coprime Q d)
    (x : ℕ) (F : ℕ → ℕ → ℝ) (hf : ∀ i j, 0 ≤ F i j ∧ F i j ≤ 1)
    (V : ℕ → ℕ) (hv : Monotone V) (he : ∀ i, V i = V (i+1) → F i=F (i+1))
    {l n : ℕ} (hl : l ≤ n) :
    |(∑ i ∈ Ico l (n+1), F i ((x+d*i)%Q)) -
      ∑ i ∈ Ico l (n+1), residueMean Q (F i)| ≤
        2*(Q:ℝ)*(1+((V n:ℝ)-V l)) := by
  let G := fun i j => residueSum Q d x (F i) j
  have hh : ∀ i j, |G i j| ≤ Q := fun i j => drift_cap hq hc _ _ (hf i) j
  have h₁ : ∀ i ∈ Ico l n, |G i (i+1)-G (i+1) (i+1)| ≤
      2*(Q:ℝ)*((V (i+1):ℝ)-V i) := by
    intro i _
    rcases (hv (show i ≤ i+1 by omega)).eq_or_lt with h|h
    · unfold G;rw [he i h,h,sub_self,abs_zero,sub_self,mul_zero]
    have ht : (V i:ℝ)+1 ≤ V (i+1) := by exact_mod_cast h
    apply (abs_sub _ _).trans
    rw [two_mul]
    nlinarith [hh i (i+1),hh (i+1) (i+1),Nat.cast_nonneg (α:=ℝ) Q]
  have h₂ := (abs_sum_le_sum_abs _ _).trans (sum_le_sum h₁)
  rw [← mul_sum,sum_Ico_sub (fun i => (V i:ℝ)) hl] at h₂
  have h₃ : ∀ i, F i ((x+d*i)%Q) - residueMean Q (F i) =
      G (i+1) (i+1)-G i i + (G i (i+1)-G (i+1) (i+1)) := by
    intro i
    have h : G i (i+1)=G i i+residueDrift Q d x (F i) i := sum_range_succ _ _
    rw [h,residueDrift];ring
  rw [← sum_sub_distrib,sum_Ico_succ_top hl]
  simp only [h₃]
  rw [sum_add_distrib,sum_Ico_sub (fun i => G i i) hl]
  rw [abs_le] at h₂ ⊢
  constructor <;> linarith [abs_le.mp (hh l l),abs_le.mp (hh n (n+1))]

end
end AuxNiceness.C3

/- BandIndependent -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
def root (i : ℕ) := B.off+B.step*i
def pair (d e f i : ℕ) :=
  ((B.root i)^2/B.b^(B.s₂-(d-e)),(B.root i)^3/B.b^(B.s₃-(d-f)))
def heads (d e f i : ℕ) := partialPair B.b (d-e) (d-f) (B.pair d e f i)
def indices := Ico B.l (B.n+1)
def stages (D : Finset ℕ) (d e f k i x : ℕ) :=
  pass D (B.heads d e f i ++ bottom B.b x k)
def jointMass (D : Finset ℕ) (d e f k : ℕ) :=
  ∑ i ∈ B.indices, B.stages D d e f k i (B.root i)
def productMass (D : Finset ℕ) (d e f k : ℕ) :=
  ∑ i ∈ B.indices, residueMean (B.b^k) (B.stages D d e f k i)

theorem pair_order (d e f : ℕ) : Monotone (B.pair d e f) := by
  intro i j hij
  have hr : B.root i ≤ B.root j := Nat.add_le_add_left (Nat.mul_le_mul_left _ hij) _
  exact ⟨Nat.div_le_div_right (Nat.pow_le_pow_left hr _),
    Nat.div_le_div_right (Nat.pow_le_pow_left hr _)⟩

theorem top_bound (d e f : ℕ) (h₃ : (B.root B.n)^3 < B.b^B.s₃) :
    (B.pair d e f B.n).1 + (B.pair d e f B.n).2 ≤ 2*B.b^d := by
  have hb := B.hb
  have h : ∀ x m v, x < B.b^m → x/B.b^(m-(d-v)) ≤ B.b^d := by
    intro x m v hx
    apply Nat.le_of_lt
    rw [Nat.div_lt_iff_lt_mul (by positivity),← pow_add]
    exact hx.trans_le (Nat.pow_le_pow_right (by omega) (by omega))
  rw [two_mul]
  exact Nat.add_le_add (h _ _ e B.last) (h _ _ f h₃)

theorem independent_low (D : Finset ℕ) (d e f k : ℕ)
    (hc : Nat.Coprime B.b B.step) (h₃ : (B.root B.n)^3 < B.b^B.s₃) :
    |B.jointMass D d e f k-B.productMass D d e f k| ≤
      6*(B.b:ℝ)^(d+k) := by
  let V := fun i => (B.pair d e f i).1 + (B.pair d e f i).2
  have hv : Monotone V := fun _ _ h => Nat.add_le_add
    (B.pair_order d e f h).1 (B.pair_order d e f h).2
  have he : ∀ i, V i = V (i+1) → B.stages D d e f k i=B.stages D d e f k (i+1) := by
    intro i h
    have ht := B.pair_order d e f (show i ≤ i+1 by omega)
    have := ht.1;have := ht.2
    unfold V at h
    have hh : B.pair d e f i = B.pair d e f (i+1) := Prod.ext (by omega) (by omega)
    funext x
    unfold stages heads
    rw [hh]
  have hb := B.hb
  have hq : 0 < B.b^k := by positivity
  have ht := independent_residue hq (hc.pow_left k) B.off (B.stages D d e f k)
    (fun _ _ => pass_bounds _ _) V hv he B.hl
  have hn : ∀ i, bottom B.b (B.root i % B.b^k) k = bottom B.b (B.root i) k := by
    intro i
    have h := bottom_shift (k:=k) (by omega : 0 < B.b) (B.root i % B.b^k) (B.root i/B.b^k)
    rw [Nat.mod_add_div] at h
    exact h.symm
  have hm : ∀ i, B.stages D d e f k i ((B.off+B.step*i)%B.b^k) =
      B.stages D d e f k i (B.root i) := by
    intro i
    exact congrArg (fun w => pass D (B.heads d e f i ++ w)) (hn i)
  simp only [hm] at ht
  apply ht.trans
  have h₁ : (V B.n:ℝ) ≤ 2*(B.b:ℝ)^d := by exact_mod_cast B.top_bound d e f h₃
  have h₂ : 1+((V B.n:ℝ)-V B.l) ≤ 3*(B.b:ℝ)^d := by
    linarith [Nat.cast_nonneg (α:=ℝ) (V B.l),one_le_pow₀ (show (1:ℝ) ≤ B.b by exact_mod_cast (by omega : 1 ≤ B.b)) (n:=d)]
  apply (mul_le_mul_of_nonneg_left h₂ (by positivity : (0:ℝ) ≤ 2*((B.b^k:ℕ):ℝ))).trans
  rw [Nat.cast_pow,pow_add]
  exact le_of_eq (by ring)
end LegalBand

end
end AuxNiceness.C3

/- ProductSplit -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem pass_rest (D : Finset ℕ) (w v : List ℕ) :
    pass D (w++v) = pass D w * pass (restSet D w) v := by
  by_cases h : w.Nodup ∧ w.toFinset ⊆ D
  · have he : pass D w=1 := by simp [pass,test,h.1,h.2]
    rw [he,one_mul]
    cases v with
    | nil => simp [he,show ∀ A, pass A []=1 by intro A;simp [pass,test]]
    | cons a l => exact (pass_split _ _ _ (by simp)).symm
  have hn : ¬ ((w++v).Nodup ∧ (w++v).toFinset ⊆ D) := by
    simp only [List.nodup_append,List.toFinset_append,union_subset_iff]
    tauto
  unfold pass test
  rw [ite_eq_right hn,ite_eq_right h]
  simp

theorem rest_valid {D : Finset ℕ} {w : List ℕ} (h : pass D w ≠ 0) :
    (restSet D w).card = D.card-w.length ∧ restSet D w ⊆ D := by
  have ht : w.Nodup ∧ w.toFinset ⊆ D := by
    by_contra hh
    simp [pass,test,hh] at h
  rw [restSet,ite_eq_left ht,card_sdiff_of_subset ht.2,List.toFinset_card_of_nodup ht.1]
  exact ⟨rfl,sdiff_subset⟩

namespace LegalBand
variable (B : LegalBand)
def productRatio (D : Finset ℕ) (d e f k : ℕ) :=
  B.productMass D d e f k / fill B.b D.card ((2*d-e-f)+2*k)

theorem heads_len {d e f : ℕ} (he : e ≤ d) (hf : f ≤ d) (i : ℕ) :
    (B.heads d e f i).length=2*d-e-f := by
  simp only [heads,partialPair,lowDigits,List.length_append,List.length_map,List.length_range]
  omega

theorem product_low_formula (D : Finset ℕ) {d e f k : ℕ} (he : e ≤ d) (hf : f ≤ d)
    (hs : 2*d-e-f+2*k ≤ D.card) :
    B.productRatio D d e f k =
      ∑ i ∈ B.indices, (pass D (B.heads d e f i)/fill B.b D.card (2*d-e-f)) *
        survival B.b k (restSet D (B.heads d e f i)) := by
  unfold productRatio productMass
  rw [← join_fill B.b hs,div_eq_mul_inv,sum_mul]
  apply sum_congr rfl
  intro i _
  unfold residueMean stages
  simp only [pass_rest D (B.heads d e f i),← mul_sum]
  by_cases h : pass D (B.heads d e f i)=0
  · simp [h]
  have hh := (rest_valid h).1
  rw [B.heads_len he hf] at hh
  have h₁ : ∀ x, pass (restSet D (B.heads d e f i)) (bottom B.b x k) =
      pass (restSet D (B.heads d e f i)) (lowWord B.b k x) :=
    fun x => pass_perm _ (bottom_perm _ _ _)
  simp only [h₁,survival,hh,lowTotal,Nat.cast_pow,div_eq_mul_inv,mul_inv_rev]
  ring
end LegalBand

end
end AuxNiceness.C3

/- ProductLaw -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
theorem split_mass (D : Finset ℕ) (d e f : ℕ) :
    B.splitLaw D d e f =
      (∑ i ∈ B.indices, pass D (B.heads d e f i))/fill B.b D.card (2*d-e-f) := rfl

theorem product_low {s d e f k T : ℕ} (hb : B.b=2^s) (hs : 8192 ≤ s)
    (he : e ≤ d) (hf : f ≤ d) (hT : 1152 ≤ T) (hk : T ≤ k)
    {D : Finset ℕ} (hd : D ⊆ range B.b)
    (hn : B.b ≤ 10*(D.card-(2*d-e-f+2*k))) :
    |B.productRatio D d e f k-B.productRatio D d e f T| ≤
      B.splitLaw D d e f * (1/(B.b:ℝ)^2) := by
  have hp := B.hb
  rw [B.product_low_formula D he hf (by omega),B.product_low_formula D he hf (by omega),
    B.split_mass,div_eq_mul_inv,sum_mul,sum_mul,← sum_sub_distrib]
  apply (abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro i _
  rw [← mul_sub,abs_mul,← div_eq_mul_inv]
  have hh : 0 ≤ pass D (B.heads d e f i)/fill B.b D.card (2*d-e-f) :=
    div_nonneg (pass_bounds _ _).1 (fill_nonneg _ _ _)
  rw [abs_of_nonneg hh]
  by_cases hz : pass D (B.heads d e f i)=0
  · simp [hz]
  obtain ⟨hc,hr⟩ := rest_valid hz
  apply mul_le_mul_of_nonneg_left _ hh
  exact low_survival hs hb hT hk _ (hr.trans hd) (by rw [hc,B.heads_len he hf];omega)

theorem product_head_formula (D : Finset ℕ) (d e f k : ℕ)
    (hs : 2*d-e-f+2*k ≤ D.card) :
    B.productRatio D d e f k =
      (∑ x ∈ range (B.b^k), pass D (bottom B.b x k) *
        B.splitLaw (restSet D (bottom B.b x k)) d e f) /
          ((B.b:ℝ)^k*fill B.b D.card (2*k)) := by
  have he : ∀ i x, B.stages D d e f k i x = pass D (bottom B.b x k) *
      pass (restSet D (bottom B.b x k)) (B.heads d e f i) := by
    intro i x
    rw [stages,pass_perm D List.perm_append_comm,pass_rest]
  unfold productRatio productMass residueMean
  rw [add_comm (2*d-e-f),← join_fill B.b (by omega)]
  have hh : ∀ x, pass D (bottom B.b x k) *
      B.splitLaw (restSet D (bottom B.b x k)) d e f =
      (pass D (bottom B.b x k)*(∑ i ∈ B.indices, pass (restSet D (bottom B.b x k)) (B.heads d e f i))) *
        (fill B.b (D.card-2*k) (2*d-e-f))⁻¹ := by
    intro x
    by_cases hx : pass D (bottom B.b x k) = 0
    · simp [hx]
    rw [split_mass,(rest_valid hx).1,bottom_length,div_eq_mul_inv,mul_assoc]
  simp only [he,hh,div_eq_mul_inv,← sum_mul,Nat.cast_pow]
  rw [sum_comm]
  simp only [← mul_sum,mul_inv_rev]
  ring
end LegalBand

end
end AuxNiceness.C3

/- ProductHead -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
theorem equal_split (D : Finset ℕ) (d : ℕ) :
    B.splitLaw D d 0 0=B.law D d := by
  simp only [splitLaw,splitRatio,law,prefixRatio,rootPrefix,paired,Nat.sub_zero]

theorem product_upper {d e f k i : ℕ} {D : Finset ℕ} {E : ℝ}
    (hd : D ⊆ range B.b) (hs : B.b ≤ 10*(D.card-(2*d+2*k))) (hi : i ≤ d)
    (h : ∀ A ⊆ range B.b, B.b ≤ 10*(A.card-2*d) →
      |B.splitLaw A d e f-B.law A i| ≤ E) :
    |B.productRatio D d e f k-B.productRatio D i 0 0 k| ≤
      survival B.b k D * E := by
  have hb := B.hb
  rw [B.product_head_formula D d e f k (by omega),B.product_head_formula D i 0 0 k (by omega),
    ← sub_div,abs_div,abs_of_nonneg (mul_nonneg (by positivity) (fill_nonneg _ _ _))]
  have ht : survival B.b k D * E =
      (∑ x ∈ range (B.b^k), pass D (bottom B.b x k)*E) /
        ((B.b:ℝ)^k*fill B.b D.card (2*k)) := by
    have hp : ∀ x, pass D (bottom B.b x k) = pass D (lowWord B.b k x) :=
      fun _ => pass_perm _ (bottom_perm _ _ _)
    simp only [survival,lowTotal,hp,← sum_mul,div_eq_mul_inv,mul_inv_rev]
    ring
  rw [ht,← sum_sub_distrib]
  apply div_le_div_of_nonneg_right _ (mul_nonneg (by positivity) (fill_nonneg _ _ _))
  apply (abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro x _
  rw [B.equal_split,← mul_sub,abs_mul,abs_of_nonneg (pass_bounds _ _).1]
  by_cases hz : pass D (bottom B.b x k) = 0
  · simp [hz]
  obtain ⟨h₁,h₂⟩ := rest_valid hz
  exact mul_le_mul_of_nonneg_left (h _ (h₂.trans hd) (by rw [h₁,bottom_length];omega))
    (pass_bounds _ _).1

def normalizedJoint (D : Finset ℕ) (d e f k : ℕ) :=
  B.jointMass D d e f k / fill B.b D.card (2*d-e-f+2*k)

theorem start_independent {D : Finset ℕ} {d e f k : ℕ}
    (hs : B.b ≤ 10*(D.card-(2*d+2*k))) (hc : Nat.Coprime B.b B.step)
    (h₃ : (B.root B.n)^3 < B.b^B.s₃) :
    |B.normalizedJoint D d e f k-B.productRatio D d e f k| ≤
      20^(2*d+2*k)*(6*(B.b:ℝ)^(d+k)) := by
  have hb := B.hb
  rw [normalizedJoint,productRatio,← sub_div,abs_div,abs_of_nonneg (fill_nonneg _ _ _)]
  exact fill_rate (by omega) hs (by omega) (B.independent_low D d e f k hc h₃) (by positivity)
end LegalBand

end
end AuxNiceness.C3

/- StartTransfer -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)

theorem two_starts {s d A T : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hT : 320*(A+10) ≤ T) (hd : T ≤ d)
    (hl : d+2*(A+10)+2 ≤ B.L) (hg : 24*d ≤ s*(B.L-d-2))
    (hc : Nat.Coprime B.b B.step) (h₃ : (B.root B.n)^3 < B.b^B.s₃) :
    ∃ i, 9*T ≤ 10*i ∧ i ≤ T ∧
      ∀ D ⊆ range B.b, ∀ k ≥ 1152, B.b ≤ 10*(D.card-(2*d+2*k)) →
      ∀ e ≤ 16*dropScale B.L d, ∀ f ≤ 16*dropScale B.L d,
      |B.normalizedJoint D d e f k-B.productRatio D i 0 0 1152| ≤
        20^(2*d+2*k)*(6*(B.b:ℝ)^(d+k)) +
        B.splitLaw D d e f*(1/(B.b:ℝ)^2) + survival B.b 1152 D*(B.volume/(B.b:ℝ)^A) := by
  obtain ⟨i,hi,hi',ht⟩ := B.unequal_transfer he hs hT hd hl hg
  refine ⟨i,hi,hi',?_⟩
  intro D hD k hk hn e he' f hf
  have h₀ : 16*dropScale B.L d ≤ d := by unfold dropScale;omega
  have h₁ := B.start_independent (e:=e) (f:=f) hn hc h₃
  have h₂ := B.product_low (d:=d) (e:=e) (f:=f) he hs (by omega) (by omega)
    le_rfl hk hD (by omega)
  have h₄ := B.product_upper (e:=e) (f:=f) (k:=1152) (d:=d) hD (by omega) (hi'.trans hd)
    (fun A hA h => ht A hA h e he' f hf)
  exact (abs_sub_le _ _ _).trans (add_le_add ((abs_sub_le _ _ _).trans
    (add_le_add h₁ h₂)) h₄)
end LegalBand

end
end AuxNiceness.C3

/- ResidueLink -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
theorem root_order {i j : ℕ} : B.root i ≤ B.root j ↔ i ≤ j := by
  simp only [root,Nat.add_le_add_iff_left,Nat.mul_le_mul_left_iff B.hs]

theorem class_sum (h : B.step=B.b-1) (f : ℕ → ℝ) :
    (∑ n ∈ range (B.b^B.L),
      if n%(B.b-1)=B.off ∧ B.root B.l ≤ n ∧ n < B.root B.n+1 then f n else 0) =
    ∑ i ∈ B.indices, f (B.root i) := by
  have hn : B.root B.n < B.b^B.L := by
    by_contra! ht
    have hb := B.hb
    have h₁ := Nat.pow_le_pow_left ht 2
    have h₂ : B.b^B.s₂ ≤ (B.b^B.L)^2 := by
      rw [← pow_mul,mul_comm B.L];exact Nat.pow_le_pow_right (by omega) B.h₂
    exact (Nat.not_lt_of_ge (h₂.trans h₁)) B.last
  rw [← sum_filter,← h]
  symm
  apply sum_bij (fun i _ => B.root i)
  · intro i hi
    obtain ⟨hl,hr⟩ := mem_Ico.mp hi
    have he := B.root_order.mpr (Nat.le_of_lt_succ hr)
    exact mem_filter.mpr ⟨mem_range.mpr (he.trans_lt hn),
      by rw [root,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt B.ho],
      B.root_order.mpr hl,by omega⟩
  · intro i _ j _ he
    exact le_antisymm (B.root_order.mp (le_of_eq he)) (B.root_order.mp (le_of_eq he.symm))
  · intro n hn'
    obtain ⟨_,hc,hl,ht⟩ := mem_filter.mp hn'
    have he : B.root (n/B.step) = n := by
      rw [root,← hc,Nat.mod_add_div]
    refine ⟨n/B.step,mem_Ico.mpr ⟨B.root_order.mp (by rwa [he]),?_⟩,he⟩
    exact Nat.lt_succ_of_le (B.root_order.mp (by rw [he];omega))
  · intros;rfl
end LegalBand

end
end AuxNiceness.C3

/- SieveLink -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)
def sieve (g v : ℕ) (A : Finset ℕ) :=
  exteriorSieve B.b B.L B.off (B.root B.l) (B.root B.n+1) B.s₂ B.s₃ g v A

theorem sieve_link (h : B.step=B.b-1) (A : Finset ℕ)
    {g v d e f : ℕ} (hd : d=B.L-g+v) (he : e=2*B.L-B.s₂)
    (hf : f=3*B.L-B.s₃+v) (hg : 2*g ≤ B.L) (hg' : 4 ≤ g) (hv : v ≤ g)
    (k : ℕ) :
    (B.sieve g v A).ratio k k =
      B.normalizedJoint (range B.b \ A) d e f k / (B.b:ℝ)^B.L := by
  have h₁ := B.h₂
  have h₂ := B.h₂'
  have h₃ := B.h₃
  have h₄ := B.h₃'
  have hj : B.s₂-(d-e)=B.L+g-v := by omega
  have hk : B.s₃-(d-f)=2*B.L+g := by omega
  have hh : ∀ i, (B.sieve g v A).upper (B.root i) = B.heads d e f i := by
    intro i
    simp only [Sieve.upper,sieve,exteriorSieve,heads,pair,hj,hk,
      show B.s₂-(B.L+g-v)=d-e by omega,show B.s₃-(2*B.L+g)=d-f by omega]
  have hw : (B.sieve g v A).a+k+k=2*d-e-f+2*k := by
    change B.s₂-(B.L+g-v)+(B.s₃-(2*B.L+g))+k+k=_
    omega
  have hm : (B.sieve g v A).massAt k k =
      B.jointMass (range B.b \ A) d e f k / (B.b:ℝ)^B.L := by
    let S := B.sieve g v A
    let F := fun n => pass S.D (S.upper n ++ partialPair B.b k k (n^2,n^3))
    change (∑ n ∈ range (B.b^B.L), if n%(B.b-1)=B.off ∧ B.root B.l ≤ n ∧ n < B.root B.n+1
      then F n else 0)/(B.b:ℝ)^B.L = _
    rw [B.class_sum h,jointMass]
    congr 1
    apply sum_congr rfl
    intro i _
    unfold F S
    rw [hh]
    exact pass_perm _ (List.Perm.append_left _ (bottom_perm B.b (B.root i) k).symm)
  rw [Sieve.ratio,hm,hw,div_right_comm]
  rfl
end LegalBand

end
end AuxNiceness.C3

/- SeparationRate -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem separation_rate {b s u L d k : ℕ} (_he : b=2^s) (hb : 1 < b)
    (hx : 2^(32*b) ≤ b^u) (hg : d+k+u ≤ L) (hl : L ≤ b) :
    20^(2*d+2*k)*(6*(b:ℝ)^(d+k))/(b:ℝ)^L ≤ 1/(2:ℝ)^(4*b) := by
  rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  suffices ht : 20^(2*d+2*k)*(6*b^(d+k))*2^(4*b) ≤ b^L by exact_mod_cast ht
  apply le_trans _ (Nat.pow_le_pow_right (by omega : 0 < b) hg)
  rw [pow_add b (d+k) u]
  apply le_trans _ (Nat.mul_le_mul_left _ hx)
  rw [show 20^(2*d+2*k)*(6*b^(d+k))*2^(4*b) =
      b^(d+k)*(20^(2*d+2*k)*6*2^(4*b)) by ring]
  apply Nat.mul_le_mul_left
  apply (Nat.mul_le_mul_right _ (Nat.mul_le_mul (Nat.pow_le_pow_left
    (by decide : 20 ≤ 2^5) (2*d+2*k)) (by decide : 6 ≤ 2^3))).trans
  rw [← pow_mul,← pow_add,← pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem period_coprime {b : ℕ} (hb : 1 < b) : Nat.Coprime b (b-1) :=
  (Nat.coprime_self_sub_right hb.le).mpr (Nat.coprime_one_right b)

namespace LegalBand
variable (B : LegalBand)
def residual (D : Finset ℕ) (d e f : ℕ) :=
  (B.splitLaw D d e f*(1/(B.b:ℝ)^2) +
    survival B.b 1152 D*(B.volume/(B.b:ℝ)^2))/(B.b:ℝ)^B.L

theorem room {s g u v : ℕ} (he : B.b=2^s)
    (hx : 2^(32*B.b) ≤ B.b^u) (hg : 192*u ≤ g) (hg' : 2*g ≤ B.L)
    (hv : v ≤ 8*u) (hu : 24 ≤ u) (hl : B.L ≤ B.b) :
    let d := B.L-g+v
    3840 ≤ d ∧ d+24+2 ≤ B.L ∧ 24*d ≤ s*(B.L-d-2) ∧
    2*B.L-B.s₂ ≤ 16*dropScale B.L d ∧ 3*B.L-B.s₃+v ≤ 16*dropScale B.L d := by
  have ht : 32*B.b ≤ s*u := by
    have hh : 2^(32*B.b) ≤ (2^s)^u := hx.trans (by rw [← he])
    rw [← pow_mul] at hh
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hh
  dsimp only
  have h₁ := B.h₂'
  have h₂ := B.h₃'
  have hh := ht.trans (Nat.mul_le_mul_left s (show u ≤ B.L-(B.L-g+v)-2 by omega))
  unfold dropScale
  omega
end LegalBand

end
end AuxNiceness.C3

/- FourGroups -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)

/-- Uniform comparison with a single pair of bounded starting depths.
The same upper depth works for all admissible exclusion sets. -/
theorem four_groups {s g u v : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hc : B.step=B.b-1) (h₃ : (B.root B.n)^3 < B.b^B.s₃)
    (hL : B.s₂+B.s₃=B.b)
    (hu : 24 ≤ u) (hx : 2^(32*B.b) ≤ B.b^u) (hg : 192*u ≤ g) (hg' : 2*g ≤ B.L)
    (hv : v ≤ 8*u) :
    let d := B.L-g+v
    let e := 2*B.L-B.s₂
    let f := 3*B.L-B.s₃+v
    ∃ i, 3456 ≤ i ∧ i ≤ 3840 ∧ ∀ A : Finset ℕ, 20*A.card ≤ B.b →
      let D := range B.b \ A
      |(B.sieve g v A).ratio d (B.L-g) - B.productRatio D i 0 0 1152/(B.b:ℝ)^B.L| ≤
        2/(2:ℝ)^(4*B.b) + B.residual D d e f := by
  let d := B.L-g+v
  let e := 2*B.L-B.s₂
  let f := 3*B.L-B.s₃+v
  have hb := B.hb
  have hl : 5*B.L ≤ B.b+3 := by have := B.h₂';have := B.h₃';omega
  have hl' : B.L ≤ B.b := by omega
  obtain ⟨hd,hg₁,hg₂,he₁,hf⟩ := B.room he hx hg hg' hv hu hl'
  have hcop : Nat.Coprime B.b B.step := by rw [hc];exact period_coprime hb
  obtain ⟨i,hi,hi',ht⟩ := B.two_starts (A:=2) (T:=3840) (d:=d) he hs
    (by decide) hd hg₁ hg₂ hcop h₃
  refine ⟨i,by omega,hi',?_⟩
  intro A hA
  let D := range B.b \ A
  have hD : B.b ≤ D.card + A.card := by
    have hh : (range B.b).card ≤ D.card+A.card := card_le_card_sdiff_add_card
    rwa [card_range] at hh
  have hclass : B.off < B.b-1 := by rw [← hc];exact B.ho
  obtain ⟨k,hk,hk',_,hk₁⟩ := exterior_iteration he (by omega) hclass B.h₂ B.h₃
    hL hl (by omega : 0 < u) hx hg hg' hv (B.root B.l) (B.root B.n+1) A hA
  have h₁ : B.b ≤ 10*(D.card-(2*d+2*k)) := by unfold d;omega
  have h₂ := ht D sdiff_subset k (by omega) h₁ e he₁ f hf
  change |(B.sieve g v A).ratio d (B.L-g)-B.productRatio D i 0 0 1152/(B.b:ℝ)^B.L| ≤ _
  apply (abs_sub_le _ ((B.sieve g v A).ratio k k) _).trans
  apply (add_le_add hk₁ le_rfl).trans
  rw [B.sieve_link hc A (d:=d) (e:=e) (f:=f) rfl rfl rfl hg' (by omega) (by omega),
    ← sub_div,abs_div,abs_of_pos (by positivity : 0 < (B.b:ℝ)^B.L)]
  apply (add_le_add le_rfl (div_le_div_of_nonneg_right h₂ (by positivity))).trans
  rw [add_assoc (20^_ * _),add_div]
  have hr := separation_rate (d:=d) (k:=k) he hb hx (by unfold d;omega) hl'
  apply (add_le_add le_rfl (add_le_add hr le_rfl)).trans
  change 1/(2:ℝ)^(4*B.b)+(1/(2:ℝ)^(4*B.b)+B.residual D d e f) ≤ _
  exact le_of_eq (by ring)
end LegalBand

end
end AuxNiceness.C3

/- StartBounds -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem crude_fill_bound {b n m t : ℕ} (hb : 0 < b)
    (hn : b ≤ 10*(n-m)) (ht : m ≤ t)
    {x y : ℝ} (hx : x ≤ y) (hy : 0 ≤ y) :
    x/fill b n m ≤ 20^t*y := fill_rate hb (by omega : b ≤ 10*(n-m)) le_rfl hx hy
      |>.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) ht) hy)

theorem low_upper {b k : ℕ} (hb : 0 < b) {D : Finset ℕ}
    (hs : b ≤ 10*(D.card-2*k)) : survival b k D ≤ 20^(2*k) := by
  have h : lowTotal b k D ≤ (b:ℝ)^k := by
    simpa [lowTotal] using sum_le_card_nsmul (range (b^k))
      (fun n => pass D (lowWord b k n)) 1 (fun _ _ => (pass_bounds _ _).2)
  rw [survival,div_le_iff₀ (by positivity)]
  exact fill_rate hb hs le_rfl h (by positivity)

namespace LegalBand
variable (B : LegalBand)
theorem high_upper {D : Finset ℕ} {i T : ℕ}
    (hs : B.b ≤ 10*(D.card-2*i)) (hi : i ≤ T) :
    B.law D i ≤ 20^(2*T)*(B.indices.card:ℝ) := by
  have hb := B.hb
  apply crude_fill_bound (by omega : 0 < B.b) hs (by omega) _ (Nat.cast_nonneg B.indices.card)
  simpa [indices] using sum_le_card_nsmul B.indices
    (fun j => pass D (rootPrefix B.b B.s₂ B.s₃ B.step B.off i j)) 1
    (fun _ _ => (pass_bounds _ _).2)

theorem volume_bound : B.volume ≤ (B.b:ℝ)^B.L := by
  exact div_le_self (by positivity) (by exact_mod_cast B.hs)

theorem class_bound : (B.indices.card:ℝ) ≤ (B.b:ℝ)^B.L := by
  have hx : B.n < B.b^B.L := by
    by_contra! h
    have hb := B.hb
    have hh : B.b^B.L ≤ B.off+B.step*B.n :=
      h.trans ((Nat.le_mul_of_pos_left B.n B.hs).trans (Nat.le_add_left _ _))
    have ht : B.b^B.s₂ ≤ (B.b^B.L)^2 := by
      rw [← pow_mul,mul_comm B.L];exact Nat.pow_le_pow_right (by omega) B.h₂
    exact (Nat.not_lt_of_ge (ht.trans (Nat.pow_le_pow_left hh 2))) B.last
  have h : B.indices.card ≤ B.b^B.L := by rw [indices,Nat.card_Ico];omega
  exact_mod_cast h
end LegalBand

end
end AuxNiceness.C3

/- BudgetStarts -/
namespace AuxNiceness.C3
open Finset
noncomputable section

namespace LegalBand
variable (B : LegalBand)

theorem residual_cap {D : Finset ℕ} {d e f : ℕ} {X Y : ℝ} (hx : 0 ≤ X) (hy : 0 ≤ Y)
    (hh : B.splitLaw D d e f ≤ X*(B.indices.card:ℝ)+B.volume/(B.b:ℝ)^2)
    (hl : survival B.b 1152 D ≤ Y) :
    B.residual D d e f ≤ (X+1+Y)/(B.b:ℝ)^2 := by
  have hb := B.hb
  have hv : 0 ≤ B.volume := by unfold volume;positivity
  have ht : B.volume/(B.b:ℝ)^2 ≤ (B.b:ℝ)^B.L :=
    (div_le_self hv (one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ B.b)))).trans B.volume_bound
  have h₁ := hh.trans (add_le_add (mul_le_mul_of_nonneg_left B.class_bound hx) ht)
  rw [residual,div_le_iff₀ (by positivity)]
  apply (add_le_add (mul_le_mul_of_nonneg_right h₁ (by positivity))
    (mul_le_mul hl (div_le_div_of_nonneg_right B.volume_bound (by positivity))
      (by positivity) hy)).trans
  exact le_of_eq (by ring)

theorem start_budget {s d : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hd : 3840 ≤ d) (hl : d+24+2 ≤ B.L) (hg : 24*d ≤ s*(B.L-d-2))
    {D : Finset ℕ} (hD : D ⊆ range B.b) (hn : B.b ≤ 10*(D.card-2*d))
    {e f : ℕ} (he' : e ≤ 16*dropScale B.L d) (hf : f ≤ 16*dropScale B.L d) :
    B.residual D d e f ≤ ((20:ℝ)^(2*3840)+1+20^(2*1152))/(B.b:ℝ)^2 := by
  obtain ⟨i,_,hi,h⟩ := B.unequal_transfer (A:=2) he hs (by decide) hd hl hg
  have hb := B.hb
  apply B.residual_cap (by positivity) (by positivity)
  · have ht := (abs_le.mp (h D hD hn e he' f hf)).2
    exact (sub_le_iff_le_add'.mp ht).trans
      (add_le_add (B.high_upper (by omega) hi) le_rfl)
  exact low_upper (by omega) (by omega)
end LegalBand

end
end AuxNiceness.C3

/- UniformGroups -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def blockChoice (b s v : ℕ) := max 24 (max ((32*b+s-1)/s) ((v+7)/8))

theorem block_choice {b s v : ℕ} (he : b=2^s) (hs : 0 < s) :
    let u := blockChoice b s v
    24 ≤ u ∧ 2^(32*b) ≤ b^u ∧ v ≤ 8*u := by
  have hh : 32*b ≤ s*((32*b+s-1)/s) := by
    have := Nat.div_add_mod (32*b+s-1) s
    have := Nat.mod_lt (32*b+s-1) hs
    omega
  refine ⟨by unfold blockChoice;omega,?_,by unfold blockChoice;omega⟩
  apply le_trans _ (le_of_eq (congrArg (fun x => x^(blockChoice b s v)) he.symm))
  rw [← pow_mul]
  apply Nat.pow_le_pow_right (by decide)
  exact hh.trans (Nat.mul_le_mul_left _ (by unfold blockChoice;omega))

def startAllowance (b : ℕ) :=
  2/(2:ℝ)^(4*b) + ((20:ℝ)^(2*3840)+1+20^(2*1152))/(b:ℝ)^2

namespace LegalBand
variable (B : LegalBand)

theorem uniform_four_groups {s g v : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hc : B.step=B.b-1) (h₃ : (B.root B.n)^3 < B.b^B.s₃)
    (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L) :
    ∃ i, 3456 ≤ i ∧ i ≤ 3840 ∧ ∀ A : Finset ℕ, 20*A.card ≤ B.b →
      |(B.sieve g v A).ratio (B.L-g+v) (B.L-g) -
        B.productRatio (range B.b \ A) i 0 0 1152/(B.b:ℝ)^B.L| ≤ startAllowance B.b := by
  obtain ⟨hu,hx,hv⟩ := block_choice (v:=v) he (by omega)
  obtain ⟨i,h₁,h₂,h⟩ := B.four_groups he hs hc h₃ hL hu hx hg hg' hv
  have ht : 5*B.L ≤ B.b+3 := by have := B.h₂';have := B.h₃';omega
  have hl : B.L ≤ B.b := by omega
  obtain ⟨hd,hg₁,hg₂,he₁,hf⟩ := B.room he hx hg hg' hv hu hl
  refine ⟨i,h₁,h₂,?_⟩
  intro A hA
  have hh : (range B.b).card ≤ ((range B.b) \ A).card+A.card := card_le_card_sdiff_add_card
  rw [card_range] at hh
  apply (h A hA).trans
  exact add_le_add le_rfl (B.start_budget he hs hd hg₁ hg₂ sdiff_subset (by omega) he₁ hf)
end LegalBand

end
end AuxNiceness.C3


/- Pop -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def bandBlock (s h : ℕ) := 2^(s*h/6-s-1)

theorem band_index {b L s h i a : ℕ} (he : b=2^s) (hs : 18 ≤ s)
    (hl : 2 ≤ L) (hh : 6*(L-1)+2 ≤ h) (ha : a < b-1)
    (hi : i ∈ Ico (bandBlock s h) (2*bandBlock s h)) :
    b^(h-1) ≤ (a+(b-1)*i)^6 ∧ (a+(b-1)*i)^6 < b^h := by
  have hm := Nat.mul_le_mul_left s hh
  rw [Nat.mul_add, Nat.mul_left_comm s 6] at hm
  have ht := Nat.mul_le_mul_left s (show 1 ≤ L-1 by omega)
  rw [Nat.mul_one] at ht
  have hb : 2 ≤ b := he.symm ▸ Nat.le_self_pow (by omega) 2
  obtain ⟨hi,hj⟩ := mem_Ico.mp hi
  have eq : 2*b*bandBlock s h = 2^(s*h/6) := by
    rw [he,bandBlock,← pow_succ',← pow_add]
    congr 1; omega
  have lo : 2^(s*h/6) ≤ 4*(a+(b-1)*i) := by
    rw [← eq]
    have hx := Nat.mul_le_mul (show 2*b ≤ 4*(b-1) by omega) hi
    rw [Nat.mul_assoc 4] at hx
    omega
  have up : a+(b-1)*i < 2^(s*h/6) := by
    rw [← eq,Nat.mul_comm 2 b,Nat.mul_assoc]
    have hx := Nat.mul_le_mul (show b-1 ≤ b by omega) (show i+1 ≤ 2*bandBlock s h by omega)
    rw [Nat.mul_add,Nat.mul_one] at hx
    omega
  constructor
  · apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 4^6)
    rw [← Nat.mul_pow]
    apply le_trans _ (Nat.pow_le_pow_left lo 6)
    rw [he, ← pow_mul, ← pow_mul]
    change (2:ℕ)^12 * 2^(s*(h-1)) ≤ _
    rw [← pow_add]
    apply Nat.pow_le_pow_right (by decide)
    have hz : s*(h-1)+s=s*h := by
      rw [← Nat.mul_succ]; congr 1; omega
    omega
  · apply lt_of_lt_of_le (Nat.pow_lt_pow_left up (by decide : 6 ≠ 0))
    rw [he,← pow_mul,← pow_mul]
    exact Nat.pow_le_pow_right (by decide) (by omega)

theorem block_size {b L s h : ℕ} (he : b=2^s) 
    (hl : 2 ≤ L) (hh : 6*(L-1)+2 ≤ h) :
    b^L * 2^(s/3) ≤ 2*b^2*bandBlock s h := by
  have hm := Nat.mul_le_mul_left s hh
  rw [Nat.mul_add, Nat.mul_left_comm s 6] at hm
  have hz : s*(L-1)+s=s*L := by rw [← Nat.mul_succ]; congr 1; omega
  rw [he,bandBlock,← pow_mul,← pow_mul,← pow_succ',← pow_add,← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  omega

def fitsPowers (b t u n : ℕ) :=
  b^(t-1) ≤ n^2 ∧ n^2 < b^t ∧ b^(u-1) ≤ n^3 ∧ n^3 < b^u

theorem sixth_fit {b t u n h : ℕ} (hb : 0 < b)
    (hl : 3*(t-1) < h) (hl' : 2*(u-1) < h)
    (hu : h ≤ 3*t) (hu' : h ≤ 2*u)
    (hn : b^(h-1) ≤ n^6 ∧ n^6 < b^h) : fitsPowers b t u n := by
  have hp : (n^2)^3=n^6 := by rw [← pow_mul]
  have hq : (n^3)^2=n^6 := by rw [← pow_mul]
  refine ⟨le_of_not_gt fun e => ?_,lt_of_not_ge fun e => ?_,
    le_of_not_gt fun e => ?_,lt_of_not_ge fun e => ?_⟩
  · have z := Nat.pow_lt_pow_left e (by decide : 3 ≠ 0)
    rw [hp,← pow_mul] at z
    exact z.not_ge ((Nat.pow_le_pow_right hb (by omega)).trans hn.1)
  · have z := Nat.pow_le_pow_left e 3
    rw [hp,← pow_mul] at z
    exact hn.2.not_ge ((Nat.pow_le_pow_right hb (by omega)).trans z)
  · have z := Nat.pow_lt_pow_left e (by decide : 2 ≠ 0)
    rw [hq,← pow_mul] at z
    exact z.not_ge ((Nat.pow_le_pow_right hb (by omega)).trans hn.1)
  · have z := Nat.pow_le_pow_left e 2
    rw [hq,← pow_mul] at z
    exact hn.2.not_ge ((Nat.pow_le_pow_right hb (by omega)).trans z)

namespace LegalBand
variable (B : LegalBand)
def CompleteBand : Prop :=
  ∀ i, i ∈ B.indices ↔ fitsPowers B.b B.s₂ B.s₃ (B.root i)

theorem block_card {s : ℕ} (he : B.b=2^s) (hs : 18 ≤ s)
    (hl : 2 ≤ B.L) (hc : B.step=B.b-1) (hf : B.CompleteBand) :
    bandBlock s (min (3*B.s₂) (2*B.s₃)) ≤ B.indices.card := by
  let h := min (3*B.s₂) (2*B.s₃)
  have hb := B.hb
  have hm : 6*(B.L-1)+2 ≤ h := by
    have := B.h₂'; have := B.h₃'; unfold h;omega
  have hx := (hf B.l).mp (mem_Ico.mpr ⟨le_rfl,Nat.lt_succ_of_le B.hl⟩)
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hx
  have hz := Nat.pow_le_pow_left h₁ 3
  have hy := Nat.pow_le_pow_left h₃ 2
  have hu := Nat.pow_lt_pow_left h₂ (by decide : 3 ≠ 0)
  have hv := Nat.pow_lt_pow_left h₄ (by decide : 2 ≠ 0)
  simp only [← pow_mul,show 2*3=6 by decide] at hz hy hu hv
  have top : (B.root B.l)^6 < B.b^h := by
    unfold h
    rcases min_choice (3*B.s₂) (2*B.s₃) with e|e
    · rw [e,mul_comm]; exact hu
    · rw [e,mul_comm]; exact hv
  have lo : 3*(B.s₂-1) < h := by
    by_contra! e
    exact top.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hz)
  have lo' : 2*(B.s₃-1) < h := by
    by_contra! e
    exact top.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hy)
  have sub : Ico (bandBlock s h) (2*bandBlock s h) ⊆ B.indices := by
    intro i hi
    apply (hf i).mpr
    apply sixth_fit (by omega) lo lo' (min_le_left _ _) (min_le_right _ _)
    unfold root
    rw [hc]
    exact band_index he hs hl hm (hc ▸ B.ho) hi
  have hh := card_le_card sub
  rw [Nat.card_Ico] at hh
  change bandBlock s h ≤ _
  omega

theorem population {s : ℕ} (he : B.b=2^s) (hs : 18 ≤ s)
    (hl : 2 ≤ B.L) (hc : B.step=B.b-1) (hf : B.CompleteBand) :
    B.b^B.L * 2^(s/3) ≤ 2*B.b^2*B.indices.card := by
  let h := min (3*B.s₂) (2*B.s₃)
  have hb := B.hb
  have hm : 6*(B.L-1)+2 ≤ h := by
    have := B.h₂'; have := B.h₃'; unfold h;omega
  exact (block_size he hl hm).trans (Nat.mul_le_mul_left _ (B.block_card he hs hl hc hf))

theorem root_cap {s : ℕ} (he : B.b=2^s) (hs : 18 ≤ s)
    (hl : 2 ≤ B.L) (hc : B.step=B.b-1) (hf : B.CompleteBand)
    (i : ℕ) (hi : i ∈ B.indices) :
    B.root i ≤ B.step*(8*B.indices.card) := by
  let h := min (3*B.s₂) (2*B.s₃)
  have hb := B.hb
  have hh : 6*(B.L-1)+2 ≤ h := by
    have := B.h₂'; have := B.h₃'; unfold h;omega
  have hm := Nat.mul_le_mul_left s hh
  rw [Nat.mul_add, Nat.mul_left_comm s 6] at hm
  have ht := Nat.mul_le_mul_left s (show 1 ≤ B.L-1 by omega)
  rw [Nat.mul_one] at ht
  obtain ⟨_,h₂,_,h₄⟩ := (hf i).mp hi
  have hu := Nat.pow_lt_pow_left h₂ (by decide : 3 ≠ 0)
  have hv := Nat.pow_lt_pow_left h₄ (by decide : 2 ≠ 0)
  simp only [← pow_mul,show 2*3=6 by decide] at hu hv
  have top : (B.root i)^6 < B.b^h := by
    unfold h
    rcases min_choice (3*B.s₂) (2*B.s₃) with e|e
    · rw [e,mul_comm]; exact hu
    · rw [e,mul_comm]; exact hv
  have bound : B.root i ≤ 2^(s*h/6+1) := by
    by_contra! e
    apply top.not_ge
    apply le_trans _ (Nat.pow_le_pow_left e.le 6)
    rw [he,← pow_mul,← pow_mul]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have eq : 4*B.b*bandBlock s h = 2^(s*h/6+1) := by
    rw [he,bandBlock,show (4:ℕ)=2^2 by decide,← pow_add,← pow_add]
    congr 1;omega
  rw [← eq] at bound
  rw [← Nat.mul_assoc]
  exact bound.trans (Nat.mul_le_mul (by omega) (B.block_card he hs hl hc hf))

end LegalBand
end
end AuxNiceness.C3

/- Norm -/
namespace AuxNiceness.C3
open Finset
noncomputable section

def classCost : ℝ := 2*(2+(20^7680+1+20^2304))
theorem allowance_cap {b : ℕ} (hb : 0 < b) :
    startAllowance b * (2*(b:ℝ)^2) ≤ classCost := by
  have hh : (b:ℝ)^2 ≤ 2^(4*b) := by
    have hx : b^2 ≤ (2:ℕ)^(4*b) := by
      apply (Nat.pow_le_pow_left Nat.lt_two_pow_self.le 2).trans
      rw [← pow_mul]
      exact Nat.pow_le_pow_right (by decide) (by omega)
    exact_mod_cast hx
  unfold startAllowance classCost
  rw [add_mul,mul_comm (2:ℝ) ((b:ℝ)^2), ← mul_assoc,← mul_assoc]
  have hx : 2/(2:ℝ)^(4*b)*(b:ℝ)^2 ≤ 2 := by
    rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
    exact mul_le_mul_of_nonneg_left hh (by norm_num)
  rw [div_mul_cancel₀ _ (by positivity : (b:ℝ)^2 ≠ 0)]
  rw [mul_comm (2:ℝ) (2+_),add_mul (2:ℝ) _ 2]
  exact add_le_add (mul_le_mul_of_nonneg_right hx (by norm_num : (0:ℝ) ≤ 2)) le_rfl

namespace LegalBand
variable (B : LegalBand)

def conditioned (g v : ℕ) (A : Finset ℕ) :=
  (B.sieve g v A).ratio (B.L-g+v) (B.L-g) * (B.b:ℝ)^B.L / B.indices.card

def opening (i : ℕ) (A : Finset ℕ) :=
  B.productRatio (range B.b \ A) i 0 0 1152 / B.indices.card

theorem card_pos : 0 < (B.indices.card:ℝ) := by
  exact_mod_cast Finset.card_pos.mpr ⟨B.l,mem_Ico.mpr ⟨le_rfl,Nat.lt_succ_of_le B.hl⟩⟩

theorem normalized_groups {s g v : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L) :
    ∃ i, 3456 ≤ i ∧ i ≤ 3840 ∧ ∀ A : Finset ℕ, 20*A.card ≤ B.b →
      |B.conditioned g v A - B.opening i A| ≤ classCost/(2:ℝ)^(s/3) := by
  have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
  have hl : 2 ≤ B.L := by unfold blockChoice at hg; omega
  have hu := ((hf B.n).mp (mem_Ico.mpr ⟨B.hl,lt_add_one _⟩)).2.2.2
  obtain ⟨i,hi,hj,h⟩ := B.uniform_four_groups he hs hc hu hL hg hg'
  have hp : (B.b:ℝ)^B.L * 2^(s/3) ≤ 2*(B.b:ℝ)^2*B.indices.card := by
    exact_mod_cast B.population he (by omega) hl hc hf
  refine ⟨i,hi,hj,fun A hA => ?_⟩
  have hz := B.card_pos
  have hk := h A hA
  unfold conditioned opening
  rw [← sub_div,abs_div,abs_of_pos hz,div_le_div_iff₀ hz (by positivity)]
  rw [← div_mul_cancel₀ (B.productRatio _ _ _ _ _) (by positivity : (B.b:ℝ)^B.L ≠ 0),
    ← sub_mul,abs_mul,abs_of_pos (by positivity : 0 < (B.b:ℝ)^B.L),mul_assoc]
  apply (mul_le_mul hk hp (by positivity) ((abs_nonneg _).trans hk)).trans
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (allowance_cap hb) hz.le
end LegalBand
end
end AuxNiceness.C3

/- Union3 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace LegalBand
variable (B : LegalBand)

theorem independent_cap (D : Finset ℕ) (d k : ℕ) :
    B.productMass D d 0 0 k ≤ B.indices.card := by
  unfold productMass
  apply le_trans (b := ∑ _i ∈ B.indices, (1:ℝ))
  · apply sum_le_sum
    intro i _
    have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
    unfold residueMean
    rw [div_le_iff₀ (by positivity),one_mul]
    apply le_trans (b := ∑ _x ∈ range (B.b^k), (1:ℝ))
    · exact sum_le_sum fun x _ => (pass_bounds _ _).2
    simp
  simp

theorem opening_cap {i : ℕ} (hi : i ≤ 3840) (hb : 20000 ≤ B.b)
    (A : Finset ℕ) (hA : 20*A.card ≤ B.b) :
    B.opening i A ≤ 20^9984 := by
  have hh : (range B.b).card ≤ ((range B.b) \ A).card+A.card := card_le_card_sdiff_add_card
  rw [card_range] at hh
  unfold opening productRatio
  rw [div_le_iff₀ B.card_pos]
  exact fill_rate (by omega) (by omega) (by omega) (B.independent_cap _ _ _) B.card_pos.le

theorem exclusion_cap {s g v : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L)
    (A : Finset ℕ) (hA : 20*A.card ≤ B.b) :
    B.conditioned g v A ≤ 20^9984 + classCost := by
  obtain ⟨i,_,hi,h⟩ := B.normalized_groups he hs hc hf hL hg hg'
  have hb : 20000 ≤ B.b := by
    rw [he]
    exact le_trans (by decide : 20000 ≤ 2^15) (Nat.pow_le_pow_right (by decide) (by omega))
  have hp : classCost/(2:ℝ)^(s/3) ≤ classCost :=
    div_le_self (by unfold classCost; positivity) (one_le_pow₀ (by norm_num))
  exact (sub_le_iff_le_add'.mp ((le_abs_self _).trans (h A hA))).trans
    (add_le_add (B.opening_cap hi hb A hA) hp)

end LegalBand

theorem weighted_classes (S : Finset ℕ) (w p : ℕ → ℝ) (l u : ℝ)
    (hw : ∀ i ∈ S, 0 ≤ w i) (h : 0 < ∑ i ∈ S, w i)
    (hp : ∀ i ∈ S, l ≤ p i ∧ p i ≤ u) :
    l ≤ (∑ i ∈ S, w i * p i)/(∑ i ∈ S, w i) ∧
    (∑ i ∈ S, w i * p i)/(∑ i ∈ S, w i) ≤ u := by
  rw [le_div_iff₀ h,div_le_iff₀ h,mul_comm l,mul_comm u,sum_mul,sum_mul]
  exact ⟨sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hp i hi).1 (hw i hi),
    sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hp i hi).2 (hw i hi)⟩
end
end AuxNiceness.C3

/- BuildBand -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem build_band {s b L t u a : ℕ} (he : b=2^s) (hs : 18 ≤ s)
    (hl : 2 ≤ L) (ha : a < b-1)
    (ht : t ≤ 2*L) (ht' : 2*L ≤ t+1) (hu : u ≤ 3*L) (hu' : 3*L ≤ u+2)
    (hx : 3*(t-1) < 2*u) (hy : 2*(u-1) < 3*t) :
    ∃ B : LegalBand, B.b=b ∧ B.L=L ∧ B.s₂=t ∧ B.s₃=u ∧
      B.step=b-1 ∧ B.off=a ∧ B.CompleteBand := by
  classical
  have hb : 2 ≤ b := by omega
  let R := fun i => a+(b-1)*i
  have mono : Monotone R := fun i j hij => Nat.add_le_add_left (Nat.mul_le_mul_left _ hij) _
  let S := (range (b^L)).filter fun i => fitsPowers b t u (R i)
  have mem (i : ℕ) : i ∈ S ↔ fitsPowers b t u (R i) := by
    unfold S; rw [mem_filter,mem_range]
    refine ⟨fun h => h.2,fun h => ⟨?_,h⟩⟩
    have h₁ : i ≤ R i := by
      have h₂ := Nat.mul_le_mul_right i (show 1 ≤ b-1 by omega)
      unfold R;omega
    by_contra! hn
    have hz := Nat.pow_le_pow_left (hn.trans h₁) 2
    rw [← pow_mul] at hz
    exact h.2.1.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hz)
  let h := min (3*t) (2*u)
  have hm : 6*(L-1)+2 ≤ h := by unfold h;omega
  have hn : S.Nonempty := by
    have hp : 0 < bandBlock s h := by unfold bandBlock; positivity
    refine ⟨bandBlock s h,(mem _).mpr ?_⟩
    apply sixth_fit (by omega) (show 3*(t-1)<h by unfold h;omega)
      (by unfold h;omega) (min_le_left _ _) (min_le_right _ _)
    exact band_index he hs hl hm ha (mem_Ico.mpr ⟨le_rfl, by omega⟩)
  let l := S.min' hn
  let n := S.max' hn
  have h₁ := (mem l).mp (min'_mem S hn)
  have h₂ := (mem n).mp (max'_mem S hn)
  let B : LegalBand := ⟨b,L,t,u,b-1,a,l,n,hb,by omega,by omega,ha,
    min'_le S n (max'_mem S hn),ht,ht',hu,hu',h₁.1,h₂.2.1⟩
  refine ⟨B,rfl,rfl,rfl,rfl,rfl,rfl,?_⟩
  intro i
  change i ∈ Ico l (n+1) ↔ fitsPowers b t u (R i)
  rw [mem_Ico,Nat.lt_succ_iff]
  constructor
  · rintro ⟨hi,hj⟩
    exact ⟨h₁.1.trans (Nat.pow_le_pow_left (mono hi) _),
      lt_of_le_of_lt (Nat.pow_le_pow_left (mono hj) _) h₂.2.1,
      h₁.2.2.1.trans (Nat.pow_le_pow_left (mono hi) _),
      lt_of_le_of_lt (Nat.pow_le_pow_left (mono hj) _) h₂.2.2.2⟩
  · intro hi
    exact ⟨min'_le S i ((mem i).mpr hi),le_max' S i ((mem i).mpr hi)⟩
end
end AuxNiceness.C3

/- Prog -/
namespace AuxNiceness.C3.Progression
open Finset
open scoped Classical
noncomputable section
theorem head_event {b : ℕ} {N M η u v c : ℝ} (B : LegalBand) (s : Finset ℕ) (P : ℕ → Prop)
    (hb : 0 < b) (hn : 0 < N) (hm : 0 < M) (hmn : N=B.step*M) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (B.root n:ℝ) ≤ N)
    (scale : headScale b M η u v)
    (event : ∀ n ∈ s, P n → closePhase u v c (1/b) ((B.root n:ℝ)/N)) :
    ((s.filter P).card:ℝ) ≤ 45*η*M := by
  let X := fun n : ℕ => (B.root n:ℝ)/N
  have unit : ∀ n ∈ s, 0 ≤ X n ∧ X n ≤ 1 := by
    intro n h
    unfold X
    exact ⟨by positivity, (div_le_one hn).mpr (hs n h)⟩
  have sep : ∀ i ∈ s, ∀ j ∈ s, i ≤ j → 1/M*((j:ℝ)-i) ≤ X j-X i := by
    intro i _ j _ _
    unfold X
    have ht : (0:ℝ) < B.step := by exact_mod_cast B.hs
    unfold LegalBand.root
    rw [hmn]
    push_cast
    apply le_of_eq
    field_simp
    ring
  have h₁ : s.filter P ⊆ s.filter (fun i => closePhase u v c (1/b) (X i)) :=
    fun i hi => mem_filter.mpr ⟨(mem_filter.mp hi).1,event i (mem_filter.mp hi).1 (mem_filter.mp hi).2⟩
  have h₂ : 1/(b:ℝ) ≤ 1 := (div_le_one (by positivity)).mpr (by exact_mod_cast hb)
  apply (Nat.cast_le.mpr (card_le_card h₁)).trans
  apply (leading_count (σ:=1/M) s X u v c (by positivity) he he' scale.1 (by positivity) unit sep).trans
  apply (phase_rate he scale.1 (by positivity) (by positivity) h₂ hr scale.2.1 scale.2.2).trans
  exact le_of_eq (by field_simp)
theorem head_start {b : ℕ} {N M η : ℝ} (B : LegalBand) (s I D : Finset ℕ) (p : ℕ → Position)
    (hb : 0 < b) (hn : 0 < N) (hm : 0 < M) (hmn : N=B.step*M) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (B.root n:ℝ) ≤ N)
    (sc : ∀ i ∈ I, headScale b M η ((p i).U b N) ((p i).V b N))
    (pair : ∀ i ∈ I, ∀ j ∈ I, i ≠ j →
      headScale b M η ((p i).U b N-(p j).U b N) ((p i).V b N-(p j).V b N)) :
    ((s.filter (fun n => ¬ headOK b I D p (B.root n))).card:ℝ) ≤
      I.card * ((D.card:ℝ)+I.card) * (45*η*M) := by
  let F := fun i d n => (p i).read b (B.root n) = d
  let G := fun i j n => i ≠ j ∧ (p i).read b (B.root n) = (p j).read b (B.root n)
  let bad := fun i n => (∃ d ∈ D, F i d n) ∨ (∃ j ∈ I, G i j n)
  have hh : ∀ i ∈ I, ((s.filter (bad i)).card:ℝ) ≤
      ((D.card:ℝ)+I.card) * (45*η*M) := by
    intro i hi
    have h₁ := finite_union s D (F i) (fun d _ =>
      head_event B (c:=-(d:ℝ)/b) s (F i d) hb hn hm hmn he he' hr hs (sc i hi)
        (fun n _ h => forbidden_phase (p i) hb hn h))
    have h₂ := finite_union s I (G i) (M:=45*η*M) (by
      intro j hj
      by_cases hij : i=j
      · subst j
        simp [G]
        positivity
      exact head_event B (c:=0) s (G i j) hb hn hm hmn he he' hr hs (pair i hi j hj hij)
        (fun n _ h => pair_phase (p i) (p j) hb hn h.2))
    have h₃ := count_or s (fun n => ∃ d ∈ D, F i d n) (fun n => ∃ j ∈ I, G i j n)
    have h₄ := Nat.cast_le (α:=ℝ) |>.mpr h₃
    rw [Nat.cast_add] at h₄
    have hu : s.filter (bad i) = s.filter (fun n => (∃ d ∈ D, F i d n) ∨ ∃ j ∈ I, G i j n) := by
      ext n; simp only [mem_filter,bad]
    rw [hu,add_mul]
    apply h₄.trans
    exact add_le_add (by convert h₁ using 3; ext n; simp) (by convert h₂ using 3; ext n; simp)
  rw [mul_assoc (I.card:ℝ)]
  apply le_trans _ (finite_union s I bad (M:=((D.card:ℝ)+I.card) * (45*η*M)) (by
    intro i hi
    convert hh i hi using 3
    ext n; simp))
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n h
  obtain ⟨h,hn'⟩ := mem_filter.mp h
  simp only [mem_filter]
  refine ⟨h,?_⟩
  by_contra hc
  apply hn'
  constructor
  · intro i hi hd
    exact hc ⟨i,hi,Or.inl ⟨_,hd,rfl⟩⟩
  · intro i hi j hj heq
    by_contra hne
    exact hc ⟨i,hi,Or.inr ⟨j,hj,hne,heq⟩⟩
def startLoss (B : LegalBand) (b k : ℕ) (s I : Finset ℕ) (p : ℕ → Position) (x : ℕ) : ℝ :=
  if (bottom b x k).Nodup then
    ((s.filter fun n => ¬ headOK b I (bottom b x k).toFinset p (B.root n)).card:ℝ)
  else s.card

theorem joint_start_loss {b q a k : ℕ} {N M η : ℝ} (B : LegalBand) (s I : Finset ℕ) (p : ℕ → Position)
    (hq : q = 2^a) (h4 : 4 ≤ q) (hd : q^3 ∣ b)
    (hb : 0 < b) (hn : 0 < N) (hm : 0 < M) (hmn : N=B.step*M) (he : 0 < η) (he' : η ≤ 1)
    (hr : 1/(b:ℝ) ≤ η^3) (hs : ∀ n ∈ s, (B.root n:ℝ) ≤ N)
    (sc : ∀ i ∈ I, headScale b M η ((p i).U b N) ((p i).V b N))
    (pair : ∀ i ∈ I, ∀ j ∈ I, i ≠ j →
      headScale b M η ((p i).U b N-(p j).U b N) ((p i).V b N-(p j).V b N)) :
    ∑ x ∈ range (b^k), startLoss B b k s I p x ≤
      (b:ℝ)^k * highCost k I η M + ((b:ℝ)^k*((2*k^2+k:ℕ):ℝ)/q)*s.card := by
  let P := fun x => (bottom b x k).Nodup
  have hc : q*failures (b^k) P ≤ b^k*(2*k^2+k) := by
    apply le_trans _ (low_collisions hq h4 hd hb k)
    exact Nat.mul_le_mul_left _ (failures_mono _ (fun x hx => (bottom_perm b x k).nodup_iff.mpr hx))
  have hf : (failures (b^k) P:ℝ) ≤ (b:ℝ)^k*((2*k^2+k:ℕ):ℝ)/q := by
    rw [le_div_iff₀ (by positivity),mul_comm]
    exact_mod_cast hc
  have hu : ∀ x ∈ range (b^k), startLoss B b k s I p x ≤
      highCost k I η M + (if ¬ P x then (1:ℝ) else 0)*s.card := by
    intro x _
    by_cases hx : (bottom b x k).Nodup
    · have h := head_start B s I (bottom b x k).toFinset p hb hn hm hmn he he' hr hs sc pair
      rw [List.toFinset_card_of_nodup hx,bottom_length] at h
      simpa [startLoss,P,hx,highCost] using h
    · simp [startLoss,P,hx]
      unfold highCost
      positivity
  apply (sum_le_sum hu).trans
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, card_range,Nat.cast_pow,← sum_mul]
  apply add_le_add le_rfl
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  rw [failures_sum,Nat.cast_sum] at hf
  simpa using hf


end
end AuxNiceness.C3.Progression

/- Layout3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
open scoped Classical
noncomputable section
variable (B : LegalBand)
def slots (d i : ℕ) : Position :=
  if i < d then ⟨false,B.s₂-d+i⟩ else ⟨true,B.s₃-d+(i-d)⟩

theorem slot_layout (d j : ℕ) :
    B.heads d 0 0 j = (List.range (2*d)).map fun i => (B.slots d i).read B.b (B.root j) := by
  simp only [heads,partialPair,pair,Nat.sub_zero,lowDigits,two_mul,List.range_add,
    List.map_append,List.map_map]
  congr 1
  · apply List.map_congr_left
    intro i hi
    simp [slots,List.mem_range.mp hi,Position.read,Position.power,dig,Nat.div_div_eq_div_mul,pow_add]
  · apply List.map_congr_left
    intro i hi
    simp [Function.comp,slots,Position.read,Position.power,dig,Nat.div_div_eq_div_mul,pow_add]

theorem slot_pass {d j k x : ℕ} (hl : (bottom B.b x k).Nodup)
    (hh : headOK B.b (range (2*d)) (bottom B.b x k).toFinset (B.slots d) (B.root j)) :
    B.stages (range B.b) d 0 0 k j x = 1 := by
  have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
  unfold stages pass test
  rw [B.slot_layout,ite_eq_left]
  · simp
  constructor
  · rw [List.nodup_append]
    refine ⟨List.Nodup.map_on ?_ List.nodup_range,hl,?_⟩
    · intro i hi l hli e
      exact hh.2 (mem_range.mpr (List.mem_range.mp hi)) (mem_range.mpr (List.mem_range.mp hli)) e
    · intro a ha b hb' hab
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
      subst b
      exact hh.1 i (mem_range.mpr (List.mem_range.mp hi)) (List.mem_toFinset.mpr hb')
  · rw [List.toFinset_append,union_subset_iff]
    refine ⟨?_,bottom_range hb x k⟩
    intro a ha
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp ha)
    exact mem_range.mpr (Nat.mod_lt _ hb)

theorem slot_loss (d k x : ℕ) :
    (B.indices.card:ℝ) - ∑ j ∈ B.indices, B.stages (range B.b) d 0 0 k j x ≤
      Progression.startLoss B B.b k B.indices (range (2*d)) (B.slots d) x := by
  unfold Progression.startLoss
  split
  · rename_i hl
    rw [← sum_boole,show (B.indices.card:ℝ) = ∑ _j ∈ B.indices, (1:ℝ) by simp,← sum_sub_distrib]
    apply sum_le_sum
    intro j _
    split
    · exact sub_le_self _ (pass_bounds _ _).1
    · rename_i hh; rw [B.slot_pass hl (not_not.mp hh),sub_self]
  · exact sub_le_self _ (sum_nonneg fun _ _ => (pass_bounds _ _).1)
end
end AuxNiceness.C3.LegalBand

/- Start3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
open scoped Classical
noncomputable section
variable (B : LegalBand)

def startBudget (d k : ℕ) (M η q : ℝ) :=
  (B.b:ℝ)^k * highCost k (range (2*d)) η M +
  ((B.b:ℝ)^k*((2*k^2+k:ℕ):ℝ)/q)*B.indices.card

def Scales (d : ℕ) (N M η : ℝ) : Prop :=
  0 < N ∧ 0 < M ∧ N=B.step*M ∧ 0 < η ∧ η ≤ 1 ∧ 1/(B.b:ℝ) ≤ η^3 ∧
  (∀ j ∈ B.indices, (B.root j:ℝ) ≤ N) ∧
  (∀ i ∈ range (2*d), headScale B.b M η ((B.slots d i).U B.b N) ((B.slots d i).V B.b N)) ∧
  (∀ i ∈ range (2*d), ∀ j ∈ range (2*d), i ≠ j →
    headScale B.b M η ((B.slots d i).U B.b N-(B.slots d j).U B.b N)
      ((B.slots d i).V B.b N-(B.slots d j).V B.b N))

theorem budget_bound {s d k : ℕ} (he : B.b=2^s) (hs : 6 ≤ s)
    {N M η : ℝ} (sc : B.Scales d N M η) :
    (B.b:ℝ)^k * (B.indices.card - B.productMass (range B.b) d 0 0 k) ≤
      B.startBudget d k M η (2^(s/3)) := by
  have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
  obtain ⟨hn,hm,hmn,hη,he',hr,hj,h₁,h₂⟩ := sc
  have hq : 4 ≤ (2:ℕ)^(s/3) := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 2 ≤ s/3)
  have hd : ((2:ℕ)^(s/3))^3 ∣ B.b := by rw [he,← pow_mul];exact Nat.pow_dvd_pow _ (by omega)
  have hh := Progression.joint_start_loss (k:=k) B B.indices (range (2*d)) (B.slots d)
    rfl hq hd hb hn hm hmn hη he' hr hj h₁ h₂
  push_cast at hh
  unfold startBudget
  push_cast
  apply le_trans _ ((sum_le_sum (fun x _ => B.slot_loss d k x)).trans hh)
  rw [sum_sub_distrib,sum_const,nsmul_eq_mul,card_range,Nat.cast_pow,sum_comm,
    productMass,mul_sub,mul_sum]
  simp only [residueMean,Nat.cast_pow,mul_div_cancel₀ _ (by positivity : (B.b:ℝ)^k ≠ 0)]
  exact le_rfl

theorem ratio_lower {b k : ℕ} {x y : ℝ} (hb : 0 < b) (hk : k ≤ b) (hy : 0 < y)
    (h : y-x ≤ y/32) : 31/32 ≤ x / fill b b k / y := by
  rw [le_div_iff₀ hy,le_div_iff₀ (fill_positive hb hk)]
  apply le_trans (mul_le_of_le_one_right (by positivity) (fill_le_one _ hb le_rfl))
  linarith only [h]

theorem opening_lower {s d : ℕ} (he : B.b=2^s) (hs : 6 ≤ s)
    {N M η : ℝ} (sc : B.Scales d N M η) (hd : 2*d+2*1152 ≤ B.b)
    (budget : B.startBudget d 1152 M η (2^(s/3)) ≤
      (B.b:ℝ)^1152 * (B.indices.card/32 : ℝ)) :
    31/32 ≤ B.opening d ∅ := by
  have hb : 0 < B.b := lt_of_lt_of_le (by decide) B.hb
  have h := le_of_mul_le_mul_left ((B.budget_bound he hs sc).trans budget)
    (by positivity : 0 < (B.b:ℝ)^1152)
  simp only [opening,productRatio,sdiff_empty,card_range,Nat.sub_zero] at *
  exact ratio_lower hb hd B.card_pos h

theorem class_lower {s g v : ℕ} (he : B.b=2^s) (hs : 8192 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L)
    (small : classCost/(2:ℝ)^(s/3) ≤ 1/32)
    (start : ∀ d, 3456 ≤ d → d ≤ 3840 → ∃ N M η, B.Scales d N M η ∧
      B.startBudget d 1152 M η (2^(s/3)) ≤ (B.b:ℝ)^1152 * (B.indices.card/32 : ℝ)) :
    15/16 ≤ B.conditioned g v ∅ := by
  obtain ⟨d,h₁,h₂,h⟩ := B.normalized_groups he hs hc hf hL hg hg'
  obtain ⟨N,M,η,sc,hb⟩ := start d h₁ h₂
  have ht : 20000 ≤ B.b := by
    rw [he]
    exact le_trans (by decide : 20000 ≤ 2^15) (Nat.pow_le_pow_right (by decide) (by omega))
  have hu := B.opening_lower he (by omega) sc (by omega) hb
  have hz := (abs_le.mp ((h ∅ (by simp)).trans small)).1
  linarith only [hu,hz]
end
end AuxNiceness.C3.LegalBand

/- Rates3 -/
namespace AuxNiceness.C3
open Finset
noncomputable section
theorem cost_small {s : ℕ} (hs : 120000 ≤ s) : classCost/(2:ℝ)^(s/3) ≤ 1/32 := by
  have aux (n : ℕ) (hn : n ≤ 7680) : (20:ℝ)^n ≤ 2^38400 := by
    apply (pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 20) (by norm_num : (20:ℝ) ≤ 2^5) n).trans
    rw [← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have h : (2:ℝ)^38400*2^9 ≤ 2^(s/3) := by
    rw [← pow_add];exact pow_le_pow_right₀ (by norm_num) (by omega)
  have h1 : (1:ℝ) ≤ 2^38400 := one_le_pow₀ (by norm_num)
  rw [div_le_div_iff₀ (by positivity) (by norm_num),one_mul]
  apply le_trans _ h
  unfold classCost
  rw [show (2:ℝ)^9=512 by norm_num]
  have combine (x y z : ℝ) (hx : x ≤ z) (hy : y ≤ z) (hz : 1 ≤ z) :
      2*(2+(x+1+y))*32 ≤ z*512 := by linarith
  exact combine _ _ _ (aux 7680 le_rfl) (aux 2304 (by decide)) h1

namespace LegalBand
variable (B : LegalBand)
theorem budget_easy {d k : ℕ} {M η q : ℝ}
    (hd : d ≤ 3840) (hk : k ≤ 1152)
    (hm : M ≤ 8*B.indices.card) (hm' : 0 ≤ M)
    (he : η ≤ 1/10000000000000) (he' : 0 ≤ η) (hq : 10000000000000 ≤ q) :
    B.startBudget d k M η q ≤ (B.b:ℝ)^k * (B.indices.card/32 : ℝ) := by
  have h₁ : (↑(2*d):ℝ) ≤ 7680 := by exact_mod_cast (by omega : 2*d ≤ 7680)
  have h₂ : (↑(2*k):ℝ) + ↑(2*d) ≤ 9984 := by exact_mod_cast (by omega : 2*k+2*d ≤ 9984)
  have h₃ : ((2*k^2+k:ℕ):ℝ) ≤ 3000000 := by
    exact_mod_cast (show 2*k^2+k ≤ 3000000 from
      (Nat.add_le_add (Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left hk 2)) hk).trans (by decide))
  have h₄ : highCost k (range (2*d)) η M ≤ (B.indices.card:ℝ)/64 := by
    unfold highCost
    rw [card_range]
    apply (mul_le_mul (mul_le_mul h₁ h₂ (by positivity) (by norm_num))
      (mul_le_mul (mul_le_mul_of_nonneg_left he (by norm_num : (0:ℝ) ≤ 45)) hm hm' (by norm_num))
      (by positivity) (by norm_num)).trans
    linarith only [B.card_pos]
  have h₅ : ((2*k^2+k:ℕ):ℝ)/q ≤ 1/64 := by
    rw [div_le_iff₀ (by linarith only [hq])]
    linarith only [h₃,hq]
  unfold startBudget
  rw [mul_div_assoc, mul_assoc ((B.b:ℝ)^k), ← mul_add]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply (add_le_add h₄ (mul_le_mul_of_nonneg_right h₅ B.card_pos.le)).trans
  exact le_of_eq (by ring)
end LegalBand
end
end AuxNiceness.C3

/- Class3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section
variable (B : LegalBand)
def spanUnits : ℝ := 8*B.indices.card
def spanRoots : ℝ := B.step*B.spanUnits
def phaseReady (d : ℕ) (η : ℝ) : Prop :=
  (∀ i ∈ range (2*d), headScale B.b B.spanUnits η
    ((B.slots d i).U B.b B.spanRoots) ((B.slots d i).V B.b B.spanRoots)) ∧
  (∀ i ∈ range (2*d), ∀ j ∈ range (2*d), i ≠ j →
    headScale B.b B.spanUnits η
      ((B.slots d i).U B.b B.spanRoots-(B.slots d j).U B.b B.spanRoots)
      ((B.slots d i).V B.b B.spanRoots-(B.slots d j).V B.b B.spanRoots))

theorem finite_class {s g v : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L)
    (ph : ∀ d, 3456 ≤ d → d ≤ 3840 → B.phaseReady d (1/10000000000000)) :
    15/16 ≤ B.conditioned g v ∅ ∧
    ∀ A : Finset ℕ, 20*A.card ≤ B.b → B.conditioned g v A ≤ 20^9984+classCost := by
  refine ⟨B.class_lower he (by omega) hc hf hL hg hg' (cost_small hs) ?_,
    B.exclusion_cap he (by omega) hc hf hL hg hg'⟩
  intro d hd hd'
  have ht := B.card_pos
  have hu : (0:ℝ) < B.step := by exact_mod_cast B.hs
  have hm : 0 < B.spanUnits := by unfold spanUnits; positivity
  have hn : 0 < B.spanRoots := by unfold spanRoots; positivity
  have hl : 2 ≤ B.L := by unfold blockChoice at hg; omega
  have hb : (2:ℝ)^130 ≤ B.b := by
    rw [he,Nat.cast_pow,Nat.cast_ofNat]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have hq : (10000000000000:ℝ) ≤ 2^(s/3) := by
    apply le_trans (b:=(2:ℝ)^44) (by norm_num)
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  refine ⟨B.spanRoots,B.spanUnits,1/10000000000000,?_,
    B.budget_easy hd' le_rfl le_rfl hm.le le_rfl (by norm_num) hq⟩
  refine ⟨hn,hm,rfl,by norm_num,by norm_num,?_,?_,ph d hd hd'⟩
  · exact (one_div_le_one_div_of_le (by positivity) hb).trans (by norm_num)
  · intro j hj
    unfold spanRoots spanUnits
    exact_mod_cast B.root_cap he (by omega) hl hc hf j hj
end
end AuxNiceness.C3.LegalBand

/- Span3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section
variable (B : LegalBand)

def K : ℝ := 10000000000000^3

theorem span_bounds {s : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : 2 ≤ B.L) :
    2*K*(B.b:ℝ)^(B.s₂-1) ≤ B.spanRoots^2 ∧
    2*K*(B.b:ℝ)^(B.s₃-1) ≤ B.spanRoots^3 ∧
    B.spanRoots ≤ (B.b:ℝ)^(B.L+2) ∧ (B.b:ℝ)^(B.L-2) ≤ B.spanUnits := by
  have hb : 8 ≤ B.b := by rw [he];exact Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 3 ≤ s)
  let h := min (3*B.s₂) (2*B.s₃)
  have hm : 6*(B.L-1)+2 ≤ h := by
    have := B.h₂'; have := B.h₃'; unfold h;omega
  have hx := (hf B.l).mp (mem_Ico.mpr ⟨le_rfl,Nat.lt_succ_of_le B.hl⟩)
  obtain ⟨h₁,h₂,h₃,h₄⟩ := hx
  have hz := Nat.pow_le_pow_left h₁ 3
  have hy := Nat.pow_le_pow_left h₃ 2
  have hu := Nat.pow_lt_pow_left h₂ (by decide : 3 ≠ 0)
  have hv := Nat.pow_lt_pow_left h₄ (by decide : 2 ≠ 0)
  simp only [← pow_mul,show 2*3=6 by decide] at hz hy hu hv
  have top : (B.root B.l)^6 < B.b^h := by
    unfold h
    rcases min_choice (3*B.s₂) (2*B.s₃) with e|e
    · rw [e,mul_comm]; exact hu
    · rw [e,mul_comm]; exact hv
  have lo : 3*(B.s₂-1) < h := by
    by_contra! e
    exact top.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hz)
  have lo' : 2*(B.s₃-1) < h := by
    by_contra! e
    exact top.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans hy)
  have hx := Nat.mul_le_mul_left s hm
  rw [Nat.mul_add,Nat.mul_left_comm s 6] at hx
  have ht := Nat.mul_le_mul_left s (show 1 ≤ B.L-1 by omega)
  rw [Nat.mul_one] at ht
  have eq : 2*B.b*bandBlock s h = 2^(s*h/6) := by
    rw [he,bandBlock,← pow_succ',← pow_add]
    congr 1;omega
  have span : (2:ℝ)^(s*h/6) ≤ B.spanRoots := by
    unfold spanRoots spanUnits
    have hq : 2^(s*h/6) ≤ B.step*(8*B.indices.card) := by
      rw [← eq,← Nat.mul_assoc B.step]
      exact Nat.mul_le_mul (by omega) (B.block_card he (by omega) hl hc hf)
    exact_mod_cast hq
  have hk : 2*K ≤ (2:ℝ)^140 := by unfold K;norm_num
  refine ⟨?_,?_,?_,?_⟩
  · have hy := Nat.mul_le_mul_left s lo
    rw [Nat.mul_succ,Nat.mul_left_comm s 3] at hy
    apply (mul_le_mul_of_nonneg_right hk (by positivity : 0 ≤ (B.b:ℝ)^(B.s₂-1))).trans
    apply le_trans _ (pow_le_pow_left₀ (by positivity) span 2)
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  · have hy := Nat.mul_le_mul_left s lo'
    rw [Nat.mul_succ,Nat.mul_left_comm s 2] at hy
    apply (mul_le_mul_of_nonneg_right hk (by positivity : 0 ≤ (B.b:ℝ)^(B.s₃-1))).trans
    apply le_trans _ (pow_le_pow_left₀ (by positivity) span 3)
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_mul,← pow_add,← pow_mul]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  · have hn : B.n < B.b^B.L := by
      have h₁ := B.hs
      have h₂ := Nat.mul_le_mul_right B.n h₁
      rw [show Nat.succ 0 = 1 by rfl,one_mul] at h₂
      by_contra! e
      have z := Nat.pow_le_pow_left (e.trans (h₂.trans (Nat.le_add_left _ B.off))) 2
      rw [← pow_mul] at z
      have := B.h₂
      exact B.last.not_ge ((Nat.pow_le_pow_right (by omega) (by omega)).trans z)
    have hcard : B.indices.card ≤ B.b^B.L := by unfold indices;rw [Nat.card_Ico];omega
    have hq : B.step*(8*B.indices.card) ≤ B.b^(B.L+2) := by
      rw [show B.L+2=1+(1+B.L) by omega,pow_add,pow_one,pow_add,pow_one]
      exact Nat.mul_le_mul B.hs' (Nat.mul_le_mul hb hcard)
    unfold spanRoots spanUnits
    exact_mod_cast hq
  · have hq : B.b^(B.L-2) ≤ bandBlock s h := by
      rw [he,← pow_mul,bandBlock]
      have ht : s*(B.L-2)+s=s*(B.L-1) := by rw [← Nat.mul_succ];congr 1;omega
      exact Nat.pow_le_pow_right (by decide) (by omega)
    have hc' := hq.trans (B.block_card he (by omega) hl hc hf)
    unfold spanUnits
    exact_mod_cast (show B.b^(B.L-2) ≤ 8*B.indices.card by omega)
end
end AuxNiceness.C3.LegalBand

/- Coeff3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section

theorem coeff_bounds {b N : ℝ} {p t k L d : ℕ}
    (hb : 2 ≤ b) (hn : 0 ≤ N) (hi : 2*K*b^(t-1) ≤ N^k)
    (hu : N ≤ b^(L+2)) (hp : p ≤ t) (ht : (L+2)*k ≤ d+10+p) :
    2*K/b ≤ N^k/b^p ∧ N^k/b^p ≤ b^(d+10) := by
  have h : 0 < b := by linarith
  have hk : 0 ≤ K := by unfold K; positivity
  rw [div_le_div_iff₀ h (by positivity),div_le_iff₀ (by positivity),← pow_add]
  constructor
  · apply le_trans _ (mul_le_mul_of_nonneg_right hi h.le)
    rw [mul_assoc (2*K),← pow_succ]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith : 1 ≤ b) (by omega)) (by positivity)
  · apply (pow_le_pow_left₀ hn hu k).trans
    rw [← pow_mul]
    exact pow_le_pow_right₀ (by linarith) ht

theorem coeff_gap {b x : ℝ} {p q : ℕ} (hb : 2 ≤ b) (hx : 0 ≤ x)
    (hp : 2*K/b ≤ x/b^p) (hq : 2*K/b ≤ x/b^q) (hne : p ≠ q) :
    K/b ≤ |x/b^p-x/b^q| := by
  have h : 0 < b := by linarith
  have aux (i j : ℕ) (hij : i < j) : 2*(x/b^j) ≤ x/b^i := by
    rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity),mul_comm 2 x,mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hx
    apply (mul_le_mul_of_nonneg_right hb (by positivity : 0 ≤ b^i)).trans
    rw [← pow_succ']
    exact pow_le_pow_right₀ (by linarith) hij
  rw [mul_div_assoc] at hp hq
  rcases lt_or_gt_of_ne hne with e|e
  · exact le_trans (by linarith only [hp,aux p q e]) (le_abs_self _)
  · exact le_trans (by linarith only [hq,aux q p e]) (neg_le_abs _)

theorem scale_box {b d : ℕ} {M u v : ℝ} (hb : 20000000000000 ≤ (b:ℝ))
    (hm : (b:ℝ)^(d+11) ≤ M) (hl : K/b ≤ max |u| |v|)
    (hu : |u| ≤ (b:ℝ)^(d+10)) (hv : |v| ≤ (b:ℝ)^(d+10)) :
    headScale b M (1/10000000000000) u v := by
  have hp : 0 < (b:ℝ) := by linarith
  have hn : 0 < M := lt_of_lt_of_le (by positivity) hm
  refine ⟨lt_of_lt_of_le (by unfold K; positivity) hl,?_,?_⟩
  · apply le_trans _ (mul_le_mul_of_nonneg_right hl (by positivity : (0:ℝ) ≤ (1/10000000000000)^3))
    unfold K
    exact le_of_eq (by field_simp)
  · rw [div_mul_eq_mul_div,one_mul,div_le_div_iff₀ hn (by norm_num),one_mul]
    apply le_trans _ hm
    rw [show d+11=d+10+1 by omega,pow_succ]
    apply le_trans _ (mul_le_mul_of_nonneg_left hb (by positivity : 0 ≤ (b:ℝ)^(d+10)))
    linarith only [max_le hu hv,one_le_pow₀ (by linarith : 1 ≤ (b:ℝ)) (n:=d+10)]

end
end AuxNiceness.C3.LegalBand

/- Ready3 -/
namespace AuxNiceness.C3.LegalBand
open Finset
noncomputable section
variable (B : LegalBand)

theorem ready {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) :
    B.phaseReady d (1/10000000000000) := by
  obtain ⟨hx,hy,hu,hm⟩ := B.span_bounds he hs hc hf (by omega)
  have hb : 20000000000000 ≤ (B.b:ℝ) := by
    rw [he,Nat.cast_pow,Nat.cast_ofNat]
    apply le_trans (b:=(2:ℝ)^45) (by norm_num)
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have h : 2 ≤ (B.b:ℝ) := by linarith
  have hh : (B.b:ℝ)^(d+11) ≤ B.spanUnits :=
    (pow_le_pow_right₀ (by linarith : (1:ℝ) ≤ B.b) (by omega : d+11 ≤ B.L-2)).trans hm
  have hn : 0 ≤ B.spanRoots := by unfold spanRoots spanUnits; positivity
  have ht := B.h₂'
  have ht' := B.h₃'
  let x := fun i => B.spanRoots^2/(B.b:ℝ)^(B.s₂-d+i+1)
  let y := fun i => B.spanRoots^3/(B.b:ℝ)^(B.s₃-d+(i-d)+1)
  let C := (B.b:ℝ)^(d+10)
  have cx (i : ℕ) (hi : i < d) : 2*K/B.b ≤ x i ∧ x i ≤ C :=
    coeff_bounds h hn hx hu (by omega) (by omega)
  have cy (i : ℕ) (hi : d ≤ i) (hj : i < 2*d) : 2*K/B.b ≤ y i ∧ y i ≤ C :=
    coeff_bounds h hn hy hu (by omega) (by omega)
  have hk : K/B.b ≤ 2*K/B.b := div_le_div_of_nonneg_right
    (by have : 0 ≤ K := by unfold K;positivity
        linarith) (by positivity)
  have px (i : ℕ) : 0 ≤ x i := by unfold x;positivity
  have py (i : ℕ) : 0 ≤ y i := by unfold y;positivity
  have pc : |(0:ℝ)| ≤ C := by rw [abs_zero];unfold C;positivity
  have diff {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : a ≤ C) (hb' : b ≤ C) :
      |a-b| ≤ C := abs_le.mpr ⟨by linarith,by linarith⟩
  constructor
  · intro i hi
    rw [mem_range] at hi
    by_cases e : i < d
    · simp only [slots,e,↓reduceIte,Position.U,Position.V,Bool.false_eq_true]
      exact scale_box hb hh ((hk.trans (cx i e).1).trans ((le_abs_self _).trans (le_max_left _ _)))
        (by rw [abs_of_nonneg (px i)];exact (cx i e).2) pc
    · simp only [slots,e,↓reduceIte,Position.U,Position.V]
      have w := cy i (by omega) hi
      exact scale_box hb hh ((hk.trans w.1).trans ((le_abs_self _).trans (le_max_right _ _)))
        pc (by rw [abs_of_nonneg (py i)];exact w.2)
  · intro i hi j hj hij
    rw [mem_range] at hi hj
    by_cases e : i < d <;> by_cases f : j < d
    · have a := cx i e
      have b := cx j f
      have gap : K/B.b ≤ |x i-x j| := coeff_gap h (by positivity) a.1 b.1 (by omega)
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero]
      exact scale_box hb hh (gap.trans (le_max_left _ _)) (diff (px i) (px j) a.2 b.2) pc
    · have a := cx i e
      have b := cy j (by omega) hj
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero,zero_sub]
      apply scale_box hb hh ((hk.trans a.1).trans ((le_abs_self _).trans (le_max_left _ _)))
      · rw [abs_of_nonneg (px i)];exact a.2
      · rw [abs_neg,abs_of_nonneg (py j)];exact b.2
    · have a := cy i (by omega) hi
      have b := cx j f
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,Bool.false_eq_true,sub_zero,zero_sub]
      apply scale_box hb hh ((hk.trans a.1).trans ((le_abs_self _).trans (le_max_right _ _)))
      · rw [abs_neg,abs_of_nonneg (px j)];exact b.2
      · rw [abs_of_nonneg (py i)];exact a.2
    · have a := cy i (by omega) hi
      have b := cy j (by omega) hj
      have gap : K/B.b ≤ |y i-y j| := coeff_gap h (by positivity) a.1 b.1 (by omega)
      simp only [slots,e,f,↓reduceIte,Position.U,Position.V,sub_zero]
      exact scale_box hb hh (gap.trans (le_max_right _ _)) pc (diff (py i) (py j) a.2 b.2)
end
end AuxNiceness.C3.LegalBand

/- Classes3 -/
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem LegalBand.class_estimates (B : LegalBand) {s g v : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
    (hc : B.step=B.b-1) (hf : B.CompleteBand) (hL : B.s₂+B.s₃=B.b)
    (hg : 192*blockChoice B.b s v ≤ g) (hg' : 2*g ≤ B.L) :
    15/16 ≤ B.conditioned g v ∅ ∧
    ∀ A : Finset ℕ, 20*A.card ≤ B.b → B.conditioned g v A ≤ 20^9984+classCost := by
  apply B.finite_class he hs hc hf hL hg hg'
  intro d _ hd
  unfold blockChoice at hg
  exact B.ready he hs hc hf (by omega)

def classMean (S : Finset ℕ) (B : ℕ → LegalBand) (g v : ℕ) (A : Finset ℕ) :=
  (∑ i ∈ S, ((B i).indices.card:ℝ) * (B i).conditioned g v A) /
    (∑ i ∈ S, ((B i).indices.card:ℝ))

theorem union_estimates {s b L t u g v : ℕ} (he : b=2^s) (hs : 120000 ≤ s)
    (hl : 2 ≤ L) (ht : t ≤ 2*L) (ht' : 2*L ≤ t+1) (hu : u ≤ 3*L) (hu' : 3*L ≤ u+2)
    (hx : 3*(t-1) < 2*u) (hy : 2*(u-1) < 3*t) (hL : t+u=b)
    (hg : 192*blockChoice b s v ≤ g) (hg' : 2*g ≤ L)
    (S : Finset ℕ) (hs' : S.Nonempty) (ha : ∀ a ∈ S, a < b-1) :
    ∃ B : ℕ → LegalBand,
      (∀ a ∈ S, (B a).b=b ∧ (B a).L=L ∧ (B a).s₂=t ∧ (B a).s₃=u ∧
        (B a).step=b-1 ∧ (B a).off=a ∧ (B a).CompleteBand) ∧
      15/16 ≤ classMean S B g v ∅ ∧
      ∀ A : Finset ℕ, 20*A.card ≤ b → classMean S B g v A ≤ 20^9984+classCost := by
  classical
  obtain ⟨a₀,h₀⟩ := hs'
  let f := fun i => if i ∈ S then i else a₀
  have hf (i : ℕ) : f i < b-1 := by unfold f;split <;> exact ha _ (by assumption)
  have ex := fun i => build_band he (by omega) hl (hf i) ht ht' hu hu' hx hy
  let B := fun i => Classical.choose (ex i)
  have good (i : ℕ) (hi : i ∈ S) : (B i).b=b ∧ (B i).L=L ∧ (B i).s₂=t ∧ (B i).s₃=u ∧
      (B i).step=b-1 ∧ (B i).off=i ∧ (B i).CompleteBand := by
    have e := Classical.choose_spec (ex i)
    simpa only [B,f,hi,↓reduceIte] using e
  have bounds (i : ℕ) (hi : i ∈ S) :
      15/16 ≤ (B i).conditioned g v ∅ ∧
      ∀ A : Finset ℕ, 20*A.card ≤ b → (B i).conditioned g v A ≤ 20^9984+classCost := by
    obtain ⟨e,l,r,z,c,_,p⟩ := good i hi
    have w := (B i).class_estimates (e.trans he) hs (by rw [c,e]) p (by rw [r,z,e,hL])
      (g:=g) (v:=v) (by rw [e];exact hg) (by rw [l];exact hg')
    rw [e] at w
    exact w
  have pos : 0 < ∑ i ∈ S, ((B i).indices.card:ℝ) :=
    sum_pos (fun i _ => (B i).card_pos) ⟨a₀,h₀⟩
  refine ⟨B,good,?_,?_⟩
  · unfold classMean
    rw [le_div_iff₀ pos,mul_comm,sum_mul]
    exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (bounds i hi).1 (B i).card_pos.le
  · intro A hA
    unfold classMean
    rw [div_le_iff₀ pos,mul_comm,sum_mul]
    exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_left ((bounds i hi).2 A hA) (B i).card_pos.le
end
end AuxNiceness.C3


















































































































































































































































































































































































































































































































































































































































