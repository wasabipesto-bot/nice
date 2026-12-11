import DigitSumCore.Uniform
import DigitSumCore.Phi
import DigitSumCore.Smooth

/-!
# The model and the inversion (BLUEPRINT §3.10; PROOF Lemmas 7.2, 7.3, D1)

`DigitSumCore.Smooth` is imported for `xJ` (an addition to the import list of BLUEPRINT §1.2,
see `NOTES.md`).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `χ(θ) = E_{n∈I} e(θ s_P(n))` -/
noncomputable def chi (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) (θ : ℝ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M, ee (θ * sP b w P m₁ t)

/-- `F̂_θ(h)` -/
noncomputable def Fhat (b w : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)

/-- `F̂_{θ,J}(h)`: the model transform (edge exact, middle centred at `x_J`) -/
noncomputable def FhatJ (b w D : ℕ) (θ : ℝ) (J h : ℕ) : ℂ :=
  (∏ i ∈ range D ∪ Ico (w - D) w, phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)) *
    ∏ i ∈ Ico D (w - D),
      (phi b ((xJ b J : ℝ) - θ) * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))

/-- `χ_J(θ)` -/
noncomputable def chiJ (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) (θ : ℝ) (J : ℕ) : ℂ :=
  (phi b ((xJ b J : ℝ) - θ)) ^ (w - 2 * D) * ((M : ℂ)⁻¹ * ∑ t ∈ range M,
    ee ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t) * ee ((J : ℝ) * pval P m₁ t / ((b : ℝ) - 1)))

/-- the model's coefficient `q(v)` (D1) -/
noncomputable def qmod (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M v : ℕ) : ℝ :=
  ((b : ℝ) - 1) * avg M (fun t => if ((b : ℤ) - 1) ∣ ((sP b w P m₁ t : ℤ) - v)
    then U b (w - 2 * D) ((v : ℤ) - sEdge b w D P m₁ t) else 0)

/-! ## Helpers -/

theorem pval_cast {b w M : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) {t : ℕ} (ht : t < M) :
    ((pval P m₁ t : ℕ) : ℤ) = P.eval (m₁ + t) :=
  Int.toNat_of_nonneg (hR t ht).1

theorem pval_lt {b w M : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) {t : ℕ} (ht : t < M) :
    pval P m₁ t < b ^ w := by
  have h2 : ((pval P m₁ t : ℕ) : ℤ) < ((b ^ w : ℕ) : ℤ) := by
    rw [pval_cast hR ht]; push_cast; exact (hR t ht).2
  exact_mod_cast h2

theorem ee_dsum (b w N : ℕ) (θ : ℝ) :
    ee (θ * (dsum b w N : ℝ)) = ∏ i ∈ range w, ee (θ * (digit b i N : ℝ)) := by
  rw [← ee_sum]
  congr 1
  unfold dsum
  push_cast
  rw [mul_sum]

/-- the local transform of `a ↦ e(c a)` -/
theorem local_transform (b : ℕ) (c x : ℝ) :
    (b : ℂ)⁻¹ * ∑ a ∈ range b, ee (c * (a : ℝ)) * ee (-(a : ℝ) * x) = phi b (x - c) := by
  unfold phi
  congr 1
  refine sum_congr rfl fun a _ => ?_
  rw [← ee_add]
  congr 1
  ring

/-- the digit weights of the model `χ_J` (edge: `e(θa)`; middle: `μ_J e(x_J a)`) -/
noncomputable def fJ (b w D : ℕ) (θ : ℝ) (J i a : ℕ) : ℂ :=
  if i ∈ Ico D (w - D) then phi b ((xJ b J : ℝ) - θ) * ee ((xJ b J : ℝ) * a) else ee (θ * a)

theorem mid_filter {w D : ℕ} (hw : 2 * D ≤ w) :
    (range w).filter (fun i => i ∈ Ico D (w - D)) = Ico D (w - D) := by
  ext i; simp only [mem_filter, mem_range, mem_Ico]; omega

theorem edge_filter {w D : ℕ} (hw : 2 * D ≤ w) :
    (range w).filter (fun i => ¬ i ∈ Ico D (w - D)) = range D ∪ Ico (w - D) w := by
  ext i; simp only [mem_filter, mem_range, mem_Ico, mem_union]; omega

theorem edge_disj {w D : ℕ} (hw : 2 * D ≤ w) : Disjoint (range D) (Ico (w - D) w) :=
  disjoint_left.2 fun i h1 h2 => by simp only [mem_range, mem_Ico] at h1 h2; omega

