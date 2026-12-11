import Conj10.Transfer
import DigitSumCore.Arc
import DigitSumCore.Smooth

/-!
# `Conj10.Compare`: Proposition 7.3 in raw form (BLUEPRINT-10 §6.7; PROOF §5–§7; D5, D6)

Milestone T5. Proved: `compare10`, `chi_compare` (S0, from the scratch package's `Compose.lean`).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the hypotheses of the comparison -/
structure Hyp10 (b w₂ w₃ D a e c f K₁ K₂ T₀ : ℕ) (G : ℝ) (T : ℕ → ℕ) (Esmall : ℝ) : Prop where
  hb : 20 ≤ b
  heven : 2 ∣ b
  hw2 : 2 * D ≤ w₂
  hw3 : 2 * D ≤ w₃
  hG : 2 * (Real.log b + 4) ≤ G
  hT0 : 1 ≤ T₀
  hQ : QT b a e 1 T₀ ≤ b ^ K₁
  hV : VT b (c + 2) f 2 T₀ ≤ b ^ K₂
  hD : K₂ + 2 ≤ D
  hLam : StabIndex b K₁ D
  hp : pT b a e 1 T₀ ≤ D
  hs : sT b (c + 2) f 2 T₀ ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    8 * G ^ (2 * (pT b a e 1 (T (j + 1)) + sT b (c + 2) f 2 (T (j + 1)))) / (T j : ℝ) ≤ Esmall

/-- the bound for one power at a large frequency: dyadic and non-dyadic case together -/
noncomputable def eta10 (b w D K₁ K₂ : ℕ) : ℝ :=
  Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
    + 2 * (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2))

/-- the error of the comparison on the large frequencies -/
noncomputable def Ebig10 (b w₂ w₃ D a e c f K₁ K₂ T₀ : ℕ) (G : ℝ) : ℝ :=
  4 * G ^ (2 * (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀)) *
    (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂)

/-- copy of the core's private `shell_point` -/
theorem shell_point' (T : ℕ → ℕ) (hpos : ∀ j, 0 < T j) (z : ℝ) (hz : z < 1 / (T 0 : ℝ)) :
    ∀ J, 1 / (T J : ℝ) ≤ z →
      z ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0) := by
  have hnn : ∀ J, 0 ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0) :=
    fun J => Finset.sum_nonneg fun j _ => by split_ifs <;> positivity
  intro J
  induction J with
  | zero => intro h; linarith
  | succ J ih =>
    intro hJ
    rw [Finset.sum_range_succ]
    by_cases h : 1 / (T J : ℝ) ≤ z
    · have h1 := ih h
      have h2 : (0 : ℝ) ≤ 1 / (T J : ℝ) := by positivity
      simp only [hJ, ↓reduceIte]
      linarith
    · have h' := not_le.1 h
      simp only [hJ, ↓reduceIte]
      linarith [hnn J]

