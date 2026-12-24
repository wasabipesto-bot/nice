import R8SDefs
import R6Trap
import Tent
import Mathlib.Analysis.Fourier.PoissonSummation

/-!
# Round 8, leg S4: Lemma F (i), (ii) of XII15 §6 (the cutoff `Λ`) (`R8SFcut`), builder B

No sketch states Lemma F; its statements here are ours (names in no sketch, listed under "exported" in
`F12S/r8-work/NOTES-B.md`), in the form T2 `test_extract` (leg S8) consumes:
* `cutL a₀ y = (1 − ‖y‖/a₀)₊` on ℝ/ℤ (`‖·‖ = WeylTop.distInt`); it equals round 6's `trap a₀ a₀`;
* `fejAvg T kc g = Σ_{|k|<T} (T − |k|)/T² · g(kc + k)` (the Fejér window of half-width `T`; weights sum to 1);
* (ii) `lemmaF_ii`: if `‖q β₀‖ > δ` for `1 ≤ q ≤ Q₁`, then for every `T ≥ 1`, `kc`, `f₀`:
  `a₀ − (π²/6) a₀ e₁² − (1/(3 a₀ Q₁²))(1 + (π²/4) e₁²) ≤ fejAvg T kc (k ↦ cutL a₀ (β₀ k + f₀))`, `e₁ = 1/(Tδ)`;
* (i) `lemmaF_i`: the Fourier series of `Λ(y)·e(λ ỹ)` (`ỹ = y − round y`) is `Σ_j a₀ sinc²(a₀(j − λ)) e(j y)`,
  with non-negative coefficients summing to 1.
Text: `PUSH24/XII15/PROOF.md` §6, Lemma F. Restriction: `a₀ < 1/2` (the text allows `a₀ ≤ 1/2`; T2 uses `a₀ = .026`).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false

namespace F12S.R8.S

open Real Finset F12S F12S.R6 WeylTop

/-! ## Definitions (ours) -/

/-- the cutoff `Λ(y) = (1 − ‖y‖/a₀)₊` on ℝ/ℤ -/
noncomputable def cutL (a₀ y : ℝ) : ℝ := max 0 (1 - distInt y / a₀)

/-- the Fejér average of half-width `T` centred at `kc` -/
noncomputable def fejAvg (T : ℕ) (kc : ℤ) (g : ℤ → ℝ) : ℝ :=
  ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) * g (kc + k)

/-- the normalised Fejér kernel `|Σ_{i<T} e(iz)|²/T²` -/
noncomputable def fejK (T : ℕ) (z : ℝ) : ℝ := ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 / (T : ℝ) ^ 2

/-! ## The cutoff is a trapezoid -/

theorem cutL_eq_trap {a₀ : ℝ} (ha : 0 < a₀) (y : ℝ) : cutL a₀ y = trap a₀ a₀ y := by
  unfold cutL trap distInt
  have hd : 0 ≤ |y - round y| := abs_nonneg _
  have e : ((a₀ + a₀) / 2 - |y - round y|) / a₀ = 1 - |y - round y| / a₀ := by field_simp; ring
  rw [e, min_eq_right (by have : 0 ≤ |y - round y| / a₀ := by positivity
                          linarith)]

/-! ## `distInt` facts -/

theorem distInt_neg (x : ℝ) : distInt (-x) = distInt x := by
  apply le_antisymm
  · have := distInt_le (-x) (-(round x)); unfold distInt at *
    calc |-x - round (-x)| ≤ |-x - ((-(round x) : ℤ) : ℝ)| := this
      _ = |x - round x| := by push_cast; rw [← abs_neg]; ring_nf
  · have := distInt_le x (-(round (-x))); unfold distInt at *
    calc |x - round x| ≤ |x - ((-(round (-x)) : ℤ) : ℝ)| := this
      _ = |-x - round (-x)| := by push_cast; rw [← abs_neg]; ring_nf

/-- the distance of a difference is at most the difference of the representatives -/
theorem distInt_sub_le (x y : ℝ) : distInt (x - y) ≤ |(x - round x) - (y - round y)| := by
  have := distInt_le (x - y) (round x - round y)
  calc distInt (x - y) ≤ |x - y - (((round x - round y) : ℤ) : ℝ)| := this
    _ = _ := by push_cast; ring_nf

/-! ## The Fejér kernel -/

theorem fejK_le_one (T : ℕ) (hT : 1 ≤ T) (z : ℝ) : fejK T z ≤ 1 := by
  unfold fejK
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  rw [div_le_one (by positivity)]
  have h : ‖∑ i ∈ range T, ee (z * i)‖ ≤ T := by
    calc ‖∑ i ∈ range T, ee (z * i)‖ ≤ ∑ i ∈ range T, ‖ee (z * i)‖ := norm_sum_le _ _
      _ = T := by simp [norm_ee]
  exact pow_le_pow_left₀ (norm_nonneg _) h 2

theorem fejK_nonneg (T : ℕ) (z : ℝ) : 0 ≤ fejK T z := by unfold fejK; positivity

theorem ee_nat_mul (z : ℝ) (i : ℕ) : ee (z * i) = ee z ^ i := by
  unfold ee
  rw [← Complex.exp_nat_mul]
  congr 1; push_cast; ring

theorem fejK_le_dist (T : ℕ) (hT : 1 ≤ T) (z : ℝ) (hz : 0 < distInt z) :
    fejK T z ≤ 1 / (4 * (T : ℝ) ^ 2 * distInt z ^ 2) := by
  unfold fejK
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  have h4 := four_distInt_le_norm_ee_sub_one z
  have hne : ee z ≠ 1 := by
    intro h; rw [h, sub_self, norm_zero] at h4; linarith
  have hgeom : ∑ i ∈ range T, ee (z * i) = (ee z ^ T - 1) / (ee z - 1) := by
    simp only [ee_nat_mul]; exact geom_sum_eq hne T
  have hnum : ‖ee z ^ T - 1‖ ≤ 2 := by
    calc ‖ee z ^ T - 1‖ ≤ ‖ee z ^ T‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, norm_ee]; norm_num
  have hS : ‖∑ i ∈ range T, ee (z * i)‖ ≤ 1 / (2 * distInt z) := by
    rw [hgeom, norm_div]
    have hden : 0 < ‖ee z - 1‖ := by linarith
    rw [div_le_div_iff₀ hden (by positivity)]
    nlinarith
  have hS2 : ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 ≤ (1 / (2 * distInt z)) ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) hS 2
  calc ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 / (T : ℝ) ^ 2 ≤ (1 / (2 * distInt z)) ^ 2 / (T : ℝ) ^ 2 :=
        div_le_div_of_nonneg_right hS2 (by positivity)
    _ = 1 / (4 * (T : ℝ) ^ 2 * distInt z ^ 2) := by field_simp; ring

theorem ee_neg_eq_conj (y : ℝ) : ee (-y) = (starRingEnd ℂ) (ee y) := by
  have := ee_mul_conj 0 y
  rw [show ee 0 = 1 by simpa using ee_intCast 0, one_mul, zero_sub] at this
  exact this.symm

theorem fejK_neg (T : ℕ) (z : ℝ) : fejK T (-z) = fejK T z := by
  have hs : ∑ i ∈ range T, ee (-z * i) = (starRingEnd ℂ) (∑ i ∈ range T, ee (z * i)) := by
    rw [map_sum]; apply Finset.sum_congr rfl; intro i _
    rw [← ee_neg_eq_conj]; congr 1; ring
  have hn : ‖∑ i ∈ range T, ee (-z * i)‖ = ‖∑ i ∈ range T, ee (z * i)‖ := by rw [hs, Complex.norm_conj]
  unfold fejK
  rw [hn]

