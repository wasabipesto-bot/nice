import WeylTop.Expo
import WeylTop.Vinogradov
import WeylTop.VanDerCorput

/-!
# Theorem A (PROOF.md §0.2, §1.1)
-/

open Finset

namespace WeylTop

/-- the Weyl sum `Σ_{0 ≤ m < M} e(Σ_{i ≤ d} γ_i m^i)` -/
noncomputable def weyl (d : ℕ) (γ : ℕ → ℝ) (M : ℕ) : ℂ :=
  ∑ m ∈ range M, ee (∑ i ∈ range (d + 1), γ i * (m : ℝ) ^ i)

/-- the conclusion of Theorem A for degree `d` with exponents `(a, e, c, f)` -/
def InvTop (d a e c f : ℕ) : Prop :=
  ∀ (γ : ℕ → ℝ) (M : ℕ), 1 ≤ M → ∀ δ : ℝ, 0 < δ → δ ≤ 1 → δ * M ≤ ‖weyl d γ M‖ →
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a * δ⁻¹ ^ e ∧
      distInt (Q * γ d) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ d

/-- §1.1, `d = 1`. -/
theorem invTop_one : InvTop 1 0 0 0 1 := by
  intro γ M hM δ hδ hδ1 hS
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hw : weyl 1 γ M = ∑ m ∈ range M, ee (γ 0 + γ 1 * m) := by
    unfold weyl
    refine Finset.sum_congr rfl (fun m _ => ?_)
    congr 1
    simp [Finset.sum_range_succ]
  have hb := linear_sum_bound (γ 0) (γ 1) M
  rw [← hw] at hb
  refine ⟨1, le_rfl, by simp, ?_⟩
  simp only [pow_zero, pow_one, one_mul, Nat.cast_one]
  have hδM : 0 < δ * M := mul_pos hδ hMpos
  rw [← mul_inv, ← one_div, le_div_iff₀ hδM]
  nlinarith [mul_le_mul_of_nonneg_left hS (distInt_nonneg (γ 1)), distInt_nonneg (γ 1)]

/-- `8^n = 2^(3n)` (so that `ring` sees a single numeral base) -/
theorem eight_pow (n : ℕ) : (8 : ℝ) ^ n = 2 ^ (3 * n) := by rw [pow_mul]; norm_num

/-- §1.1 Step 1: from `|S| ≥ δM` and van der Corput, at least `δ²M/4` shifts `h ∈ [1, M)` have
`|S_h| ≥ δ²M/8` (here `δ²M ≥ 4`, `|S_h| ≤ M`). -/
theorem many_good_shifts (M : ℕ) (hM : 1 ≤ M) (δ s : ℝ) (hδ : 0 < δ) (hδM : 4 ≤ δ ^ 2 * M)
    (Sh : ℕ → ℝ) (hS : δ * M ≤ s) (hvdc : s ^ 2 ≤ M + 2 * ∑ h ∈ Ico 1 M, Sh h)
    (hle : ∀ h ∈ Ico 1 M, Sh h ≤ M) :
    δ ^ 2 * M / 4 ≤ (((Ico 1 M).filter (fun h => δ ^ 2 * M / 8 ≤ Sh h)).card : ℝ) := by
  classical
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  set G := (Ico 1 M).filter (fun h => δ ^ 2 * M / 8 ≤ Sh h) with hG
  have hsplit := Finset.sum_filter_add_sum_filter_not (Ico 1 M) (fun h => δ ^ 2 * M / 8 ≤ Sh h) Sh
  have hGsum : ∑ h ∈ G, Sh h ≤ (G.card : ℝ) * M := by
    have := Finset.sum_le_card_nsmul G Sh (M : ℝ)
      (fun h hh => hle h (Finset.mem_filter.1 hh).1)
    rwa [nsmul_eq_mul] at this
  have hNsum : ∑ h ∈ (Ico 1 M).filter (fun h => ¬ δ ^ 2 * M / 8 ≤ Sh h), Sh h ≤
      (M : ℝ) * (δ ^ 2 * M / 8) := by
    have h1 := Finset.sum_le_card_nsmul ((Ico 1 M).filter (fun h => ¬ δ ^ 2 * M / 8 ≤ Sh h)) Sh
      (δ ^ 2 * M / 8) (fun h hh => (not_le.1 (Finset.mem_filter.1 hh).2).le)
    rw [nsmul_eq_mul] at h1
    have h2 : (((Ico 1 M).filter (fun h => ¬ δ ^ 2 * M / 8 ≤ Sh h)).card : ℝ) ≤ M := by
      have := (Finset.card_filter_le (Ico 1 M) (fun h => ¬ δ ^ 2 * M / 8 ≤ Sh h)).trans
        (by rw [Nat.card_Ico]; omega : (Ico 1 M).card ≤ M)
      exact_mod_cast this
    exact h1.trans (mul_le_mul_of_nonneg_right h2 (by positivity))
  have hsq : (δ * M) ^ 2 ≤ s ^ 2 := pow_le_pow_left₀ (by positivity) hS 2
  have key : (δ ^ 2 * M) * M ≤ (1 + 2 * G.card + δ ^ 2 * M / 4) * M := by nlinarith
  have := le_of_mul_le_mul_right key hMpos
  linarith