/-- D6: the small frequencies, abstractly -/
theorem shells_abs {ι : Type*} (S : Finset ι) (Δ z : ι → ℝ) (hΔ : ∀ h, 0 ≤ Δ h)
    (T : ℕ → ℕ) (hT : StrictMono T) (hT0 : 1 ≤ T 0) (Lv : ℕ → ℝ)
    (hlev : ∀ j, ∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h ≤ Lv j)
    (E : ℝ) (hE : ∀ J, ∑ j ∈ range J, Lv j / (T j : ℝ) ≤ E) :
    ∑ h ∈ S.filter (fun h => z h < 1 / (T 0 : ℝ)), Δ h * z h ≤ E := by
  classical
  have hTpos : ∀ j, 0 < T j := fun j => lt_of_lt_of_le hT0 (hT.monotone (Nat.zero_le j))
  have hTge : ∀ j, j ≤ T j := fun j => hT.id_le j
  set S' := S.filter (fun h => z h < 1 / (T 0 : ℝ)) with hS'
  set J := S'.sup (fun h => ⌈1 / z h⌉₊) with hJ
  have hpt : ∀ h ∈ S', z h ≤ ∑ j ∈ range J,
      (if 1 / (T (j + 1) : ℝ) ≤ z h then 1 / (T j : ℝ) else 0) := by
    intro h hh
    by_cases h0 : z h ≤ 0
    · exact h0.trans (Finset.sum_nonneg fun j _ => by split_ifs <;> positivity)
    · have hzpos : 0 < z h := lt_of_not_ge h0
      have hJh : ⌈1 / z h⌉₊ ≤ J := Finset.le_sup (f := fun h => ⌈1 / z h⌉₊) hh
      have h1 : 1 / (T J : ℝ) ≤ z h := by
        have h2 : 1 / z h ≤ (T J : ℝ) :=
          (Nat.le_ceil _).trans (by exact_mod_cast hJh.trans (hTge J))
        have hT' : (0 : ℝ) < T J := by exact_mod_cast hTpos J
        rw [div_le_iff₀ hT']; rw [div_le_iff₀ hzpos] at h2; linarith
      exact shell_point' T hTpos _ (Finset.mem_filter.1 hh).2 J h1
  calc ∑ h ∈ S', Δ h * z h
      ≤ ∑ h ∈ S', Δ h * ∑ j ∈ range J,
          (if 1 / (T (j + 1) : ℝ) ≤ z h then 1 / (T j : ℝ) else 0) :=
        Finset.sum_le_sum fun h hh => mul_le_mul_of_nonneg_left (hpt h hh) (hΔ h)
    _ = ∑ j ∈ range J, ∑ h ∈ S', Δ h *
          (if 1 / (T (j + 1) : ℝ) ≤ z h then 1 / (T j : ℝ) else 0) := by
        simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    _ ≤ ∑ j ∈ range J, Lv j / (T j : ℝ) := by
        refine Finset.sum_le_sum fun j _ => ?_
        have hsub : S'.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h)
            ⊆ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h) := by
          intro h hh; simp only [hS', Finset.mem_filter] at hh ⊢; exact ⟨hh.1.1, hh.2⟩
        have hTj : (0 : ℝ) ≤ 1 / (T j : ℝ) := by positivity
        calc ∑ h ∈ S', Δ h * (if 1 / (T (j + 1) : ℝ) ≤ z h then 1 / (T j : ℝ) else 0)
            = ∑ h ∈ S'.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h * (1 / (T j : ℝ)) := by
              rw [Finset.sum_filter (s := S') (fun h => 1 / (T (j + 1) : ℝ) ≤ z h)]
              refine Finset.sum_congr rfl fun h _ => ?_
              split_ifs <;> simp
          _ = (∑ h ∈ S'.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h) * (1 / (T j : ℝ)) := by
              rw [Finset.sum_mul]
          _ ≤ (∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h) * (1 / (T j : ℝ)) :=
              mul_le_mul_of_nonneg_right
                (Finset.sum_le_sum_of_subset_of_nonneg hsub fun h _ _ => hΔ h) hTj
          _ ≤ Lv j * (1 / (T j : ℝ)) := mul_le_mul_of_nonneg_right (hlev j) hTj
          _ = Lv j / (T j : ℝ) := by ring
    _ ≤ E := hE J

/-- copy of the core's private `prod_le_pow_of_blocks` -/
theorem prod_le_pow_of_blocks' (f : ℕ → ℝ) (ρ : ℝ) (D L : ℕ) (hf0 : ∀ i, 0 ≤ f i)
    (hf1 : ∀ i, f i ≤ 1) (nb : ℕ)
    (hgood : ∀ k < nb, ∃ i, D + k * L ≤ i ∧ i < D + k * L + L ∧ f i ≤ ρ) :
    ∏ i ∈ Ico D (D + nb * L), f i ≤ ρ ^ nb := by
  induction nb with
  | zero => simp
  | succ k ih =>
    obtain ⟨i, hi1, hi2, hfi⟩ := hgood k (by omega)
    have hρ : 0 ≤ ρ := (hf0 i).trans hfi
    rw [show D + (k + 1) * L = (D + k * L) + L by ring,
      ← Finset.prod_Ico_consecutive _ (by omega : D ≤ D + k * L)
        (by omega : D + k * L ≤ D + k * L + L), pow_succ]
    have hblock : ∏ j ∈ Ico (D + k * L) (D + k * L + L), f j ≤ ρ := by
      refine le_trans (Finset.prod_le_prod_of_subset_of_le_one₀ (s := {i}) ?_
        (fun j _ => hf0 j) (fun j _ _ => hf1 j)) ?_
      · intro j hj
        rw [Finset.mem_singleton] at hj
        subst hj
        rw [Finset.mem_Ico]; omega
      · simpa using hfi
    exact mul_le_mul (ih fun k' hk' => hgood k' (by omega)) hblock
      (Finset.prod_nonneg fun j _ => hf0 j) (pow_nonneg hρ _)

theorem stabIndex_mono {b K Λ Λ' : ℕ} (h : StabIndex b K Λ) (hΛ : Λ ≤ Λ') :
    StabIndex b K Λ' :=
  fun δ hδ hi => (h δ hδ hi).trans (pow_dvd_pow b hΛ)

/-- `range w` = edge ∪ middle (the core's private `range_split`, restated) -/
theorem range_split' {w D : ℕ} (hw : 2 * D ≤ w) :
    range w = (range D ∪ Ico (w - D) w) ∪ Ico D (w - D) := by
  ext i; simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico]; omega

/-- edge and middle are disjoint (the core's private `disj_split`, restated) -/
theorem disj_split' {w D : ℕ} : Disjoint (range D ∪ Ico (w - D) w) (Ico D (w - D)) := by
  rw [Finset.disjoint_left]; intro i hi hi'
  simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi hi'; omega

theorem norm_Flow_le {b w : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖Flow b w θ h‖ ≤ ∏ j ∈ range w, g10 b (digit b j h) := by
  unfold Flow
  rw [norm_prod, ← Finset.prod_range_reflect (fun j => g10 b (digit b j h)) w]
  refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
  obtain ⟨z, h1, h2⟩ := cell (by omega : 2 ≤ b) (Finset.mem_range.1 hi) h
  exact (norm_philow_le he (by omega) θ _).trans
    (norm_phihalf_le_g he hb (digit_lt _ _ (by omega)) h1 h2)

theorem norm_FlowM_le {b w D : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖FlowM b w D θ h‖ ≤ ∏ j ∈ range w, g10 b (digit b j h) := by
  unfold FlowM
  rw [norm_prod, ← Finset.prod_range_reflect (fun j => g10 b (digit b j h)) w]
  refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
  obtain ⟨z, h1, h2⟩ := cell (by omega : 2 ≤ b) (Finset.mem_range.1 hi) h
  have hg := norm_phihalf_le_g he hb (digit_lt _ _ (by omega)) h1 h2
  split_ifs
  · exact (norm_mu_phi_le he (by omega) θ _).trans hg
  · exact (norm_philow_le he (by omega) θ _).trans hg

theorem Flow_split {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (h : ℕ) :
    Flow b w θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)) := by
  unfold Flow
  rw [range_split' hw, Finset.prod_union disj_split']

theorem FlowM_split {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (h : ℕ) :
    FlowM b w D θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))) := by
  unfold FlowM
  rw [range_split' hw, Finset.prod_union disj_split']
  congr 1
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hi' : i ∉ Ico D (w - D) := by
      simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢; omega
    simp only [hi', ↓reduceIte]
  · exact Finset.prod_congr rfl fun i hi => by simp only [hi, ↓reduceIte]

/-- the edge factor of `Flow` and of `FlowM` is the same; its envelope -/
theorem norm_edge_le {b w D p s : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (hw : 2 * D ≤ w) (hp : p ≤ D)
    (hs : s ≤ D) (θ : ℝ) (h : ℕ) :
    ‖∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ (∏ i ∈ Ico (w - p) w, g10 b (digit b i h)) * ∏ i ∈ range s, g10 b (digit b i h) := by
  have hdisj : Disjoint (range D) (Ico (w - D) w) := by
    rw [Finset.disjoint_left]; intro i hi hi'
    simp only [Finset.mem_range, Finset.mem_Ico] at hi hi'; omega
  rw [norm_prod]
  calc ∏ i ∈ range D ∪ Ico (w - D) w, ‖philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ ∏ i ∈ range D ∪ Ico (w - D) w, g10 b (digit b (w - 1 - i) h) := by
        refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
        have hi' : i < w := by
          rcases Finset.mem_union.1 hi with hi | hi
          · have := Finset.mem_range.1 hi; omega
          · have := Finset.mem_Ico.1 hi; omega
        obtain ⟨z, h1, h2⟩ := cell (by omega : 2 ≤ b) hi' h
        exact (norm_philow_le he (by omega) θ _).trans
          (norm_phihalf_le_g he hb (digit_lt _ _ (by omega)) h1 h2)
    _ = ∏ j ∈ range D ∪ Ico (w - D) w, g10 b (digit b j h) := by
        refine Finset.prod_nbij' (fun i => w - 1 - i) (fun i => w - 1 - i) ?_ ?_ ?_ ?_ ?_
        all_goals intro i hi
        all_goals simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢
        all_goals omega
    _ = (∏ j ∈ Ico (w - D) w, g10 b (digit b j h)) * ∏ j ∈ range D, g10 b (digit b j h) := by
        rw [Finset.prod_union hdisj, mul_comm]
    _ ≤ _ := by
        refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun i _ => g10_nonneg _ _)
          (Finset.prod_nonneg fun i _ => g10_nonneg _ _)
        · refine Finset.prod_le_prod_of_subset_of_le_one₀ ?_ (fun i _ => g10_nonneg _ _)
            (fun i _ _ => g10_le_one _ _)
          intro i hi; simp only [Finset.mem_Ico] at hi ⊢; omega
        · refine Finset.prod_le_prod_of_subset_of_le_one₀ ?_ (fun i _ => g10_nonneg _ _)
            (fun i _ _ => g10_le_one _ _)
          intro i hi; simp only [Finset.mem_range] at hi ⊢; omega

/-- §7.2 for one power -/
theorem mid_bound10 {b w D K₁ K₂ h : ℕ} (hb : 20 ≤ b) (he : 2 ∣ b) (hw : 2 * D ≤ w)
    (hD : K₂ + 2 ≤ D) (hLam : StabIndex b K₁ D) (θ : ℝ) (r : ℚ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) :
    ‖∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
      - ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))‖
      ≤ eta10 b w D K₁ K₂ := by
  have hb2 : 2 ≤ b := by omega
  have hb0 : 0 < b := by omega
  have hbR : (20 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  set α := (h : ℝ) / (b : ℝ) ^ w with hαdef
  have hx0 : xJ b 0 = 0 := by simp [xJ]
  have hpi : 0 ≤ Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by positivity
  have hrho : 0 ≤ 2 * (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := by positivity
  unfold eta10
  by_cases hs : BSmooth b (r - xJ b 0)
  · -- `r` dyadic: per position `‖φ_θ(u) − μ φ(u)‖ ≤ π b |u|`, `u = bⁱ(α − r)`
    have hterm : ∀ i, D ≤ i → i + 1 ≤ w - D →
        ‖philow b θ ((b : ℝ) ^ i * α) - mu θ * phi b ((b : ℝ) ^ i * α)‖
          ≤ Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
      intro i hi1 hi2
      obtain ⟨z, hz⟩ := smooth_stab hb2 hLam hr hs hi1
      rw [hx0, sub_zero] at hz
      have hz' : (b : ℝ) ^ i * (r : ℝ) = (z : ℝ) := by exact_mod_cast hz
      set u := (b : ℝ) ^ i * (α - r) with hu
      have e : (b : ℝ) ^ i * α = u + z := by rw [hu, ← hz']; ring
      rw [e, philow_add_int, phi_add_int]
      have hu_le : |u| ≤ (b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w) := by
        rw [hu, abs_mul, abs_of_pos (by positivity)]
        exact mul_le_mul_of_nonneg_left hα (by positivity)
      have hpw : (b : ℝ) ^ (i + 1) * (b : ℝ) ^ D ≤ (b : ℝ) ^ w := by
        rw [← pow_add]; exact pow_le_pow_right₀ (by linarith) (by omega)
      have hpow : (b : ℝ) * ((b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w))
          ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
        have e : (b : ℝ) * ((b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w))
            = (b : ℝ) ^ K₂ * ((b : ℝ) ^ (i + 1) / (b : ℝ) ^ w) := by rw [pow_succ]; ring
        rw [e, div_eq_mul_one_div ((b : ℝ) ^ K₂)]
        refine mul_le_mul_of_nonneg_left ?_ (by positivity)
        rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]; exact hpw
      have hbu : (b : ℝ) * |u| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ D :=
        (mul_le_mul_of_nonneg_left hu_le hbpos.le).trans hpow
      calc _ ≤ Real.pi * b * |u| := norm_philow_sub_le he hb2 θ u
        _ = Real.pi * ((b : ℝ) * |u|) := by ring
        _ ≤ Real.pi * ((b : ℝ) ^ K₂ / (b : ℝ) ^ D) :=
            mul_le_mul_of_nonneg_left hbu Real.pi_pos.le
        _ = Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by ring
    have hmain : ‖∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * α)
        - ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * α))‖
          ≤ Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
      rw [Finset.prod_Ico_eq_prod_range, Finset.prod_Ico_eq_prod_range,
        show w - D - D = w - 2 * D by omega]
      refine (norm_prod_sub_prod_le (w - 2 * D) (fun k => philow b θ ((b : ℝ) ^ (D + k) * α))
        (fun k => mu θ * phi b ((b : ℝ) ^ (D + k) * α))
        (fun k _ => norm_philow_le_one he hb2 θ _) (fun k _ => norm_mu_phi_le_one hb0 θ _)).trans ?_
      calc _ ≤ ∑ k ∈ range (w - 2 * D), Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D :=
            Finset.sum_le_sum fun k hk =>
              hterm (D + k) (by omega) (by have := Finset.mem_range.1 hk; omega)
        _ = _ := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
    linarith
  · -- `r` not dyadic: one factor `≤ 24/25` in each block of length `K₁ + 2`
    have hgoodpos : ∀ i, i + K₂ + 3 ≤ w →
        1 / ((b : ℝ) + 1) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b 0 : ℚ) : ℝ)) →
        ‖phi (b / 2) ((b : ℝ) ^ i * α)‖ ≤ 24 / 25 := by
      intro i hi hdi
      rw [hx0, sub_zero] at hdi
      apply norm_phihalf_le_rho he hb
      have e : (b : ℝ) ^ i * α = (b : ℝ) ^ i * (r : ℝ) + (b : ℝ) ^ i * (α - r) := by ring
      rw [e]
      have hu : |(b : ℝ) ^ i * (α - r)| ≤ 1 / (b : ℝ) ^ 3 := by
        rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (b : ℝ) ^ i)]
        calc (b : ℝ) ^ i * |α - r| ≤ (b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w) :=
              mul_le_mul_of_nonneg_left hα (by positivity)
          _ ≤ 1 / (b : ℝ) ^ 3 := by
            rw [mul_div_assoc', div_le_div_iff₀ (by positivity) (by positivity), one_mul,
              ← pow_add, ← pow_add]
            exact pow_le_pow_right₀ (by linarith) (by omega)
      have h5 := distInt_ge_sub ((b : ℝ) ^ i * (r : ℝ)) ((b : ℝ) ^ i * (α - r))
      linarith
    have hnbL : (w - 2 * D) / (K₁ + 2) * (K₁ + 2) ≤ w - 2 * D := Nat.div_mul_le_self _ _
    have hblocks : ∀ (f : ℕ → ℝ), (∀ i, 0 ≤ f i) → (∀ i, f i ≤ 1) →
        (∀ i, ‖phi (b / 2) ((b : ℝ) ^ i * α)‖ ≤ 24 / 25 → f i ≤ 24 / 25) →
        ∏ i ∈ Ico D (w - D), f i ≤ (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := by
      intro f hf0 hf1 hfg
      calc ∏ i ∈ Ico D (w - D), f i
          ≤ ∏ i ∈ Ico D (D + (w - 2 * D) / (K₁ + 2) * (K₁ + 2)), f i :=
            Finset.prod_le_prod_of_subset_of_le_one₀
              (by intro i hi; simp only [Finset.mem_Ico] at hi ⊢; omega)
              (fun i _ => hf0 i) (fun i _ _ => hf1 i)
        _ ≤ (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := by
            refine prod_le_pow_of_blocks' f _ D (K₁ + 2) hf0 hf1 _ fun k hk => ?_
            obtain ⟨i, hi1, hi2, hid⟩ := not_smooth_recur hb2 hr hs (D + k * (K₁ + 2))
            have hkL : k * (K₁ + 2) + (K₁ + 2) ≤ (w - 2 * D) / (K₁ + 2) * (K₁ + 2) := by
              have := Nat.mul_le_mul_right (K₁ + 2) hk
              rwa [Nat.succ_mul] at this
            exact ⟨i, hi1, by omega, hfg i (hgoodpos i (by omega) hid)⟩
    have h1 := hblocks (fun i => ‖philow b θ ((b : ℝ) ^ i * α)‖) (fun _ => norm_nonneg _)
      (fun _ => norm_philow_le_one he hb2 θ _)
      (fun i hi => (norm_philow_le he hb2 θ _).trans hi)
    have h2 := hblocks (fun i => ‖mu θ * phi b ((b : ℝ) ^ i * α)‖) (fun _ => norm_nonneg _)
      (fun _ => norm_mu_phi_le_one hb0 θ _)
      (fun i hi => (norm_mu_phi_le he hb2 θ _).trans hi)
    rw [← norm_prod] at h1 h2
    have := norm_sub_le (∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * α))
      (∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * α)))
    linarith

