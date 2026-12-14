import F12.Trig
import F12.Expsum
import F12.Split

/-!
# The resonant certificate at a prime modulus (BLUEPRINT-F12 §3.6; XII7 Theorem 1 with `G = 1`,
Corollary P1; XII5 Lemmas 5, 6)

Data: index sets `I, J` (the two half-samples), integers `α i`, `β j` in `[0, b)`, injective on
`I` resp. `J`; square digits `Y i j ≡ A + α i - β j (mod b)`; the cube window
`k₀ + k' - k''`, `k', k'' < T`.  If no cube digit of the window equals a `Y i j`, the three resonant
frequencies must carry the mass.
-/

namespace F12

open Finset WeylTop

/-- `Re e(t) = cos(2πt)` -/
theorem ee_re (t : ℝ) : (ee t).re = Real.cos (2 * Real.pi * t) := by
  rw [ee_eq, mul_comm]
  exact Complex.exp_ofReal_mul_I_re _

/-- `|Σ e(a_i)|² = Σ_{i,i'} cos(2π(a_i - a_i'))` -/
theorem norm_sq_sum_ee (s : Finset ℕ) (a : ℕ → ℝ) :
    ‖∑ i ∈ s, ee (a i)‖ ^ 2 = ∑ i ∈ s, ∑ i' ∈ s, Real.cos (2 * Real.pi * (a i - a i')) := by
  rw [Complex.sq_norm, ← Complex.ofReal_re (Complex.normSq _), ← Complex.mul_conj, map_sum,
    Finset.sum_mul_sum, Complex.re_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Complex.re_sum]
  refine Finset.sum_congr rfl fun i' _ => ?_
  rw [ee_mul_conj, ee_re]

/-- the off-diagonal terms of the mass sum are non-positive -/
theorem Psi_diff_nonpos {b : ℕ} (hb : 2 ≤ b) {u v : ℕ} (hu : u < b) (hv : v < b) (huv : u ≠ v) :
    Psi b (((u : ℝ) - v) / b) ≤ 0 := by
  apply Psi_nonpos hb
  have hd : ¬ (b : ℤ) ∣ ((u : ℤ) - v) := by
    intro hdvd
    have habs : |((u : ℤ) - v)| < b := by
      rw [abs_lt]; constructor <;> omega
    have := Int.eq_zero_of_abs_lt_dvd hdvd habs
    omega
  have := cos_lt_of_not_dvd hb hd
  push_cast at this
  exact this

/-- the double sum of `Ψ` over differences of distinct digits is at most the number of digits -/
theorem sum_Psi_diff_le {b : ℕ} (hb : 2 ≤ b) (I : Finset ℕ) (α : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b) :
    ∑ i ∈ I, ∑ i' ∈ I, Psi b (((α i : ℝ) - α i') / b) ≤ I.card := by
  have h1 : ∀ i ∈ I, ∑ i' ∈ I, Psi b (((α i : ℝ) - α i') / b) ≤ 1 := by
    intro i hi
    rw [← Finset.add_sum_erase I _ hi, sub_self, zero_div, Psi_zero hb]
    have : ∑ i' ∈ I.erase i, Psi b (((α i : ℝ) - α i') / b) ≤ 0 := by
      refine Finset.sum_nonpos fun i' hi' => ?_
      have hne : i' ≠ i := Finset.ne_of_mem_erase hi'
      have hi'I : i' ∈ I := Finset.mem_of_mem_erase hi'
      refine Psi_diff_nonpos hb (hα' i hi) (hα' i' hi'I) fun heq => hne ?_
      exact (hα i hi i' hi'I heq).symm
    linarith
  calc _ ≤ ∑ _i ∈ I, (1 : ℝ) := Finset.sum_le_sum h1
    _ = I.card := by simp

