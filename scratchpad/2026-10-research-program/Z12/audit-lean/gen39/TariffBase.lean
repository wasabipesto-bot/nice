import LowCurve
import PermAlphabet

/-! Extracted from Zeolite’s Nice3-proof by spectrum/extract.py, with a new
geometric sum proof and a renamed namespace. See that script for hashes. -/
noncomputable section
namespace Niceness.SparseWork
open Finset Real Niceness.C3 Niceness.Audit.Joint
open scoped Classical
variable {b m j k s n a Q J L u v Z A x y : ℕ}
local notation "cj" => starRingEnd ℂ
def high (A : ℕ) (κ : ℤ) (H : ℝ) :=
  ∀ q : ℤ, q ≠ 0 → |(q:ℝ)| ≤ H → ∀ z : ℤ, H < |(q:ℝ)*κ - z*A|

theorem high_iff (A : ℕ) (κ : ℤ) (H : ℝ) :
    high A κ H ↔ ∀ q : ℕ, 0 < q → ∀ z : ℤ, H < max (q:ℝ) |(q:ℝ)*κ - z*A| := by
  constructor
  · intro h q hq z
    rcases lt_or_ge H (q:ℝ) with h'|h'
    · exact lt_max_of_lt_left h'
    apply lt_max_of_lt_right
    simpa using h q (by omega) (by simpa) z
  intro h q hq hu z
  have ht (w : ℤ) : H < |(q.natAbs:ℝ)*κ - w*A| := by
    have := h q.natAbs (by omega) w
    rw [lt_max_iff] at this
    exact this.resolve_left (not_lt.mpr (by simpa using hu))
  rcases le_total 0 q with e|e
  · simpa [abs_of_nonneg e] using ht z
  have h' := ht (-z)
  rw [show (q.natAbs:ℝ)=|(q:ℝ)| by simp,abs_of_nonpos (by exact_mod_cast e : (q:ℝ) ≤ 0),Int.cast_neg,
    neg_mul,neg_mul,neg_sub_neg,abs_sub_comm] at h'
  exact h'

theorem separated {a η : ℝ} (hp : 0 < η) (h : ∀ z : ℤ, η ≤ |a-z|)
    (J : ℕ) (c : ℝ) : ‖∑ i ∈ range J, turnZ (a*i+c)‖ ≤ 5/η := by
  simp only [turn_add, ← sum_mul, norm_mul, turn_norm, mul_one]
  change ‖Perm.alphabet J a‖ ≤ _
  rw [Perm.alphabet_mod J (round a) (show a-(a-round a) = (round a:ℝ) by ring),le_div_iff₀ hp]
  have h1 := Perm.alphabet_geom J (abs_sub_round a)
  linarith [mul_le_mul_of_nonneg_left (h (round a)) (norm_nonneg (Perm.alphabet J (a-round a)))]
def invW (i : ℕ) := 1/((i:ℝ)+1)

theorem harmonicW (s : ℕ) : ∑ i ∈ range (2^s), invW i ≤ (s:ℝ)+1 := by
  induction s with
  | zero => simp [invW]
  | succ s ih =>
    rw [pow_succ,mul_two,sum_range_add,Nat.cast_succ]
    apply add_le_add ih
    apply le_trans (b:=∑ _i ∈ range (2^s), 1/((2:ℝ)^s))
    · apply sum_le_sum
      intro i _
      unfold invW
      push_cast
      exact one_div_le_one_div_of_le (by positivity) (by linarith [Nat.cast_nonneg (α:=ℝ) i])
    rw [sum_const,nsmul_eq_mul,card_range,Nat.cast_pow,Nat.cast_ofNat,mul_one_div_cancel (by positivity)]
theorem chunksAJ {α : Type} [CommSemiring α] (u v : ℕ) (f : ℕ → α) :
    ∑ i ∈ range (u*v), f i = ∑ j ∈ range v, ∑ i ∈ range u, f (u*j+i) := by
  induction v with
  | zero => simp
  | succ v ih => rw [Nat.mul_succ,sum_range_add,ih,sum_range_succ]

def atomAJ (b : ℕ) (f : ℕ → ℂ) (x : ℝ) :=
  ∑ d ∈ range b, f d * turnZ (x*d)

def digitsAJ (b m : ℕ) (f : ℕ → ℕ → ℂ) (n : ℕ) :=
  ∏ i ∈ range m, f i (dig b n i)

