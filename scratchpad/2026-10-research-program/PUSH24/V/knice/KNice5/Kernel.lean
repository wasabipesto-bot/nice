import KNice5.CompareV
import KNice5.LocF
import KNice5.ParamsV
import KNice5.Word
import KNice5.Classes

/-!
# KNice5.Kernel: finite trigonometric kernels and the comparison through them
(BLUEPRINT-V §5.8; PROOF Prop. 4.3, (7.2)–(7.4), (8.1) major arc; departure V-D3)
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `Φ` is a finite sum of characters `u ↦ e(θ·u)` with `θ` in `P`, coefficient mass `≤ C` -/
def TrigRep (b : ℕ) (P : (Fin b → ℝ) → Prop) (C : ℝ) (Φ : (Fin b → ℤ) → ℂ) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (θ : ι → Fin b → ℝ) (W : ι → ℂ),
    (∀ i, P (θ i)) ∧ ∑ i, ‖W i‖ ≤ C ∧ ∀ u, Φ u = ∑ i, W i * ee (∑ c, θ i c * (u c : ℝ))

theorem TrigRep.char {b : ℕ} (θ₀ : Fin b → ℝ) :
    TrigRep b (fun θ => θ = θ₀) 1 (fun u => ee (∑ c, θ₀ c * (u c : ℝ))) := by
  refine ⟨Unit, inferInstance, fun _ => θ₀, fun _ => 1, fun _ => rfl, by simp, fun u => by simp⟩