/-- the mass identity: `Σ_{i,i'} Ψ((α_i - α_i')/b) = c₀ |I|² + 2 Σ_h c_h |P(h)|²` -/
theorem sum_Psi_diff_eq {b : ℕ} (I : Finset ℕ) (α : ℕ → ℕ) :
    ∑ i ∈ I, ∑ i' ∈ I, Psi b (((α i : ℝ) - α i') / b)
      = ct b 0 * (I.card : ℝ) ^ 2 + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h *
          ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ ^ 2 := by
  simp only [norm_sq_sum_ee, Psi, Finset.sum_add_distrib, Finset.mul_sum]
  refine congrArg₂ (· + ·) ?_ ?_
  · simp only [Finset.sum_const, nsmul_eq_mul]; ring
  · rw [Finset.sum_congr rfl fun i _ => Finset.sum_comm, Finset.sum_comm]
    refine Finset.sum_congr rfl fun h _ => ?_
    refine Finset.sum_congr rfl fun i _ => ?_
    refine Finset.sum_congr rfl fun i' _ => ?_
    refine congrArg (fun t => 2 * (ct b h * t)) ?_
    rw [← Real.cos_neg]
    congr 1
    ring

/-- the mass lemma (XII5 Lemma 5): `Σ_{h=1}^{2b-2} c_h |Σ_{i∈I} e(-h α_i / b)|² ≤ |I|/2` -/
theorem mass {b : ℕ} (hb : 2 ≤ b) (I : Finset ℕ) (α : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b) :
    ∑ h ∈ Icc 1 (2 * b - 2), ct b h * ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ ^ 2
      ≤ (I.card : ℝ) / 2 := by
  have h1 := sum_Psi_diff_le hb I α hα hα'
  rw [sum_Psi_diff_eq] at h1
  have h0 : 0 ≤ ct b 0 := ct_nonneg hb (by omega)
  have h2 : 0 ≤ ct b 0 * (I.card : ℝ) ^ 2 := by positivity
  linarith

