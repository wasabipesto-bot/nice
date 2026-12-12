import Ladder.ExpandL
import NicenessConjectures.Basic
import KNice5.Mult

/-!
# KNice5.Word: his word, the count vector, characters of a phase vector (BLUEPRINT-V §5.6, V-D6)
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `N_c(n)`: the occurrences of the digit `c` in his word -/
def cnt (b n c : ℕ) : ℕ := (Niceness.word b 2 3 n).count c

/-- the digit function of a phase vector `θ : Fin b → ℝ` (`1` above the alphabet) -/
noncomputable def fth {b : ℕ} (θ : Fin b → ℝ) (c : ℕ) : ℂ :=
  if h : c < b then ee (θ ⟨c, h⟩) else 1

theorem norm_fth_le {b : ℕ} (θ : Fin b → ℝ) (c : ℕ) : ‖fth θ c‖ ≤ 1 := by
  unfold fth
  split_ifs
  · rw [norm_ee]
  · simp

/-- the counts at the `4D` edge positions -/
def ecnt (b w₂ w₃ D n c : ℕ) : ℕ :=
  ((range D ∪ Ico (w₂ - D) w₂).filter (fun i => digit b i (n ^ 2) = c)).card
    + ((range D ∪ Ico (w₃ - D) w₃).filter (fun i => digit b i (n ^ 3) = c)).card

/-- the letters of his word are digits -/
theorem word_lt {b n x : ℕ} (hb : 2 ≤ b) (hx : x ∈ Niceness.word b 2 3 n) : x < b := by
  unfold Niceness.word at hx
  rcases List.mem_append.1 hx with h | h
  · exact Nat.digits_lt_base (by omega) h
  · exact Nat.digits_lt_base (by omega) h

/-! ### Auxiliary lemmas (leg W): positions of `Nat.digits`, fibres of the digit map -/

