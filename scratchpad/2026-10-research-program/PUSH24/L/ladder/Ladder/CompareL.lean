import Ladder.ExpandL
import Conj10.Compare

/-!
# Ladder.CompareL: the comparison with abstract local facts and abstract arcs (J3)

Skeleton S0 (BLUEPRINT-L §2.2, §6); the nine lemmas of §6.4 proved at M3, as copies of
`Conj10.Compare` with `Loc`/`Arcs` in place of the concrete local facts and arcs.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- a transfer statement: a large `Z` puts `h₂`, `h₃` on arcs `(Q₂, V₂)`, `(Q₃, V₃)` -/
structure Arcs (b w₂ w₃ N₁ M : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) : Prop where
  pos2 : ∀ T, 1 ≤ T → 1 ≤ Q₂ T
  pos3 : ∀ T, 1 ≤ T → 1 ≤ Q₃ T
  tr : ∀ (T j : ℕ) (h : ℕ × ℕ), 1 ≤ T → 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖ →
    InArc b w₂ (Q₂ T) (V₂ T) h.1 ∧ InArc b w₃ (Q₃ T) (V₃ T) h.2

/-- `p + s` for an arc `(Q, V)`: `⌈log_b 2Q²⌉ + ⌈log_b (2V + 1)⌉` -/
def psA (b Q V : ℕ) : ℕ := Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)

structure HypL (b w₂ w₃ D K₁ K₂ T₀ : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) (G : ℝ) (T : ℕ → ℕ)
    (Esmall : ℝ) : Prop where
  hb : 20 ≤ b
  hw2 : 2 * D ≤ w₂
  hw3 : 2 * D ≤ w₃
  hT0 : 1 ≤ T₀
  hQ2 : Q₂ T₀ ≤ b ^ K₁
  hQ3 : Q₃ T₀ ≤ b ^ K₁
  hV2 : V₂ T₀ ≤ b ^ K₂
  hV3 : V₃ T₀ ≤ b ^ K₂
  hD : K₂ + 2 ≤ D
  hLam : StabIndex b K₁ D
  hp2 : Nat.clog b (2 * Q₂ T₀ ^ 2) ≤ D
  hs2 : Nat.clog b (2 * V₂ T₀ + 1) ≤ D
  hp3 : Nat.clog b (2 * Q₃ T₀ ^ 2) ≤ D
  hs3 : Nat.clog b (2 * V₃ T₀ + 1) ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    8 * G ^ (psA b (Q₂ (T (j + 1))) (V₂ (T (j + 1))) + psA b (Q₃ (T (j + 1))) (V₃ (T (j + 1))))
      / (T j : ℝ) ≤ Esmall

noncomputable def etaL (b w D K₁ K₂ : ℕ) (ρ : ℝ) : ℝ :=
  3 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
    + 2 * ρ ^ ((w - 2 * D) / (K₁ + 2))

noncomputable def EbigL (b w₂ w₃ D K₁ K₂ T₀ : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) (G ρ : ℝ) : ℝ :=
  4 * G ^ (psA b (Q₂ T₀) (V₂ T₀) + psA b (Q₃ T₀) (V₃ T₀)) *
    (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ)

section compare
variable {b w₂ w₃ D K₁ K₂ T₀ N₁ M : ℕ} {Q₂ V₂ Q₃ V₃ : ℕ → ℕ} {G ρ Esmall : ℝ} {T : ℕ → ℕ}
  {f : ℕ → ℂ} {g : ℕ → ℝ}

theorem norm_FL_le (hb : 2 ≤ b) (L : Loc b f g G ρ) (w h : ℕ) :
    ‖FL b w f h‖ ≤ ∏ j ∈ range w, g (digit b j h) := by
  unfold FL
  rw [norm_prod, ← Finset.prod_range_reflect (fun j => g (digit b j h)) w]
  refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
  obtain ⟨z, h1, h2⟩ := cell hb (Finset.mem_range.1 hi) h
  exact (L.env _ _ z (digit_lt _ _ (by omega)) h1 h2).1

theorem norm_FLM_le (hb : 2 ≤ b) (L : Loc b f g G ρ) (w D h : ℕ) :
    ‖FLM b w D f h‖ ≤ ∏ j ∈ range w, g (digit b j h) := by
  unfold FLM
  rw [norm_prod, ← Finset.prod_range_reflect (fun j => g (digit b j h)) w]
  refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
  obtain ⟨z, h1, h2⟩ := cell hb (Finset.mem_range.1 hi) h
  have hg := L.env _ _ z (digit_lt _ _ (by omega)) h1 h2
  split_ifs
  · exact hg.2
  · exact hg.1