/-- the rectangle sum factorises in modulus -/
theorem Vs_norm {b : ℕ} (hb : 2 ≤ b) (I J : Finset ℕ) (α β : ℕ → ℕ) (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j)) (h : ℕ) :
    ‖∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b))‖
      = ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖ * ‖∑ j ∈ J, ee (-((h : ℝ) * (β j : ℝ) / b))‖ := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  have hpt : ∀ i ∈ I, ∀ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b))
      = ee (-((h : ℝ) * (A : ℝ) / b)) * (ee (-((h : ℝ) * (α i : ℝ) / b))
          * (starRingEnd ℂ) (ee (-((h : ℝ) * (β j : ℝ) / b)))) := by
    intro i hi j hj
    obtain ⟨t, ht⟩ := hY i hi j hj
    have htR : (Y i j : ℝ) = A + α i - β j + b * t := by
      have := congrArg (fun z : ℤ => (z : ℝ)) ht
      push_cast at this
      linarith
    rw [ee_mul_conj, ← ee_add]
    have : -((h : ℝ) * (Y i j : ℝ) / b)
        = (-((h : ℝ) * (A : ℝ) / b) + (-((h : ℝ) * (α i : ℝ) / b) - -((h : ℝ) * (β j : ℝ) / b)))
          + ((-((h : ℤ) * t) : ℤ) : ℝ) := by
      rw [htR]; push_cast; field_simp; ring
    rw [this, ee_add, ee_intCast, mul_one]
  have hsum : ∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b))
      = ee (-((h : ℝ) * (A : ℝ) / b)) * ((∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b)))
          * (starRingEnd ℂ) (∑ j ∈ J, ee (-((h : ℝ) * (β j : ℝ) / b)))) := by
    rw [map_sum, Finset.sum_mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j hj => hpt i hi j hj
  rw [hsum, norm_mul, norm_mul, norm_ee, Complex.norm_conj, one_mul]

/-- one frequency of `Ψ` at a shifted phase, as the real part of a product of three exponentials -/
theorem cos_shift_eq_re {b : ℕ} (hb : 2 ≤ b) (h : ℕ) (φ y : ℝ) :
    Real.cos (2 * Real.pi * h * (φ - (y + 1 / 2) / b))
      = (ee (-((h : ℝ) / (2 * b))) * (ee (-((h : ℝ) * y / b)) * ee ((h : ℝ) * φ))).re := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  rw [← ee_add, ← ee_add, ee_re]
  congr 1
  field_simp
  ring

/-- the pointwise expansion of `Ψ` at a shifted phase -/
theorem Psi_shift_eq {b : ℕ} (hb : 2 ≤ b) (φ y : ℝ) :
    Psi b (φ - (y + 1 / 2) / b)
      = ct b 0 + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h *
          (ee (-((h : ℝ) / (2 * b))) * (ee (-((h : ℝ) * y / b)) * ee ((h : ℝ) * φ))).re := by
  unfold Psi
  congr 2
  refine Finset.sum_congr rfl fun h _ => ?_
  rw [cos_shift_eq_re hb]

/-- moving an innermost fifth sum outside four nested sums -/
theorem sum5_comm {M : Type*} [AddCommMonoid M] (s₁ s₂ s₃ s₄ s₅ : Finset ℕ)
    (f : ℕ → ℕ → ℕ → ℕ → ℕ → M) :
    ∑ a ∈ s₁, ∑ b ∈ s₂, ∑ c ∈ s₃, ∑ d ∈ s₄, ∑ h ∈ s₅, f h a b c d
      = ∑ h ∈ s₅, ∑ a ∈ s₁, ∑ b ∈ s₂, ∑ c ∈ s₃, ∑ d ∈ s₄, f h a b c d := by
  calc _ = ∑ a ∈ s₁, ∑ b ∈ s₂, ∑ c ∈ s₃, ∑ h ∈ s₅, ∑ d ∈ s₄, f h a b c d :=
        sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_comm
    _ = ∑ a ∈ s₁, ∑ b ∈ s₂, ∑ h ∈ s₅, ∑ c ∈ s₃, ∑ d ∈ s₄, f h a b c d :=
        sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_comm
    _ = ∑ a ∈ s₁, ∑ h ∈ s₅, ∑ b ∈ s₂, ∑ c ∈ s₃, ∑ d ∈ s₄, f h a b c d :=
        sum_congr rfl fun _ _ => sum_comm
    _ = _ := sum_comm

/-- expansion of the averaged minorant into frequencies -/
theorem psi_expand {b x T : ℕ} (hb : 2 ≤ b) (I J : Finset ℕ) (Y : ℕ → ℕ → ℕ) (k₀ : ℤ) :
    ∑ i ∈ I, ∑ j ∈ J, ∑ k' ∈ range T, ∑ k'' ∈ range T,
        Psi b (phase (b - 1) x (k₀ + k' - k'') - ((Y i j : ℝ) + 1 / 2) / b)
      = ct b 0 * (I.card * J.card * (T : ℝ) ^ 2)
        + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h *
            (ee (-((h : ℝ) / (2 * b))) * (∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b)))
              * ∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))).re := by
  -- the right-hand side, frequency by frequency, as a sum over the four indices
  have hR : ∀ h : ℕ, (ee (-((h : ℝ) / (2 * b))) * (∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b)))
        * ∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))).re
      = ∑ i ∈ I, ∑ j ∈ J, ∑ k' ∈ range T, ∑ k'' ∈ range T,
          (ee (-((h : ℝ) / (2 * b))) * (ee (-((h : ℝ) * (Y i j : ℝ) / b))
            * ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k'')))).re := by
    intro h
    rw [mul_assoc]
    simp only [Finset.sum_mul]
    simp only [Finset.mul_sum, Complex.re_sum]
  -- the left-hand side, pointwise
  have hL : ∀ (i j : ℕ) (k' k'' : ℕ),
      Psi b (phase (b - 1) x (k₀ + k' - k'') - ((Y i j : ℝ) + 1 / 2) / b)
        = ct b 0 + ∑ h ∈ Icc 1 (2 * b - 2), 2 * (ct b h *
          (ee (-((h : ℝ) / (2 * b))) * (ee (-((h : ℝ) * (Y i j : ℝ) / b))
            * ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k'')))).re) := by
    intro i j k' k''
    rw [Psi_shift_eq hb, Finset.mul_sum]
  simp only [hR]
  simp only [hL, Finset.sum_add_distrib, Finset.mul_sum]
  refine congrArg₂ (· + ·) ?_ (sum5_comm _ _ _ _ _ _)
  simp only [Finset.sum_const, card_range, nsmul_eq_mul]
  ring

/-- (cert, step 1) every term of the averaged minorant is non-positive when no cube digit of the
window equals a square digit -/
theorem cert_sum_nonpos {b x T : ℕ} (hb : 2 ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (I J : Finset ℕ) (Y : ℕ → ℕ → ℕ) (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b) (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < T, ∀ k'' < T, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    ∑ i ∈ I, ∑ j ∈ J, ∑ k' ∈ range T, ∑ k'' ∈ range T,
        Psi b (phase (b - 1) x (k₀ + k' - k'') - ((Y i j : ℝ) + 1 / 2) / b) ≤ 0 := by
  refine Finset.sum_nonpos fun i hi => Finset.sum_nonpos fun j hj =>
    Finset.sum_nonpos fun k' hk' => Finset.sum_nonpos fun k'' hk'' => ?_
  apply Psi_nonpos hb
  refine cos_lt_of_digit_ne hb (hY i hi j hj) (fun z => phase_not_int hp hx _ z) ?_
  rw [← cubeDig_eq_floor hb]
  exact hne i hi j hj k' (Finset.mem_range.1 hk') k'' (Finset.mem_range.1 hk'')

/-- (cert, step 2) from the sign and the expansion to a bound by moduli, abstractly -/
theorem freq_abstract (H : Finset ℕ) (c : ℕ → ℝ) (E V U : ℕ → ℂ) {S N c₀ : ℝ}
    (hS : S = c₀ * N + 2 * ∑ h ∈ H, c h * (E h * V h * U h).re) (hS0 : S ≤ 0)
    (hc : ∀ h ∈ H, 0 ≤ c h) (hE : ∀ h, ‖E h‖ = 1) :
    c₀ * N ≤ 2 * ∑ h ∈ H, c h * (‖V h‖ * ‖U h‖) := by
  have key : ∀ h ∈ H, -(c h * (E h * V h * U h).re) ≤ c h * (‖V h‖ * ‖U h‖) := by
    intro h hh
    have h1 : -(E h * V h * U h).re ≤ ‖V h‖ * ‖U h‖ := by
      have := Complex.abs_re_le_norm (E h * V h * U h)
      rw [norm_mul, norm_mul, hE, one_mul] at this
      linarith [neg_abs_le (E h * V h * U h).re]
    have := mul_le_mul_of_nonneg_left h1 (hc h hh)
    linarith
  have := Finset.sum_le_sum key
  rw [Finset.sum_neg_distrib] at this
  linarith

/-- (cert, step 5) the three kinds of frequency, abstractly -/
theorem split_abstract (H : Finset ℕ) (r t : ℕ) (hr : r ∈ H) (ht : t ∈ H) (hrt : r ≠ t)
    (c P Q V U : ℕ → ℝ) {K nI nJ T2 D : ℝ} (hK : 0 ≤ K)
    (hc : ∀ h ∈ H, 0 ≤ c h) (hP : ∀ h, 0 ≤ P h) (hQ : ∀ h, 0 ≤ Q h) (hU : ∀ h, 0 ≤ U h)
    (hV : ∀ h, V h = P h * Q h)
    (hmP : ∑ h ∈ H, c h * P h ^ 2 ≤ nI / 2) (hmQ : ∑ h ∈ H, c h * Q h ^ 2 ≤ nJ / 2)
    (hG : ∀ h ∈ H, h ≠ r → h ≠ t → U h ≤ K)
    (hUr : U r = D) (hVt : V t ≤ nI * nJ) (hUt : U t ≤ T2) :
    2 * ∑ h ∈ H, c h * (V h * U h)
      ≤ K * (nI + nJ) / 2 + 2 * c r * P r * Q r * D + 2 * c t * (nI * nJ * T2) := by
  have htr : t ∈ H.erase r := Finset.mem_erase.2 ⟨hrt.symm, ht⟩
  rw [← Finset.add_sum_erase H _ hr, ← Finset.add_sum_erase _ _ htr]
  set R := (H.erase r).erase t with hR
  have hRH : R ⊆ H := (Finset.erase_subset _ _).trans (Finset.erase_subset _ _)
  have hcPQ : ∀ h ∈ H, 0 ≤ c h * (P h * Q h) := fun h hh =>
    mul_nonneg (hc h hh) (mul_nonneg (hP h) (hQ h))
  have hrest : ∑ h ∈ R, c h * (V h * U h) ≤ K * ∑ h ∈ H, c h * (P h * Q h) := by
    calc ∑ h ∈ R, c h * (V h * U h) ≤ ∑ h ∈ R, K * (c h * (P h * Q h)) := by
          refine Finset.sum_le_sum fun h hh => ?_
          have hhR := hh
          rw [hR, Finset.mem_erase, Finset.mem_erase] at hhR
          rw [hV]
          have := mul_le_mul_of_nonneg_left (hG h hhR.2.2 hhR.2.1 hhR.1) (hcPQ h hhR.2.2)
          linarith
      _ = K * ∑ h ∈ R, c h * (P h * Q h) := by rw [Finset.mul_sum]
      _ ≤ K * ∑ h ∈ H, c h * (P h * Q h) :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum_of_subset_of_nonneg hRH
            fun h hh _ => hcPQ h hh) hK
  have hcross : ∑ h ∈ H, c h * (P h * Q h) ≤ (nI + nJ) / 4 := by
    have : ∑ h ∈ H, c h * (P h * Q h) ≤ ∑ h ∈ H, (c h * P h ^ 2 + c h * Q h ^ 2) / 2 := by
      refine Finset.sum_le_sum fun h hh => ?_
      have := mul_le_mul_of_nonneg_left (two_mul_le_add_sq (P h) (Q h)) (hc h hh)
      linarith
    rw [← Finset.sum_div, Finset.sum_add_distrib] at this
    linarith
  have hgr : c r * (V r * U r) = c r * P r * Q r * D := by rw [hV, hUr]; ring
  have hgt : c t * (V t * U t) ≤ c t * (nI * nJ * T2) := by
    apply mul_le_mul_of_nonneg_left _ (hc t ht)
    have hVt0 : 0 ≤ V t := by rw [hV]; exact mul_nonneg (hP t) (hQ t)
    exact mul_le_mul hVt hUt (hU t) (hVt0.trans hVt)
  have := mul_le_mul_of_nonneg_left hcross hK
  nlinarith

/-- in `[1, 2m]` only `m` and `2m` are multiples of `m` -/
theorem not_dvd_of_mem_Icc {b h : ℕ} (hb : 2 ≤ b) (hh : h ∈ Icc 1 (2 * b - 2))
    (h1 : h ≠ b - 1) (h2 : h ≠ 2 * b - 2) : ¬ (b - 1) ∣ h := by
  rintro ⟨q, rfl⟩
  rw [Finset.mem_Icc] at hh
  have hq : q ≤ 2 := by
    by_contra hq
    have : (b - 1) * 3 ≤ (b - 1) * q := Nat.mul_le_mul_left _ (by omega)
    omega
  interval_cases q <;> omega

/-- at the resonant frequency the half-sample sums lose their sign -/
theorem res_P {b : ℕ} (hb : 2 ≤ b) (I : Finset ℕ) (α : ℕ → ℕ) :
    ‖∑ i ∈ I, ee (-((((b - 1 : ℕ) : ℝ)) * (α i : ℝ) / b))‖ = ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖ := by
  have hb0 : (b : ℝ) ≠ 0 := by positivity
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  have : -((((b - 1 : ℕ) : ℝ)) * (α i : ℝ) / b) = (α i : ℝ) / b + ((-(α i : ℤ) : ℤ) : ℝ) := by
    rw [Nat.cast_sub (by omega)]; push_cast; field_simp; ring
  rw [this, ee_add, ee_intCast, mul_one]

/-- the trivial bound for the rectangle sum -/
theorem Vs_le (I J : Finset ℕ) (f : ℕ → ℕ → ℝ) :
    ‖∑ i ∈ I, ∑ j ∈ J, ee (f i j)‖ ≤ (I.card : ℝ) * J.card := by
  calc _ ≤ ∑ i ∈ I, ‖∑ j ∈ J, ee (f i j)‖ := norm_sum_le _ _
    _ ≤ ∑ i ∈ I, ∑ j ∈ J, ‖ee (f i j)‖ := Finset.sum_le_sum fun i _ => norm_sum_le _ _
    _ = (I.card : ℝ) * J.card := by simp [norm_ee]

/-- **The certificate** (XII7 Corollary P1 before division). -/
theorem cert {b x T : ℕ} (hb : 4 ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (hT : T ≤ b - 1)
    (I J : Finset ℕ) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j))
    (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < T, ∀ k'' < T, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    (I.card * J.card * (T : ℝ) ^ 2) / (2 * b)
      ≤ T * Real.sqrt ((b - 1 : ℕ) : ℝ) * ((I.card : ℝ) + J.card) / 2
        + 2 * (((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2)) * ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖
            * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
            * ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
        + 2 * ct b (2 * b - 2) * (I.card * J.card * (T : ℝ) ^ 2) := by
  have hb2 : 2 ≤ b := by omega
  have hS := cert_sum_nonpos hb2 hp hx I J Y (fun i hi j hj => (hY i hi j hj).1) k₀ hne
  have hF := freq_abstract (Icc 1 (2 * b - 2)) (ct b) (fun h => ee (-((h : ℝ) / (2 * b))))
    (fun h => ∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b)))
    (fun h => ∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k'')))
    (psi_expand hb2 I J Y k₀) hS
    (fun h hh => ct_nonneg hb2 (by rw [Finset.mem_Icc] at hh; omega)) (fun h => norm_ee _)
  have hr : b - 1 ∈ Icc 1 (2 * b - 2) := Finset.mem_Icc.2 ⟨by omega, by omega⟩
  have ht : 2 * b - 2 ∈ Icc 1 (2 * b - 2) := Finset.mem_Icc.2 ⟨by omega, le_rfl⟩
  have hC := split_abstract (Icc 1 (2 * b - 2)) (b - 1) (2 * b - 2) hr ht (by omega) (ct b)
    (fun h => ‖∑ i ∈ I, ee (-((h : ℝ) * (α i : ℝ) / b))‖)
    (fun h => ‖∑ j ∈ J, ee (-((h : ℝ) * (β j : ℝ) / b))‖)
    (fun h => ‖∑ i ∈ I, ∑ j ∈ J, ee (-((h : ℝ) * (Y i j : ℝ) / b))‖)
    (fun h => ‖∑ k' ∈ range T, ∑ k'' ∈ range T, ee ((h : ℝ) * phase (b - 1) x (k₀ + k' - k''))‖)
    (K := T * Real.sqrt ((b - 1 : ℕ) : ℝ)) (nI := I.card) (nJ := J.card) (T2 := (T : ℝ) ^ 2)
    (D := ‖∑ k ∈ range T, ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2)
    (by positivity)
    (fun h hh => ct_nonneg hb2 (by rw [Finset.mem_Icc] at hh; omega))
    (fun h => norm_nonneg _) (fun h => norm_nonneg _) (fun h => norm_nonneg _)
    (fun h => Vs_norm hb2 I J α β A Y (fun i hi j hj => (hY i hi j hj).2) h)
    (mass hb2 I α hα hα') (mass hb2 J β hβ hβ')
    (fun h hh h1 h2 => Us_gauss hp hx hT k₀ (not_dvd_of_mem_Icc hb2 hh h1 h2))
    (Us_res hb2 k₀) (Vs_le I J _) (Us_le _ _ _ _ _)
  beta_reduce at hF hC
  rw [res_P hb2, res_P hb2, ct_res hb2] at hC
  rw [ct_zero hb2] at hF
  have hb0 : (0 : ℝ) < b := by positivity
  have hdiv : (I.card * J.card * (T : ℝ) ^ 2) / (2 * b)
      = 1 / (2 * (b : ℝ)) * (I.card * J.card * (T : ℝ) ^ 2) := by
    field_simp
  rw [hdiv]
  linarith

end F12