/-- §1.1 Step 1, the bounds after Theorem A for `d − 1`: with `δ_h = s/M_h`, `M_h ≤ M`,
`s ≥ δ²M/8`, `f ≥ k'`: `2^a δ_h^(−e) ≤ 2^(a+3e) δ^(−2e)` and
`2^c δ_h^(−f) M_h^(−k') ≤ 2^(c+3f) δ^(−2f) M^(−k')`. -/
theorem shift_bounds (a e c f k' : ℕ) (hf : k' ≤ f) (M Mh s δ : ℝ) (hδ : 0 < δ) (hMh : 0 < Mh)
    (hMhM : Mh ≤ M) (hs : δ ^ 2 * M / 8 ≤ s) :
    2 ^ a * (s / Mh)⁻¹ ^ e ≤ 2 ^ (a + 3 * e) * δ⁻¹ ^ (2 * e) ∧
      2 ^ c * (s / Mh)⁻¹ ^ f * (Mh⁻¹) ^ k' ≤ 2 ^ (c + 3 * f) * δ⁻¹ ^ (2 * f) * (M⁻¹) ^ k' := by
  have hM0 : 0 < M := hMh.trans_le hMhM
  have hpos : 0 < δ ^ 2 * M / 8 := by positivity
  have hs0 : 0 < s := hpos.trans_le hs
  have hinv : (s / Mh)⁻¹ ≤ 2 ^ 3 * δ⁻¹ ^ 2 := by
    rw [inv_div, div_le_iff₀ hs0]
    calc Mh ≤ M := hMhM
      _ = 2 ^ 3 * δ⁻¹ ^ 2 * (δ ^ 2 * M / 8) := by field_simp; ring
      _ ≤ 2 ^ 3 * δ⁻¹ ^ 2 * s := by gcongr
  have hs0' := hs0.ne'
  have hMh' := hMh.ne'
  have hδ' := hδ.ne'
  have hM0' := hM0.ne'
  constructor
  · calc 2 ^ a * (s / Mh)⁻¹ ^ e ≤ 2 ^ a * (2 ^ 3 * δ⁻¹ ^ 2) ^ e := by gcongr
      _ = _ := by rw [mul_pow, ← pow_mul, ← pow_mul]; ring
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hf
    calc 2 ^ c * (s / Mh)⁻¹ ^ (k' + j) * (Mh⁻¹) ^ k' = 2 ^ c * (Mh ^ j / s ^ (k' + j)) := by
          rw [inv_div, div_pow, pow_add Mh, inv_pow]
          field_simp
      _ ≤ 2 ^ c * (M ^ j / (δ ^ 2 * M / 8) ^ (k' + j)) := by
          gcongr ?_ * ?_
          exact div_le_div₀ (by positivity) (pow_le_pow_left₀ hMh.le hMhM j) (pow_pos hpos _)
            (pow_le_pow_left₀ hpos.le hs _)
      _ = _ := by
          rw [div_pow, eight_pow, mul_pow]
          simp only [inv_pow]
          field_simp
          ring

/-- §1.1, small `M`: Lemma 1.1 alone gives the conclusion when `M^D ≤ 2^(a'+c') δ^-(e'+f')`. -/
theorem small_case (D a' e' c' f' : ℕ) (γD : ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ)
    (hδ1 : δ ≤ 1) (hsmall : (M : ℝ) ^ D ≤ 2 ^ (a' + c') * δ⁻¹ ^ (e' + f')) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a' * δ⁻¹ ^ e' ∧
      distInt (Q * γD) ≤ 2 ^ c' * δ⁻¹ ^ f' * ((M : ℝ)⁻¹) ^ D := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hD1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  set B : ℝ := 2 ^ a' * δ⁻¹ ^ e' with hB
  have hB1 : 1 ≤ B := one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num)) (one_le_pow₀ hD1)
  have hN : 1 ≤ ⌊B⌋₊ := Nat.le_floor (by push_cast; exact hB1)
  obtain ⟨Q, hQ1, hQN, hQd⟩ := dirichlet γD ⌊B⌋₊ hN
  refine ⟨Q, hQ1, (Nat.cast_le.2 hQN).trans (Nat.floor_le (by positivity)), ?_⟩
  have hBlt : B < ⌊B⌋₊ + 1 := Nat.lt_floor_add_one B
  calc distInt (Q * γD) ≤ 1 / (⌊B⌋₊ + 1) := hQd
    _ ≤ 1 / B := one_div_le_one_div_of_le (by positivity) hBlt.le
    _ ≤ 2 ^ c' * δ⁻¹ ^ f' * ((M : ℝ)⁻¹) ^ D := by
        rw [show 2 ^ c' * δ⁻¹ ^ f' * ((M : ℝ)⁻¹) ^ D = (2 ^ c' * δ⁻¹ ^ f') / (M : ℝ) ^ D by
          rw [div_eq_mul_inv, ← inv_pow], div_le_div_iff₀ (by positivity) (by positivity)]
        calc 1 * (M : ℝ) ^ D = (M : ℝ) ^ D := one_mul _
          _ ≤ 2 ^ (a' + c') * δ⁻¹ ^ (e' + f') := hsmall
          _ = 2 ^ c' * δ⁻¹ ^ f' * B := by rw [hB, pow_add, pow_add]; ring

/-- §1.1, main case (`M ≥ X₁`, `M^(d−1) ≥ X₂^(d−1)`), for the degree `d = k + 2`, from Theorem A in
degree `k + 1` with exponents `(a, e, c, f)`, `f ≥ k + 1`. -/
theorem main_case (k a e c f : ℕ) (hf : k + 1 ≤ f) (ih : InvTop (k + 1) a e c f)
    (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl (k + 2) γ M‖)
    (hX1 : 2 ^ (2 * a + 6 * e + 11) * δ⁻¹ ^ (4 * e + 4) ≤ (M : ℝ))
    (hX2 : 2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) ∧
      distInt (Q * γ (k + 2)) ≤
        2 ^ (2 * a + 6 * e + 3 * f + c + 11) * δ⁻¹ ^ (2 * f + 4 * e + 4) * ((M : ℝ)⁻¹) ^ (k + 2) := by
  classical
  have hD1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hδ' := hδ.ne'
  have hM' := hMpos.ne'
  -- sizes of M
  have hbig : (1 : ℝ) ≤ 2 ^ (2 * a + 6 * e + 10) * δ⁻¹ ^ (4 * e + 4) :=
    one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num)) (one_le_pow₀ hD1)
  have hM2 : 2 ^ (2 * a + 6 * e + 10) * δ⁻¹ ^ (4 * e + 4) * 2 ≤ (M : ℝ) := by
    calc _ = 2 ^ (2 * a + 6 * e + 11) * δ⁻¹ ^ (4 * e + 4) := by ring
      _ ≤ M := hX1
  have hδ2M : 4 ≤ δ ^ 2 * M := by
    have h1 : (2 : ℝ) ^ 11 * δ⁻¹ ^ 2 ≤ M :=
      le_trans (mul_le_mul (pow_le_pow_right₀ (by norm_num) (by omega))
        (pow_le_pow_right₀ hD1 (by omega)) (by positivity) (by positivity)) hX1
    have h2 : δ ^ 2 * (2 ^ 11 * δ⁻¹ ^ 2) = 2 ^ 11 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left h1 (sq_nonneg δ)]
  -- Step 1: differencing and van der Corput
  set P : ℕ → ℝ := fun m => ∑ i ∈ range (k + 2 + 1), γ i * (m : ℝ) ^ i with hPdef
  have hdiff := fun h : ℕ => differencing (k + 1) γ (h : ℝ)
  choose Γ hΓtop hΓ using hdiff
  set Sh : ℕ → ℂ := fun h => weyl (k + 1) (Γ h) (M - h) with hShdef
  have hShid : ∀ h, ∑ m ∈ range (M - h), ee (P (m + h) - P m) = Sh h := by
    intro h
    simp only [hShdef, hPdef, weyl]
    refine Finset.sum_congr rfl (fun m _ => ?_)
    congr 1
    rw [← hΓ h m]
    push_cast
    rfl
  have hvdc : ‖weyl (k + 2) γ M‖ ^ 2 ≤ M + 2 * ∑ h ∈ Ico 1 M, ‖Sh h‖ := by
    have := van_der_corput P M
    simp only [hShid] at this
    exact this
  have hShle : ∀ h, ‖Sh h‖ ≤ ((M - h : ℕ) : ℝ) := by
    intro h
    simp only [hShdef, weyl]
    refine (norm_sum_le _ _).trans ?_
    simp [norm_ee]
  have hShleM : ∀ h ∈ Ico 1 M, ‖Sh h‖ ≤ M :=
    fun h _ => (hShle h).trans (by exact_mod_cast Nat.sub_le M h)
  set G := (Ico 1 M).filter (fun h => δ ^ 2 * M / 8 ≤ ‖Sh h‖) with hG
  have hGcard : δ ^ 2 * M / 4 ≤ (G.card : ℝ) :=
    many_good_shifts M hM δ ‖weyl (k + 2) γ M‖ hδ hδ2M (fun h => ‖Sh h‖) hS hvdc hShleM
  -- Theorem A for degree k + 1 at every good shift
  set Q₀ : ℝ := 2 ^ (a + 3 * e) * δ⁻¹ ^ (2 * e) with hQ₀
  set ε : ℝ := 2 ^ (c + 3 * f) * δ⁻¹ ^ (2 * f) * ((M : ℝ)⁻¹) ^ (k + 1) with hε
  have hq : ∀ h ∈ G, ∃ q : ℕ, 1 ≤ q ∧ (q : ℝ) ≤ Q₀ ∧ distInt (q * Γ h (k + 1)) ≤ ε := by
    intro h hh
    rw [hG, Finset.mem_filter, Finset.mem_Ico] at hh
    obtain ⟨⟨h1, h2⟩, hgood⟩ := hh
    have hMh : (0 : ℝ) < ((M - h : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < M - h)
    have hs0 : 0 < ‖Sh h‖ := lt_of_lt_of_le (by positivity) hgood
    obtain ⟨q, hq1, hqa, hqd⟩ := ih (Γ h) (M - h) (by omega) (‖Sh h‖ / ((M - h : ℕ) : ℝ))
      (div_pos hs0 hMh) ((div_le_one hMh).2 (hShle h)) (le_of_eq (div_mul_cancel₀ _ hMh.ne'))
    obtain ⟨hb1, hb2⟩ := shift_bounds a e c f (k + 1) hf M ((M - h : ℕ) : ℝ) ‖Sh h‖ δ hδ hMh
      (by exact_mod_cast Nat.sub_le M h) hgood
    exact ⟨q, hq1, hqa.trans hb1, hqd.trans hb2⟩
  choose! qf hqf1 hqf2 hqf3 using hq
  -- Step 2: pigeonhole
  have hQ₀1 : 1 ≤ Q₀ :=
    one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num)) (one_le_pow₀ hD1)
  have hmaps : ∀ h ∈ G, qf h ∈ Icc 1 ⌊Q₀⌋₊ :=
    fun h hh => Finset.mem_Icc.2 ⟨hqf1 h hh, Nat.le_floor (hqf2 h hh)⟩
  have hTne : (Icc 1 ⌊Q₀⌋₊).Nonempty :=
    ⟨1, Finset.mem_Icc.2 ⟨le_rfl, Nat.le_floor (by push_cast; exact hQ₀1)⟩⟩
  have hTcard : ((Icc 1 ⌊Q₀⌋₊).card : ℝ) * (G.card / Q₀) ≤ G.card := by
    rw [Nat.card_Icc, Nat.add_sub_cancel, mul_div_assoc', div_le_iff₀ (by linarith)]
    have := Nat.floor_le (by linarith : 0 ≤ Q₀)
    nlinarith [(Nat.cast_nonneg G.card : (0 : ℝ) ≤ G.card)]
  obtain ⟨q₀, hq₀T, hq₀card⟩ := Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to hmaps hTne
    (show (Icc 1 ⌊Q₀⌋₊).card • ((G.card : ℝ) / Q₀) ≤ (G.card : ℝ) by
      rw [nsmul_eq_mul]; exact hTcard)
  have hq₀le : (q₀ : ℝ) ≤ Q₀ :=
    (Nat.cast_le.2 (Finset.mem_Icc.1 hq₀T).2).trans (Nat.floor_le (by linarith))
  have hq₀1 : 1 ≤ q₀ := (Finset.mem_Icc.1 hq₀T).1
  -- Step 3: Lemma 1.2
  set β : ℝ := (k + 2 : ℝ) * q₀ * γ (k + 2) with hβ
  set η : ℝ := δ ^ 2 / (4 * Q₀) with hη
  have hHcast : ((M - 1 : ℕ) : ℝ) = M - 1 := by rw [Nat.cast_sub hM]; simp
  have hM2' : (2 : ℝ) ≤ M := by linarith
  have hgoodsub : G.filter (fun h => qf h = q₀) ⊆
      (Icc 1 (M - 1)).filter (fun h : ℕ => distInt (h * β) ≤ ε) := by
    intro h hh
    rw [Finset.mem_filter] at hh ⊢
    obtain ⟨hhG, hqh⟩ := hh
    have hhG' := hhG
    rw [hG, Finset.mem_filter, Finset.mem_Ico] at hhG'
    refine ⟨Finset.mem_Icc.2 ⟨hhG'.1.1, by omega⟩, ?_⟩
    have := hqf3 h hhG
    rw [hΓtop h, hqh] at this
    convert this using 2
    push_cast
    ring
  have hηpos : 0 < η := div_pos (pow_pos hδ 2) (by linarith)
  have hgood : η * ((M - 1 : ℕ) : ℝ) ≤
      (((Icc 1 (M - 1)).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ) := by
    calc η * ((M - 1 : ℕ) : ℝ) ≤ η * M := by rw [hHcast]; gcongr; linarith
      _ = (δ ^ 2 * M / 4) / Q₀ := by rw [hη]; field_simp
      _ ≤ G.card / Q₀ := by gcongr
      _ ≤ _ := hq₀card
      _ ≤ _ := by exact_mod_cast Finset.card_le_card hgoodsub
  have hη1 : η ≤ 1 := by
    rw [hη, div_le_one (by linarith)]
    nlinarith
  have hεpos : 0 ≤ ε := by positivity
  have hεη : ε ≤ η / 16 := by
    have key : 2 ^ (c + 3 * f) * δ⁻¹ ^ (2 * f) * (64 * Q₀) * δ⁻¹ ^ 2 =
        2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) := by rw [hQ₀]; ring
    calc ε = (2 ^ (c + 3 * f) * δ⁻¹ ^ (2 * f) * (64 * Q₀) * δ⁻¹ ^ 2) * (δ ^ 2 / (64 * Q₀)) /
          (M : ℝ) ^ (k + 1) := by
          rw [hε]; simp only [inv_pow]; field_simp
      _ ≤ (M : ℝ) ^ (k + 1) * (δ ^ 2 / (64 * Q₀)) / (M : ℝ) ^ (k + 1) := by
          rw [key]; gcongr
      _ = η / 16 := by rw [hη]; field_simp; ring
  have hHη : 64 / η ^ 2 ≤ ((M - 1 : ℕ) : ℝ) := by
    calc 64 / η ^ 2 = 2 ^ (2 * a + 6 * e + 10) * δ⁻¹ ^ (4 * e + 4) := by
          rw [hη, hQ₀]; simp only [inv_pow]; field_simp; ring
      _ ≤ M / 2 := by linarith
      _ ≤ _ := by rw [hHcast]; linarith
  obtain ⟨q₁, hq₁1, hq₁le, hq₁d⟩ := vinogradov β (M - 1) η ε hηpos hη1 hεpos hεη hHη hgood
  refine ⟨(k + 2) * q₀ * q₁, Nat.mul_pos (Nat.mul_pos (by omega) hq₀1) hq₁1, ?_, ?_⟩
  · push_cast
    calc (k + 2 : ℝ) * q₀ * q₁ ≤ (k + 2) * Q₀ * (8 / η) := by gcongr
      _ = (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) := by
          rw [hη, hQ₀]; simp only [inv_pow]; field_simp; ring
  · have hQβ : ((((k + 2) * q₀ * q₁ : ℕ) : ℝ) * γ (k + 2)) = q₁ * β := by
      rw [hβ]; push_cast; ring
    rw [hQβ]
    calc distInt (q₁ * β) ≤ 64 * ε / (η ^ 2 * ((M - 1 : ℕ) : ℝ)) := hq₁d
      _ ≤ 64 * ε / (η ^ 2 * (M / 2)) := by
          gcongr
          rw [hHcast]; linarith
      _ = _ := by rw [hη, hε, hQ₀]; simp only [inv_pow]; field_simp; ring

/-- The induction step of §1.1. -/
theorem invTop_step (k : ℕ)
    (ih : InvTop (k + 1) (expA (k + 1)) (expE (k + 1)) (expC (k + 1)) (expF (k + 1))) :
    InvTop (k + 2) (expA (k + 2)) (expE (k + 2)) (expC (k + 2)) (expF (k + 2)) := by
  intro γ M hM δ hδ hδ1 hS
  have hD1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hf : k + 1 ≤ expF (k + 1) := le_expF (k + 1) (by omega)
  have hc1 := step_c1 k
  have hf1 := step_f1 k
  have hac2 := step_ac2 k
  have hef2 := step_ef2 k
  have hac3 := step_ac3 k
  have hef3 := step_ef3 k
  have hA := expA_succ k
  have hE := expE_succ k
  set a := expA (k + 1)
  set e := expE (k + 1)
  set c := expC (k + 1)
  set f := expF (k + 1)
  set aD := expA (k + 2)
  set eD := expE (k + 2)
  set cD := expC (k + 2)
  set fD := expF (k + 2)
  by_cases hmain : 2 ^ (2 * a + 6 * e + 11) * δ⁻¹ ^ (4 * e + 4) ≤ (M : ℝ) ∧
      2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)
  · obtain ⟨Q, hQ1, hQ2, hQ3⟩ := main_case k a e c f hf ih γ M hM δ hδ hδ1 hS hmain.1 hmain.2
    refine ⟨Q, hQ1, ?_, ?_⟩
    · have hlog : ((k + 2 : ℕ) : ℝ) ≤ 2 ^ Nat.clog 2 (k + 2) := by
        exact_mod_cast Nat.le_pow_clog one_lt_two (k + 2)
      push_cast at hlog
      calc (Q : ℝ) ≤ (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) := hQ2
        _ ≤ 2 ^ Nat.clog 2 (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) := by gcongr
        _ = 2 ^ aD * δ⁻¹ ^ eD := by rw [hA, hE]; ring
    · refine hQ3.trans (mul_le_mul_of_nonneg_right (mul_le_mul (pow_le_pow_right₀ (by norm_num) hc1)
        (pow_le_pow_right₀ hD1 (by omega)) (by positivity) (by positivity)) (by positivity))
  · apply small_case (k + 2) aD eD cD fD (γ (k + 2)) M hM δ hδ hδ1
    rcases not_and_or.1 hmain with h1 | h2
    · calc (M : ℝ) ^ (k + 2) ≤ (2 ^ (2 * a + 6 * e + 11) * δ⁻¹ ^ (4 * e + 4)) ^ (k + 2) :=
            pow_le_pow_left₀ (by positivity) (not_le.1 h1).le _
        _ = 2 ^ ((k + 2) * (2 * a + 6 * e + 11)) * δ⁻¹ ^ ((k + 2) * (4 * e + 4)) := by
            rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm (2 * a + 6 * e + 11), mul_comm (4 * e + 4)]
        _ ≤ 2 ^ (aD + cD) * δ⁻¹ ^ (eD + fD) :=
            mul_le_mul (pow_le_pow_right₀ (by norm_num) hac2) (pow_le_pow_right₀ hD1 hef2)
              (by positivity) (by positivity)
    · have hY := (not_le.1 h2).le
      have key : ((M : ℝ) ^ (k + 2)) ^ (k + 1) ≤ (2 ^ (aD + cD) * δ⁻¹ ^ (eD + fD)) ^ (k + 1) := by
        calc ((M : ℝ) ^ (k + 2)) ^ (k + 1) = ((M : ℝ) ^ (k + 1)) ^ (k + 2) := by ring
          _ ≤ (2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2)) ^ (k + 2) :=
              pow_le_pow_left₀ (by positivity) hY _
          _ = 2 ^ ((k + 2) * (a + 3 * e + c + 3 * f + 6)) *
                δ⁻¹ ^ ((k + 2) * (2 * e + 2 * f + 2)) := by
              rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm (a + 3 * e + c + 3 * f + 6),
                mul_comm (2 * e + 2 * f + 2)]
          _ ≤ 2 ^ ((k + 1) * (aD + cD)) * δ⁻¹ ^ ((k + 1) * (eD + fD)) :=
              mul_le_mul (pow_le_pow_right₀ (by norm_num) hac3) (pow_le_pow_right₀ hD1 hef3)
                (by positivity) (by positivity)
          _ = _ := by rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm (aD + cD), mul_comm (eD + fD)]
      exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by omega)).1 key