theorem FL_split {w : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (h : ℕ) :
    FL b w f h
      = (∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)) := by
  unfold FL
  rw [range_split' hw, Finset.prod_union disj_split']

theorem FLM_split {w : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (h : ℕ) :
    FLM b w D f h
      = (∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D),
            (lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))) := by
  unfold FLM
  rw [range_split' hw, Finset.prod_union disj_split']
  congr 1
  · refine Finset.prod_congr rfl fun i hi => ?_
    have hi' : i ∉ Ico D (w - D) := by
      simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢; omega
    simp only [hi', ↓reduceIte]
  · exact Finset.prod_congr rfl fun i hi => by simp only [hi, ↓reduceIte]

theorem norm_edgeL_le {w p s : ℕ} (hb : 2 ≤ b) (L : Loc b f g G ρ) (hw : 2 * D ≤ w)
    (hp : p ≤ D) (hs : s ≤ D) (h : ℕ) :
    ‖∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ (∏ i ∈ Ico (w - p) w, g (digit b i h)) * ∏ i ∈ range s, g (digit b i h) := by
  have hdisj : Disjoint (range D) (Ico (w - D) w) := by
    rw [Finset.disjoint_left]; intro i hi hi'
    simp only [Finset.mem_range, Finset.mem_Ico] at hi hi'; omega
  rw [norm_prod]
  calc ∏ i ∈ range D ∪ Ico (w - D) w, ‖lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ ∏ i ∈ range D ∪ Ico (w - D) w, g (digit b (w - 1 - i) h) := by
        refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
        have hi' : i < w := by
          rcases Finset.mem_union.1 hi with hi | hi
          · have := Finset.mem_range.1 hi; omega
          · have := Finset.mem_Ico.1 hi; omega
        obtain ⟨z, h1, h2⟩ := cell hb hi' h
        exact (L.env _ _ z (digit_lt _ _ (by omega)) h1 h2).1
    _ = ∏ j ∈ range D ∪ Ico (w - D) w, g (digit b j h) := by
        refine Finset.prod_nbij' (fun i => w - 1 - i) (fun i => w - 1 - i) ?_ ?_ ?_ ?_ ?_
        all_goals intro i hi
        all_goals simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢
        all_goals omega
    _ = (∏ j ∈ Ico (w - D) w, g (digit b j h)) * ∏ j ∈ range D, g (digit b j h) := by
        rw [Finset.prod_union hdisj, mul_comm]
    _ ≤ _ := by
        refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun i _ => L.g0 _)
          (Finset.prod_nonneg fun i _ => L.g0 _)
        · refine Finset.prod_le_prod_of_subset_of_le_one₀ ?_ (fun i _ => L.g0 _)
            (fun i _ _ => L.g1 _)
          intro i hi; simp only [Finset.mem_Ico] at hi ⊢; omega
        · refine Finset.prod_le_prod_of_subset_of_le_one₀ ?_ (fun i _ => L.g0 _)
            (fun i _ _ => L.g1 _)
          intro i hi; simp only [Finset.mem_range] at hi ⊢; omega