/-- `e(x)^k = e(kx)` (ladder's `ee_pow_nat'`, restated here: `CountJ` is not imported) -/
theorem ee_pow_word (x : ℝ) (k : ℕ) : ee x ^ k = ee ((k : ℝ) * x) := by
  induction k with
  | zero => simp [ee]
  | succ k ih => rw [pow_succ, ih, ← ee_add]; congr 1; push_cast; ring

theorem fth_fin {b : ℕ} (θ : Fin b → ℝ) (c : Fin b) : fth θ (c : ℕ) = ee (θ c) := by
  unfold fth
  simp [c.isLt]

/-- the count of a letter of `Nat.digits` is the number of positions carrying it
(ladder's `countP_digits_gen`, in the form of a filter) -/
theorem count_digits {b : ℕ} (hb : 2 ≤ b) (N c : ℕ) :
    (Nat.digits b N).count c
      = ((range (Niceness.len b N)).filter (fun i => digit b i N = c)).card := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.count_cons, List.length_cons, ih', Finset.card_filter, Finset.card_filter,
        Finset.sum_range_succ' _ (List.length _)]
      simp only [digit_succ]
      have h0 : digit b 0 N = N % b := by simp [digit]
      rw [h0]
      congr 1
      by_cases h : N % b = c <;> simp [h]

/-- the digit sum of `Nat.digits` as a sum over positions -/
theorem sum_digits_eq {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    (Nat.digits b N).sum = ∑ i ∈ range (Niceness.len b N), digit b i N := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.sum_cons, List.length_cons, ih', Finset.sum_range_succ']
      simp only [digit_succ]
      have h0 : digit b 0 N = N % b := by simp [digit]
      rw [h0, add_comm]

/-- a product over positions, sorted by the digit found there -/
theorem prod_digit_fiber {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (f : ℕ → ℂ) (N : ℕ) :
    ∏ i ∈ S, f (digit b i N)
      = ∏ c : Fin b, f c ^ (S.filter (fun i => digit b i N = c)).card := by
  rw [Fin.prod_univ_eq_prod_range (fun c => f c ^ (S.filter (fun i => digit b i N = c)).card) b,
    ← Finset.prod_fiberwise_of_maps_to (s := S) (t := range b) (g := fun i => digit b i N)
      (fun i _ => Finset.mem_range.2 (digit_lt i N hb))]
  refine Finset.prod_congr rfl fun c _ => ?_
  rw [Finset.prod_congr rfl (fun i hi => congrArg f (Finset.mem_filter.1 hi).2 :
    ∀ i ∈ S.filter (fun i => digit b i N = c), f (digit b i N) = f c), Finset.prod_const]

/-- a sum of digits over positions, sorted by the digit -/
theorem sum_digit_fiber {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (N : ℕ) :
    ∑ i ∈ S, digit b i N = ∑ c : Fin b, (c : ℕ) * (S.filter (fun i => digit b i N = c)).card := by
  rw [Fin.sum_univ_eq_sum_range (fun c => c * (S.filter (fun i => digit b i N = c)).card) b,
    ← Finset.sum_fiberwise_of_maps_to (s := S) (t := range b) (g := fun i => digit b i N)
      (fun i _ => Finset.mem_range.2 (digit_lt i N hb))]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_congr rfl (fun i hi => (Finset.mem_filter.1 hi).2 :
    ∀ i ∈ S.filter (fun i => digit b i N = c), digit b i N = c), Finset.sum_const, smul_eq_mul,
    mul_comm]

/-- the fibres of the digit map partition the positions -/
theorem card_digit_fiber {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (N : ℕ) :
    ∑ c : Fin b, (S.filter (fun i => digit b i N = c)).card = S.card := by
  rw [Fin.sum_univ_eq_sum_range (fun c => (S.filter (fun i => digit b i N = c)).card) b]
  exact (Finset.card_eq_sum_card_fiberwise
    (fun i _ => Finset.mem_range.2 (digit_lt i N hb))).symm

theorem cnt_eq {b n c : ℕ} :
    cnt b n c = (Nat.digits b (n ^ 2)).count c + (Nat.digits b (n ^ 3)).count c := by
  unfold cnt Niceness.word
  rw [List.count_append]

/-- the product of `f` over the digits of `N`, sorted by letter -/
theorem pdig_len {b : ℕ} (hb : 2 ≤ b) (f : ℕ → ℂ) (N : ℕ) :
    pdig b (Niceness.len b N) f N = ∏ c : Fin b, f c ^ (Nat.digits b N).count (c : ℕ) := by
  unfold pdig
  rw [prod_digit_fiber (by omega)]
  simp_rw [count_digits hb]

theorem sum_mul_count_digits {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    ∑ c : Fin b, (c : ℕ) * (Nat.digits b N).count (c : ℕ) = (Nat.digits b N).sum := by
  simp_rw [count_digits hb]
  rw [sum_digits_eq hb, sum_digit_fiber (by omega)]

/-- `Σ_c N_c = ℓ(n²) + ℓ(n³)` -/
theorem sum_cnt {b n : ℕ} (hb : 2 ≤ b) :
    ∑ c : Fin b, cnt b n c = Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) := by
  simp_rw [cnt_eq, count_digits hb]
  rw [Finset.sum_add_distrib, card_digit_fiber (by omega), card_digit_fiber (by omega),
    Finset.card_range, Finset.card_range]

/-- `Σ_c c·N_c ≡ n² + n³ (mod b − 1)` (PROOF Theorem F (a)) -/
theorem sum_mul_cnt_modEq {b n : ℕ} (hb : 2 ≤ b) :
    ∑ c : Fin b, (c : ℕ) * cnt b n c ≡ n ^ 2 + n ^ 3 [MOD b - 1] := by
  simp_rw [cnt_eq, mul_add]
  rw [Finset.sum_add_distrib, sum_mul_count_digits hb, sum_mul_count_digits hb]
  rcases Nat.lt_or_ge b 3 with h | h
  · have : b - 1 = 1 := by omega
    rw [this]
    exact Nat.modEq_one
  · have h1 : b % (b - 1) = 1 := by
      have e : b = 1 + (b - 1) * 1 := by omega
      have := Nat.add_mul_mod_self_left 1 (b - 1) 1
      rw [← e] at this
      rw [this, Nat.mod_eq_of_lt (by omega)]
    exact ((Nat.modEq_digits_sum (b - 1) b h1 (n ^ 2)).add
      (Nat.modEq_digits_sum (b - 1) b h1 (n ^ 3))).symm

/-- the product of `fth θ` over the digits of both powers is `e(θ·N(n))` -/
theorem pdig_word {b n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : Niceness.len b (n ^ 2) = w₂)
    (h3 : Niceness.len b (n ^ 3) = w₃) (θ : Fin b → ℝ) :
    pdig b w₂ (fth θ) (n ^ 2) * pdig b w₃ (fth θ) (n ^ 3)
      = ee (∑ c : Fin b, θ c * (cnt b n c : ℝ)) := by
  subst h2 h3
  rw [pdig_len hb, pdig_len hb, ← Finset.prod_mul_distrib, ee_sum]
  refine Finset.prod_congr rfl fun c _ => ?_
  rw [← pow_add, ← cnt_eq, fth_fin, ee_pow_word, mul_comm]

/-- the same over the edge positions -/
theorem pdigE_word {b w₂ w₃ D : ℕ} (hb : 2 ≤ b) (θ : Fin b → ℝ) (n : ℕ) :
    pdigE b w₂ D (fth θ) (n ^ 2) * pdigE b w₃ D (fth θ) (n ^ 3)
      = ee (∑ c : Fin b, θ c * (ecnt b w₂ w₃ D n c : ℝ)) := by
  unfold pdigE
  rw [prod_digit_fiber (by omega), prod_digit_fiber (by omega), ← Finset.prod_mul_distrib, ee_sum]
  refine Finset.prod_congr rfl fun c _ => ?_
  rw [← pow_add, fth_fin, ee_pow_word, mul_comm]
  rfl

theorem sum_ecnt {b w₂ w₃ D : ℕ} (hb : 2 ≤ b) (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (n : ℕ) :
    ∑ c : Fin b, ecnt b w₂ w₃ D n c = 4 * D := by
  unfold ecnt
  rw [Finset.sum_add_distrib, card_digit_fiber (by omega), card_digit_fiber (by omega),
    Finset.card_union_of_disjoint (edge_disj h2), Finset.card_union_of_disjoint (edge_disj h3),
    Finset.card_range, Nat.card_Ico, Nat.card_Ico]
  omega

/-- the multinomial theorem at `fth θ` (ladder's `lmean_pow_vchar` for any phases) -/
theorem lmean_pow_fth {b : ℕ} (hb : 0 < b) (θ : Fin b → ℝ) (N : ℕ) :
    lmean b (fth θ) ^ N
      = ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N,
          (Mult b N y : ℂ) * ee (∑ c : Fin b, θ c * (y c : ℝ)) := by
  have hl : lmean b (fth θ) = (b : ℂ)⁻¹ * ∑ c : Fin b, ee (θ c) := by
    unfold lmean
    rw [← Fin.sum_univ_eq_sum_range (fth θ) b]
    simp only [fth_fin]
  rw [hl, mul_pow, Finset.sum_pow_eq_sum_piAntidiag, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  have hprod : ∏ c, ee (θ c) ^ y c = ee (∑ c, θ c * (y c : ℝ)) := by
    rw [ee_sum]
    refine Finset.prod_congr rfl fun c _ => ?_
    rw [ee_pow_word, mul_comm]
  rw [hprod]
  unfold Mult
  push_cast
  rw [inv_pow]
  ring

end KNice5
