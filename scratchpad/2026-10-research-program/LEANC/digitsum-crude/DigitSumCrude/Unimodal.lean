import DigitSumCore.Uniform

/-!
# `U_N` is symmetric and unimodal; total variation (BLUEPRINT §3.15, D6.1, D6.2)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- reversing every digit maps the digit sum `t` to `N(b − 1) − t` -/
theorem sum_rev {b N : ℕ} (f : Fin N → Fin b) :
    ∑ i, (((Fin.rev (f i) : Fin b) : ℕ) : ℤ) = N * ((b : ℤ) - 1) - ∑ i, ((f i : ℕ) : ℤ) := by
  have h : ∀ i, (((Fin.rev (f i) : Fin b) : ℕ) : ℤ) = ((b : ℤ) - 1) - ((f i : ℕ) : ℤ) := by
    intro i; have := (f i).isLt; rw [Fin.val_rev]; omega
  simp only [h, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  ring

/-- D6.1, symmetry -/
theorem U_symm {b : ℕ} (hb : 0 < b) (N : ℕ) (x : ℤ) :
    U b N (N * ((b : ℤ) - 1) - x) = U b N x := by
  unfold U
  congr 2
  refine Finset.card_nbij' (fun f i => Fin.rev (f i)) (fun f i => Fin.rev (f i)) ?_ ?_ ?_ ?_
  · intro f hf
    simp only [mem_coe, mem_filter, mem_univ, true_and] at hf ⊢
    rw [sum_rev, hf]; ring
  · intro f hf
    simp only [mem_coe, mem_filter, mem_univ, true_and] at hf ⊢
    rw [sum_rev, hf]
  · intro f _; funext i; simp
  · intro f _; funext i; simp

/-- the window sums of `U_succ` telescope -/
theorem U_succ_sub {b : ℕ} (hb : 0 < b) (N : ℕ) (x : ℤ) :
    U b (N + 1) (x + 1) - U b (N + 1) x = (b : ℝ)⁻¹ * (U b N (x + 1) - U b N (x + 1 - b)) := by
  rw [U_succ b N hb, U_succ b N hb, ← mul_sub]
  congr 1
  obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
  rw [Finset.sum_range_succ', Finset.sum_range_succ]
  have e : ∀ i ∈ range c, U (c + 1) N (x + 1 - ((i + 1 : ℕ) : ℤ)) = U (c + 1) N (x - (i : ℕ)) := by
    intro i _; congr 1; push_cast; ring
  rw [Finset.sum_congr rfl e]
  have e2 : x + 1 - (((c + 1 : ℕ) : ℤ)) = x - (c : ℕ) := by push_cast; ring
  rw [e2]
  simp only [Nat.cast_zero, sub_zero]
  ring

/-- reflection into the lower half -/
theorem exists_low (S x : ℤ) : ∃ x', 2 * x' ≤ S ∧ S - 2 * x' = |2 * x - S| ∧ (x' = x ∨ x' = S - x) := by
  by_cases h : 2 * x ≤ S
  · exact ⟨x, h, by rw [abs_of_nonpos (by linarith)]; ring, Or.inl rfl⟩
  · exact ⟨S - x, by linarith, by rw [abs_of_pos (by linarith)]; ring, Or.inr rfl⟩

/-- step (M) of D6.1 -/
theorem U_step {b : ℕ} (hb : 0 < b) (N : ℕ)
    (ih : ∀ x y : ℤ, |2 * x - N * ((b : ℤ) - 1)| ≤ |2 * y - N * ((b : ℤ) - 1)| → U b N y ≤ U b N x)
    (x : ℤ) (hx : 2 * x + 1 ≤ ((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1)) :
    U b (N + 1) x ≤ U b (N + 1) (x + 1) := by
  have h := U_succ_sub hb N x
  have hle : U b N (x + 1 - b) ≤ U b N (x + 1) := by
    apply ih
    have e : ((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1) = N * ((b : ℤ) - 1) + b - 1 := by push_cast; ring
    rw [e] at hx
    generalize (N : ℤ) * ((b : ℤ) - 1) = S at *
    have hb' : (0 : ℤ) < b := by exact_mod_cast hb
    rw [← abs_neg (2 * (x + 1 - b) - S)]
    apply abs_le_abs <;> linarith
  have hb' : (0 : ℝ) < (b : ℝ)⁻¹ := by positivity
  nlinarith

/-- D6.1, unimodality -/
theorem U_unimodal {b : ℕ} (hb : 0 < b) (N : ℕ) {x y : ℤ}
    (h : |2 * x - N * ((b : ℤ) - 1)| ≤ |2 * y - N * ((b : ℤ) - 1)|) : U b N y ≤ U b N x := by
  induction N generalizing x y with
  | zero =>
    simp only [U_zero, Nat.cast_zero, zero_mul, sub_zero] at h ⊢
    split_ifs with hy hx hx
    · exact le_rfl
    · exfalso; apply hx; subst hy; simp at h; exact abs_eq_zero.1 (by linarith [abs_nonneg x])
    · exact zero_le_one
    · exact le_rfl
  | succ N ih =>
    have mono : ∀ t : ℤ, 2 * t + 1 ≤ ((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1) →
        U b (N + 1) t ≤ U b (N + 1) (t + 1) :=
      fun t ht => U_step hb N (fun x y h => ih h) t ht
    have chain : ∀ n : ℕ, ∀ t : ℤ, 2 * (t + n) ≤ ((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1) →
        U b (N + 1) t ≤ U b (N + 1) (t + n) := by
      intro n
      induction n with
      | zero => intro t _; simp
      | succ n ihn =>
        intro t ht
        push_cast at ht ⊢
        calc U b (N + 1) t ≤ U b (N + 1) (t + n) := ihn t (by push_cast; linarith)
          _ ≤ U b (N + 1) (t + n + 1) := mono _ (by push_cast; linarith)
          _ = U b (N + 1) (t + (n + 1)) := by rw [add_assoc]
    obtain ⟨x', hx1, hx2, hx3⟩ := exists_low (((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1)) x
    obtain ⟨y', hy1, hy2, hy3⟩ := exists_low (((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1)) y
    have ex : U b (N + 1) x' = U b (N + 1) x := by
      rcases hx3 with rfl | rfl
      · rfl
      · exact U_symm hb (N + 1) x
    have ey : U b (N + 1) y' = U b (N + 1) y := by
      rcases hy3 with rfl | rfl
      · rfl
      · exact U_symm hb (N + 1) y
    have hyx : y' ≤ x' := by linarith
    have := chain (x' - y').toNat y' (by rw [Int.toNat_of_nonneg (by linarith)]; linarith)
    rw [Int.toNat_of_nonneg (by linarith), add_sub_cancel] at this
    rw [← ex, ← ey]; exact this

/-- telescoping over an integer interval -/
theorem tele (f : ℤ → ℝ) (a : ℤ) (n : ℕ) :
    ∑ x ∈ Ico a (a + n), (f (x + 1) - f x) = f (a + n) - f a := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : Ico a (a + ((n + 1 : ℕ) : ℤ)) = insert (a + n) (Ico a (a + n)) := by
      ext y; simp only [mem_Ico, mem_insert]; push_cast; omega
    rw [e, sum_insert (by simp), ih]
    push_cast
    rw [show a + ((n : ℤ) + 1) = a + n + 1 by ring]
    ring

theorem tele' (f : ℤ → ℝ) {a c : ℤ} (h : a ≤ c) :
    ∑ x ∈ Ico a c, (f (x + 1) - f x) = f c - f a := by
  have := tele f a (c - a).toNat
  rwa [Int.toNat_of_nonneg (by linarith), add_sub_cancel] at this

/-- D6.2, total variation -/
theorem U_tv {b : ℕ} (hb : 0 < b) (N : ℕ) (m : ℝ) (hm : ∀ x, U b N x ≤ m) :
    ∑ x ∈ Icc (-1) (N * ((b : ℤ) - 1)), |U b N (x + 1) - U b N x| ≤ 2 * m := by
  have hlow : ∀ x : ℤ, 2 * x + 1 ≤ N * ((b : ℤ) - 1) → U b N x ≤ U b N (x + 1) := by
    intro x hx
    apply U_unimodal hb N
    rw [abs_of_neg (by linarith : 2 * x - N * ((b : ℤ) - 1) < 0), abs_le]
    constructor <;> linarith
  have hhigh : ∀ x : ℤ, N * ((b : ℤ) - 1) ≤ 2 * x → U b N (x + 1) ≤ U b N x := by
    intro x hx
    apply U_unimodal hb N
    rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]
    linarith
  have hS0 : 0 ≤ (N : ℤ) * ((b : ℤ) - 1) := by
    apply mul_nonneg (by positivity); have : (1 : ℤ) ≤ b := by exact_mod_cast hb
    linarith
  have zl : U b N (-1) = 0 := by
    by_contra h; have := U_support h; omega
  have zh : U b N (N * ((b : ℤ) - 1) + 1) = 0 := by
    by_contra h; have := U_support h; omega
  generalize hS : (N : ℤ) * ((b : ℤ) - 1) = S at *
  rw [← sum_filter_add_sum_filter_not _ (fun x => 2 * x + 1 ≤ S)]
  have e1 : (Icc (-1) S).filter (fun x => 2 * x + 1 ≤ S) = Ico (-1) ((S + 1) / 2) := by
    ext x; simp only [mem_filter, mem_Icc, mem_Ico]; omega
  have e2 : (Icc (-1) S).filter (fun x => ¬ 2 * x + 1 ≤ S) = Ico ((S + 1) / 2) (S + 1) := by
    ext x; simp only [mem_filter, mem_Icc, mem_Ico]; omega
  rw [e1, e2]
  have s1 : ∑ x ∈ Ico (-1) ((S + 1) / 2), |U b N (x + 1) - U b N x|
      = ∑ x ∈ Ico (-1) ((S + 1) / 2), (U b N (x + 1) - U b N x) := by
    refine sum_congr rfl fun x hx => abs_of_nonneg (sub_nonneg.2 (hlow x ?_))
    simp only [mem_Ico] at hx; omega
  have s2 : ∑ x ∈ Ico ((S + 1) / 2) (S + 1), |U b N (x + 1) - U b N x|
      = ∑ x ∈ Ico ((S + 1) / 2) (S + 1), -(U b N (x + 1) - U b N x) := by
    refine sum_congr rfl fun x hx => abs_of_nonpos (sub_nonpos.2 (hhigh x ?_))
    simp only [mem_Ico] at hx; omega
  rw [s1, s2, sum_neg_distrib, tele' _ (by omega), tele' _ (by omega), zl, zh]
  have := hm ((S + 1) / 2)
  linarith

end DigitSum