theorem mid_boundL {w h : ℕ} (hb : 20 ≤ b) (L : Loc b f g G ρ) (hw : 2 * D ≤ w)
    (hD : K₂ + 2 ≤ D) (hLam : StabIndex b K₁ D) (r : ℚ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) :
    ‖∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
      - ∏ i ∈ Ico D (w - D), (lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))‖
      ≤ etaL b w D K₁ K₂ ρ := by
  have hb2 : 2 ≤ b := by omega
  have hb0 : 0 < b := by omega
  have hbR : (20 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  set α := (h : ℝ) / (b : ℝ) ^ w with hαdef
  have hx0 : xJ b 0 = 0 := by simp [xJ]
  have hpi : 0 ≤ 3 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
    positivity
  have hρ0 := L.ρ0
  have hrho : 0 ≤ 2 * ρ ^ ((w - 2 * D) / (K₁ + 2)) := by positivity
  unfold etaL
  by_cases hs : BSmooth b (r - xJ b 0)
  · -- `r` b-smooth: per position `‖lf(u) − μ φ(u)‖ ≤ 3 π b |u|`, `u = bⁱ(α − r)`
    have hterm : ∀ i, D ≤ i → i + 1 ≤ w - D →
        ‖lf b f ((b : ℝ) ^ i * α) - lmean b f * phi b ((b : ℝ) ^ i * α)‖
          ≤ 3 * Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
      intro i hi1 hi2
      obtain ⟨z, hz⟩ := smooth_stab hb2 hLam hr hs hi1
      rw [hx0, sub_zero] at hz
      have hz' : (b : ℝ) ^ i * (r : ℝ) = (z : ℝ) := by exact_mod_cast hz
      set u := (b : ℝ) ^ i * (α - r) with hu
      have e : (b : ℝ) ^ i * α = u + z := by rw [hu, ← hz']; ring
      rw [e, lf_add_int, phi_add_int]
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
      calc _ ≤ 3 * Real.pi * b * |u| := norm_lf_sub_le hb0 L.hf u
        _ = 3 * Real.pi * ((b : ℝ) * |u|) := by ring
        _ ≤ 3 * Real.pi * ((b : ℝ) ^ K₂ / (b : ℝ) ^ D) :=
            mul_le_mul_of_nonneg_left hbu (by positivity)
        _ = 3 * Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by ring
    have hmain : ‖∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * α)
        - ∏ i ∈ Ico D (w - D), (lmean b f * phi b ((b : ℝ) ^ i * α))‖
          ≤ 3 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
      rw [Finset.prod_Ico_eq_prod_range, Finset.prod_Ico_eq_prod_range,
        show w - D - D = w - 2 * D by omega]
      refine (norm_prod_sub_prod_le (w - 2 * D) (fun k => lf b f ((b : ℝ) ^ (D + k) * α))
        (fun k => lmean b f * phi b ((b : ℝ) ^ (D + k) * α))
        (fun k _ => norm_lf_le_one hb0 L.hf _)
        (fun k _ => norm_lmean_phi_le_one hb0 L.hf _)).trans ?_
      calc _ ≤ ∑ k ∈ range (w - 2 * D), 3 * Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D :=
            Finset.sum_le_sum fun k hk =>
              hterm (D + k) (by omega) (by have := Finset.mem_range.1 hk; omega)
        _ = _ := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
    linarith
  · -- `r` not b-smooth: one factor `≤ ρ` in each block of length `K₁ + 2`
    have hgoodpos : ∀ i, i + K₂ + 3 ≤ w →
        1 / ((b : ℝ) + 1) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b 0 : ℚ) : ℝ)) →
        1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt ((b : ℝ) ^ i * α) := by
      intro i hi hdi
      rw [hx0, sub_zero] at hdi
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
    have hblocks : ∀ (u : ℕ → ℝ), (∀ i, 0 ≤ u i) → (∀ i, u i ≤ 1) →
        (∀ i, 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt ((b : ℝ) ^ i * α) → u i ≤ ρ) →
        ∏ i ∈ Ico D (w - D), u i ≤ ρ ^ ((w - 2 * D) / (K₁ + 2)) := by
      intro u hu0 hu1 hug
      calc ∏ i ∈ Ico D (w - D), u i
          ≤ ∏ i ∈ Ico D (D + (w - 2 * D) / (K₁ + 2) * (K₁ + 2)), u i :=
            Finset.prod_le_prod_of_subset_of_le_one₀
              (by intro i hi; simp only [Finset.mem_Ico] at hi ⊢; omega)
              (fun i _ => hu0 i) (fun i _ _ => hu1 i)
        _ ≤ ρ ^ ((w - 2 * D) / (K₁ + 2)) := by
            refine prod_le_pow_of_blocks' u _ D (K₁ + 2) hu0 hu1 _ fun k hk => ?_
            obtain ⟨i, hi1, hi2, hid⟩ := not_smooth_recur hb2 hr hs (D + k * (K₁ + 2))
            have hkL : k * (K₁ + 2) + (K₁ + 2) ≤ (w - 2 * D) / (K₁ + 2) * (K₁ + 2) := by
              have := Nat.mul_le_mul_right (K₁ + 2) hk
              rwa [Nat.succ_mul] at this
            exact ⟨i, hi1, by omega, hug i (hgoodpos i (by omega) hid)⟩
    have h1 := hblocks (fun i => ‖lf b f ((b : ℝ) ^ i * α)‖) (fun _ => norm_nonneg _)
      (fun _ => norm_lf_le_one hb0 L.hf _)
      (fun i hi => (L.rho _ hi).1)
    have h2 := hblocks (fun i => ‖lmean b f * phi b ((b : ℝ) ^ i * α)‖) (fun _ => norm_nonneg _)
      (fun _ => norm_lmean_phi_le_one hb0 L.hf _)
      (fun i hi => (L.rho _ hi).2)
    rw [← norm_prod] at h1 h2
    have := norm_sub_le (∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * α))
      (∏ i ∈ Ico D (w - D), (lmean b f * phi b ((b : ℝ) ^ i * α)))
    linarith

