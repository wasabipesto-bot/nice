import R10Defs

/-!
# Round 10, leg L6: X6 `lemmaR` (XII7 §6, Lemma R: exact counting on a rectangle modulo an odd prime)

The proof follows the text: expand the congruence by additive characters of `ZMod M`; the zero frequency is the
main term; at a nonzero frequency the `t`-sum is a triangle-weighted quadratic exponential sum, bounded by
`√M · T₁` through the periodic Fourier inversion and the quadratic Gauss sum (`|G|² = M`, by differencing); the
`p`-sum, after expanding the periodised weight `w₃`, has `ℓ¹`-mass at most `M · T₂ · T₃` over the frequencies,
because the transform of a triangle of half-width `T ≤ M` is `|Σ_{j<T} e(ξj)|²` with mass `M · T`.

Helpers carry the prefix `x6_`.
-/

namespace F12S.R10

open Real Finset
open scoped ComplexConjugate

noncomputable section

/-- the triangle weight `(T − |p − c₀|)₊` -/
def x6_tri (T : ℕ) (c₀ p : ℤ) : ℝ := max 0 ((T : ℝ) - |((p - c₀ : ℤ) : ℝ)|)

/-- the transform `Σ_p (T − |p − c₀|)₊ e_M(ξ p)` -/
def x6_K (M T : ℕ) [NeZero M] (c₀ : ℤ) (ξ : ZMod M) : ℂ :=
  ∑ p ∈ Icc (c₀ - T) (c₀ + T), (x6_tri T c₀ p : ℂ) * ZMod.stdAddChar (ξ * (p : ZMod M))

/-- the periodised triangle on `ZMod M` -/
def x6_W (M T : ℕ) (c₀ : ℤ) (z : ZMod M) : ℝ :=
  ∑ y ∈ Icc (c₀ - T) (c₀ + T), if (y : ZMod M) - z = 0 then x6_tri T c₀ y else 0

/-- `Σ_{0 ≤ i < T} e_M(ξ i)` -/
def x6_D (M T : ℕ) [NeZero M] (ξ : ZMod M) : ℂ :=
  ∑ i ∈ Ico (0 : ℤ) T, ZMod.stdAddChar (ξ * (i : ZMod M))

/-- the quadratic phase `u·(a·z(z−1)/2 + b·z + c)` on `ZMod M` -/
def x6_q {M : ℕ} [Fact M.Prime] (u a b c z : ZMod M) : ZMod M := u * (a * (z * (z - 1) * 2⁻¹) + b * z + c)

/-! ## Counting: the triangle is a convolution of two intervals -/

lemma x6_card (T : ℕ) (c₀ p : ℤ) (hp : p ∈ Icc (c₀ - T) (c₀ + T)) :
    ((((Ico (0 : ℤ) T).filter (fun i => c₀ + i - p ∈ Ico (0 : ℤ) T)).card : ℕ) : ℝ) = x6_tri T c₀ p := by
  rw [mem_Icc] at hp
  have hk : |p - c₀| ≤ (T : ℤ) := abs_le.mpr ⟨by omega, by omega⟩
  have hc : ((((Ico (0 : ℤ) T).filter (fun i => c₀ + i - p ∈ Ico (0 : ℤ) T)).card : ℕ) : ℤ) =
      T - |p - c₀| := by
    rcases le_total 0 (p - c₀) with h | h
    · rw [abs_of_nonneg h]
      have hf : (Ico (0 : ℤ) T).filter (fun i => c₀ + i - p ∈ Ico (0 : ℤ) T) = Ico (p - c₀) T := by
        ext i; simp only [mem_filter, mem_Ico]; omega
      rw [hf, Int.card_Ico]; omega
    · rw [abs_of_nonpos h]
      have hf : (Ico (0 : ℤ) T).filter (fun i => c₀ + i - p ∈ Ico (0 : ℤ) T) = Ico 0 (T + (p - c₀)) := by
        ext i; simp only [mem_filter, mem_Ico]; omega
      rw [hf, Int.card_Ico]; omega
  have hk' : ((|p - c₀| : ℤ) : ℝ) ≤ ((T : ℤ) : ℝ) := by exact_mod_cast hk
  calc ((((Ico (0 : ℤ) T).filter (fun i => c₀ + i - p ∈ Ico (0 : ℤ) T)).card : ℕ) : ℝ)
        = (((((Ico (0 : ℤ) T).filter (fun i => c₀ + i - p ∈ Ico (0 : ℤ) T)).card : ℕ) : ℤ) : ℝ) :=
          (Int.cast_natCast _).symm
    _ = (((T : ℤ) - |p - c₀| : ℤ) : ℝ) := by rw [hc]
    _ = x6_tri T c₀ p := by
          unfold x6_tri
          push_cast at hk' ⊢
          rw [max_eq_right (by linarith)]