theorem fJ_transform (b w D : ℕ) (θ : ℝ) (J i : ℕ) (x : ℝ) :
    (b : ℂ)⁻¹ * ∑ a ∈ range b, fJ b w D θ J i a * ee (-(a : ℝ) * x)
      = if i ∈ Ico D (w - D) then phi b ((xJ b J : ℝ) - θ) * phi b (x - (xJ b J : ℝ))
        else phi b (x - θ) := by
  unfold fJ
  split_ifs
  · rw [← local_transform b (xJ b J : ℝ) x, mul_sum, mul_sum, mul_sum]
    exact sum_congr rfl fun a _ => by ring
  · exact local_transform b θ x

theorem fJ_prod {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (J N : ℕ) :
    ∏ i ∈ range w, fJ b w D θ J i (digit b i N)
      = phi b ((xJ b J : ℝ) - θ) ^ (w - 2 * D) *
        (ee ((xJ b J : ℝ) * ((∑ i ∈ Ico D (w - D), digit b i N : ℕ) : ℝ))
          * ee (θ * ((∑ i ∈ range D ∪ Ico (w - D) w, digit b i N : ℕ) : ℝ))) := by
  unfold fJ
  rw [prod_ite, mid_filter hw, edge_filter hw, prod_mul_distrib, prod_const, Nat.card_Ico,
    show w - D - D = w - 2 * D by omega, mul_assoc]
  congr 2
  · push_cast; rw [mul_sum, ee_sum]
  · push_cast; rw [mul_sum, ee_sum]

theorem FhatJ_eq {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (J h : ℕ) :
    ∏ i ∈ range w, (b : ℂ)⁻¹ * ∑ a ∈ range b,
        fJ b w D θ J i a * ee (-(a : ℝ) * ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
      = FhatJ b w D θ J h := by
  simp_rw [fJ_transform]
  rw [prod_ite, mid_filter hw, edge_filter hw, mul_comm]
  rfl

/-- the phase identity of Lemma 7.2: `e(x_J·Σ^mid) e(θ·Σ^edge) = e((θ − x_J)Σ^edge) e(J·P/(b − 1))` -/
theorem phase {b w D M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) {t : ℕ} (ht : t < M)
    (θ : ℝ) (J : ℕ) :
    ee ((xJ b J : ℝ) * ((∑ i ∈ Ico D (w - D), digit b i (pval P m₁ t) : ℕ) : ℝ))
        * ee (θ * ((∑ i ∈ range D ∪ Ico (w - D) w, digit b i (pval P m₁ t) : ℕ) : ℝ))
      = ee ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t)
        * ee ((J : ℝ) * pval P m₁ t / ((b : ℝ) - 1)) := by
  have hu : (∑ i ∈ range D ∪ Ico (w - D) w, digit b i (pval P m₁ t)) = sEdge b w D P m₁ t := by
    unfold sEdge; rw [sum_union (edge_disj hw)]
  have hm : (∑ i ∈ Ico D (w - D), digit b i (pval P m₁ t)) = sMid b w D P m₁ t := rfl
  rw [hu, hm]
  obtain ⟨k, hk⟩ := (dsum_modEq (b := b) (w := w) (by omega) (pval_lt hR ht)).dvd
  have h2 : dsum b w (pval P m₁ t) = sEdge b w D P m₁ t + sMid b w D P m₁ t := sP_eq P m₁ t hw
  rw [h2] at hk
  have hk' : (pval P m₁ t : ℝ)
      = (sEdge b w D P m₁ t : ℝ) + (sMid b w D P m₁ t : ℝ) + ((b : ℝ) - 1) * k := by
    have := congrArg (fun z : ℤ => (z : ℝ)) hk
    push_cast at this
    linarith
  have hb1 : (b : ℝ) - 1 ≠ 0 := by
    have : (3 : ℝ) ≤ b := by exact_mod_cast hb
    linarith
  have harg : (xJ b J : ℝ) * (sMid b w D P m₁ t : ℝ) + θ * (sEdge b w D P m₁ t : ℝ)
      = ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t + (J : ℝ) * pval P m₁ t / ((b : ℝ) - 1))
        + (((-(J : ℤ) * k) : ℤ) : ℝ) := by
    unfold xJ
    push_cast
    rw [hk']
    field_simp
    ring
  rw [← ee_add, ← ee_add, harg, ee_add _ (((-(J : ℤ) * k) : ℤ) : ℝ), ee_intCast, mul_one]

/-- (7.2) -/
theorem chi_expansion {b w M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hb : 2 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (θ : ℝ) :
    chi b w P m₁ M θ = ∑ h ∈ range (b ^ w), Fhat b w θ h * Zc b w P m₁ M h := by
  have key : ∀ t ∈ range M, ee (θ * (sP b w P m₁ t : ℝ))
      = ∑ h ∈ range (b ^ w), Fhat b w θ h * ee ((h : ℝ) * (pval P m₁ t : ℝ) / (b : ℝ) ^ w) := by
    intro t ht
    have hinv := digitProd_inversion hb (pval_lt hR (mem_range.1 ht))
      (fun (_ : ℕ) (a : ℕ) => ee (θ * (a : ℝ)))
    rw [show sP b w P m₁ t = dsum b w (pval P m₁ t) from rfl, ee_dsum, hinv]
    refine sum_congr rfl fun h _ => ?_
    congr 1
    unfold Fhat
    exact prod_congr rfl fun i _ => local_transform b θ _
  unfold chi
  rw [sum_congr rfl key, sum_comm, mul_sum]
  refine sum_congr rfl fun h _ => ?_
  unfold Zc
  rw [mul_sum, mul_sum, mul_sum]
  exact sum_congr rfl fun t _ => by ring

/-- (7.2) for the model -/
theorem chiJ_expansion {b w D M J : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hJ : J < b - 1) (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w)
    (θ : ℝ) :
    chiJ b w D P m₁ M θ J = ∑ h ∈ range (b ^ w), FhatJ b w D θ J h * Zc b w P m₁ M h := by
  have key : ∀ t ∈ range M, phi b ((xJ b J : ℝ) - θ) ^ (w - 2 * D) *
      (ee ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t) * ee ((J : ℝ) * pval P m₁ t / ((b : ℝ) - 1)))
      = ∑ h ∈ range (b ^ w), FhatJ b w D θ J h * ee ((h : ℝ) * (pval P m₁ t : ℝ) / (b : ℝ) ^ w) := by
    intro t ht
    have hinv := digitProd_inversion (by omega) (pval_lt hR (mem_range.1 ht)) (fJ b w D θ J)
    rw [fJ_prod hw, phase hw hb hR (mem_range.1 ht)] at hinv
    rw [hinv]
    refine sum_congr rfl fun h _ => ?_
    rw [FhatJ_eq hw]
  unfold chiJ
  rw [mul_left_comm, mul_sum, sum_congr rfl key, sum_comm, mul_sum]
  refine sum_congr rfl fun h _ => ?_
  unfold Zc
  rw [mul_sum, mul_sum, mul_sum]
  exact sum_congr rfl fun t _ => by ring

/-- D1 (i) -/
theorem chi_coeff {b w M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hb : 0 < b) (θ : ℝ) :
    chi b w P m₁ M θ = ∑ v ∈ range (w * (b - 1) + 1),
      (prob M (fun t => sP b w P m₁ t = v) : ℂ) * ee (θ * v) := by
  have hmaps : ∀ t ∈ range M, sP b w P m₁ t ∈ range (w * (b - 1) + 1) := fun t _ =>
    mem_range.2 (Nat.lt_succ_of_le (dsum_le w _ hb))
  have hf := sum_fiberwise_of_maps_to' hmaps (fun v : ℕ => ee (θ * (v : ℝ)))
  unfold chi prob
  rw [← hf, mul_sum]
  refine sum_congr rfl fun v _ => ?_
  rw [sum_const, nsmul_eq_mul]
  push_cast
  ring

/-- the support shift used in D1 (ii) -/
theorem sum_U_shift {b N n₁ : ℕ} (e : ℕ) (he : (e : ℤ) + N * ((b : ℤ) - 1) < n₁)
    (G : ℤ → ℂ) :
    ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)), (U b N y : ℂ) * G (e + y)
      = ∑ v ∈ range n₁, (U b N ((v : ℤ) - e) : ℂ) * G v := by
  have hinj : Set.InjOn (fun v : ℕ => (v : ℤ) - e) (range n₁) := by
    intro a _ c _ h
    simp only at h
    omega
  have hsub : Icc 0 (N * ((b : ℤ) - 1)) ⊆ (range n₁).image (fun v : ℕ => (v : ℤ) - e) := by
    intro y hy
    rw [mem_Icc] at hy
    rw [mem_image]
    refine ⟨(y + e).toNat, ?_, ?_⟩
    · rw [mem_range]; omega
    · omega
  have hzero : ∀ y ∈ (range n₁).image (fun v : ℕ => (v : ℤ) - e),
      y ∉ Icc 0 (N * ((b : ℤ) - 1)) → (U b N y : ℂ) * G (e + y) = 0 := by
    intro y _ hy
    have : U b N y = 0 := by
      by_contra h
      exact hy (mem_Icc.2 (U_support h))
    rw [this]
    simp
  rw [sum_subset hsub hzero, sum_image hinj]
  refine sum_congr rfl fun v _ => ?_
  rw [show (e : ℤ) + ((v : ℤ) - e) = v by ring]