theorem transformAJ (bp : 0<b) (m : ℕ) (f : ℕ → ℕ → ℂ) (x : ℝ) :
    ∑ n ∈ range (b^m), digitsAJ b m f n * turnZ (x*n) =
    ∏ i ∈ range m, atomAJ b (f i) (x*b^i) := by
  induction m generalizing f x with
  | zero => simp [digitsAJ,turnZ]
  | succ m ih =>
    rw [pow_succ',chunksAJ,prod_range_succ']
    have e (i : ℕ) : x*(b:ℝ)^(i+1)=x*b*(b:ℝ)^i := by rw [pow_succ',mul_assoc]
    simp_rw [e]
    rw [← ih (fun i => f (i+1)) (x*b),sum_mul]
    apply sum_congr rfl
    intro j _
    rw [pow_zero,mul_one,atomAJ,mul_sum]
    apply sum_congr rfl
    intro d hd
    have lt := mem_range.mp hd
    have h (i : ℕ) : dig b (b*j+d) (i+1)=dig b j i := by
      rw [dig,dig,pow_succ',← Nat.div_div_eq_div_mul,add_comm,Nat.add_mul_div_left _ _ bp,
        Nat.div_eq_of_lt lt,zero_add]
    have w : dig b (b*j+d) 0=d := by simp [dig,Nat.mod_eq_of_lt lt]
    simp only [digitsAJ,prod_range_succ' (f:=fun i => f i (dig b (b*j+d) i)),w,h,
      Nat.cast_add,Nat.cast_mul,mul_add,turn_add,← mul_assoc x]
    ring

def freqAJ (b : ℕ) (x : ℝ) (j : ℕ) := x*b^j

def projectAJ (Θ : Finset ℝ) (V : ℕ) (f : ℕ → ℂ) (y : ℕ) :=
  ∑ x ∈ Θ, turnZ (x*y)*((∑ n ∈ range V, f n*cj (turnZ (x*n)))/(V:ℂ))
def hitsAK (f : ℕ → ℕ) (a n : ℕ) := ∑ i ∈ range n, f (a+i)
def badAK (f : ℕ → ℕ) (k L a : ℕ) : ℕ :=
  if ∃ j, a+j≤L ∧ j<k*hitsAK f a j then 1 else 0

theorem joinAK (f : ℕ → ℕ) (a j n : ℕ) :
    hitsAK f a (j+n) = hitsAK f a j + hitsAK f (a+j) n := by
  simp [hitsAK,sum_range_add,add_assoc]

theorem chargeAK (f : ℕ → ℕ) (k L : ℕ) (e : a+n=L) :
    hitsAK (badAK f k L) a n ≤ k*hitsAK f a n := by
  induction n using Nat.strong_induction_on generalizing a with
  | ind n ih =>
    by_cases h : ∃ j, a+j≤L ∧ j<k*hitsAK f a j
    · obtain ⟨j,hj,u⟩ := h
      have jp : 0<j := by by_contra! w; simp [Nat.eq_zero_of_le_zero w,hitsAK] at u
      have hn : j≤n := by omega
      have p : hitsAK (badAK f k L) a j ≤ j := by
        apply le_trans (b:=∑ _i ∈ range j, (1:ℕ))
        · apply sum_le_sum;intro i _;unfold badAK;split <;> omega
        simp
      have t := ih (n-j) (by omega) (a:=a+j) (by omega)
      have v := joinAK (badAK f k L) a j (n-j)
      have w := joinAK f a j (n-j)
      rw [Nat.add_sub_of_le hn] at v w
      rw [v,w,mul_add]
      exact Nat.add_le_add (p.trans u.le) t
    cases n with
    | zero => simp [hitsAK]
    | succ n =>
      have t := ih n (by omega) (a:=a+1) (by omega)
      rw [add_comm n,joinAK,joinAK,mul_add]
      have v : hitsAK (badAK f k L) a 1=0 := by simp only [hitsAK,sum_range_one,add_zero];rw [badAK,ite_eq_right h]
      omega

def flagAK (I : Finset ℕ) (i : ℕ) : ℕ := if i∈I then 1 else 0
def revAK (L : ℕ) (I : Finset ℕ) (i : ℕ) := flagAK I (L-1-i)

theorem massAK (I : Finset ℕ) (L : ℕ) :
    hitsAK (flagAK I) 0 L ≤ I.card ∧ hitsAK (revAK L I) 0 L ≤ I.card := by
  have e : hitsAK (flagAK I) 0 L ≤ I.card := by
    simp only [hitsAK,zero_add,flagAK,← sum_filter,sum_const,smul_eq_mul,mul_one]
    exact card_le_card (fun i hi => (mem_filter.mp hi).2)
  refine ⟨e,le_trans (le_of_eq ?_) e⟩
  simp only [hitsAK,zero_add,revAK]
  exact sum_range_reflect (flagAK I) L


/- ChooseAK -/

def thinAK (I : Finset ℕ) (k L w : ℕ) := ∀ j≤L-2*w,
  k*hitsAK (flagAK I) w j≤j ∧ k*hitsAK (revAK L I) w j≤j

def normalizedAK (b : ℕ) (f : ℕ → ℂ) (x : ℝ) := atomAJ b f x / b

theorem unitAK {f : ℕ → ℂ} (bp : 0<b) (cap : ∀ i < b, ‖f i‖≤1) (x : ℝ) :
    ‖normalizedAK b f x‖ ≤ 1 := by
  rw [normalizedAK,norm_div,Complex.norm_natCast]
  apply (div_le_one (by positivity)).mpr
  unfold atomAJ
  refine (norm_sum_le _ _).trans ?_
  simp only [norm_mul,turn_norm,mul_one]
  exact (sum_le_sum (s:=range b) (fun i hi => cap _ (mem_range.mp hi))).trans (by simp)

def sampleAK (b m : ℕ) (f : ℕ → ℕ → ℂ) (x : ℝ) :=
  (∑ n ∈ range (b^m), digitsAJ b m f n*cj (turnZ (x*n)))/((b^m:ℕ):ℂ)

theorem sample_normAK (bp : 0<b) (f : ℕ → ℕ → ℂ) (m : ℕ) (x : ℝ) :
    ‖sampleAK b m f x‖ = ∏ i ∈ range m, ‖normalizedAK b (f i) (freqAJ b (-x) i)‖ := by
  unfold sampleAK
  simp_rw [← turn_neg,← neg_mul]
  rw [transformAJ bp, Nat.cast_pow,norm_div,norm_prod,norm_pow]
  simp only [normalizedAK,freqAJ,norm_div,prod_div_distrib,prod_const,card_range]

end Niceness.SparseWork