/-- the Fejér average of a character: `Σ_k w_k e(z k) = fejK T z` -/
theorem fej_char (T : ℕ) (hT : 1 ≤ T) (z : ℝ) :
    ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) * ee (z * k) =
      ((fejK T z : ℝ) : ℂ) := by
  have h := Lumen.Fejer.tent_identity T 0 (fun k => ee (z * k))
  unfold Lumen.Fejer.tent at h
  simp only [zero_add] at h
  rw [h]
  have hT' : (T : ℂ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
  have e : ∑ i ∈ range T, ∑ j ∈ range T, ee (z * (((i : ℤ) - j : ℤ) : ℝ)) =
      (∑ i ∈ range T, ee (z * i)) * (starRingEnd ℂ) (∑ j ∈ range T, ee (z * j)) := by
    rw [map_sum, Finset.sum_mul_sum]
    apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _
    rw [ee_mul_conj]; congr 1; push_cast; ring
  rw [e, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  unfold fejK
  push_cast
  ring

/-! ## Two series -/

theorem zeta2_partial (M : ℕ) : ∑ i ∈ Icc 1 M, 1 / (i : ℝ) ^ 2 ≤ π ^ 2 / 6 :=
  sum_le_hasSum (Icc 1 M) (fun i _ => by positivity) hasSum_zeta_two

theorem odd_hasSum : HasSum (fun k : ℕ => 1 / ((k : ℝ) + 1 / 2) ^ 2) (π ^ 2 / 2) := by
  have hf : HasSum (fun n : ℕ => 4 * (1 / (n : ℝ) ^ 2)) (4 * (π ^ 2 / 6)) := hasSum_zeta_two.mul_left 4
  have hfe : (fun k : ℕ => 4 * (1 / ((2 * k : ℕ) : ℝ) ^ 2)) = fun k : ℕ => 1 / (k : ℝ) ^ 2 := by
    funext k
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h; simp
    · have : (k : ℝ) ≠ 0 := by exact_mod_cast h.ne'
      push_cast; field_simp; ring
  have he : HasSum (fun k : ℕ => 4 * (1 / ((2 * k : ℕ) : ℝ) ^ 2)) (π ^ 2 / 6) := by
    rw [hfe]; exact hasSum_zeta_two
  have hs : Summable (fun k : ℕ => 4 * (1 / ((2 * k + 1 : ℕ) : ℝ) ^ 2)) :=
    hf.summable.comp_injective (i := fun k : ℕ => 2 * k + 1) (fun a b h => by simp at h; omega)
  have hsum := HasSum.even_add_odd (f := fun n : ℕ => 4 * (1 / (n : ℝ) ^ 2)) he hs.hasSum
  have huniq := hf.unique hsum
  have hfo : (fun k : ℕ => 4 * (1 / ((2 * k + 1 : ℕ) : ℝ) ^ 2)) = fun k : ℕ => 1 / ((k : ℝ) + 1 / 2) ^ 2 := by
    funext k
    have : (2 * (k : ℝ) + 1) ≠ 0 := by positivity
    push_cast; field_simp; ring
  have h2 := hs.hasSum
  rw [hfo] at h2
  rw [hfo] at huniq
  convert h2 using 1
  linarith

theorem odd_partial (M : ℕ) : ∑ ν ∈ Icc 1 M, 1 / ((ν : ℝ) - 1 / 2) ^ 2 ≤ π ^ 2 / 2 := by
  have e : ∑ ν ∈ Icc 1 M, 1 / ((ν : ℝ) - 1 / 2) ^ 2 = ∑ k ∈ range M, 1 / ((k : ℝ) + 1 / 2) ^ 2 := by
    rw [show Icc 1 M = Ico 1 (M + 1) from rfl, Finset.sum_Ico_eq_sum_range]
    simp only [show M + 1 - 1 = M by omega]
    apply Finset.sum_congr rfl; intro k _; push_cast; ring_nf
  rw [e]
  exact sum_le_hasSum (range M) (fun i _ => by positivity) odd_hasSum

/-! ## Packing on the circle -/

theorem same_side {x y : ℝ} (hs : (decide (0 ≤ x - round x)) = decide (0 ≤ y - round y)) :
    |(x - round x) - (y - round y)| = |distInt x - distInt y| := by
  unfold distInt
  by_cases hx : 0 ≤ x - round x
  · have hy : 0 ≤ y - round y := by simpa [hx] using hs
    rw [abs_of_nonneg hx, abs_of_nonneg hy]
  · have hy : ¬ 0 ≤ y - round y := by simpa [hx] using hs
    push_neg at hx hy
    rw [abs_of_neg hx, abs_of_neg hy, ← abs_neg]; ring_nf

theorem sum_bool_Icc (M : ℕ) (f : ℕ → ℝ) :
    ∑ x ∈ (Finset.univ : Finset Bool) ×ˢ Icc 1 M, f x.2 = 2 * ∑ i ∈ Icc 1 M, f i := by
  rw [Finset.sum_product]
  simp only [Fintype.sum_bool]
  ring

/-- the key of a point for the far packing: side and `⌊‖p‖/δ⌋` -/
noncomputable def keyF (p : ℕ → ℝ) (δ : ℝ) (a : ℕ) : Bool × ℕ :=
  (decide (0 ≤ p a - round (p a)), ⌊distInt (p a) / δ⌋₊)

/-- the key of a point for the near packing: side and `⌊‖p‖/δ + 1/2⌋` -/
noncomputable def keyN (p : ℕ → ℝ) (δ : ℝ) (a : ℕ) : Bool × ℕ :=
  (decide (0 ≤ p a - round (p a)), ⌊distInt (p a) / δ + 1 / 2⌋₊)

/-- points pairwise more than `δ` apart and more than `δ` from `0`: `Σ A/‖p‖² ≤ 2 (A/δ²)(π²/6)` -/
theorem pack_far (S : Finset ℕ) (p : ℕ → ℝ) {δ A : ℝ} (hδ : 0 < δ) (hA : 0 ≤ A)
    (hsep : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → δ < distInt (p a - p b))
    (hfar : ∀ a ∈ S, δ < distInt (p a)) (g : ℕ → ℝ) (hg : ∀ a ∈ S, g a ≤ A / distInt (p a) ^ 2) :
    ∑ a ∈ S, g a ≤ 2 * (A / δ ^ 2) * (π ^ 2 / 6) := by
  set M := ⌊1 / (2 * δ)⌋₊ with hM
  have hq0 : ∀ a, 0 ≤ distInt (p a) / δ := fun a => div_nonneg (distInt_nonneg _) hδ.le
  have hk1 : ∀ a ∈ S, 1 ≤ (keyF p δ a).2 := fun a ha => by
    unfold keyF; apply Nat.le_floor; rw [Nat.cast_one, le_div_iff₀ hδ]; linarith [hfar a ha]
  have hkle : ∀ a ∈ S, ((keyF p δ a).2 : ℝ) * δ ≤ distInt (p a) := fun a ha => by
    unfold keyF
    have := Nat.floor_le (hq0 a)
    rwa [le_div_iff₀ hδ] at this
  have hkM : ∀ a ∈ S, (keyF p δ a).2 ≤ M := fun a ha => by
    unfold keyF; rw [hM]; apply Nat.floor_le_floor
    have := distInt_le_half (p a)
    rw [div_le_div_iff₀ hδ (by positivity)]; nlinarith
  have hinj : Set.InjOn (keyF p δ) S := by
    intro a ha b hb hab
    by_contra hne
    unfold keyF at hab
    have h1 := (Prod.mk.inj hab).1
    have h2 := (Prod.mk.inj hab).2
    have hlt : |distInt (p a) - distInt (p b)| < δ := by
      have la := Nat.floor_le (hq0 a)
      have lb := Nat.floor_le (hq0 b)
      have ua := Nat.lt_floor_add_one (distInt (p a) / δ)
      have ub := Nat.lt_floor_add_one (distInt (p b) / δ)
      rw [h2] at la ua
      have ea : distInt (p a) / δ * δ = distInt (p a) := div_mul_cancel₀ _ hδ.ne'
      have eb : distInt (p b) / δ * δ = distInt (p b) := div_mul_cancel₀ _ hδ.ne'
      rw [abs_lt]; constructor <;> nlinarith
    have := distInt_sub_le (p a) (p b)
    rw [same_side h1] at this
    linarith [hsep a ha b hb hne]
  calc ∑ a ∈ S, g a ≤ ∑ a ∈ S, A / (((keyF p δ a).2 : ℝ) * δ) ^ 2 := by
        apply Finset.sum_le_sum; intro a ha
        refine (hg a ha).trans ?_
        have h1r : (1 : ℝ) ≤ (keyF p δ a).2 := by exact_mod_cast hk1 a ha
        apply div_le_div_of_nonneg_left hA (by positivity)
        exact pow_le_pow_left₀ (by positivity) (hkle a ha) 2
    _ = ∑ x ∈ S.image (keyF p δ), A / ((x.2 : ℝ) * δ) ^ 2 :=
        (Finset.sum_image (f := fun x : Bool × ℕ => A / ((x.2 : ℝ) * δ) ^ 2) hinj).symm
    _ ≤ ∑ x ∈ (Finset.univ : Finset Bool) ×ˢ Icc 1 M, A / ((x.2 : ℝ) * δ) ^ 2 := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro x hx
          obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx
          simp only [Finset.mem_product, Finset.mem_univ, Finset.mem_Icc, true_and]
          exact ⟨hk1 a ha, hkM a ha⟩
        · intro x _ _; positivity
    _ = 2 * ∑ i ∈ Icc 1 M, A / ((i : ℝ) * δ) ^ 2 := sum_bool_Icc M (fun i => A / ((i : ℝ) * δ) ^ 2)
    _ = 2 * (A / δ ^ 2) * ∑ i ∈ Icc 1 M, 1 / (i : ℝ) ^ 2 := by
        rw [Finset.mul_sum, Finset.mul_sum]; apply Finset.sum_congr rfl; intro i hi
        have : (1 : ℝ) ≤ i := by exact_mod_cast (Finset.mem_Icc.mp hi).1
        field_simp
    _ ≤ 2 * (A / δ ^ 2) * (π ^ 2 / 6) := mul_le_mul_of_nonneg_left (zeta2_partial M) (by positivity)

/-- points pairwise more than `δ` apart: `Σ g ≤ 1 + 2 (A/δ²)(π²/2)` for `g ≤ min(1, A/‖p‖²)` -/
theorem pack_near (S : Finset ℕ) (p : ℕ → ℝ) {δ A : ℝ} (hδ : 0 < δ) (hA : 0 ≤ A)
    (hsep : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → δ < distInt (p a - p b)) (g : ℕ → ℝ) (hg0 : ∀ a ∈ S, 0 ≤ g a)
    (hg1 : ∀ a ∈ S, g a ≤ 1) (hg : ∀ a ∈ S, 0 < distInt (p a) → g a ≤ A / distInt (p a) ^ 2) :
    ∑ a ∈ S, g a ≤ 1 + 2 * (A / δ ^ 2) * (π ^ 2 / 2) := by
  rw [← Finset.sum_filter_add_sum_filter_not S (fun a => distInt (p a) < δ / 2)]
  apply add_le_add
  · have hcard : (S.filter (fun a => distInt (p a) < δ / 2)).card ≤ 1 := by
      apply Finset.card_le_one.mpr
      intro a ha b hb
      rw [Finset.mem_filter] at ha hb
      by_contra hne
      have := distInt_sub_le (p a) (p b)
      have h1 : |(p a - round (p a)) - (p b - round (p b))| ≤ distInt (p a) + distInt (p b) := by
        unfold distInt; exact abs_sub _ _
      linarith [hsep a ha.1 b hb.1 hne]
    calc ∑ a ∈ S.filter (fun a => distInt (p a) < δ / 2), g a
        ≤ ∑ a ∈ S.filter (fun a => distInt (p a) < δ / 2), (1 : ℝ) :=
          Finset.sum_le_sum (fun a ha => hg1 a (Finset.mem_filter.mp ha).1)
      _ = (S.filter (fun a => distInt (p a) < δ / 2)).card := by simp
      _ ≤ 1 := by exact_mod_cast hcard
  · set S1 := S.filter (fun a => ¬ distInt (p a) < δ / 2) with hS1
    set M := ⌊1 / (2 * δ) + 1 / 2⌋₊ with hM
    have hq0 : ∀ a, 0 ≤ distInt (p a) / δ + 1 / 2 := fun a =>
      add_nonneg (div_nonneg (distInt_nonneg _) hδ.le) (by norm_num)
    have hd : ∀ a ∈ S1, δ / 2 ≤ distInt (p a) := fun a ha => by
      have := (Finset.mem_filter.mp ha).2; push_neg at this; exact this
    have hk1 : ∀ a ∈ S1, 1 ≤ (keyN p δ a).2 := fun a ha => by
      unfold keyN; apply Nat.le_floor
      have := hd a ha
      have : 1 / 2 ≤ distInt (p a) / δ := by rw [le_div_iff₀ hδ]; linarith
      push_cast; linarith
    have hkle : ∀ a ∈ S1, (((keyN p δ a).2 : ℝ) - 1 / 2) * δ ≤ distInt (p a) := fun a ha => by
      unfold keyN
      have := Nat.floor_le (hq0 a)
      have h2 : ((⌊distInt (p a) / δ + 1 / 2⌋₊ : ℕ) : ℝ) - 1 / 2 ≤ distInt (p a) / δ := by linarith
      rwa [le_div_iff₀ hδ] at h2
    have hkM : ∀ a ∈ S1, (keyN p δ a).2 ≤ M := fun a ha => by
      unfold keyN; rw [hM]; apply Nat.floor_le_floor
      have := distInt_le_half (p a)
      have : distInt (p a) / δ ≤ 1 / (2 * δ) := by rw [div_le_div_iff₀ hδ (by positivity)]; nlinarith
      linarith
    have hinj : Set.InjOn (keyN p δ) S1 := by
      intro a ha b hb hab
      by_contra hne
      unfold keyN at hab
      have h1 := (Prod.mk.inj hab).1
      have h2 := (Prod.mk.inj hab).2
      have hlt : |distInt (p a) - distInt (p b)| < δ := by
        have la := Nat.floor_le (hq0 a)
        have lb := Nat.floor_le (hq0 b)
        have ua := Nat.lt_floor_add_one (distInt (p a) / δ + 1 / 2)
        have ub := Nat.lt_floor_add_one (distInt (p b) / δ + 1 / 2)
        rw [h2] at la ua
        have ea : distInt (p a) / δ * δ = distInt (p a) := div_mul_cancel₀ _ hδ.ne'
        have eb : distInt (p b) / δ * δ = distInt (p b) := div_mul_cancel₀ _ hδ.ne'
        rw [abs_lt]; constructor <;> nlinarith
      have := distInt_sub_le (p a) (p b)
      rw [same_side h1] at this
      linarith [hsep a (Finset.mem_filter.mp ha).1 b (Finset.mem_filter.mp hb).1 hne]
    calc ∑ a ∈ S1, g a ≤ ∑ a ∈ S1, A / ((((keyN p δ a).2 : ℝ) - 1 / 2) * δ) ^ 2 := by
          apply Finset.sum_le_sum; intro a ha
          have hpos : 0 < distInt (p a) := by linarith [hd a ha]
          refine (hg a (Finset.mem_filter.mp ha).1 hpos).trans ?_
          have h1r : (1 : ℝ) ≤ (keyN p δ a).2 := by exact_mod_cast hk1 a ha
          have h1p : 0 < ((keyN p δ a).2 : ℝ) - 1 / 2 := by linarith
          apply div_le_div_of_nonneg_left hA (by positivity)
          exact pow_le_pow_left₀ (by positivity) (hkle a ha) 2
      _ = ∑ x ∈ S1.image (keyN p δ), A / (((x.2 : ℝ) - 1 / 2) * δ) ^ 2 :=
          (Finset.sum_image (f := fun x : Bool × ℕ => A / (((x.2 : ℝ) - 1 / 2) * δ) ^ 2) hinj).symm
      _ ≤ ∑ x ∈ (Finset.univ : Finset Bool) ×ˢ Icc 1 M, A / (((x.2 : ℝ) - 1 / 2) * δ) ^ 2 := by
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro x hx
            obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx
            simp only [Finset.mem_product, Finset.mem_univ, Finset.mem_Icc, true_and]
            exact ⟨hk1 a ha, hkM a ha⟩
          · intro x _ _; positivity
      _ = 2 * ∑ i ∈ Icc 1 M, A / (((i : ℝ) - 1 / 2) * δ) ^ 2 :=
          sum_bool_Icc M (fun i => A / (((i : ℝ) - 1 / 2) * δ) ^ 2)
      _ = 2 * (A / δ ^ 2) * ∑ i ∈ Icc 1 M, 1 / ((i : ℝ) - 1 / 2) ^ 2 := by
          rw [Finset.mul_sum, Finset.mul_sum]; apply Finset.sum_congr rfl; intro i hi
          have : (1 : ℝ) ≤ i := by exact_mod_cast (Finset.mem_Icc.mp hi).1
          have : (i : ℝ) - 1 / 2 ≠ 0 := by linarith
          field_simp
      _ ≤ 2 * (A / δ ^ 2) * (π ^ 2 / 2) := mul_le_mul_of_nonneg_left (odd_partial M) (by positivity)

/-! ## Lemma F (ii) -/

theorem cutCoef_le_a0 {a₀ : ℝ} (ha : 0 < a₀) (n : ℤ) : |coef a₀ a₀ n| ≤ a₀ := by
  by_cases hn : n = 0
  · subst hn; simp [coef, abs_of_pos ha]
  have hn' : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hD : 0 < π ^ 2 * a₀ * (n : ℝ) ^ 2 := by positivity
  rw [coef, if_neg hn, abs_div, abs_of_pos hD, abs_mul, div_le_iff₀ hD]
  have hs := Real.abs_sin_le_abs (x := π * a₀ * n)
  have e : |π * a₀ * (n : ℝ)| = π * a₀ * |(n : ℝ)| := by
    rw [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos ha]
  rw [e] at hs
  have h0 : 0 ≤ |Real.sin (π * a₀ * n)| := abs_nonneg _
  have : |Real.sin (π * a₀ * n)| * |Real.sin (π * a₀ * n)| ≤ (π * a₀ * |(n : ℝ)|) * (π * a₀ * |(n : ℝ)|) :=
    mul_le_mul hs hs h0 (by positivity)
  have hn2 : (n : ℝ) ^ 2 = |(n : ℝ)| * |(n : ℝ)| := by rw [← sq, sq_abs]
  rw [hn2]; nlinarith

theorem fejK_zero (T : ℕ) (hT : 1 ≤ T) : fejK T 0 = 1 := by
  unfold fejK
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  simp only [zero_mul]
  rw [show ee 0 = 1 by simpa using ee_intCast 0]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, Complex.norm_natCast]
  field_simp