theorem big_ratL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) (h : ℕ × ℕ)
    (hZ : 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.1 : ℝ) / (b : ℝ) ^ w₂ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₂) ∧
      (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.2 : ℝ) / (b : ℝ) ^ w₃ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₃) := by
  obtain ⟨⟨r2, hr2, hα2⟩, ⟨r3, hr3, hα3⟩⟩ := A.tr T₀ j h H.hT0 hZ
  have hV2 : ((V₂ T₀ : ℕ) : ℝ) ≤ (b : ℝ) ^ K₂ := by exact_mod_cast H.hV2
  have hV3 : ((V₃ T₀ : ℕ) : ℝ) ≤ (b : ℝ) ^ K₂ := by exact_mod_cast H.hV3
  exact ⟨⟨r2, hr2.trans H.hQ2, hα2.trans (div_le_div_of_nonneg_right hV2 (by positivity))⟩,
    ⟨r3, hr3.trans H.hQ3, hα3.trans (div_le_div_of_nonneg_right hV3 (by positivity))⟩⟩

theorem level_massL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ) (hb : 2 ≤ b)
    (j T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), ‖DeltaL b w₂ w₃ D f h‖
      ≤ 8 * G ^ (psA b (Q₂ T') (V₂ T') + psA b (Q₃ T') (V₃ T')) := by
  classical
  have hG1 := L.G1
  have hmass : ∀ (w Q V : ℕ), 1 ≤ Q → ∑ x ∈ (range (b ^ w)).filter (InArc b w Q V),
      ∏ i ∈ range w, g (digit b i x) ≤ 2 * G ^ psA b Q V :=
    fun w Q V hQ => arc_mass_full hb hQ (Nat.le_pow_clog (by omega) _)
      (Nat.le_pow_clog (by omega) _) G hG1 (fun _ a => g a) (fun _ a => L.g0 a)
      (fun _ a => L.g1 a) (fun _ => L.gG)
  have hX0 : ∀ Q V : ℕ, 0 ≤ 2 * G ^ psA b Q V := fun Q V =>
    mul_nonneg zero_le_two (pow_nonneg (by linarith) _)
  have hΓ0 : ∀ w x : ℕ, 0 ≤ ∏ i ∈ range w, g (digit b i x) :=
    fun w x => Finset.prod_nonneg fun i _ => L.g0 _
  have hDel : ∀ h : ℕ × ℕ, ‖DeltaL b w₂ w₃ D f h‖
      ≤ 2 * ((∏ i ∈ range w₂, g (digit b i h.1)) * ∏ i ∈ range w₃, g (digit b i h.2)) := by
    intro h
    unfold DeltaL
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul]
    have h1 := mul_le_mul (norm_FL_le hb L w₂ h.1) (norm_FL_le hb L w₃ h.2)
      (norm_nonneg _) (hΓ0 _ _)
    have h2 := mul_le_mul (norm_FLM_le hb L w₂ D h.1) (norm_FLM_le hb L w₃ D h.2)
      (norm_nonneg _) (hΓ0 _ _)
    linarith
  have hsub : (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
        (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖)
      ⊆ (range (b ^ w₂)).filter (InArc b w₂ (Q₂ T') (V₂ T'))
        ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (Q₃ T') (V₃ T')) := by
    intro h hh
    rw [Finset.mem_filter, Finset.mem_product] at hh
    obtain ⟨⟨h1, h2⟩, hz⟩ := hh
    have ht := A.tr T' j h hT' hz
    exact Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨h1, ht.1⟩, Finset.mem_filter.2 ⟨h2, ht.2⟩⟩
  calc _ ≤ ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        2 * ((∏ i ∈ range w₂, g (digit b i h.1)) * ∏ i ∈ range w₃, g (digit b i h.2)) :=
        Finset.sum_le_sum fun h _ => hDel h
    _ ≤ ∑ h ∈ (range (b ^ w₂)).filter (InArc b w₂ (Q₂ T') (V₂ T'))
          ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (Q₃ T') (V₃ T')),
        2 * ((∏ i ∈ range w₂, g (digit b i h.1)) * ∏ i ∈ range w₃, g (digit b i h.2)) :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub fun h _ _ =>
          mul_nonneg zero_le_two (mul_nonneg (hΓ0 _ _) (hΓ0 _ _))
    _ = 2 * ((∑ x ∈ (range (b ^ w₂)).filter (InArc b w₂ (Q₂ T') (V₂ T')),
            ∏ i ∈ range w₂, g (digit b i x))
          * ∑ y ∈ (range (b ^ w₃)).filter (InArc b w₃ (Q₃ T') (V₃ T')),
            ∏ i ∈ range w₃, g (digit b i y)) := by
        rw [Finset.sum_product, Finset.sum_mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Finset.mul_sum]
    _ ≤ 2 * ((2 * G ^ psA b (Q₂ T') (V₂ T')) * (2 * G ^ psA b (Q₃ T') (V₃ T'))) :=
        mul_le_mul_of_nonneg_left (mul_le_mul (hmass w₂ _ _ (A.pos2 T' hT'))
          (hmass w₃ _ _ (A.pos3 T' hT'))
          (Finset.sum_nonneg fun y _ => hΓ0 _ _) (hX0 _ _)) zero_le_two
    _ = 8 * G ^ (psA b (Q₂ T') (V₂ T') + psA b (Q₃ T') (V₃ T')) := by rw [pow_add]; ring