lemma x6_conv (T : ℕ) (c₀ : ℤ) (F : ℤ → ℂ) :
    ∑ p ∈ Icc (c₀ - T) (c₀ + T), (x6_tri T c₀ p : ℂ) * F p =
      ∑ i ∈ Ico (0 : ℤ) T, ∑ j ∈ Ico (0 : ℤ) T, F (c₀ + i - j) := by
  have key : ∀ p ∈ Icc (c₀ - T) (c₀ + T), (x6_tri T c₀ p : ℂ) * F p =
      ∑ i ∈ Ico (0 : ℤ) T, ∑ j ∈ Ico (0 : ℤ) T, if j = c₀ + i - p then F p else 0 := by
    intro p hp
    simp only [Finset.sum_ite_eq', Finset.sum_ite_eq]
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    congr 1
    rw [← x6_card T c₀ p hp]
    norm_cast
  rw [Finset.sum_congr rfl key, Finset.sum_comm]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have h : ∀ p : ℤ, (j = c₀ + i - p) ↔ (p = c₀ + i - j) := fun p => by omega
  simp only [h, Finset.sum_ite_eq', Finset.sum_ite_eq]
  rw [if_pos]
  simp only [mem_Ico] at hi hj
  simp only [mem_Icc]
  omega

lemma x6_cardIco (T : ℕ) : (Ico (0 : ℤ) T).card = T := by simp

lemma x6_sum_tri (T : ℕ) (c₀ : ℤ) : ∑ p ∈ Icc (c₀ - T) (c₀ + T), x6_tri T c₀ p = (T : ℝ) ^ 2 := by
  have h := x6_conv T c₀ (fun _ => 1)
  simp only [mul_one, Finset.sum_const, x6_cardIco, nsmul_eq_mul] at h
  have h' : ((∑ p ∈ Icc (c₀ - T) (c₀ + T), x6_tri T c₀ p : ℝ) : ℂ) = (((T : ℝ) ^ 2 : ℝ) : ℂ) := by
    rw [Complex.ofReal_sum, h]; push_cast; ring
  exact_mod_cast h'

/-! ## Additive characters of `ZMod M` -/

lemma x6_orth {M : ℕ} [NeZero M] (z : ZMod M) :
    ∑ r : ZMod M, ZMod.stdAddChar (r * z) = if z = 0 then (M : ℂ) else 0 := by
  rw [AddChar.sum_mulShift z (ZMod.isPrimitive_stdAddChar M), ZMod.card]
  split_ifs <;> simp

lemma x6_ind {M : ℕ} [NeZero M] (z : ZMod M) :
    (if z = 0 then (1 : ℂ) else 0) = (1 / M) * ∑ r : ZMod M, ZMod.stdAddChar (r * z) := by
  have hM : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne M)
  rw [x6_orth]
  split_ifs <;> simp [hM]

lemma x6_norm {M : ℕ} [NeZero M] (z : ZMod M) : ‖(ZMod.stdAddChar z : ℂ)‖ = 1 := by
  rw [ZMod.stdAddChar_apply]; exact Circle.norm_coe _

lemma x6_inv {M : ℕ} [NeZero M] (g : ZMod M → ℂ) (z : ZMod M) :
    g z = (1 / M) * ∑ ξ : ZMod M, (∑ y : ZMod M, g y * ZMod.stdAddChar (-(ξ * y))) *
      ZMod.stdAddChar (ξ * z) := by
  have hM : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne M)
  have h1 : ∀ ξ : ZMod M, (∑ y : ZMod M, g y * ZMod.stdAddChar (-(ξ * y))) * ZMod.stdAddChar (ξ * z) =
      ∑ y : ZMod M, g y * ZMod.stdAddChar (ξ * (z - y)) := by
    intro ξ
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl (fun y _ => ?_)
    rw [mul_assoc, ← AddChar.map_add_eq_mul, show -(ξ * y) + ξ * z = ξ * (z - y) by ring]
  rw [Finset.sum_congr rfl (fun ξ _ => h1 ξ), Finset.sum_comm]
  simp_rw [← Finset.mul_sum, x6_orth, sub_eq_zero]
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  field_simp