/-- D1 (ii) for one `t` -/
theorem chiMod_term {b w D M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) {t : ℕ} (ht : t < M)
    (θ : ℝ) :
    ∑ J ∈ range (b - 1), phi b ((xJ b J : ℝ) - θ) ^ (w - 2 * D) *
      (ee ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t) * ee ((J : ℝ) * pval P m₁ t / ((b : ℝ) - 1)))
    = ∑ v ∈ range (w * (b - 1) + 1), ((b : ℂ) - 1) *
      ((if ((b : ℤ) - 1) ∣ ((sP b w P m₁ t : ℤ) - v)
        then U b (w - 2 * D) ((v : ℤ) - sEdge b w D P m₁ t) else 0 : ℝ) : ℂ) * ee (θ * v) := by
  have hb0 : 0 < b := by omega
  have h1b : 1 ≤ b := by omega
  have hbR : (b : ℝ) - 1 ≠ 0 := by
    have : (3 : ℝ) ≤ b := by exact_mod_cast hb
    linarith
  have he : (sEdge b w D P m₁ t : ℤ) + ((w - 2 * D : ℕ) : ℤ) * ((b : ℤ) - 1)
      < ((w * (b - 1) + 1 : ℕ) : ℤ) := by
    have h1 : sEdge b w D P m₁ t ≤ 2 * D * (b - 1) := sEdge_le w D P m₁ t hb0
    have h2 : (sEdge b w D P m₁ t : ℤ) ≤ 2 * D * ((b : ℤ) - 1) := by
      have := (Nat.cast_le (α := ℤ)).2 h1
      push_cast [Nat.cast_sub h1b] at this
      linarith
    push_cast [Nat.cast_sub h1b, Nat.cast_sub hw]
    linarith
  set e := sEdge b w D P m₁ t with he_def
  set p := pval P m₁ t with hp_def
  set N' := w - 2 * D with hN'
  have step1 : ∀ J ∈ range (b - 1), phi b ((xJ b J : ℝ) - θ) ^ N' *
      (ee ((θ - (xJ b J : ℝ)) * e) * ee ((J : ℝ) * p / ((b : ℝ) - 1)))
      = ∑ y ∈ Icc 0 (N' * ((b : ℤ) - 1)), ((U b N' y : ℂ) * ee (θ * (((e : ℤ) + y : ℤ) : ℝ)))
          * ee ((J : ℝ) * (((p : ℤ) - ((e : ℤ) + y) : ℤ) : ℝ) / ((b : ℝ) - 1)) := by
    intro J _
    rw [show (xJ b J : ℝ) - θ = -(θ - (xJ b J : ℝ)) by ring, U_char hb0, sum_mul]
    refine sum_congr rfl fun y _ => ?_
    simp only [mul_assoc]
    congr 1
    simp only [← ee_add]
    congr 1
    unfold xJ
    push_cast
    field_simp
    ring
  have hcR : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub h1b, Nat.cast_one]
  have hcC : ((b - 1 : ℕ) : ℂ) = (b : ℂ) - 1 := by rw [Nat.cast_sub h1b, Nat.cast_one]
  have hcZ : ((b - 1 : ℕ) : ℤ) = (b : ℤ) - 1 := by omega
  have orth : ∀ z : ℤ, ∑ J ∈ range (b - 1), ee ((J : ℝ) * (z : ℝ) / ((b : ℝ) - 1))
      = if ((b : ℤ) - 1) ∣ z then (b : ℂ) - 1 else 0 := by
    intro z
    have := sum_ee_div (b - 1) (by omega) z
    rw [hcR, hcZ, hcC] at this
    exact this
  have hmod : ((b : ℤ) - 1) ∣ (p : ℤ) - (sP b w P m₁ t : ℤ) :=
    (dsum_modEq (b := b) (w := w) (by omega) (pval_lt hR ht)).dvd
  have hdv : ∀ y : ℤ, (((b : ℤ) - 1) ∣ (p : ℤ) - ((e : ℤ) + y))
      ↔ (((b : ℤ) - 1) ∣ (sP b w P m₁ t : ℤ) - ((e : ℤ) + y)) := by
    intro y
    rw [show (p : ℤ) - ((e : ℤ) + y) = ((p : ℤ) - sP b w P m₁ t) + (sP b w P m₁ t - (e + y)) by
      ring]
    exact dvd_add_right hmod
  rw [sum_congr rfl step1, sum_comm]
  simp_rw [← mul_sum, orth, hdv]
  set G : ℤ → ℂ := fun v => ee (θ * (v : ℝ)) *
    (if ((b : ℤ) - 1) ∣ (sP b w P m₁ t : ℤ) - v then (b : ℂ) - 1 else 0) with hG
  trans ∑ y ∈ Icc 0 (N' * ((b : ℤ) - 1)), (U b N' y : ℂ) * G ((e : ℤ) + y)
  · refine sum_congr rfl fun y _ => ?_
    rw [hG, mul_assoc]
  rw [sum_U_shift e he G]
  refine sum_congr rfl fun v _ => ?_
  rw [hG]
  simp only [Int.cast_natCast]
  split_ifs <;> push_cast <;> ring

