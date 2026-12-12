import WeylLow.Vinogradov2
import WeylLow.Quadratic
import WeylLow.Expo2

/-!
# Theorem A′ (BLUEPRINT-T §1.5; stage S2, milestone W3)

`main_case2` is `WeylTop.main_case` with Lemma V′ (`vinogradov2`) for `vinogradov` and the new
constants; `invTopLow_step` the step `d + 2 → d + 3` (pattern of `WeylTop.invTop_step`);
`invTopLow` the induction from `invTop_one`, `invTop_two`.
-/

open Finset WeylTop

namespace WeylLow

/-- §1.5, the main case of the step with Lemma V′ (degree `k + 2` from `k + 1`). -/
theorem main_case2 (k a e c f : ℕ) (hf : k + 1 ≤ f) (ih : InvTop (k + 1) a e c f)
    (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl (k + 2) γ M‖)
    (hX1 : 2 ^ (a + 3 * e + 4) * δ⁻¹ ^ (2 * e + 2) ≤ (M : ℝ))
    (hX2 : 2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) ∧
      distInt (Q * γ (k + 2)) ≤
        2 ^ (a + 3 * e + 3 * f + c + 5) * δ⁻¹ ^ (2 * f + 2 * e + 2) * ((M : ℝ)⁻¹) ^ (k + 2) := by
  classical
  have hD1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hδ' := hδ.ne'
  have hM' := hMpos.ne'
  -- sizes of M: M ≥ 2⁴δ⁻², so δ²M ≥ 16 and M ≥ 16
  have h16 : (2 : ℝ) ^ 4 * δ⁻¹ ^ 2 ≤ M :=
    le_trans (mul_le_mul (pow_le_pow_right₀ (by norm_num) (by omega))
      (pow_le_pow_right₀ hD1 (by omega)) (by positivity) (by positivity)) hX1
  have hδ2M : 4 ≤ δ ^ 2 * M := by
    have h2 : δ ^ 2 * (2 ^ 4 * δ⁻¹ ^ 2) = 2 ^ 4 := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left h16 (sq_nonneg δ)]
  have hM16 : (16 : ℝ) ≤ M := by
    have : (1 : ℝ) ≤ δ⁻¹ ^ 2 := one_le_pow₀ hD1
    nlinarith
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
  -- Theorem A′ for degree k + 1 at every good shift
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
  -- Step 3: Lemma V′
  set β : ℝ := (k + 2 : ℝ) * q₀ * γ (k + 2) with hβ
  set η : ℝ := δ ^ 2 / (4 * Q₀) with hη
  have hHcast : ((M - 1 : ℕ) : ℝ) = M - 1 := by rw [Nat.cast_sub hM]; simp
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
  -- `ηM ≥ 4` (that is `M ≥ X₁′ = 4/η`) and `M − 1 ≥ M/2`, so `η(M − 1) ≥ 2`
  have hηM : 4 ≤ η * M := by
    have h4 : 4 / η = 2 ^ (a + 3 * e + 4) * δ⁻¹ ^ (2 * e + 2) := by
      rw [hη, hQ₀]; simp only [inv_pow]; field_simp; ring
    rw [← h4] at hX1
    rwa [div_le_iff₀ hηpos, mul_comm] at hX1
  have hMhalf : (M : ℝ) / 2 ≤ ((M - 1 : ℕ) : ℝ) := by rw [hHcast]; linarith
  have hH2 : 2 ≤ η * ((M - 1 : ℕ) : ℝ) := by
    nlinarith [mul_le_mul_of_nonneg_left hMhalf hηpos.le]
  obtain ⟨q₁, hq₁1, hq₁le, hq₁d⟩ := vinogradov2 β (M - 1) η ε hηpos hη1 hεpos hεη hH2 hgood
  refine ⟨(k + 2) * q₀ * q₁, Nat.mul_pos (Nat.mul_pos (by omega) hq₀1) hq₁1, ?_, ?_⟩
  · push_cast
    calc (k + 2 : ℝ) * q₀ * q₁ ≤ (k + 2) * Q₀ * (8 / η) := by gcongr
      _ = (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) := by
          rw [hη, hQ₀]; simp only [inv_pow]; field_simp; ring
  · have hQβ : ((((k + 2) * q₀ * q₁ : ℕ) : ℝ) * γ (k + 2)) = q₁ * β := by
      rw [hβ]; push_cast; ring
    rw [hQβ]
    calc distInt (q₁ * β) ≤ 4 * ε / (η * ((M - 1 : ℕ) : ℝ)) := hq₁d
      _ ≤ 4 * ε / (η * (M / 2)) := by
          gcongr
      _ = _ := by rw [hη, hε, hQ₀]; simp only [inv_pow]; field_simp; ring