/-- the quadratic Gauss sum by differencing: `|Σ_z e(f(z))|² = M` when `f(z + d) − f(z)` is affine in `z`
with a slope vanishing only at `d = 0` -/
lemma x6_gauss {M : ℕ} [NeZero M] (f L R : ZMod M → ZMod M)
    (hf : ∀ z d, f (z + d) = f z + (L d * z + R d)) (hL : ∀ d, L d = 0 ↔ d = 0) :
    ‖∑ z : ZMod M, ZMod.stdAddChar (f z)‖ = √(M : ℝ) := by
  have hR : R 0 = 0 := by
    have h := hf 0 0
    rw [(hL 0).mpr rfl] at h
    simpa using h
  have hsq : (∑ z : ZMod M, ZMod.stdAddChar (f z)) * conj (∑ z : ZMod M, ZMod.stdAddChar (f z)) =
      (M : ℂ) := by
    rw [map_sum, Finset.sum_mul_sum, Finset.sum_comm]
    have h1 : ∀ z' : ZMod M, ∑ z : ZMod M, ZMod.stdAddChar (f z) * conj (ZMod.stdAddChar (f z')) =
        ∑ d : ZMod M, ZMod.stdAddChar (R d) * ZMod.stdAddChar (z' * L d) := by
      intro z'
      conv_lhs => rw [← Equiv.sum_comp (Equiv.addLeft z')]
      refine Finset.sum_congr rfl (fun d _ => ?_)
      show ZMod.stdAddChar (f (z' + d)) * conj (ZMod.stdAddChar (f z')) = _
      rw [← AddChar.map_neg_eq_conj, ← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul, hf]
      congr 1; ring
    simp_rw [h1]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, x6_orth, hL]
    simp [hR]
  rw [Complex.mul_conj'] at hsq
  have h2 : ‖∑ z : ZMod M, ZMod.stdAddChar (f z)‖ ^ 2 = (M : ℝ) := by exact_mod_cast hsq
  rw [← h2, Real.sqrt_sq (norm_nonneg _)]

/-- the `ℓ¹`-mass of the transform of a triangle of half-width `T ≤ M` is `M·T` -/
lemma x6_l1 {M : ℕ} [NeZero M] (T : ℕ) (hT : T ≤ M) (c₀ : ℤ) :
    ∑ ξ : ZMod M, ‖x6_K M T c₀ ξ‖ = (M : ℝ) * T := by
  have h1 : ∀ ξ : ZMod M, ‖x6_K M T c₀ ξ‖ = ‖x6_D M T ξ‖ ^ 2 := by
    intro ξ
    unfold x6_K
    rw [x6_conv T c₀ (fun p => ZMod.stdAddChar (ξ * (p : ZMod M)))]
    have : ∑ i ∈ Ico (0 : ℤ) T, ∑ j ∈ Ico (0 : ℤ) T, ZMod.stdAddChar (ξ * ((c₀ + i - j : ℤ) : ZMod M)) =
        ZMod.stdAddChar (ξ * (c₀ : ZMod M)) * (x6_D M T ξ * conj (x6_D M T ξ)) := by
      unfold x6_D
      rw [map_sum, Finset.sum_mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl (fun i _ => ?_)
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [← AddChar.map_neg_eq_conj, ← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul]
      congr 1; push_cast; ring
    rw [this, norm_mul, x6_norm, one_mul, norm_mul, Complex.norm_conj]
    ring
  have e1 : ∀ (ξ : ZMod M) (i j : ℤ), ZMod.stdAddChar (ξ * (i : ZMod M)) *
      conj (ZMod.stdAddChar (ξ * (j : ZMod M))) = ZMod.stdAddChar (ξ * ((i : ZMod M) - (j : ZMod M))) := by
    intro ξ i j
    rw [← AddChar.map_neg_eq_conj, ← AddChar.map_add_eq_mul]
    congr 1; ring
  have e2 : ∀ i : ℤ, ∑ ξ : ZMod M, ∑ j ∈ Ico (0 : ℤ) T, ZMod.stdAddChar (ξ * ((i : ZMod M) - (j : ZMod M))) =
      ∑ j ∈ Ico (0 : ℤ) T, ∑ ξ : ZMod M, ZMod.stdAddChar (ξ * ((i : ZMod M) - (j : ZMod M))) :=
    fun i => Finset.sum_comm
  have e3 : ∀ i ∈ Ico (0 : ℤ) T,
      ∑ j ∈ Ico (0 : ℤ) T, ∑ ξ : ZMod M, ZMod.stdAddChar (ξ * ((i : ZMod M) - (j : ZMod M))) = (M : ℂ) := by
    intro i hi
    rw [Finset.sum_eq_single i]
    · rw [x6_orth, if_pos (sub_self _)]
    · intro j hj hji
      rw [x6_orth, if_neg]
      intro h0
      have h0' : ((i - j : ℤ) : ZMod M) = 0 := by push_cast; exact h0
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h0'
      simp only [mem_Ico] at hi hj
      have := Int.eq_zero_of_abs_lt_dvd h0' (by rw [abs_lt]; constructor <;> omega)
      exact hji (by omega)
    · intro h; exact absurd hi h
  have h2 : ((∑ ξ : ZMod M, ‖x6_D M T ξ‖ ^ 2 : ℝ) : ℂ) = (M : ℂ) * T := by
    push_cast
    simp_rw [← Complex.mul_conj', x6_D, map_sum, Finset.sum_mul_sum, e1]
    rw [Finset.sum_comm, Finset.sum_congr rfl (fun i _ => e2 i), Finset.sum_congr rfl e3,
      Finset.sum_const, x6_cardIco, nsmul_eq_mul]
    ring
  have h3 : ∑ ξ : ZMod M, ‖x6_D M T ξ‖ ^ 2 = (M : ℝ) * T := by exact_mod_cast h2
  rw [Finset.sum_congr rfl (fun ξ _ => h1 ξ), h3]

/-! ## The `t`-sum at a nonzero frequency -/

lemma x6_two {M : ℕ} [Fact M.Prime] (hM2 : M ≠ 2) : (2 : ZMod M) ≠ 0 := by
  intro h
  have h' : ((2 : ℕ) : ZMod M) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_eq_zero_iff] at h'
  exact hM2 ((Nat.prime_dvd_prime_iff_eq (Fact.out : M.Prime) Nat.prime_two).mp h')

lemma x6_cast_half {M : ℕ} [Fact M.Prime] (h2 : (2 : ZMod M) ≠ 0) (t : ℤ) :
    ((t * (t - 1) / 2 : ℤ) : ZMod M) = (t : ZMod M) * ((t : ZMod M) - 1) * 2⁻¹ := by
  obtain ⟨k, hk⟩ := Int.even_mul_pred_self t
  have hq : t * (t - 1) / 2 = k := by rw [hk]; omega
  have hc : (t : ZMod M) * ((t : ZMod M) - 1) = (k : ZMod M) + k := by
    have := congrArg (fun z : ℤ => (z : ZMod M)) hk
    push_cast at this
    exact this
  rw [hq, hc]
  have hinv : (2 : ZMod M) * 2⁻¹ = 1 := mul_inv_cancel₀ h2
  linear_combination (-(k : ZMod M)) * hinv

lemma x6_swap {M : ℕ} [NeZero M] (s : Finset ℤ) (w : ℤ → ℂ) (G : ZMod M → ℂ) :
    ∑ t ∈ s, w t * ((1 / M) * ∑ ξ : ZMod M, G ξ * ZMod.stdAddChar (ξ * (t : ZMod M))) =
      (1 / M) * ∑ ξ : ZMod M, G ξ * ∑ t ∈ s, w t * ZMod.stdAddChar (ξ * (t : ZMod M)) := by
  simp only [Finset.mul_sum]
  conv_lhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun ξ _ => Finset.sum_congr rfl (fun t _ => ?_))
  ring

lemma x6_S1 {M : ℕ} [Fact M.Prime] [NeZero M] (hM2 : M ≠ 2) (T : ℕ) (hT : T ≤ M) (t₀ α β γ : ℤ)
    (hα : (α : ZMod M) ≠ 0) (u : ZMod M) (hu : u ≠ 0) :
    ‖∑ t ∈ Icc (t₀ - T) (t₀ + T), (x6_tri T t₀ t : ℂ) *
        ZMod.stdAddChar (u * ((α * (t * (t - 1) / 2) + β * t + γ : ℤ) : ZMod M))‖ ≤ √(M : ℝ) * T := by
  have h2 := x6_two (M := M) hM2
  have hinv2 : (2 : ZMod M) * 2⁻¹ = 1 := mul_inv_cancel₀ h2
  have hMpos : (0 : ℝ) < M := by exact_mod_cast (Fact.out : M.Prime).pos
  have hgt : ∀ t : ℤ, ZMod.stdAddChar (u * ((α * (t * (t - 1) / 2) + β * t + γ : ℤ) : ZMod M)) =
      ZMod.stdAddChar (x6_q u (α : ZMod M) β γ (t : ZMod M)) := by
    intro t; unfold x6_q; push_cast; rw [x6_cast_half h2]
  simp_rw [hgt]
  have hinv : ∀ t : ℤ, ZMod.stdAddChar (x6_q u (α : ZMod M) β γ (t : ZMod M)) =
      (1 / M) * ∑ ξ : ZMod M, (∑ y : ZMod M, ZMod.stdAddChar (x6_q u (α : ZMod M) β γ y) *
        ZMod.stdAddChar (-(ξ * y))) * ZMod.stdAddChar (ξ * (t : ZMod M)) :=
    fun t => x6_inv (fun z => ZMod.stdAddChar (x6_q u (α : ZMod M) β γ z)) _
  simp_rw [hinv]
  rw [x6_swap, norm_mul]
  have hG : ∀ ξ : ZMod M, ‖∑ y : ZMod M, ZMod.stdAddChar (x6_q u (α : ZMod M) β γ y) *
      ZMod.stdAddChar (-(ξ * y))‖ = √(M : ℝ) := by
    intro ξ
    simp_rw [← AddChar.map_add_eq_mul]
    refine x6_gauss (fun y => x6_q u (α : ZMod M) β γ y + -(ξ * y)) (fun d => u * α * d)
      (fun d => u * ((α : ZMod M) * (d * (d - 1) * 2⁻¹) + β * d) - ξ * d) ?_ ?_
    · intro z d
      simp only [x6_q]
      linear_combination (u * (α : ZMod M) * d * z) * hinv2
    · intro d; simp [hu, hα]
  have hn : ‖(1 : ℂ) / M‖ = 1 / M := by simp
  rw [hn]
  calc 1 / (M : ℝ) * ‖∑ ξ : ZMod M, _‖ ≤ 1 / M * ∑ ξ : ZMod M, √(M : ℝ) * ‖x6_K M T t₀ ξ‖ := by
        gcongr
        refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl (fun ξ _ => ?_)))
        rw [norm_mul, hG, x6_K]
    _ = √(M : ℝ) * T := by
        rw [← Finset.mul_sum, x6_l1 T hT t₀]
        field_simp

/-! ## The `p`-sum: `ℓ¹` over the frequencies -/

lemma x6_Wexp {M : ℕ} [NeZero M] (T : ℕ) (y₀ : ℤ) (z : ZMod M) :
    (x6_W M T y₀ z : ℂ) = (1 / M) * ∑ r : ZMod M, ZMod.stdAddChar (-(r * z)) * x6_K M T y₀ r := by
  unfold x6_W x6_K
  rw [Complex.ofReal_sum]
  have h1 : ∀ y : ℤ, ((if (y : ZMod M) - z = 0 then x6_tri T y₀ y else 0 : ℝ) : ℂ) =
      ∑ r : ZMod M, (1 / M) * ((x6_tri T y₀ y : ℂ) * ZMod.stdAddChar (r * ((y : ZMod M) - z))) := by
    intro y
    rw [← Finset.mul_sum, ← Finset.mul_sum, mul_left_comm, ← x6_ind]
    split_ifs <;> simp
  rw [Finset.sum_congr rfl (fun y _ => h1 y), Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun r _ => ?_)
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun y _ => ?_)
  rw [show r * ((y : ZMod M) - z) = -(r * z) + r * (y : ZMod M) by ring, AddChar.map_add_eq_mul]
  ring

lemma x6_S2form {M : ℕ} [NeZero M] (P : Finset ℤ) (w : ℤ → ℂ) (K3 : ZMod M → ℂ) (W : ZMod M → ℂ)
    (hW : ∀ z, W z = (1 / M) * ∑ r : ZMod M, ZMod.stdAddChar (-(r * z)) * K3 r) (c s u : ZMod M) :
    ∑ p ∈ P, w p * W (c + (p : ZMod M) * s) * ZMod.stdAddChar (-(u * (c + (p : ZMod M) * s))) =
      (1 / M) * ∑ r : ZMod M, K3 r * ZMod.stdAddChar (-((r + u) * c)) *
        ∑ p ∈ P, w p * ZMod.stdAddChar (-((r + u) * s) * (p : ZMod M)) := by
  have e : ∀ (r : ZMod M) (p : ℤ), ZMod.stdAddChar (-(r * (c + (p : ZMod M) * s))) *
      ZMod.stdAddChar (-(u * (c + (p : ZMod M) * s))) =
      ZMod.stdAddChar (-((r + u) * c)) * ZMod.stdAddChar (-((r + u) * s) * (p : ZMod M)) := by
    intro r p
    rw [← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul]
    congr 1; ring
  calc _ = ∑ p ∈ P, ∑ r : ZMod M, (1 / M) * (K3 r * ZMod.stdAddChar (-((r + u) * c)) *
          (w p * ZMod.stdAddChar (-((r + u) * s) * (p : ZMod M)))) := by
        refine Finset.sum_congr rfl (fun p _ => ?_)
        rw [hW, Finset.mul_sum, Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl (fun r _ => ?_)
        linear_combination ((1 / M) * w p * K3 r) * e r p
    _ = _ := by
        rw [Finset.sum_comm]
        simp only [Finset.mul_sum]

lemma x6_reidx {M : ℕ} [Fact M.Prime] [NeZero M] (T : ℕ) (c₀ : ℤ) (r s : ZMod M) (hs : s ≠ 0) :
    ∑ u : ZMod M, ‖x6_K M T c₀ (-((r + u) * s))‖ = ∑ v : ZMod M, ‖x6_K M T c₀ v‖ := by
  refine Fintype.sum_bijective (fun u => -((r + u) * s)) ?_ _ _ (fun u => rfl)
  rw [← Finite.injective_iff_bijective]
  intro u u' h
  have h' : (r + u) * s = (r + u') * s := neg_inj.mp h
  exact add_left_cancel (mul_right_cancel₀ hs h')

lemma x6_S2 {M : ℕ} [Fact M.Prime] [NeZero M] (T₂ T₃ : ℕ) (h2 : T₂ ≤ M) (h3 : T₃ ≤ M) (p₀ y₀ : ℤ)
    (c s : ZMod M) (hs : s ≠ 0) :
    ∑ u : ZMod M, ‖∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), (x6_tri T₂ p₀ p : ℂ) *
        (x6_W M T₃ y₀ (c + (p : ZMod M) * s) : ℂ) * ZMod.stdAddChar (-(u * (c + (p : ZMod M) * s)))‖ ≤
      (M : ℝ) * T₂ * T₃ := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast (Fact.out : M.Prime).pos
  have hform : ∀ u : ZMod M, ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), (x6_tri T₂ p₀ p : ℂ) *
        (x6_W M T₃ y₀ (c + (p : ZMod M) * s) : ℂ) * ZMod.stdAddChar (-(u * (c + (p : ZMod M) * s))) =
      (1 / M) * ∑ r : ZMod M, x6_K M T₃ y₀ r * ZMod.stdAddChar (-((r + u) * c)) *
        x6_K M T₂ p₀ (-((r + u) * s)) :=
    fun u => x6_S2form (Icc (p₀ - T₂) (p₀ + T₂)) (fun p => (x6_tri T₂ p₀ p : ℂ)) (x6_K M T₃ y₀)
      (fun z => (x6_W M T₃ y₀ z : ℂ)) (fun z => x6_Wexp T₃ y₀ z) c s u
  have hn : ‖(1 : ℂ) / M‖ = 1 / M := by simp
  calc _ = ∑ u : ZMod M, ‖(1 / M : ℂ) * ∑ r : ZMod M, x6_K M T₃ y₀ r *
          ZMod.stdAddChar (-((r + u) * c)) * x6_K M T₂ p₀ (-((r + u) * s))‖ :=
        Finset.sum_congr rfl (fun u _ => by rw [hform u])
    _ ≤ ∑ u : ZMod M, 1 / (M : ℝ) * ∑ r : ZMod M,
          ‖x6_K M T₃ y₀ r‖ * ‖x6_K M T₂ p₀ (-((r + u) * s))‖ := by
        refine Finset.sum_le_sum (fun u _ => ?_)
        rw [norm_mul, hn]
        gcongr
        refine (norm_sum_le _ _).trans (le_of_eq (Finset.sum_congr rfl (fun r _ => ?_)))
        rw [norm_mul, norm_mul, x6_norm, mul_one]
    _ = 1 / (M : ℝ) * ∑ r : ZMod M, ‖x6_K M T₃ y₀ r‖ *
          ∑ u : ZMod M, ‖x6_K M T₂ p₀ (-((r + u) * s))‖ := by
        rw [← Finset.mul_sum, Finset.sum_comm]
        congr 1
        refine Finset.sum_congr rfl (fun r _ => ?_)
        rw [Finset.mul_sum]
    _ = 1 / (M : ℝ) * ∑ r : ZMod M, ‖x6_K M T₃ y₀ r‖ * ((M : ℝ) * T₂) := by
        congr 1
        refine Finset.sum_congr rfl (fun r _ => ?_)
        rw [x6_reidx T₂ p₀ r s hs, x6_l1 T₂ h2 p₀]
    _ = 1 / (M : ℝ) * (((M : ℝ) * T₃) * ((M : ℝ) * T₂)) := by
        rw [← Finset.sum_mul, x6_l1 T₃ h3 y₀]
    _ = (M : ℝ) * T₂ * T₃ := by
        field_simp

/-! ## Assembly -/

lemma x6_expand {M : ℕ} [NeZero M] (S P : Finset ℤ) (a b : ℤ → ℂ) (q y : ℤ → ZMod M) :
    ∑ t ∈ S, ∑ p ∈ P, a t * b p * (if q t - y p = 0 then (1 : ℂ) else 0) =
      (1 / M) * ∑ u : ZMod M, (∑ t ∈ S, a t * ZMod.stdAddChar (u * q t)) *
        (∑ p ∈ P, b p * ZMod.stdAddChar (-(u * y p))) := by
  calc _ = ∑ t ∈ S, ∑ p ∈ P, ∑ u : ZMod M, (1 / M) * ((a t * ZMod.stdAddChar (u * q t)) *
          (b p * ZMod.stdAddChar (-(u * y p)))) := by
        refine Finset.sum_congr rfl (fun t _ => Finset.sum_congr rfl (fun p _ => ?_))
        rw [x6_ind, Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl (fun u _ => ?_)
        rw [show u * (q t - y p) = u * q t + -(u * y p) by ring, AddChar.map_add_eq_mul]
        ring
    _ = ∑ u : ZMod M, ∑ t ∈ S, ∑ p ∈ P, (1 / M) * ((a t * ZMod.stdAddChar (u * q t)) *
          (b p * ZMod.stdAddChar (-(u * y p)))) :=
        (Finset.sum_congr rfl (fun t _ => Finset.sum_comm)).trans Finset.sum_comm
    _ = _ := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl (fun u _ => ?_)
        rw [Finset.sum_mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl (fun t _ => ?_)
        rw [Finset.mul_sum]

lemma x6_split {M : ℕ} [NeZero M] (S₁ S₂ : ZMod M → ℂ) (A0 Z : ℂ) (h0 : S₁ 0 * S₂ 0 = A0 * Z)
    (B₁ B₂ : ℝ) (hB₁ : 0 ≤ B₁) (h1 : ∀ u, u ≠ 0 → ‖S₁ u‖ ≤ B₁) (h2 : ∑ u, ‖S₂ u‖ ≤ B₂) :
    ‖(1 / M) * ∑ u : ZMod M, S₁ u * S₂ u - (A0 / M) * Z‖ ≤ B₁ * B₂ / M := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)
  have e1 : ∀ u : ZMod M, S₁ u * S₂ u =
      (if u = 0 then S₁ 0 * S₂ 0 else 0) + (if u = 0 then 0 else S₁ u) * S₂ u := by
    intro u
    by_cases h : u = 0
    · subst h; simp
    · simp [h]
  have e : (1 / M) * ∑ u : ZMod M, S₁ u * S₂ u - (A0 / M) * Z =
      (1 / M) * ∑ u : ZMod M, (if u = 0 then 0 else S₁ u) * S₂ u := by
    rw [Finset.sum_congr rfl (fun u _ => e1 u), Finset.sum_add_distrib]
    simp only [Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, if_true, h0]
    ring
  rw [e, norm_mul]
  have hn : ‖(1 : ℂ) / M‖ = 1 / M := by simp
  rw [hn]
  have h3 : ‖∑ u : ZMod M, (if u = 0 then 0 else S₁ u) * S₂ u‖ ≤ B₁ * B₂ := by
    calc _ ≤ ∑ u : ZMod M, ‖(if u = 0 then 0 else S₁ u) * S₂ u‖ := norm_sum_le _ _
      _ ≤ ∑ u : ZMod M, B₁ * ‖S₂ u‖ := by
          refine Finset.sum_le_sum (fun u _ => ?_)
          rw [norm_mul]
          refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
          split_ifs with h
          · simpa using hB₁
          · exact h1 u h
      _ = B₁ * ∑ u : ZMod M, ‖S₂ u‖ := by rw [Finset.mul_sum]
      _ ≤ B₁ * B₂ := mul_le_mul_of_nonneg_left h2 hB₁
  calc 1 / (M : ℝ) * _ ≤ 1 / M * (B₁ * B₂) := mul_le_mul_of_nonneg_left h3 (by positivity)
    _ = B₁ * B₂ / M := by ring

lemma x6_core {M : ℕ} [NeZero M] (S P : Finset ℤ) (a b : ℤ → ℂ) (q y : ℤ → ZMod M) (A0 B₁ B₂ : ℝ)
    (hB₁ : 0 ≤ B₁) (hA : ∑ t ∈ S, a t = (A0 : ℂ))
    (h1 : ∀ u : ZMod M, u ≠ 0 → ‖∑ t ∈ S, a t * ZMod.stdAddChar (u * q t)‖ ≤ B₁)
    (h2 : ∑ u : ZMod M, ‖∑ p ∈ P, b p * ZMod.stdAddChar (-(u * y p))‖ ≤ B₂) :
    ‖∑ t ∈ S, ∑ p ∈ P, a t * b p * (if q t - y p = 0 then (1 : ℂ) else 0) -
        ((A0 : ℂ) / M) * ∑ p ∈ P, b p‖ ≤ B₁ * B₂ / M := by
  rw [x6_expand]
  exact x6_split (fun u => ∑ t ∈ S, a t * ZMod.stdAddChar (u * q t))
    (fun u => ∑ p ∈ P, b p * ZMod.stdAddChar (-(u * y p))) (A0 : ℂ) (∑ p ∈ P, b p)
    (by simp only [zero_mul, neg_zero, AddChar.map_zero_eq_one, mul_one, hA]) B₁ B₂ hB₁ h1 h2

theorem x6_main {M : ℕ} [Fact M.Prime] [NeZero M] (hM2 : M ≠ 2) {T₁ T₂ T₃ : ℕ} (h1 : T₁ ≤ M)
    (h2 : T₂ ≤ M) (h3 : T₃ ≤ M) (t₀ p₀ y₀ α β γ c s : ℤ) (hα : (α : ZMod M) ≠ 0)
    (hs : (s : ZMod M) ≠ 0) :
    |(∑ t ∈ Icc (t₀ - T₁) (t₀ + T₁), ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂),
        if ((α * (t * (t - 1) / 2) + β * t + γ : ℤ) : ZMod M) - ((c : ZMod M) + (p : ZMod M) * s) = 0
        then x6_tri T₁ t₀ t * x6_tri T₂ p₀ p * x6_W M T₃ y₀ ((c : ZMod M) + (p : ZMod M) * s) else 0) -
      ((T₁ : ℝ) ^ 2 / M) * ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂),
        x6_tri T₂ p₀ p * x6_W M T₃ y₀ ((c : ZMod M) + (p : ZMod M) * s)| ≤
      √(M : ℝ) * T₁ * T₂ * T₃ := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast (Fact.out : M.Prime).pos
  have hA : ∑ t ∈ Icc (t₀ - T₁) (t₀ + T₁), (x6_tri T₁ t₀ t : ℂ) = (((T₁ : ℝ) ^ 2 : ℝ) : ℂ) := by
    rw [← Complex.ofReal_sum, x6_sum_tri]
  have key := x6_core (Icc (t₀ - T₁) (t₀ + T₁)) (Icc (p₀ - T₂) (p₀ + T₂))
    (fun t => (x6_tri T₁ t₀ t : ℂ))
    (fun p => (x6_tri T₂ p₀ p : ℂ) * (x6_W M T₃ y₀ ((c : ZMod M) + (p : ZMod M) * s) : ℂ))
    (fun t => ((α * (t * (t - 1) / 2) + β * t + γ : ℤ) : ZMod M))
    (fun p => (c : ZMod M) + (p : ZMod M) * s) ((T₁ : ℝ) ^ 2) (√(M : ℝ) * T₁) ((M : ℝ) * T₂ * T₃)
    (by positivity) hA (fun u hu => x6_S1 hM2 T₁ h1 t₀ α β γ hα u hu)
    (x6_S2 T₂ T₃ h2 h3 p₀ y₀ (c : ZMod M) (s : ZMod M) hs)
  rw [← Real.norm_eq_abs, ← Complex.norm_real]
  refine le_of_eq_of_le ?_ (key.trans (le_of_eq ?_))
  · congr 1
    push_cast
    congr 1
    refine Finset.sum_congr rfl (fun t _ => Finset.sum_congr rfl (fun p _ => ?_))
    split_ifs <;> push_cast <;> ring
  · field_simp