/-- the sum of the blocks `(iQ, (i+1)Q]` -/
theorem sum_blocks (φ : ℕ → ℝ) (Q : ℕ) : ∀ B : ℕ,
    ∑ k ∈ Icc 1 (B * Q), φ k = ∑ i ∈ range B, ∑ k ∈ Icc (i * Q + 1) ((i + 1) * Q), φ k := by
  intro B
  induction B with
  | zero => simp
  | succ B ih =>
    rw [Finset.sum_range_succ, ← ih]
    rw [← Finset.sum_union]
    · congr 1; ext k; simp only [Finset.mem_union, Finset.mem_Icc]; constructor
      · intro h; by_cases hk : k ≤ B * Q
        · left; omega
        · right; constructor <;> nlinarith
      · rintro (h | h)
        · constructor; omega; nlinarith
        · constructor; omega; nlinarith
    · rw [Finset.disjoint_left]; intro k h1 h2; simp only [Finset.mem_Icc] at h1 h2; omega

theorem distInt_sep {β₀ δ : ℝ} {Q₁ : ℕ} (hsp : ∀ q : ℕ, 1 ≤ q → q ≤ Q₁ → δ < distInt ((q : ℝ) * β₀))
    {a b : ℕ} (hne : a ≠ b) (hab : (a : ℤ) - b ≤ Q₁) (hba : (b : ℤ) - a ≤ Q₁) :
    δ < distInt ((a : ℝ) * β₀ - (b : ℝ) * β₀) := by
  rcases Nat.lt_or_gt_of_ne hne with h | h
  · have := hsp (b - a) (by omega) (by omega)
    rw [show (a : ℝ) * β₀ - (b : ℝ) * β₀ = -(((b - a : ℕ) : ℝ) * β₀) by
      rw [Nat.cast_sub h.le]; ring, distInt_neg]
    exact this
  · have := hsp (a - b) (by omega) (by omega)
    rw [show (a : ℝ) * β₀ - (b : ℝ) * β₀ = ((a - b : ℕ) : ℝ) * β₀ by rw [Nat.cast_sub h.le]; ring]
    exact this