theorem big_sumL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
      ≤ EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hG1 := L.G1
  set p₂ := Nat.clog b (2 * Q₂ T₀ ^ 2) with hp₂
  set s₂ := Nat.clog b (2 * V₂ T₀ + 1) with hs₂
  set p₃ := Nat.clog b (2 * Q₃ T₀ ^ 2) with hp₃
  set s₃ := Nat.clog b (2 * V₃ T₀ + 1) with hs₃
  have hps2 : p₂ + s₂ ≤ w₂ := by have := H.hp2; have := H.hs2; have := H.hw2; omega
  have hps3 : p₃ + s₃ ≤ w₃ := by have := H.hp3; have := H.hs3; have := H.hw3; omega
  have hX0 : ∀ Q V : ℕ, 0 ≤ 2 * G ^ psA b Q V := fun Q V =>
    mul_nonneg zero_le_two (pow_nonneg (by linarith) _)
  have heta0 : ∀ w, 0 ≤ etaL b w D K₁ K₂ ρ := by
    intro w; have := L.ρ0; unfold etaL; positivity
  set P : ℕ → ℕ → ℕ → ℕ → ℝ := fun p s w x => (∏ i ∈ Ico (w - p) w, g (digit b i x))
    * ∏ i ∈ range s, g (digit b i x) with hPdef
  have hP0 : ∀ p s w x, 0 ≤ P p s w x := fun p s w x =>
    mul_nonneg (Finset.prod_nonneg fun i _ => L.g0 _) (Finset.prod_nonneg fun i _ => L.g0 _)
  have hmass : ∀ w Q V, 1 ≤ Q →
      Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1) ≤ w →
      ∑ x ∈ (range (b ^ w)).filter (InArc b w Q V),
          P (Nat.clog b (2 * Q ^ 2)) (Nat.clog b (2 * V + 1)) w x
        ≤ 2 * G ^ psA b Q V :=
    fun w Q V hQ hw => arc_mass hb2 hQ (Nat.le_pow_clog (by omega) _)
      (Nat.le_pow_clog (by omega) _) hw G hG1 (fun _ a => g a) (fun _ a => L.g0 a)
      (fun _ a => L.g1 a) (fun _ => L.gG)
  have hedge : ∀ p s w x : ℕ, 2 * D ≤ w → p ≤ D → s ≤ D →
      ‖∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((x : ℝ) / (b : ℝ) ^ w))‖
        ≤ P p s w x := fun p s w x hw hp hs => norm_edgeL_le hb2 L hw hp hs x
  have hF : ∀ p s w x, 2 * D ≤ w → p ≤ D → s ≤ D → ‖FL b w f x‖ ≤ P p s w x := by
    intro p s w x hw hp hs
    rw [FL_split hw b f x, norm_mul]
    refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans (hedge p s w x hw hp hs)
    rw [norm_prod]
    exact Finset.prod_le_one₀ (fun i _ => norm_nonneg _) fun i _ => norm_lf_le_one hb0 L.hf _
  have hFM : ∀ p s w x, 2 * D ≤ w → p ≤ D → s ≤ D → ‖FLM b w D f x‖ ≤ P p s w x := by
    intro p s w x hw hp hs
    rw [FLM_split hw b f x, norm_mul]
    refine (mul_le_of_le_one_right (norm_nonneg _) ?_).trans (hedge p s w x hw hp hs)
    rw [norm_prod]
    exact Finset.prod_le_one₀ (fun i _ => norm_nonneg _) fun i _ =>
      norm_lmean_phi_le_one hb0 L.hf _
  have hFd : ∀ p s w x : ℕ, 2 * D ≤ w → p ≤ D → s ≤ D → (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(x : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) →
      ‖FL b w f x - FLM b w D f x‖ ≤ P p s w x * etaL b w D K₁ K₂ ρ := by
    rintro p s w x hw hp hs ⟨r, hr, hα⟩
    rw [FL_split hw b f x, FLM_split hw b f x, ← mul_sub, norm_mul]
    exact mul_le_mul (hedge p s w x hw hp hs) (mid_boundL H.hb L hw H.hD H.hLam r hr hα)
      (norm_nonneg _) (hP0 p s w x)
  have hpt : ∀ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
        (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
      ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        ≤ (P p₂ s₂ w₂ h.1 * P p₃ s₃ w₃ h.2)
          * (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ) := by
    intro h hh
    obtain ⟨_, hz⟩ := Finset.mem_filter.1 hh
    obtain ⟨hr2, hr3⟩ := big_ratL A H j h hz
    have e : DeltaL b w₂ w₃ D f h
        = (FL b w₂ f h.1 - FLM b w₂ D f h.1) * FL b w₃ f h.2
          + FLM b w₂ D f h.1 * (FL b w₃ f h.2 - FLM b w₃ D f h.2) := by
      unfold DeltaL; ring
    refine (mul_le_of_le_one_right (norm_nonneg _) (norm_Z10_le_one _ _ _ _ _ _ _)).trans ?_
    rw [e]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul]
    have h1 := mul_le_mul (hFd p₂ s₂ w₂ h.1 H.hw2 H.hp2 H.hs2 hr2)
      (hF p₃ s₃ w₃ h.2 H.hw3 H.hp3 H.hs3) (norm_nonneg _)
      (mul_nonneg (hP0 _ _ _ _) (heta0 _))
    have h2 := mul_le_mul (hFM p₂ s₂ w₂ h.1 H.hw2 H.hp2 H.hs2)
      (hFd p₃ s₃ w₃ h.2 H.hw3 H.hp3 H.hs3 hr3) (norm_nonneg _) (hP0 _ _ _ _)
    calc _ ≤ P p₂ s₂ w₂ h.1 * etaL b w₂ D K₁ K₂ ρ * P p₃ s₃ w₃ h.2
          + P p₂ s₂ w₂ h.1 * (P p₃ s₃ w₃ h.2 * etaL b w₃ D K₁ K₂ ρ) := add_le_add h1 h2
      _ = _ := by ring
  have hsub : (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
        (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖)
      ⊆ (range (b ^ w₂)).filter (InArc b w₂ (Q₂ T₀) (V₂ T₀))
        ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (Q₃ T₀) (V₃ T₀)) := by
    intro h hh
    rw [Finset.mem_filter, Finset.mem_product] at hh
    obtain ⟨⟨h1, h2⟩, hz⟩ := hh
    have ht := A.tr T₀ j h H.hT0 hz
    exact Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨h1, ht.1⟩, Finset.mem_filter.2 ⟨h2, ht.2⟩⟩
  have hη0 : 0 ≤ etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ := add_nonneg (heta0 _) (heta0 _)
  calc _ ≤ ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        (P p₂ s₂ w₂ h.1 * P p₃ s₃ w₃ h.2) * (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ) :=
        Finset.sum_le_sum hpt
    _ = (∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), P p₂ s₂ w₂ h.1 * P p₃ s₃ w₃ h.2)
          * (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ) := by rw [Finset.sum_mul]
    _ ≤ (∑ h ∈ (range (b ^ w₂)).filter (InArc b w₂ (Q₂ T₀) (V₂ T₀))
          ×ˢ (range (b ^ w₃)).filter (InArc b w₃ (Q₃ T₀) (V₃ T₀)),
            P p₂ s₂ w₂ h.1 * P p₃ s₃ w₃ h.2) * (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ) :=
        mul_le_mul_of_nonneg_right (Finset.sum_le_sum_of_subset_of_nonneg hsub fun h _ _ =>
          mul_nonneg (hP0 _ _ _ _) (hP0 _ _ _ _)) hη0
    _ = ((∑ x ∈ (range (b ^ w₂)).filter (InArc b w₂ (Q₂ T₀) (V₂ T₀)), P p₂ s₂ w₂ x)
          * ∑ y ∈ (range (b ^ w₃)).filter (InArc b w₃ (Q₃ T₀) (V₃ T₀)), P p₃ s₃ w₃ y)
          * (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ) := by
        rw [Finset.sum_product, Finset.sum_mul_sum]
    _ ≤ ((2 * G ^ psA b (Q₂ T₀) (V₂ T₀)) * (2 * G ^ psA b (Q₃ T₀) (V₃ T₀)))
          * (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ) :=
        mul_le_mul_of_nonneg_right (mul_le_mul
          (hmass w₂ _ _ (A.pos2 T₀ H.hT0) hps2) (hmass w₃ _ _ (A.pos3 T₀ H.hT0) hps3)
          (Finset.sum_nonneg fun y _ => hP0 _ _ _ _) (hX0 _ _)) hη0
    _ = EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := by unfold EbigL; rw [pow_add]; ring