section compare
variable {b w₂ w₃ D a e c f K₁ K₂ T₀ N₁ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}

/-- the two rationals of a large frequency -/
theorem big_rat (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (h : ℕ × ℕ) (hZ : 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.1 : ℝ) / (b : ℝ) ^ w₂ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₂) ∧
      (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.2 : ℝ) / (b : ℝ) ^ w₃ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₃) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hV : ((VT b (c + 2) f 2 T₀ : ℕ) : ℝ) ≤ (b : ℝ) ^ K₂ := by exact_mod_cast H.hV
  obtain ⟨⟨r2, hr2, hα2⟩, ⟨r3, hr3, hα3⟩⟩ := transfer10 hW hb2 S H.hT0 hZ
  exact ⟨⟨r2, hr2.trans H.hQ, hα2.trans (div_le_div_of_nonneg_right hV (by positivity))⟩,
    ⟨r3, hr3.trans H.hQ, hα3.trans (div_le_div_of_nonneg_right hV (by positivity))⟩⟩

theorem level_mass10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) (T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), ‖Delta10 b w₂ w₃ D θ h‖
      ≤ 8 * G ^ (2 * (pT b a e 1 T' + sT b (c + 2) f 2 T')) := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb4 : 4 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have he := H.heven
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hG1 : 1 ≤ G := by have := H.hG; have := Real.log_nonneg hb1; linarith
  have hQ : 1 ≤ QT b a e 1 T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT' _)
  have hp : 2 * QT b a e 1 T' ^ 2 ≤ b ^ pT b a e 1 T' := Nat.le_pow_clog (by omega) _
  have hs : 2 * VT b (c + 2) f 2 T' + 1 ≤ b ^ sT b (c + 2) f 2 T' := Nat.le_pow_clog (by omega) _
  have hX0 : 0 ≤ 2 * G ^ (pT b a e 1 T' + sT b (c + 2) f 2 T') :=
    mul_nonneg zero_le_two (pow_nonneg (by linarith) _)
  have hgG : ∀ _ : ℕ, ∑ a ∈ range b, g10 b a ≤ G := fun _ => (sum_g10_le he hb4).trans H.hG
  have hmass : ∀ w : ℕ, ∑ x ∈ (range (b ^ w)).filter
      (InArc b w (QT b a e 1 T') (VT b (c + 2) f 2 T')), ∏ i ∈ range w, g10 b (digit b i x)
        ≤ 2 * G ^ (pT b a e 1 T' + sT b (c + 2) f 2 T') :=
    fun w => arc_mass_full hb2 hQ hp hs G hG1 (fun _ a => g10 b a) (fun _ a => g10_nonneg _ _)
      (fun _ a => g10_le_one _ _) hgG
  have hΓ0 : ∀ w x : ℕ, 0 ≤ ∏ i ∈ range w, g10 b (digit b i x) :=
    fun w x => Finset.prod_nonneg fun i _ => g10_nonneg _ _
  have hDel : ∀ h : ℕ × ℕ, ‖Delta10 b w₂ w₃ D θ h‖
      ≤ 2 * ((∏ i ∈ range w₂, g10 b (digit b i h.1)) * ∏ i ∈ range w₃, g10 b (digit b i h.2)) := by
    intro h
    unfold Delta10
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul]
    have h1 := mul_le_mul (norm_Flow_le (w := w₂) he hb4 θ h.1) (norm_Flow_le (w := w₃) he hb4 θ h.2)
      (norm_nonneg _) (hΓ0 _ _)
    have h2 := mul_le_mul (norm_FlowM_le (w := w₂) (D := D) he hb4 θ h.1)
      (norm_FlowM_le (w := w₃) (D := D) he hb4 θ h.2) (norm_nonneg _) (hΓ0 _ _)
    linarith
  have hsub : (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
        (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖)
      ⊆ (range (b ^ w₂)).filter (InArc b w₂ (QT b a e 1 T') (VT b (c + 2) f 2 T'))
        ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (QT b a e 1 T') (VT b (c + 2) f 2 T')) := by
    intro h hh
    rw [Finset.mem_filter, Finset.mem_product] at hh
    obtain ⟨⟨h1, h2⟩, hz⟩ := hh
    have ht := transfer10 hW hb2 S hT' hz
    exact Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨h1, ht.1⟩, Finset.mem_filter.2 ⟨h2, ht.2⟩⟩
  calc _ ≤ ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        2 * ((∏ i ∈ range w₂, g10 b (digit b i h.1)) * ∏ i ∈ range w₃, g10 b (digit b i h.2)) :=
        Finset.sum_le_sum fun h _ => hDel h
    _ ≤ ∑ h ∈ (range (b ^ w₂)).filter (InArc b w₂ (QT b a e 1 T') (VT b (c + 2) f 2 T'))
          ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (QT b a e 1 T') (VT b (c + 2) f 2 T')),
        2 * ((∏ i ∈ range w₂, g10 b (digit b i h.1)) * ∏ i ∈ range w₃, g10 b (digit b i h.2)) :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub fun h _ _ =>
          mul_nonneg zero_le_two (mul_nonneg (hΓ0 _ _) (hΓ0 _ _))
    _ = 2 * ((∑ x ∈ (range (b ^ w₂)).filter (InArc b w₂ (QT b a e 1 T') (VT b (c + 2) f 2 T')),
            ∏ i ∈ range w₂, g10 b (digit b i x))
          * ∑ y ∈ (range (b ^ w₃)).filter (InArc b w₃ (QT b a e 1 T') (VT b (c + 2) f 2 T')),
            ∏ i ∈ range w₃, g10 b (digit b i y)) := by
        rw [Finset.sum_product, Finset.sum_mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Finset.mul_sum]
    _ ≤ 2 * ((2 * G ^ (pT b a e 1 T' + sT b (c + 2) f 2 T'))
          * (2 * G ^ (pT b a e 1 T' + sT b (c + 2) f 2 T'))) :=
        mul_le_mul_of_nonneg_left (mul_le_mul (hmass w₂) (hmass w₃)
          (Finset.sum_nonneg fun y _ => hΓ0 _ _) hX0) zero_le_two
    _ = 8 * G ^ (2 * (pT b a e 1 T' + sT b (c + 2) f 2 T')) := by ring