/-- **Lemma F (ii)** (XII15 §6): the Fejér average of the cutoff along `f(k) = β₀k + f₀` -/
theorem lemmaF_ii {a₀ δ β₀ f₀ : ℝ} {Q₁ T : ℕ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (hQ : 1 ≤ Q₁) (hδ : 0 < δ)
    (hsp : ∀ q : ℕ, 1 ≤ q → q ≤ Q₁ → δ < distInt ((q : ℝ) * β₀)) (hT : 1 ≤ T) (kc : ℤ) :
    a₀ - π ^ 2 / 6 * a₀ * (1 / (T * δ)) ^ 2 - 1 / (3 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * (1 / (T * δ)) ^ 2) ≤
      fejAvg T kc (fun k => cutL a₀ (β₀ * k + f₀)) := by
  have hT' : (0 : ℝ) < T := by exact_mod_cast hT
  have hQ' : (1 : ℝ) ≤ Q₁ := by exact_mod_cast hQ
  set c : ℤ → ℝ := fun n => coef a₀ a₀ n with hc
  set K : ℝ → ℝ := fun z => fejK T z with hK
  set yc : ℝ := β₀ * kc + f₀ with hyc
  set w : ℤ → ℝ := fun k => ((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 with hw
  -- the complex series of the average
  have hser : HasSum (fun n : ℤ => ((c n : ℝ) : ℂ) * ee (n * yc) * ((K (n * β₀) : ℝ) : ℂ))
      ((fejAvg T kc (fun k => cutL a₀ (β₀ * k + f₀)) : ℝ) : ℂ) := by
    have h := hasSum_sum (s := Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) (fun k _ =>
      (trap_hasSum (w := a₀) (h := a₀) ha le_rfl (by linarith) (β₀ * ((kc + k : ℤ) : ℝ) + f₀)).mul_left
        ((w k : ℝ) : ℂ))
    convert h using 1
    · funext n
      have e : ∀ k : ℤ, ((w k : ℝ) : ℂ) * (((c n : ℝ) : ℂ) * ee ((n : ℝ) * (β₀ * ((kc + k : ℤ) : ℝ) + f₀))) =
          ((c n : ℝ) : ℂ) * ee (n * yc) * (((w k : ℝ) : ℂ) * ee ((n * β₀) * k)) := by
        intro k
        rw [show ee ((n : ℝ) * (β₀ * ((kc + k : ℤ) : ℝ) + f₀)) = ee (n * yc) * ee ((n * β₀) * k) by
          rw [← ee_add]; congr 1; simp only [hyc]; push_cast; ring]
        ring
      rw [Finset.sum_congr rfl (fun k _ => e k), ← Finset.mul_sum]
      congr 1
      simp only [hK, hw]
      rw [← fej_char T hT]
    · unfold fejAvg
      push_cast
      apply Finset.sum_congr rfl; intro k _
      rw [cutL_eq_trap ha]; simp only [hw]; push_cast; ring
  -- real parts
  have hre := Complex.reCLM.hasSum hser
  simp only [Complex.reCLM_apply, Complex.ofReal_re] at hre
  set v : ℤ → ℝ := fun n => if n = 0 then a₀ else -(|c n| * K (n * β₀)) with hv
  have hcs : Summable (fun n : ℤ => |c n|) := coef_summable (w := a₀) ha
  have hK1 : ∀ z, K z ≤ 1 := fun z => fejK_le_one T hT z
  have hK0 : ∀ z, 0 ≤ K z := fun z => fejK_nonneg T z
  have hvle : ∀ n, v n ≤ (((c n : ℝ) : ℂ) * ee (n * yc) * ((K (n * β₀) : ℝ) : ℂ)).re := by
    intro n
    simp only [hv]
    by_cases hn : n = 0
    · subst hn
      rw [if_pos rfl]
      have hc0 : c 0 = a₀ := by simp [hc, coef]
      simp only [Int.cast_zero, zero_mul, hc0]
      rw [show ee 0 = 1 by simpa using ee_intCast 0, show K 0 = 1 from fejK_zero T hT]
      simp
    · rw [if_neg hn]
      have : (((c n : ℝ) : ℂ) * ee (n * yc) * ((K (n * β₀) : ℝ) : ℂ)).re =
          c n * K (n * β₀) * (ee (n * yc)).re := by
        simp [Complex.mul_re]; ring
      rw [this]
      have hre1 : |(ee (n * yc)).re| ≤ 1 := by
        have := Complex.abs_re_le_norm (ee (n * yc)); rwa [norm_ee] at this
      have h1 := neg_abs_le (c n * K (n * β₀) * (ee (n * yc)).re)
      have h2 : |c n * K (n * β₀) * (ee (n * yc)).re| ≤ |c n| * K (n * β₀) := by
        rw [abs_mul, abs_mul, abs_of_nonneg (hK0 _)]
        calc |c n| * K (n * β₀) * |(ee (n * yc)).re| ≤ |c n| * K (n * β₀) * 1 :=
              mul_le_mul_of_nonneg_left hre1 (mul_nonneg (abs_nonneg _) (hK0 _))
          _ = _ := mul_one _
      linarith
  have hvs : Summable v := by
    refine Summable.of_norm_bounded (hcs.add (summable_of_ne_finset_zero (s := {0}) (f := fun n : ℤ =>
      if n = 0 then a₀ else 0) (fun n hn => by simp at hn; simp [hn]))) (fun n => ?_)
    simp only [hv]
    by_cases hn : n = 0
    · subst hn; simp [abs_of_pos ha, hc, coef, ha.le]
    · rw [if_neg hn, if_neg hn, norm_neg, Real.norm_eq_abs, abs_mul, abs_abs, abs_of_nonneg (hK0 _), add_zero]
      calc |c n| * K (n * β₀) ≤ |c n| * 1 := mul_le_mul_of_nonneg_left (hK1 _) (abs_nonneg _)
        _ = |c n| := mul_one _
  have hge : ∑' n, v n ≤ fejAvg T kc (fun k => cutL a₀ (β₀ * k + f₀)) := by
    rw [← hre.tsum_eq]
    exact Summable.tsum_le_tsum hvle hvs hre.summable
  -- the off-zero sum
  set e1 : ℝ := 1 / (T * δ) with he1
  set C : ℝ := π ^ 2 / 12 * a₀ * e1 ^ 2 + 1 / (6 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) with hCdef
  set φ : ℕ → ℝ := fun k => if 1 ≤ k then |c k| * K (k * β₀) else 0 with hφ
  have hφ0 : ∀ k, 0 ≤ φ k := fun k => by
    simp only [hφ]; split_ifs
    · exact mul_nonneg (abs_nonneg _) (hK0 _)
    · exact le_refl 0
  have hAδ : 1 / (4 * (T : ℝ) ^ 2) / δ ^ 2 = e1 ^ 2 / 4 := by rw [he1]; field_simp
  have hblock0 : ∑ k ∈ Icc (0 * Q₁ + 1) ((0 + 1) * Q₁), φ k ≤ π ^ 2 / 12 * a₀ * e1 ^ 2 := by
    simp only [zero_mul, zero_add, one_mul]
    have hpk := pack_far (Icc 1 Q₁) (fun k => (k : ℝ) * β₀) hδ (by positivity : (0 : ℝ) ≤ 1 / (4 * (T : ℝ) ^ 2))
      (fun a ha b hb hne => by
        simp only [Finset.mem_Icc] at ha hb
        exact distInt_sep hsp hne (by omega) (by omega))
      (fun a ha => hsp a (Finset.mem_Icc.mp ha).1 (Finset.mem_Icc.mp ha).2)
      (fun k => K (k * β₀))
      (fun a ha => by
        rw [div_div]; exact fejK_le_dist T hT _ (lt_trans hδ (hsp a (Finset.mem_Icc.mp ha).1 (Finset.mem_Icc.mp ha).2)))
    calc ∑ k ∈ Icc 1 Q₁, φ k ≤ ∑ k ∈ Icc 1 Q₁, a₀ * K (k * β₀) := by
          apply Finset.sum_le_sum; intro k hk
          simp only [hφ, if_pos (Finset.mem_Icc.mp hk).1]
          exact mul_le_mul_of_nonneg_right (cutCoef_le_a0 ha k) (hK0 _)
      _ = a₀ * ∑ k ∈ Icc 1 Q₁, K (k * β₀) := by rw [Finset.mul_sum]
      _ ≤ a₀ * (2 * (1 / (4 * (T : ℝ) ^ 2) / δ ^ 2) * (π ^ 2 / 6)) := mul_le_mul_of_nonneg_left hpk ha.le
      _ = π ^ 2 / 12 * a₀ * e1 ^ 2 := by rw [hAδ]; ring
  have hblock : ∀ i : ℕ, 1 ≤ i → ∑ k ∈ Icc (i * Q₁ + 1) ((i + 1) * Q₁), φ k ≤
      1 / (π ^ 2 * a₀ * ((i : ℝ) * Q₁) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) := by
    intro i hi
    have hpk := pack_near (Icc (i * Q₁ + 1) ((i + 1) * Q₁)) (fun k => (k : ℝ) * β₀) hδ
      (by positivity : (0 : ℝ) ≤ 1 / (4 * (T : ℝ) ^ 2))
      (fun a ha b hb hne => by
        simp only [Finset.mem_Icc] at ha hb
        exact distInt_sep hsp hne (by push_cast; nlinarith) (by push_cast; nlinarith))
      (fun k => K (k * β₀)) (fun a _ => hK0 _) (fun a _ => hK1 _) (fun a _ hp => by rw [div_div]; exact fejK_le_dist T hT _ hp)
    have hiQ : (0 : ℝ) < (i : ℝ) * Q₁ := by
      have : (1 : ℝ) ≤ i := by exact_mod_cast hi
      positivity
    calc ∑ k ∈ Icc (i * Q₁ + 1) ((i + 1) * Q₁), φ k
        ≤ ∑ k ∈ Icc (i * Q₁ + 1) ((i + 1) * Q₁), 1 / (π ^ 2 * a₀ * ((i : ℝ) * Q₁) ^ 2) * K (k * β₀) := by
          apply Finset.sum_le_sum; intro k hk
          have hk1 : 1 ≤ k := by have := (Finset.mem_Icc.mp hk).1; omega
          simp only [hφ, if_pos hk1]
          apply mul_le_mul_of_nonneg_right _ (hK0 _)
          have hkne : (k : ℤ) ≠ 0 := by exact_mod_cast (show k ≠ 0 by omega)
          refine (coef_abs_le (w := a₀) ha hkne).trans ?_
          apply one_div_le_one_div_of_le (by positivity)
          have hkr : (i : ℝ) * Q₁ ≤ ((k : ℤ) : ℝ) := by
            have := (Finset.mem_Icc.mp hk).1
            push_cast
            have : ((i * Q₁ + 1 : ℕ) : ℝ) ≤ (k : ℝ) := by exact_mod_cast this
            push_cast at this; linarith
          have : ((i : ℝ) * Q₁) ^ 2 ≤ ((k : ℤ) : ℝ) ^ 2 := pow_le_pow_left₀ hiQ.le hkr 2
          have h0 : 0 < π ^ 2 * a₀ := by positivity
          nlinarith
      _ = 1 / (π ^ 2 * a₀ * ((i : ℝ) * Q₁) ^ 2) * ∑ k ∈ Icc (i * Q₁ + 1) ((i + 1) * Q₁), K (k * β₀) := by
          rw [Finset.mul_sum]
      _ ≤ 1 / (π ^ 2 * a₀ * ((i : ℝ) * Q₁) ^ 2) * (1 + 2 * (1 / (4 * (T : ℝ) ^ 2) / δ ^ 2) * (π ^ 2 / 2)) :=
          mul_le_mul_of_nonneg_left hpk (by positivity)
      _ = 1 / (π ^ 2 * a₀ * ((i : ℝ) * Q₁) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) := by rw [hAδ]; ring
  have hfin : ∀ T' : Finset ℕ, ∑ k ∈ T', φ k ≤ C := by
    intro T'
    set B := T'.sup id + 1 with hB
    have hsub : ∑ k ∈ T', φ k ≤ ∑ k ∈ range (B * Q₁ + 1), φ k := by
      apply Finset.sum_le_sum_of_subset_of_nonneg _ (fun k _ _ => hφ0 k)
      intro k hk
      have := Finset.le_sup (f := id) hk
      simp only [id] at this
      rw [Finset.mem_range]; nlinarith
    have hr : ∑ k ∈ range (B * Q₁ + 1), φ k = ∑ k ∈ Icc 1 (B * Q₁), φ k := by
      rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega)]
      simp only [hφ, show ¬ (1 ≤ 0) by omega, if_false, zero_add]
      rfl
    rw [sum_blocks φ Q₁ B] at hr
    refine hsub.trans (hr.le.trans ?_)
    rcases Nat.eq_zero_or_pos B with hB0 | hB0
    · rw [hB0]; simp; positivity
    rw [show B = (B - 1) + 1 by omega, Finset.sum_range_succ']
    have hrest : ∑ i ∈ range (B - 1), ∑ k ∈ Icc ((i + 1) * Q₁ + 1) ((i + 1 + 1) * Q₁), φ k ≤
        1 / (6 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) := by
      calc ∑ i ∈ range (B - 1), ∑ k ∈ Icc ((i + 1) * Q₁ + 1) ((i + 1 + 1) * Q₁), φ k
          ≤ ∑ i ∈ range (B - 1), 1 / (π ^ 2 * a₀ * (((i + 1 : ℕ) : ℝ) * Q₁) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) :=
            Finset.sum_le_sum (fun i _ => hblock (i + 1) (by omega))
        _ = 1 / (π ^ 2 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) *
              ∑ i ∈ range (B - 1), 1 / (((i + 1 : ℕ) : ℝ)) ^ 2 := by
            rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _
            have : (0 : ℝ) < ((i + 1 : ℕ) : ℝ) := by positivity
            field_simp
        _ ≤ 1 / (π ^ 2 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) * (π ^ 2 / 6) := by
            apply mul_le_mul_of_nonneg_left _ (by positivity)
            have := zeta2_partial (B - 1)
            have e : ∑ i ∈ range (B - 1), 1 / (((i + 1 : ℕ) : ℝ)) ^ 2 = ∑ i ∈ Icc 1 (B - 1), 1 / (i : ℝ) ^ 2 := by
              rw [show Icc 1 (B - 1) = Ico 1 (B - 1 + 1) from rfl, Finset.sum_Ico_eq_sum_range]
              simp only [show B - 1 + 1 - 1 = B - 1 by omega]
              apply Finset.sum_congr rfl; intro i _; push_cast; ring_nf
            rw [e]; exact this
        _ = 1 / (6 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * e1 ^ 2) := by
            have := pi_pos.ne'; field_simp; try ring
    rw [hCdef]
    linarith [hblock0]
  have hoff := int_tail (φ := φ) hφ0 (C := C) (by positivity) hfin
    (fun n => if n = 0 then 0 else |c n| * K (n * β₀)) (fun n => by
      simp only [hφ]
      by_cases hn : n = 0
      · subst hn; simp
      · rw [if_neg hn, if_pos (by have := Int.natAbs_pos.mpr hn; omega)]
        have hcn : |c n| = |c (n.natAbs : ℤ)| := by
          simp only [hc]
          rcases Int.natAbs_eq n with h | h
          · rw [← h]
          · conv_lhs => rw [h]
            rw [coef_neg]
        have hKn : K (n * β₀) = K (((n.natAbs : ℕ) : ℝ) * β₀) := by
          simp only [hK]
          have hab : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by rw [Nat.cast_natAbs, Int.cast_abs]
          rw [hab]
          rcases le_total 0 (n : ℝ) with h | h
          · rw [abs_of_nonneg h]
          · rw [abs_of_nonpos h, neg_mul, fejK_neg]
        rw [hcn, hKn])
  -- assemble
  have hvsplit : ∑' n, v n = a₀ - ∑' n : ℤ, (if n = 0 then 0 else |c n| * K (n * β₀)) := by
    have h1 : v = fun n : ℤ => (if n = 0 then a₀ else 0) - (if n = 0 then 0 else |c n| * K (n * β₀)) := by
      funext n; simp only [hv]; split_ifs <;> ring
    have hs2 : Summable (fun n : ℤ => (if n = 0 then 0 else |c n| * K (n * β₀))) := by
      refine Summable.of_nonneg_of_le (fun n => by
        split_ifs
        · exact le_refl 0
        · exact mul_nonneg (abs_nonneg _) (hK0 _)) (fun n => ?_) hcs
      split_ifs
      · exact abs_nonneg _
      · exact (mul_le_mul_of_nonneg_left (hK1 _) (abs_nonneg _)).trans (le_of_eq (mul_one _))
    rw [h1, Summable.tsum_sub (summable_of_ne_finset_zero (s := {0}) (fun n hn => by simp at hn; simp [hn])) hs2,
      tsum_ite_eq]
  rw [hvsplit] at hge
  have : π ^ 2 / 6 * a₀ * (1 / (T * δ)) ^ 2 + 1 / (3 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * (1 / (T * δ)) ^ 2) =
      2 * C := by
    rw [hCdef, he1]; field_simp; ring
  linarith

/-! ## Lemma F (i) -/

open scoped FourierTransform

/-- `sinc² y`, with value 1 at 0 -/
noncomputable def sinc2 (y : ℝ) : ℝ := if y = 0 then 1 else (Real.sin (π * y) / (π * y)) ^ 2

theorem sinc2_nonneg (y : ℝ) : 0 ≤ sinc2 y := by unfold sinc2; split_ifs <;> positivity

theorem sinc2_neg (y : ℝ) : sinc2 (-y) = sinc2 y := by
  unfold sinc2
  by_cases h : y = 0
  · simp [h]
  · rw [if_neg (neg_ne_zero.mpr h), if_neg h, mul_neg, Real.sin_neg, neg_div_neg_eq]

theorem sinc2_le_inv (y : ℝ) (hy : y ≠ 0) : sinc2 y ≤ 1 / (π * y) ^ 2 := by
  unfold sinc2
  rw [if_neg hy, div_pow]
  have hp : 0 < (π * y) ^ 2 :=
    lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 (mul_ne_zero pi_ne_zero hy)))
  rw [div_le_div_iff_of_pos_right hp]
  exact Real.sin_sq_le_one _