/-- the raw comparison for one character `j` (composed here from `shells_abs`, `level_massL`,
`big_sumL`) -/
theorem compareL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hTpos : ∀ i, 0 < T i := fun i =>
    lt_of_lt_of_le (by rw [H.hT]; exact H.hT0) (H.hTmono.monotone (Nat.zero_le i))
  have hsmall := shells_abs (range (b ^ w₂) ×ˢ range (b ^ w₃))
    (fun h => ‖DeltaL b w₂ w₃ D f h‖) (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖)
    (fun h => norm_nonneg _) T H.hTmono (by rw [H.hT]; exact H.hT0)
    (fun i => 8 * G ^ (psA b (Q₂ (T (i + 1))) (V₂ (T (i + 1)))
      + psA b (Q₃ (T (i + 1))) (V₃ (T (i + 1)))))
    (fun i => level_massL A L hb2 j (T (i + 1)) (hTpos (i + 1))) Esmall H.hsmall
  rw [H.hT] at hsmall
  have hbig := big_sumL A L H j
  calc ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        refine (norm_sum_le _ _).trans (le_of_eq ?_); simp
    _ = ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ)),
          ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        + ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
          ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        rw [← Finset.sum_filter_add_sum_filter_not _
          (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ))]
        simp only [not_lt]
    _ ≤ Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := add_le_add hsmall hbig

/-- the comparison for the sums over `A_b` -/
theorem chi_compareL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (S : Setup b w₂ w₃ N₁ M) :
    ‖chiL b w₂ w₃ N₁ M f - chiML b w₂ w₃ D N₁ M f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hq : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  rw [chi_subL hb2 S H.hw2 H.hw3 f]
  have hterm : ∀ j ∈ range (b - 1), ‖(M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
        ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
    intro j _
    rw [norm_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (compareL A L H j) (Nat.cast_nonneg _)
  have hnorm : ‖((b : ℂ) - 1)⁻¹‖ = ((b : ℝ) - 1)⁻¹ := by
    have h1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
    rw [norm_inv, h1, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  rw [norm_mul, hnorm]
  have hsum := (norm_sum_le (range (b - 1)) (fun j => (M : ℂ) *
      ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h)).trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega)] at hsum
  push_cast at hsum
  calc ((b : ℝ) - 1)⁻¹ * ‖∑ j ∈ range (b - 1), (M : ℂ) *
        ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ((b : ℝ) - 1)⁻¹ * (((b : ℝ) - 1) *
          (M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ))) :=
        mul_le_mul_of_nonneg_left hsum (inv_nonneg.2 hq.le)
    _ = M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
        field_simp

end compare

end Ladder