theorem big_sum10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
      ≤ Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb4 : 4 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have he := H.heven
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hG1 : 1 ≤ G := by have := H.hG; have := Real.log_nonneg hb1; linarith
  have hQ : 1 ≤ QT b a e 1 T₀ :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos H.hT0 _)
  have hp : 2 * QT b a e 1 T₀ ^ 2 ≤ b ^ pT b a e 1 T₀ := Nat.le_pow_clog (by omega) _
  have hs : 2 * VT b (c + 2) f 2 T₀ + 1 ≤ b ^ sT b (c + 2) f 2 T₀ := Nat.le_pow_clog (by omega) _
  have hps2 : pT b a e 1 T₀ + sT b (c + 2) f 2 T₀ ≤ w₂ := by
    have := H.hp; have := H.hs; have := H.hw2; omega
  have hps3 : pT b a e 1 T₀ + sT b (c + 2) f 2 T₀ ≤ w₃ := by
    have := H.hp; have := H.hs; have := H.hw3; omega
  have hX0 : 0 ≤ 2 * G ^ (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀) :=
    mul_nonneg zero_le_two (pow_nonneg (by linarith) _)
  have hgG : ∀ _ : ℕ, ∑ a ∈ range b, g10 b a ≤ G := fun _ => (sum_g10_le he hb4).trans H.hG
  have heta0 : ∀ w, 0 ≤ eta10 b w D K₁ K₂ := by intro w; unfold eta10; positivity
  set P : ℕ → ℕ → ℝ := fun w x => (∏ i ∈ Ico (w - pT b a e 1 T₀) w, g10 b (digit b i x))
    * ∏ i ∈ range (sT b (c + 2) f 2 T₀), g10 b (digit b i x) with hPdef
  have hP0 : ∀ w x, 0 ≤ P w x := fun w x =>
    mul_nonneg (Finset.prod_nonneg fun i _ => g10_nonneg _ _)
      (Finset.prod_nonneg fun i _ => g10_nonneg _ _)
  have hmass : ∀ w, pT b a e 1 T₀ + sT b (c + 2) f 2 T₀ ≤ w →
      ∑ x ∈ (range (b ^ w)).filter (InArc b w (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀)), P w x
        ≤ 2 * G ^ (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀) :=
    fun w hw => arc_mass hb2 hQ hp hs hw G hG1 (fun _ a => g10 b a) (fun _ a => g10_nonneg _ _)
      (fun _ a => g10_le_one _ _) hgG
  have hedge : ∀ w x : ℕ, 2 * D ≤ w →
      ‖∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((x : ℝ) / (b : ℝ) ^ w))‖
        ≤ P w x := fun w x hw => norm_edge_le he hb4 hw H.hp H.hs θ x
  have hF : ∀ w x, 2 * D ≤ w → ‖Flow b w θ x‖ ≤ P w x := by
    intro w x hw
    rw [Flow_split hw θ x, norm_mul]
    refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans (hedge w x hw)
    rw [norm_prod]
    exact Finset.prod_le_one₀ (fun i _ => norm_nonneg _) fun i _ => norm_philow_le_one he hb2 θ _
  have hFM : ∀ w x, 2 * D ≤ w → ‖FlowM b w D θ x‖ ≤ P w x := by
    intro w x hw
    rw [FlowM_split hw θ x, norm_mul]
    refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans (hedge w x hw)
    rw [norm_prod]
    exact Finset.prod_le_one₀ (fun i _ => norm_nonneg _) fun i _ => norm_mu_phi_le_one hb0 θ _
  have hFd : ∀ w x : ℕ, 2 * D ≤ w → (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(x : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) →
      ‖Flow b w θ x - FlowM b w D θ x‖ ≤ P w x * eta10 b w D K₁ K₂ := by
    rintro w x hw ⟨r, hr, hα⟩
    rw [Flow_split hw θ x, FlowM_split hw θ x, ← mul_sub, norm_mul]
    exact mul_le_mul (hedge w x hw) (mid_bound10 H.hb he hw H.hD H.hLam θ r hr hα)
      (norm_nonneg _) (hP0 w x)
  have hpt : ∀ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
        (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
      ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        ≤ (P w₂ h.1 * P w₃ h.2) * (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂) := by
    intro h hh
    obtain ⟨_, hz⟩ := Finset.mem_filter.1 hh
    obtain ⟨hr2, hr3⟩ := big_rat hW H S j h hz
    have e : Delta10 b w₂ w₃ D θ h
        = (Flow b w₂ θ h.1 - FlowM b w₂ D θ h.1) * Flow b w₃ θ h.2
          + FlowM b w₂ D θ h.1 * (Flow b w₃ θ h.2 - FlowM b w₃ D θ h.2) := by
      unfold Delta10; ring
    refine (mul_le_of_le_one_right (norm_nonneg _) (norm_Z10_le_one _ _ _ _ _ _ _)).trans ?_
    rw [e]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul]
    have h1 := mul_le_mul (hFd w₂ h.1 H.hw2 hr2) (hF w₃ h.2 H.hw3) (norm_nonneg _)
      (mul_nonneg (hP0 _ _) (heta0 _))
    have h2 := mul_le_mul (hFM w₂ h.1 H.hw2) (hFd w₃ h.2 H.hw3 hr3) (norm_nonneg _) (hP0 _ _)
    calc _ ≤ P w₂ h.1 * eta10 b w₂ D K₁ K₂ * P w₃ h.2
          + P w₂ h.1 * (P w₃ h.2 * eta10 b w₃ D K₁ K₂) := add_le_add h1 h2
      _ = _ := by ring
  have hsub : (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
        (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖)
      ⊆ (range (b ^ w₂)).filter (InArc b w₂ (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀))
        ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀)) := by
    intro h hh
    rw [Finset.mem_filter, Finset.mem_product] at hh
    obtain ⟨⟨h1, h2⟩, hz⟩ := hh
    have ht := transfer10 hW hb2 S H.hT0 hz
    exact Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨h1, ht.1⟩, Finset.mem_filter.2 ⟨h2, ht.2⟩⟩
  have hη0 : 0 ≤ eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂ := add_nonneg (heta0 _) (heta0 _)
  calc _ ≤ ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        (P w₂ h.1 * P w₃ h.2) * (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂) :=
        Finset.sum_le_sum hpt
    _ = (∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), P w₂ h.1 * P w₃ h.2)
          * (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂) := by rw [Finset.sum_mul]
    _ ≤ (∑ h ∈ (range (b ^ w₂)).filter (InArc b w₂ (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀))
          ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀)),
            P w₂ h.1 * P w₃ h.2) * (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂) :=
        mul_le_mul_of_nonneg_right (Finset.sum_le_sum_of_subset_of_nonneg hsub fun h _ _ =>
          mul_nonneg (hP0 _ _) (hP0 _ _)) hη0
    _ = ((∑ x ∈ (range (b ^ w₂)).filter (InArc b w₂ (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀)),
            P w₂ x)
          * ∑ y ∈ (range (b ^ w₃)).filter (InArc b w₃ (QT b a e 1 T₀) (VT b (c + 2) f 2 T₀)),
            P w₃ y) * (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂) := by
        rw [Finset.sum_product, Finset.sum_mul_sum]
    _ ≤ ((2 * G ^ (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀))
          * (2 * G ^ (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀)))
          * (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂) :=
        mul_le_mul_of_nonneg_right (mul_le_mul (hmass w₂ hps2) (hmass w₃ hps3)
          (Finset.sum_nonneg fun y _ => hP0 _ _) hX0) hη0
    _ = Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := by unfold Ebig10; ring