/-- the real cosine integral of the tent -/
theorem tent_cos_integral {a₀ : ℝ} (ha : 0 < a₀) (ξ : ℝ) :
    ∫ v in (0 : ℝ)..a₀, 2 * (1 - v / a₀) * Real.cos (2 * π * ξ * v) = a₀ * sinc2 (a₀ * ξ) := by
  by_cases hξ : ξ = 0
  · subst hξ
    simp only [mul_zero, zero_mul, Real.cos_zero, mul_one, sinc2, ↓reduceIte]
    have hd : ∀ v ∈ Set.uIcc (0 : ℝ) a₀,
        HasDerivAt (fun v : ℝ => 2 * v - v ^ 2 / a₀) (2 * (1 - v / a₀)) v := by
      intro v _
      have h1 := ((hasDerivAt_id' v).const_mul 2).sub ((hasDerivAt_pow 2 v).div_const a₀)
      refine h1.congr_deriv ?_
      rw [show (2 : ℕ) - 1 = 1 from rfl, pow_one]
      push_cast
      field_simp
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      (by apply Continuous.intervalIntegrable; fun_prop)]
    field_simp
    ring
  · have hπ : π ≠ 0 := pi_ne_zero
    have ha' : a₀ ≠ 0 := ha.ne'
    have hd : ∀ v ∈ Set.uIcc (0 : ℝ) a₀, HasDerivAt
        (fun v : ℝ => (1 - v / a₀) * Real.sin (2 * π * ξ * v) / (π * ξ) -
          Real.cos (2 * π * ξ * v) / (2 * π ^ 2 * ξ ^ 2 * a₀))
        (2 * (1 - v / a₀) * Real.cos (2 * π * ξ * v)) v := by
      intro v _
      have hlin : HasDerivAt (fun v : ℝ => 2 * π * ξ * v) (2 * π * ξ * 1) v :=
        (hasDerivAt_id' v).const_mul (2 * π * ξ)
      have h1 : HasDerivAt (fun v : ℝ => 1 - v / a₀) (-(1 / a₀)) v := by
        have := ((hasDerivAt_id' v).div_const a₀).const_sub 1
        exact this.congr_deriv (by ring)
      have h := ((h1.mul hlin.sin).div_const (π * ξ)).sub (hlin.cos.div_const (2 * π ^ 2 * ξ ^ 2 * a₀))
      refine h.congr_deriv ?_
      field_simp
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      (by apply Continuous.intervalIntegrable; fun_prop)]
    have hcos : Real.cos (2 * π * ξ * a₀) = 1 - 2 * Real.sin (π * (a₀ * ξ)) ^ 2 := by
      rw [show 2 * π * ξ * a₀ = 2 * (π * (a₀ * ξ)) by ring, Real.cos_two_mul, Real.cos_sq']
      ring
    simp only [sinc2, if_neg (mul_ne_zero ha' hξ), div_self ha', sub_self, zero_mul, zero_div,
      mul_zero, Real.sin_zero, Real.cos_zero, hcos]
    field_simp
    ring

/-- the Fourier transform of the tent times a character, on its support -/
theorem tent_ft {a₀ : ℝ} (ha : 0 < a₀) (ξ : ℝ) :
    ∫ v in (-a₀)..a₀, (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (ξ * v) = ((a₀ * sinc2 (a₀ * ξ) : ℝ) : ℂ) := by
  have hint : ∀ a b : ℝ, IntervalIntegrable (fun v : ℝ => (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (ξ * v))
      MeasureTheory.volume a b := by
    intro a b; apply Continuous.intervalIntegrable; unfold ee; fun_prop
  have hint' : ∀ a b : ℝ, IntervalIntegrable
      (fun v : ℝ => (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (-(ξ * v))) MeasureTheory.volume a b := by
    intro a b; apply Continuous.intervalIntegrable; unfold ee; fun_prop
  rw [← intervalIntegral.integral_add_adjacent_intervals (hint (-a₀) 0) (hint 0 a₀)]
  have hneg : ∫ v in (-a₀)..0, (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (ξ * v) =
      ∫ v in (0 : ℝ)..a₀, (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (-(ξ * v)) := by
    have h := intervalIntegral.integral_comp_neg (a := 0) (b := a₀)
      (f := fun v : ℝ => (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (ξ * v))
    simp only [neg_zero, abs_neg, mul_neg] at h
    exact h.symm
  rw [hneg, ← intervalIntegral.integral_add (hint' _ _) (hint _ _)]
  have e : Set.EqOn (fun v : ℝ => (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (-(ξ * v)) +
      (((1 - |v| / a₀ : ℝ)) : ℂ) * ee (ξ * v))
      (fun v : ℝ => ((2 * (1 - v / a₀) * Real.cos (2 * π * ξ * v) : ℝ) : ℂ)) (Set.uIcc 0 a₀) := by
    intro v hv
    have hv0 : 0 ≤ v := by rw [Set.uIcc_of_le ha.le] at hv; exact hv.1
    simp only []
    rw [abs_of_nonneg hv0, show 2 * π * ξ * v = 2 * π * (ξ * v) by ring]
    simp only [Complex.ofReal_mul, Complex.ofReal_ofNat]
    rw [cos_ee]
    ring
  rw [intervalIntegral.integral_congr e, intervalIntegral.integral_ofReal, tent_cos_integral ha]

/-- the tent times a character, on all of ℝ -/
noncomputable def tentC (a₀ lam : ℝ) (t : ℝ) : ℂ := ((max 0 (1 - |t| / a₀) : ℝ) : ℂ) * ee (lam * t)

theorem tentC_cont (a₀ lam : ℝ) : Continuous (tentC a₀ lam) := by
  have h1 : Continuous (fun t : ℝ => max 0 (1 - |t| / a₀)) :=
    continuous_const.max (continuous_const.sub (continuous_abs.div_const _))
  exact (Complex.continuous_ofReal.comp h1).mul (by unfold ee; fun_prop)

theorem tentC_out {a₀ : ℝ} (ha : 0 < a₀) (lam : ℝ) {t : ℝ} (ht : a₀ ≤ |t|) : tentC a₀ lam t = 0 := by
  unfold tentC
  rw [max_eq_left (by rw [sub_nonpos, le_div_iff₀ ha]; linarith)]
  simp

theorem tentC_bigO {a₀ : ℝ} (ha : 0 < a₀) (lam : ℝ) :
    Asymptotics.IsBigO (Filter.cocompact ℝ) (tentC a₀ lam) (fun x : ℝ => |x| ^ (-(2 : ℝ))) := by
  have hev : tentC a₀ lam =ᶠ[Filter.cocompact ℝ] (fun _ => (0 : ℂ)) := by
    filter_upwards [(isCompact_Icc (a := -a₀) (b := a₀)).compl_mem_cocompact] with x hx
    apply tentC_out ha
    simp only [Set.mem_compl_iff, Set.mem_Icc, not_and_or, not_le] at hx
    rw [le_abs]
    rcases hx with h | h
    · right; linarith
    · left; linarith
  exact hev.trans_isBigO (Asymptotics.isBigO_zero _ _)

theorem tentC_ft {a₀ : ℝ} (ha : 0 < a₀) (lam w : ℝ) :
    𝓕 (tentC a₀ lam) w = ((a₀ * sinc2 (a₀ * (w - lam)) : ℝ) : ℂ) := by
  rw [Real.fourier_real_eq_integral_exp_smul]
  have hz : ∀ v, v ∉ Set.Ioc (-a₀) a₀ →
      Complex.exp (↑(-2 * π * v * w) * Complex.I) • tentC a₀ lam v = 0 := by
    intro v hv
    rw [tentC_out ha, smul_zero]
    simp only [Set.mem_Ioc, not_and_or, not_lt, not_le] at hv
    rw [le_abs]
    rcases hv with h | h
    · right; linarith
    · left; linarith
  rw [← MeasureTheory.setIntegral_eq_integral_of_forall_compl_eq_zero hz,
    ← intervalIntegral.integral_of_le (by linarith)]
  rw [← sinc2_neg, show -(a₀ * (w - lam)) = a₀ * (lam - w) by ring, ← tent_ft ha (lam - w)]
  apply intervalIntegral.integral_congr
  intro v hv
  rw [Set.uIcc_of_le (by linarith)] at hv
  have hv' : |v| ≤ a₀ := abs_le.mpr hv
  simp only [tentC, smul_eq_mul]
  rw [max_eq_right (by rw [sub_nonneg, div_le_one ha]; exact hv')]
  unfold ee
  rw [mul_left_comm, ← Complex.exp_add]
  congr 2
  push_cast
  ring

theorem coef_summable {a₀ : ℝ} (ha : 0 < a₀) (lam : ℝ) :
    Summable (fun n : ℤ => a₀ * sinc2 (a₀ * (n - lam))) := by
  have hg : Summable (fun n : ℤ => (1 / (π ^ 2 * a₀)) * (1 / |(n : ℝ) + -lam| ^ (2 : ℝ))) :=
    ((Real.summable_one_div_int_add_rpow (-lam) 2).mpr (by norm_num)).mul_left _
  refine Summable.of_norm_bounded_eventually hg ?_
  have hfin : ({n : ℤ | (n : ℝ) = lam} : Set ℤ).Finite := by
    apply Set.Subsingleton.finite
    intro m hm n hn
    simp only [Set.mem_setOf_eq] at hm hn
    exact_mod_cast hm.trans hn.symm
  filter_upwards [hfin.compl_mem_cofinite] with n hn
  simp only [Set.mem_compl_iff, Set.mem_setOf_eq] at hn
  have hne : (n : ℝ) - lam ≠ 0 := sub_ne_zero.mpr hn
  have hπ : π ≠ 0 := pi_ne_zero
  have ha' : a₀ ≠ 0 := ha.ne'
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg ha.le (sinc2_nonneg _)), ← sub_eq_add_neg,
    Real.rpow_two, sq_abs]
  calc a₀ * sinc2 (a₀ * (n - lam)) ≤ a₀ * (1 / (π * (a₀ * (n - lam))) ^ 2) :=
        mul_le_mul_of_nonneg_left (sinc2_le_inv _ (mul_ne_zero ha' hne)) ha.le
    _ = _ := by field_simp; try ring

theorem tentC_tsum {a₀ : ℝ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (lam y : ℝ) :
    ∑' n : ℤ, tentC a₀ lam (y + n) = tentC a₀ lam (y - round y) := by
  rw [tsum_eq_single (-round y)]
  · rw [Int.cast_neg, ← sub_eq_add_neg]
  · intro n hn
    apply tentC_out ha
    have hk : n + round y ≠ 0 := fun h => hn (by omega)
    have hk1 : (1 : ℝ) ≤ |((n + round y : ℤ) : ℝ)| := by
      have := Int.one_le_abs hk
      rw [← Int.cast_abs]; exact_mod_cast this
    have hr := abs_sub_round y
    have hsplit : y + n = (y - round y) + ((n + round y : ℤ) : ℝ) := by push_cast; ring
    have h2 : |((n + round y : ℤ) : ℝ)| ≤
        |(y - round y) + ((n + round y : ℤ) : ℝ)| + |y - round y| := by
      calc |((n + round y : ℤ) : ℝ)|
          = |((y - round y) + ((n + round y : ℤ) : ℝ)) + (-(y - round y))| := by congr 1; ring
        _ ≤ _ := by rw [← abs_neg (y - round y)]; exact abs_add_le _ _
    rw [hsplit]
    linarith

theorem tentC_round (a₀ lam y : ℝ) :
    tentC a₀ lam (y - round y) = (cutL a₀ y : ℂ) * ee (lam * (y - round y)) := rfl

theorem fourier_ee (n : ℤ) (y : ℝ) : fourier n (y : UnitAddCircle) = ee (n * y) := by
  rw [fourier_coe_apply]
  unfold ee
  congr 1
  push_cast
  ring

/-- **Lemma F (i)** (XII15 §6): the Fourier series of `cutL a₀ · e(λ·)` on ℝ/ℤ, with coefficients
`a₀ sinc²(a₀(j − λ))` that do not depend on `y` -/
theorem lemmaF_i {a₀ : ℝ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (lam y : ℝ) :
    HasSum (fun j : ℤ => ((a₀ * sinc2 (a₀ * (j - lam)) : ℝ) : ℂ) * ee (j * y))
      ((cutL a₀ y : ℂ) * ee (lam * (y - round y))) := by
  have hS : Summable fun n : ℤ => 𝓕 (tentC a₀ lam) n :=
    (Complex.summable_ofReal.mpr (coef_summable ha lam)).congr (fun n => (tentC_ft ha lam n).symm)
  have hP := Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable (tentC_cont a₀ lam)
    (b := 2) (by norm_num) (tentC_bigO ha lam) hS y
  have hsum : Summable (fun j : ℤ => ((a₀ * sinc2 (a₀ * (j - lam)) : ℝ) : ℂ) * ee (j * y)) := by
    refine Summable.of_norm_bounded_eventually (coef_summable ha lam) (Filter.Eventually.of_forall ?_)
    intro n
    rw [norm_mul, norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (mul_nonneg ha.le (sinc2_nonneg _))]
  have hval : ∑' j : ℤ, ((a₀ * sinc2 (a₀ * (j - lam)) : ℝ) : ℂ) * ee (j * y) =
      (cutL a₀ y : ℂ) * ee (lam * (y - round y)) := by
    rw [← tentC_round, ← tentC_tsum ha ha2, hP]
    apply tsum_congr
    intro n
    rw [tentC_ft ha lam n, fourier_ee]
  rw [← hval]
  exact hsum.hasSum

/-- Lemma F (i) in the form builder E consumes (`NOTES-E.md`, "FOR BUILDER B"), general `a₀` -/
theorem lemmaF_i_ex (a₀ : ℝ) (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (lam : ℝ) :
    ∃ cf : ℤ → ℝ, (∀ j, 0 ≤ cf j) ∧ HasSum cf 1 ∧ ∀ y : ℝ,
      HasSum (fun j : ℤ => ((cf j : ℝ) : ℂ) * ee ((j : ℝ) * y))
        ((cutL a₀ y : ℂ) * ee (lam * (y - round y))) := by
  refine ⟨fun j => a₀ * sinc2 (a₀ * (j - lam)), fun j => mul_nonneg ha.le (sinc2_nonneg _), ?_,
    lemmaF_i ha ha2 lam⟩
  have h0 := lemmaF_i ha ha2 lam 0
  have e1 : ∀ x : ℝ, ee (x * 0) = 1 := fun x => by unfold ee; simp
  have e2 : (cutL a₀ 0 : ℂ) * ee (lam * (0 - round (0 : ℝ))) = ((1 : ℝ) : ℂ) := by
    simp [cutL, distInt, ee]
  simp only [e1, mul_one] at h0
  rw [e2] at h0
  exact Complex.hasSum_ofReal.mp h0

/-- the instance at `a₀ = 26/1000`, verbatim as `hFi` in `NOTES-E.md` -/
theorem hFi_026 : ∀ lam : ℝ, ∃ cf : ℤ → ℝ, (∀ j, 0 ≤ cf j) ∧ HasSum cf 1 ∧ ∀ y : ℝ,
    HasSum (fun j : ℤ => ((cf j : ℝ) : ℂ) * WeylTop.ee ((j : ℝ) * y))
      (((max 0 (1 - WeylTop.distInt y / (26 / 1000)) : ℝ) : ℂ) * WeylTop.ee (lam * (y - round y))) :=
  fun lam => lemmaF_i_ex (26 / 1000) (by norm_num) (by norm_num) lam

end F12S.R8.S