theorem invTop (d : ℕ) (hd : 1 ≤ d) : InvTop d (expA d) (expE d) (expC d) (expF d) := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  induction k with
  | zero => exact invTop_one
  | succ k ih => exact invTop_step k (ih (by omega))

/-- **Theorem A.** Let `d ≥ 1`, `P(m) = Σ_{i ≤ d} γ_i m^i` real (`γ_d = 0` allowed), `M ≥ 1`,
`0 < δ ≤ 1`. If `|Σ_{0≤m<M} e(P(m))| ≥ δM`, then some integer `1 ≤ Q ≤ 2^(a_d) δ^(−e_d)` has
`‖Qγ_d‖ ≤ 2^(c_d) δ^(−f_d) M^(−d)`. -/
theorem top_coefficient_inverse (d : ℕ) (hd : 1 ≤ d) (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M)
    (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖∑ m ∈ Finset.range M,
           Complex.exp (2 * Real.pi * Complex.I *
             ((∑ i ∈ Finset.range (d + 1), γ i * (m : ℝ) ^ i : ℝ) : ℂ))‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ (expA d) * δ⁻¹ ^ (expE d) ∧
      distInt (Q * γ d) ≤ 2 ^ (expC d) * δ⁻¹ ^ (expF d) * ((M : ℝ)⁻¹) ^ d :=
  invTop d hd γ M hM δ hδ hδ1 h

end WeylTop