/-- D1 (ii) -/
theorem chiMod_coeff {b w D M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (θ : ℝ) :
    ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J
      = ∑ v ∈ range (w * (b - 1) + 1), (qmod b w D P m₁ M v : ℂ) * ee (θ * v) := by
  have hL : ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J
      = (M : ℂ)⁻¹ * ∑ t ∈ range M, ∑ J ∈ range (b - 1), phi b ((xJ b J : ℝ) - θ) ^ (w - 2 * D) *
        (ee ((θ - (xJ b J : ℝ)) * sEdge b w D P m₁ t)
          * ee ((J : ℝ) * pval P m₁ t / ((b : ℝ) - 1))) := by
    unfold chiJ
    simp_rw [mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun t _ => sum_congr rfl fun J _ => by ring
  rw [hL, sum_congr rfl (fun t ht => chiMod_term hw hb hR (mem_range.1 ht) θ), sum_comm, mul_sum]
  refine sum_congr rfl fun v _ => ?_
  unfold qmod avg
  simp only [Complex.ofReal_mul, Complex.ofReal_inv, Complex.ofReal_sum, Complex.ofReal_sub,
    Complex.ofReal_natCast, Complex.ofReal_one, mul_sum, sum_mul, div_eq_inv_mul]
  exact sum_congr rfl fun t _ => by ring

/-- D1 (iii): the inversion, (7.1) -/
theorem inversion {b w D M : ℕ} {P : ℤ[X]} {m₁ : ℤ} (hw : 2 * D ≤ w) (hb : 3 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (E : ℝ)
    (hE : ∀ θ : ℝ, ‖chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J‖ ≤ E)
    (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0)| ≤ E := by
  have hb0 : 0 < b := by omega
  have h1b : 1 ≤ b := by omega
  have hE0 : 0 ≤ E := le_trans (norm_nonneg _) (hE 0)
  by_cases hs : 0 ≤ s ∧ s < ((w * (b - 1) + 1 : ℕ) : ℤ)
  · obtain ⟨s', rfl⟩ : ∃ s' : ℕ, s = s' := ⟨s.toNat, (Int.toNat_of_nonneg hs.1).symm⟩
    have hcs := coeff_extract (w * (b - 1) + 1)
      (fun v => ((prob M (fun t => sP b w P m₁ t = v) - qmod b w D P m₁ M v : ℝ) : ℂ)) E
      (by omega) ?_ s' (by exact_mod_cast hs.2)
    · simp only [Complex.norm_real, Real.norm_eq_abs] at hcs
      have e1 : prob M (fun t => (sP b w P m₁ t : ℤ) = (s' : ℤ))
          = prob M (fun t => sP b w P m₁ t = s') := by
        unfold prob; simp only [Nat.cast_inj]
      have e2 : ((b : ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ (s' : ℤ) [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) ((s' : ℤ) - sEdge b w D P m₁ t) else 0) = qmod b w D P m₁ M s' := by
        unfold qmod avg
        congr 2
        refine sum_congr rfl fun t ht => ?_
        have ht' := mem_range.1 ht
        have hm : (sP b w P m₁ t : ℤ) ≡ (pval P m₁ t : ℤ) [ZMOD ((b : ℤ) - 1)] :=
          dsum_modEq (by omega) (pval_lt hR ht')
        have hiff : P.eval (m₁ + t) ≡ (s' : ℤ) [ZMOD ((b : ℤ) - 1)]
            ↔ ((b : ℤ) - 1) ∣ (sP b w P m₁ t : ℤ) - (s' : ℤ) := by
          rw [← pval_cast hR ht', ← Int.modEq_iff_dvd]
          constructor
          · intro h; exact h.symm.trans hm.symm
          · intro h; exact (h.trans hm).symm
        exact if_congr hiff rfl rfl
      rw [e1, e2]
      exact hcs
    · intro k hk
      have h1 := chi_coeff (b := b) (w := w) (M := M) (P := P) (m₁ := m₁) hb0
        ((k : ℝ) / ((w * (b - 1) + 1 : ℕ) : ℝ))
      have h2 := chiMod_coeff (M := M) (P := P) (m₁ := m₁) hw hb hR
        ((k : ℝ) / ((w * (b - 1) + 1 : ℕ) : ℝ))
      have harg : ∀ v : ℕ, (k : ℝ) / ((w * (b - 1) + 1 : ℕ) : ℝ) * (v : ℝ)
          = (k : ℝ) * (v : ℝ) / ((w * (b - 1) + 1 : ℕ) : ℝ) := fun v => by ring
      simp only [harg] at h1 h2
      have : ∑ v ∈ range (w * (b - 1) + 1),
          ((prob M (fun t => sP b w P m₁ t = v) - qmod b w D P m₁ M v : ℝ) : ℂ)
            * ee ((k : ℝ) * v / ((w * (b - 1) + 1 : ℕ) : ℝ))
          = chi b w P m₁ M ((k : ℝ) / ((w * (b - 1) + 1 : ℕ) : ℝ))
            - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M ((k : ℝ) / ((w * (b - 1) + 1 : ℕ) : ℝ)) J := by
        rw [h1, h2, ← sum_sub_distrib]
        refine sum_congr rfl fun v _ => ?_
        rw [Complex.ofReal_sub, sub_mul]
      rw [this]
      exact hE _
  · have hs' : s < 0 ∨ (w : ℤ) * ((b : ℤ) - 1) + 1 ≤ s := by
      have : ((w * (b - 1) + 1 : ℕ) : ℤ) = (w : ℤ) * ((b : ℤ) - 1) + 1 := by
        push_cast [Nat.cast_sub h1b]; ring
      rw [this] at hs
      rcases not_and_or.1 hs with h | h
      · exact Or.inl (not_le.1 h)
      · exact Or.inr (not_lt.1 h)
    have h1 : prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 := by
      unfold prob
      rw [filter_false_of_mem]
      · simp
      intro t _ heq
      have hle : sP b w P m₁ t ≤ w * (b - 1) := dsum_le w _ hb0
      have hle' : (sP b w P m₁ t : ℤ) ≤ (w : ℤ) * ((b : ℤ) - 1) := by
        have := (Nat.cast_le (α := ℤ)).2 hle
        push_cast [Nat.cast_sub h1b] at this
        linarith
      rcases hs' with h | h
      · have : (0 : ℤ) ≤ sP b w P m₁ t := by positivity
        linarith
      · linarith
    have h2 : avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]
          then U b (w - 2 * D) (s - sEdge b w D P m₁ t) else 0) = 0 := by
      unfold avg
      rw [sum_eq_zero, zero_div]
      intro t _
      split_ifs
      · by_contra hne
        have hsup := U_support hne
        have hle : sEdge b w D P m₁ t ≤ 2 * D * (b - 1) := sEdge_le w D P m₁ t hb0
        have hle' : (sEdge b w D P m₁ t : ℤ) ≤ 2 * D * ((b : ℤ) - 1) := by
          have := (Nat.cast_le (α := ℤ)).2 hle
          push_cast [Nat.cast_sub h1b] at this
          linarith
        have hN : ((w - 2 * D : ℕ) : ℤ) = (w : ℤ) - 2 * D := by omega
        rw [hN] at hsup
        have he0 : (0 : ℤ) ≤ sEdge b w D P m₁ t := by positivity
        rcases hs' with h | h
        · linarith [hsup.1]
        · nlinarith [hsup.2]
      · rfl
    rw [h1, h2]
    simpa using hE0

end DigitSum