lemma x6_cond {M : ℕ} (a : ℤ) : a % (M : ℤ) = 0 ↔ (a : ZMod M) = 0 := by
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd, Int.dvd_iff_emod_eq_zero]

/-- X6 `lemmaR` (XII7 §6 Lemma R): exact counting on a rectangle modulo an odd prime (frozen statement) -/
theorem lemmaR {M : ℕ} (hM : M.Prime) (hM2 : M ≠ 2) {α β γ s c : ℤ} (hα : ¬ (M : ℤ) ∣ α) (hs : ¬ (M : ℤ) ∣ s)
    {T₁ T₂ T₃ : ℕ} (h1 : 1 ≤ T₁) (h1' : T₁ ≤ M) (h2 : 1 ≤ T₂) (h2' : T₂ ≤ M) (h3 : 1 ≤ T₃) (h3' : T₃ ≤ M)
    (t₀ p₀ y₀ : ℤ) :
    let Q : ℤ → ℤ := fun t => α * (t * (t - 1) / 2) + β * t + γ
    let w₁ : ℤ → ℝ := fun t => max 0 ((T₁ : ℝ) - |((t - t₀ : ℤ) : ℝ)|)
    let w₂ : ℤ → ℝ := fun p => max 0 ((T₂ : ℝ) - |((p - p₀ : ℤ) : ℝ)|)
    let w₃ : ℤ → ℝ := fun y => ∑ y' ∈ Finset.Icc (y₀ - T₃) (y₀ + T₃),
      if (y' - y) % (M : ℤ) = 0 then max 0 ((T₃ : ℝ) - |((y' - y₀ : ℤ) : ℝ)|) else 0
    |(∑ t ∈ Finset.Icc (t₀ - T₁) (t₀ + T₁), ∑ p ∈ Finset.Icc (p₀ - T₂) (p₀ + T₂),
        if (Q t - c - p * s) % (M : ℤ) = 0 then w₁ t * w₂ p * w₃ (Q t) else 0) -
      ((T₁ : ℝ) ^ 2 / M) * ∑ p ∈ Finset.Icc (p₀ - T₂) (p₀ + T₂), w₂ p * w₃ (c + p * s)| ≤
      √(M : ℝ) * T₁ * T₂ * T₃ := by
  intro Q w₁ w₂ w₃
  haveI := Fact.mk hM
  haveI : NeZero M := ⟨hM.ne_zero⟩
  have hα' : (α : ZMod M) ≠ 0 := by rwa [Ne, ZMod.intCast_zmod_eq_zero_iff_dvd]
  have hs' : (s : ZMod M) ≠ 0 := by rwa [Ne, ZMod.intCast_zmod_eq_zero_iff_dvd]
  have hw₃ : ∀ y : ℤ, w₃ y = x6_W M T₃ y₀ (y : ZMod M) := by
    intro y
    simp only [w₃, x6_W, x6_tri, x6_cond, Int.cast_sub]
  have key := x6_main hM2 h1' h2' h3' t₀ p₀ y₀ α β γ c s hα' hs'
  refine le_of_eq_of_le ?_ key
  congr 2
  · refine Finset.sum_congr rfl (fun t _ => Finset.sum_congr rfl (fun p _ => ?_))
    have hiff : (Q t - c - p * s) % (M : ℤ) = 0 ↔
        ((α * (t * (t - 1) / 2) + β * t + γ : ℤ) : ZMod M) - ((c : ZMod M) + (p : ZMod M) * s) = 0 := by
      rw [x6_cond]
      simp only [Q]
      push_cast
      constructor <;> intro h <;> linear_combination h
    by_cases hc : (Q t - c - p * s) % (M : ℤ) = 0
    · have hq : ((Q t : ℤ) : ZMod M) = (c : ZMod M) + (p : ZMod M) * s := by
        have h := hiff.mp hc
        simp only [Q]
        linear_combination h
      rw [if_pos hc, if_pos (hiff.mp hc), hw₃, hq]
      rfl
    · rw [if_neg hc, if_neg (fun h => hc (hiff.mpr h))]
  · congr 1
    refine Finset.sum_congr rfl (fun p _ => ?_)
    rw [hw₃, Int.cast_add, Int.cast_mul]
    rfl

end

end F12S.R10