/-- The step of Theorem A′, degree `d + 3` from `d + 2`. -/
theorem invTopLow_step (d : ℕ)
    (ih : InvTop (d + 2) (lowA (d + 2)) (lowE (d + 2)) (lowC (d + 2)) (lowF (d + 2))) :
    InvTop (d + 3) (lowA (d + 3)) (lowE (d + 3)) (lowC (d + 3)) (lowF (d + 3)) := by
  obtain ⟨k, hk⟩ : ∃ k, k = d + 1 := ⟨_, rfl⟩
  have hk2 : d + 2 = k + 1 := by omega
  have hk3 : d + 3 = k + 2 := by omega
  have hf : k + 1 ≤ lowF (d + 2) := hk2 ▸ le_lowF (d + 2) (by omega)
  have hc1 := lstep_c1 d
  have hf1 := lstep_f1 d
  have hac1 := lstep_ac1 d
  have hef1 := lstep_ef1 d
  have hac2 := lstep_ac2 d
  have hef2 := lstep_ef2 d
  have hA := lowA_succ d
  have hE := lowE_succ d
  set a := lowA (d + 2)
  set e := lowE (d + 2)
  set c := lowC (d + 2)
  set f := lowF (d + 2)
  set aD := lowA (d + 3)
  set eD := lowE (d + 3)
  set cD := lowC (d + 3)
  set fD := lowF (d + 3)
  rw [hk2] at ih
  rw [hk3] at hac1 hef1 hac2 hef2 hA ⊢
  rw [hk2] at hac2 hef2
  intro γ M hM δ hδ hδ1 hS
  have hD1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  by_cases hmain : 2 ^ (a + 3 * e + 4) * δ⁻¹ ^ (2 * e + 2) ≤ (M : ℝ) ∧
      2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)
  · obtain ⟨Q, hQ1, hQ2, hQ3⟩ := main_case2 k a e c f hf ih γ M hM δ hδ hδ1 hS hmain.1 hmain.2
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
    · calc (M : ℝ) ^ (k + 2) ≤ (2 ^ (a + 3 * e + 4) * δ⁻¹ ^ (2 * e + 2)) ^ (k + 2) :=
            pow_le_pow_left₀ (by positivity) (not_le.1 h1).le _
        _ = 2 ^ ((k + 2) * (a + 3 * e + 4)) * δ⁻¹ ^ ((k + 2) * (2 * e + 2)) := by
            rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm (a + 3 * e + 4), mul_comm (2 * e + 2)]
        _ ≤ 2 ^ (aD + cD) * δ⁻¹ ^ (eD + fD) :=
            mul_le_mul (pow_le_pow_right₀ (by norm_num) hac1) (pow_le_pow_right₀ hD1 hef1)
              (by positivity) (by positivity)
    · have hY := (not_le.1 h2).le
      have key : ((M : ℝ) ^ (k + 2)) ^ (k + 1) ≤ (2 ^ (aD + cD) * δ⁻¹ ^ (eD + fD)) ^ (k + 1) := by
        calc ((M : ℝ) ^ (k + 2)) ^ (k + 1) = ((M : ℝ) ^ (k + 1)) ^ (k + 2) := by ring
          _ ≤ (2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2)) ^ (k + 2) :=
              pow_le_pow_left₀ (by positivity) hY _
          _ = 2 ^ ((k + 2) * (a + 3 * e + c + 3 * f + 6)) *
                δ⁻¹ ^ ((k + 2) * (2 * f + 2 * e + 2)) := by
              rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm (a + 3 * e + c + 3 * f + 6),
                show 2 * e + 2 * f + 2 = 2 * f + 2 * e + 2 by ring, mul_comm (2 * f + 2 * e + 2)]
          _ ≤ 2 ^ ((k + 1) * (aD + cD)) * δ⁻¹ ^ ((k + 1) * (eD + fD)) :=
              mul_le_mul (pow_le_pow_right₀ (by norm_num) hac2) (pow_le_pow_right₀ hD1 hef2)
                (by positivity) (by positivity)
          _ = _ := by rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm (aD + cD), mul_comm (eD + fD)]
      exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by omega)).1 key

/-- **Theorem A′.** -/
theorem invTopLow (d : ℕ) (hd : 1 ≤ d) : InvTop d (lowA d) (lowE d) (lowC d) (lowF d) := by
  induction d, hd using Nat.le_induction with
  | base => exact invTop_one
  | succ n hn ih =>
    rcases Nat.lt_or_ge n 2 with h | h
    · obtain rfl : n = 1 := by omega
      exact invTop_two
    · obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
      exact invTopLow_step m ih

end WeylLow