/-- **the raw Proposition 7.3** for one character `j` (from `shells_abs`, `level_mass10`, `big_sum10`) -/
theorem compare10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := by
  classical
  have hTpos : ∀ i, 0 < T i := fun i =>
    lt_of_lt_of_le (by rw [H.hT]; exact H.hT0) (H.hTmono.monotone (Nat.zero_le i))
  have hsmall := shells_abs (range (b ^ w₂) ×ˢ range (b ^ w₃))
    (fun h => ‖Delta10 b w₂ w₃ D θ h‖) (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖)
    (fun h => norm_nonneg _) T H.hTmono (by rw [H.hT]; exact H.hT0)
    (fun i => 8 * G ^ (2 * (pT b a e 1 (T (i + 1)) + sT b (c + 2) f 2 (T (i + 1)))))
    (fun i => level_mass10 hW H S j θ (T (i + 1)) (hTpos (i + 1))) Esmall H.hsmall
  rw [H.hT] at hsmall
  have hbig := big_sum10 hW H S j θ
  calc ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        refine (norm_sum_le _ _).trans (le_of_eq ?_); simp
    _ = ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ)),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        + ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        rw [← Finset.sum_filter_add_sum_filter_not _
          (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ))]
        simp only [not_lt]
    _ ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := add_le_add hsmall hbig

/-- Proposition 7.3 for the sums over `A_b` (from `chi_sub10` and `compare10`) -/
theorem chi_compare (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (θ : ℝ) :
    ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖
      ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hq : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  rw [chi_sub10 hb2 S H.hw2 H.hw3 θ]
  have hterm : ∀ j ∈ range (b - 1), ‖(M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
        ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
    intro j _
    rw [norm_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (compare10 hW H S j θ) (Nat.cast_nonneg _)
  have hnorm : ‖((b : ℂ) - 1)⁻¹‖ = ((b : ℝ) - 1)⁻¹ := by
    have h1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
    rw [norm_inv, h1, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  rw [norm_mul, hnorm]
  have hsum := (norm_sum_le (range (b - 1)) (fun j => (M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h)).trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega)] at hsum
  push_cast at hsum
  calc ((b : ℝ) - 1)⁻¹ * ‖∑ j ∈ range (b - 1), (M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ((b : ℝ) - 1)⁻¹ * (((b : ℝ) - 1) * (M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G))) :=
        mul_le_mul_of_nonneg_left hsum (inv_nonneg.2 hq.le)
    _ = M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
        field_simp

end compare

end Conj10