theorem TrigRep.mono {b : ℕ} {P P' : (Fin b → ℝ) → Prop} {C C' : ℝ} {Φ : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (hP : ∀ θ, P θ → P' θ) (hC : C ≤ C') : TrigRep b P' C' Φ := by
  obtain ⟨ι, hι, θ, W, h1, h2, h3⟩ := h
  exact ⟨ι, hι, θ, W, fun i => hP _ (h1 i), h2.trans hC, h3⟩

theorem TrigRep.congr {b : ℕ} {P : (Fin b → ℝ) → Prop} {C : ℝ} {Φ Φ' : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (e : ∀ u, Φ u = Φ' u) : TrigRep b P C Φ' := by
  obtain ⟨ι, hι, θ, W, h1, h2, h3⟩ := h
  exact ⟨ι, hι, θ, W, h1, h2, fun u => (e u) ▸ h3 u⟩

theorem TrigRep.add {b : ℕ} {P P' P'' : (Fin b → ℝ) → Prop} {C C' : ℝ} {Φ Φ' : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (h' : TrigRep b P' C' Φ')
    (hP : ∀ θ, P θ → P'' θ) (hP' : ∀ θ, P' θ → P'' θ) :
    TrigRep b P'' (C + C') (fun u => Φ u + Φ' u) := by
  obtain ⟨ι, hι, θ, W, h1, h2, h3⟩ := h
  obtain ⟨ι', hι', θ', W', h1', h2', h3'⟩ := h'
  refine ⟨ι ⊕ ι', inferInstance, Sum.elim θ θ', Sum.elim W W', ?_, ?_, fun u => ?_⟩
  · rintro (i | i)
    · exact hP _ (h1 i)
    · exact hP' _ (h1' i)
  · rw [Fintype.sum_sum_type]; exact add_le_add h2 h2'
  · dsimp only; rw [Fintype.sum_sum_type, h3 u, h3' u]; rfl

theorem TrigRep.smul {b : ℕ} {P : (Fin b → ℝ) → Prop} {C : ℝ} {Φ : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (a : ℂ) : TrigRep b P (‖a‖ * C) (fun u => a * Φ u) := by
  obtain ⟨ι, hι, θ, W, h1, h2, h3⟩ := h
  refine ⟨ι, hι, θ, fun i => a * W i, h1, ?_, fun u => ?_⟩
  · simp_rw [norm_mul, ← Finset.mul_sum]; exact mul_le_mul_of_nonneg_left h2 (norm_nonneg a)
  · dsimp only; rw [h3 u, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring

theorem TrigRep.mul {b : ℕ} {P P' P'' : (Fin b → ℝ) → Prop} {C C' : ℝ} {Φ Φ' : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (h' : TrigRep b P' C' Φ')
    (hP : ∀ θ θ', P θ → P' θ' → P'' (θ + θ')) :
    TrigRep b P'' (C * C') (fun u => Φ u * Φ' u) := by
  obtain ⟨ι, hι, θ, W, h1, h2, h3⟩ := h
  obtain ⟨ι', hι', θ', W', h1', h2', h3'⟩ := h'
  refine ⟨ι × ι', inferInstance, fun p => θ p.1 + θ' p.2, fun p => W p.1 * W' p.2,
    fun p => hP _ _ (h1 p.1) (h1' p.2), ?_, fun u => ?_⟩
  · rw [Fintype.sum_prod_type]
    simp_rw [norm_mul, ← Finset.mul_sum, ← Finset.sum_mul]
    exact mul_le_mul h2 h2' (Finset.sum_nonneg fun i _ => norm_nonneg _)
      ((Finset.sum_nonneg fun i _ => norm_nonneg _).trans h2)
  · dsimp only; rw [h3 u, h3' u, Finset.sum_mul_sum, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun i' _ => ?_
    have e : ∑ c, (θ i + θ' i') c * (u c : ℝ) = ∑ c, θ i c * (u c : ℝ) + ∑ c, θ' i' c * (u c : ℝ) := by
      rw [← Finset.sum_add_distrib]; refine Finset.sum_congr rfl fun c _ => ?_
      simp only [Pi.add_apply]; ring
    simp only [e, ee_add]
    ring

/-- products over a finset, for a frequency set closed under addition and containing `0` -/
theorem TrigRep.prod {b : ℕ} {ι : Type} [DecidableEq ι] (s : Finset ι) {P : (Fin b → ℝ) → Prop}
    (h0 : P 0) (hadd : ∀ θ θ', P θ → P θ' → P (θ + θ')) {C : ι → ℝ} {Φ : ι → (Fin b → ℤ) → ℂ}
    (h : ∀ i ∈ s, TrigRep b P (C i) (Φ i)) :
    TrigRep b P (∏ i ∈ s, C i) (fun u => ∏ i ∈ s, Φ i u) := by
  induction s using Finset.induction_on with
  | empty =>
    refine (TrigRep.char (0 : Fin b → ℝ)).mono (fun θ hθ => hθ ▸ h0) (by simp) |>.congr ?_
    intro u; simpa using ee_intCast 0
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    have hs := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    exact (TrigRep.mul (h a (Finset.mem_insert_self a s)) hs hadd).congr fun u => by
      rw [Finset.prod_insert ha]

/-- `G ≤ (3/70)√b` from `G ^ 447 ≤ b` -/
theorem G_le_sqrt {b G : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) :
    (G : ℝ) ≤ 3 / 70 * Real.sqrt b := by
  have h5 : 5 ≤ G := by omega
  have h4 : 5 ^ 4 ≤ G ^ 445 := (Nat.pow_le_pow_left h5 4).trans
    (Nat.pow_le_pow_right (by omega) (by norm_num))
  have hn : 4900 * G ^ 2 ≤ 9 * b := by
    have e : G ^ 447 = G ^ 2 * G ^ 445 := by rw [← pow_add]
    have : 4900 * G ^ 2 ≤ 9 * (G ^ 2 * G ^ 445) := by
      have : 4900 ≤ 9 * G ^ 445 := by norm_num at h4; omega
      nlinarith [Nat.zero_le (G ^ 2)]
    rw [e] at hG; omega
  have hr : (G : ℝ) ^ 2 ≤ (3 / 70) ^ 2 * b := by
    have : ((4900 * G ^ 2 : ℕ) : ℝ) ≤ ((9 * b : ℕ) : ℝ) := by exact_mod_cast hn
    push_cast at this
    nlinarith
  calc (G : ℝ) = Real.sqrt ((G : ℝ) ^ 2) := (Real.sqrt_sq (by positivity)).symm
    _ ≤ Real.sqrt ((3 / 70) ^ 2 * b) := Real.sqrt_le_sqrt hr
    _ = 3 / 70 * Real.sqrt b := by
        rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]

/-- the comparison in a fixed base (PROOF Prop. 4.3), any `f` with `|f| ≤ 1` and small `S(f)` -/
theorem compare_fixed {b k G w₂ w₃ N₁ M r : ℕ} {f : ℕ → ℂ}
    (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (B : BigClass b (k * b) N₁ M w₂ w₃) (hf : ∀ c, ‖f c‖ ≤ 1)
    (hS : Real.log b + 5 + 5 * Real.sqrt (Sq b f) ≤ G) :
    ‖chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ (DV b k) N₁ M r f‖
      ≤ M * (1 / (b : ℝ) ^ (YV b k - 2)) := by
  obtain ⟨hL, hG5369, hG446, hb0, hb2⟩ := sizeV hG hG1
  have hb8 : 8 ≤ b := le_trans (by norm_num : 8 ≤ 2 ^ 3)
    ((Nat.pow_le_pow_right (by norm_num) (by norm_num : 3 ≤ 5364)).trans hb2)
  have hS' : Real.sqrt (Sq b f) ≤ 3 / 70 * Real.sqrt b := by
    have h1 := G_le_sqrt hG hG1
    have h2 : 0 ≤ Real.log b := Real.log_natCast_nonneg b
    have h3 := Real.sqrt_nonneg (Sq b f)
    nlinarith
  have L := loc_F hb8 hf hS hS'
  have H := hypV hG hG1 hk B.hw2 B.hw23
  have SW : SetupW b w₂ w₃ N₁ M := ⟨by have := B.hbM; omega, B.hN, B.s2, B.s3⟩
  have h := fixed_base_comparison (r := r) B.hw SW B.r2 B.r3 L H
  refine h.trans ?_
  have hM : (0 : ℝ) ≤ M := Nat.cast_nonneg M
  exact mul_le_mul_of_nonneg_left (eaddV hG hG1 hk B.hw B.hw2 B.hw23) hM

/-- the two sides at a phase vector (PROOF (7.2), (7.3)) -/
theorem chiR_fth {b k w₂ w₃ N₁ M r : ℕ} (hb : 2 ≤ b) (C : ClassData b (k * b) N₁ M w₂ w₃)
    (θ : Fin b → ℝ) :
    chiR b w₂ w₃ N₁ M r (fth θ)
      = ∑ t ∈ (range M).filter (CongR b N₁ r), ee (∑ c : Fin b, θ c * (cnt b (N₁ + t) c : ℝ)) := by
  unfold chiR
  refine Finset.sum_congr rfl fun t ht => ?_
  have ht' : t < M := Finset.mem_range.1 (Finset.mem_filter.1 ht).1
  exact pdig_word hb (C.l2 t ht') (C.l3 t ht') θ

theorem chiMR_fth {b w₂ w₃ D N₁ M r : ℕ} (hb : 2 ≤ b) (θ : Fin b → ℝ) :
    chiMR b w₂ w₃ D N₁ M r (fth θ)
      = ∑ t ∈ (range M).filter (CongR b N₁ r),
          ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag (w₂ + w₃ - 4 * D),
            (Mult b (w₂ + w₃ - 4 * D) y : ℂ)
              * ee (∑ c : Fin b, θ c * ((y c : ℝ) + ecnt b w₂ w₃ D (N₁ + t) c)) := by
  unfold chiMR
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [lmean_pow_fth (by omega) θ, pdigE_word hb θ, Finset.sum_mul]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [mul_assoc, ← ee_add]
  congr 2
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun c _ => by ring

/-- `e(θ·(v − k)) = e(−k Σθ)·e(θ·v)` -/
theorem ee_shift {b : ℕ} (θ : Fin b → ℝ) (v : Fin b → ℤ) (k : ℕ) :
    ee (∑ c, θ c * (((v c - k : ℤ)) : ℝ))
      = ee (-(k : ℝ) * ∑ c, θ c) * ee (∑ c, θ c * (v c : ℝ)) := by
  rw [← ee_add]
  congr 1
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun c _ => ?_
  push_cast; ring

/-- **the comparison through a kernel** (V-D3): a finite trigonometric kernel `Φ` evaluated at
the count vectors minus `k`, against the same kernel under the model -/
theorem kernel_compare {b k G w₂ w₃ N₁ M r : ℕ} {P : (Fin b → ℝ) → Prop} {Cw : ℝ}
    {Φ : (Fin b → ℤ) → ℂ}
    (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (B : BigClass b (k * b) N₁ M w₂ w₃)
    (hP : ∀ θ, P θ → Real.log b + 5 + 5 * Real.sqrt (Sq b (fth θ)) ≤ G)
    (hΦ : TrigRep b P Cw Φ) :
    ‖∑ t ∈ (range M).filter (CongR b N₁ r), Φ (fun c => (cnt b (N₁ + t) c : ℤ) - k)
      - ∑ t ∈ (range M).filter (CongR b N₁ r),
          ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag (NV b k),
            (Mult b (NV b k) y : ℂ)
              * Φ (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k)‖
      ≤ Cw * (M * (1 / (b : ℝ) ^ (YV b k - 2))) := by
  obtain ⟨-, -, -, hb0, hb2⟩ := sizeV hG hG1
  have hb : 2 ≤ b := le_trans (by norm_num : 2 ≤ 2 ^ 1)
    ((Nat.pow_le_pow_right (by norm_num) (by norm_num : 1 ≤ 5364)).trans hb2)
  obtain ⟨ι, hι, θ, W, h1, h2, h3⟩ := hΦ
  have hN : NV b k = w₂ + w₃ - 4 * DV b k := by unfold NV; rw [B.hw]
  set A := (range M).filter (CongR b N₁ r)
  set V : ι → ℂ := fun i => W i * ee (-(k : ℝ) * ∑ c, θ i c) with hV
  have hL : ∑ t ∈ A, Φ (fun c => (cnt b (N₁ + t) c : ℤ) - k)
      = ∑ i, V i * chiR b w₂ w₃ N₁ M r (fth (θ i)) := by
    simp_rw [h3, chiR_fth hb B.toClassData]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [ee_shift (θ i) (fun c => (cnt b (N₁ + t) c : ℤ)) k, hV]
    push_cast; ring
  have hR : ∑ t ∈ A, ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag (NV b k),
            (Mult b (NV b k) y : ℂ) * Φ (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k)
      = ∑ i, V i * chiMR b w₂ w₃ (DV b k) N₁ M r (fth (θ i)) := by
    simp_rw [h3, chiMR_fth hb, Finset.mul_sum, ← hN]
    conv_rhs => rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun t _ => ?_
    conv_rhs => rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun i _ => ?_
    rw [ee_shift (θ i) (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c) k, hV]
    push_cast; ring
  rw [hL, hR, ← Finset.sum_sub_distrib]
  have hE : (0 : ℝ) ≤ M * (1 / (b : ℝ) ^ (YV b k - 2)) := by positivity
  calc ‖∑ i, (V i * chiR b w₂ w₃ N₁ M r (fth (θ i))
          - V i * chiMR b w₂ w₃ (DV b k) N₁ M r (fth (θ i)))‖
      ≤ ∑ i, ‖V i * chiR b w₂ w₃ N₁ M r (fth (θ i))
          - V i * chiMR b w₂ w₃ (DV b k) N₁ M r (fth (θ i))‖ := norm_sum_le _ _
    _ ≤ ∑ i, ‖W i‖ * (M * (1 / (b : ℝ) ^ (YV b k - 2))) := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [← mul_sub, norm_mul, hV]
        simp only [norm_mul, norm_ee, mul_one]
        exact mul_le_mul_of_nonneg_left
          (compare_fixed hG hG1 hk B (norm_fth_le (θ i)) (hP _ (h1 i))) (norm_nonneg _)
    _ = (∑ i, ‖W i‖) * (M * (1 / (b : ℝ) ^ (YV b k - 2))) := by rw [Finset.sum_mul]
    _ ≤ Cw * (M * (1 / (b : ℝ) ^ (YV b k - 2))) := mul_le_mul_of_nonneg_right h2 hE

end KNice5
