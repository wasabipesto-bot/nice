import F12C.Freq

/-!
# F12C.Binary: the binary obstruction with separate parameters (BLUEPRINT-F12C §5)

The proofs are those of `F12B/Binary.lean` with `H^35 → Θ`, `H → W` (norm) or `G` (gcd), `H^7 → K`,
and the size conditions `hfine`, `hadd` of `BinP` in place of `H^401 ≤ m`.  Reused unchanged from
F12B: `big_mode` (with `H := W`), `chain_fourier`, `bb_*`, `ba_*`, and all of `Fourier`.
-/

namespace F12C

open Finset WeylTop F12B

/-- the consequences of `hΘ` used below: `1 ≤ Θ`, `32W ≤ Θ`, `K ≤ Θ`, `G ≤ Θ`, `W ≤ Θ` (BINARY auxiliary) -/
theorem bp_basic {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) :
    1 ≤ Θ ∧ 32 * W ≤ Θ ∧ K ≤ Θ ∧ G ≤ Θ ∧ W ≤ Θ := by
  have hW := D.hW2
  have hG := D.hG1
  have hK := D.hK1
  have hΘ := D.hΘ
  have hW10 : W ≤ W ^ 10 := by
    calc W = W ^ 1 := (pow_one W).symm
      _ ≤ W ^ 10 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hG2 : G ≤ G ^ 2 := by
    calc G = G ^ 1 := (pow_one G).symm
      _ ≤ G ^ 2 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hW1 : 1 ≤ W ^ 10 := Nat.one_le_pow _ _ (by omega)
  have hG1 : 1 ≤ G ^ 2 := Nat.one_le_pow _ _ (by omega)
  have e1 : 32 * W ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 := by
    calc 32 * W = 32 * 1 * 1 * W := by ring
      _ ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 :=
          Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (by norm_num) hG1) hK) hW10
  have e2 : K ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 := by
    calc K = 1 * 1 * K * 1 := by ring
      _ ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 :=
          Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (by norm_num) hG1) le_rfl) hW1
  have e3 : G ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 := by
    calc G = 1 * G * 1 * 1 := by ring
      _ ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 :=
          Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (by norm_num) hG2) hK) hW1
  refine ⟨by omega, by omega, by omega, by omega, by omega⟩

/-- a mode above the cut-off is carried by one block -/
theorem block_of_mode_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
  have hΘ1 : 1 ≤ Θ := (bp_basic D).1
  have hHpos : (0 : ℝ) < (Θ : ℝ) := by exact_mod_cast hΘ1
  have hdec := D.hdec h
  have hRle : ‖fsum (m + 1) R h‖ ≤ R.card := norm_fsum_le _ _ _
  have hRc : (2 * R.card * Θ : ℝ) ≤ m + 1 := by exact_mod_cast D.hRc
  have h2R : 2 * (R.card : ℝ) ≤ ‖fsum (m + 1) Sf h‖ := by
    have : (2 * R.card) * (Θ : ℝ) ≤ ‖fsum (m + 1) Sf h‖ * (Θ : ℝ) := by linarith
    exact le_of_mul_le_mul_right this hHpos
  have hsumE : ‖fsum (m + 1) Sf h‖
      ≤ ∑ i ∈ Q, ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ + R.card := by
    rw [hdec]
    exact le_trans (norm_add_le _ _) (add_le_add (norm_sum_le _ _) hRle)
  have hm0 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  rcases Q.eq_empty_or_nonempty with hQ | hQ
  · exfalso
    rw [hQ, Finset.sum_empty] at hsumE
    have hF : ‖fsum (m + 1) Sf h‖ ≤ 0 := by linarith
    have : (Θ : ℝ) * ‖fsum (m + 1) Sf h‖ ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hHpos.le hF
    linarith
  · obtain ⟨i, hi, hmax⟩ := Finset.exists_max_image Q
      (fun i => ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖) hQ
    refine ⟨i, hi, ?_⟩
    have hS : ∑ j ∈ Q, ‖qsum (m + 1) (X j) (U j) (α j) (β j) (k₁ j) (N j) h‖
        ≤ Q.card * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
      calc _ ≤ ∑ j ∈ Q, ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ :=
            Finset.sum_le_sum hmax
        _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
    have hQc : (Q.card : ℝ) ≤ 16 := by exact_mod_cast D.hQ
    have h16 := mul_le_mul_of_nonneg_right hQc
      (norm_nonneg (qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h))
    linarith

/-- `160·K·G·(32Θ)³ < m`, from `K ≤ Θ` and `hadd` (BINARY auxiliary) -/
theorem bp_rel_size {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) :
    160 * K * G * (32 * Θ) ^ 3 < m := by
  obtain ⟨hΘ1, -, hKΘ, -, -⟩ := bp_basic D
  have hG := D.hG1
  have hG4 : G ≤ G ^ 4 := by
    calc G = G ^ 1 := (pow_one G).symm
      _ ≤ G ^ 4 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hΘ49 : Θ ^ 4 ≤ Θ ^ 9 := Nat.pow_le_pow_right (by omega) (by norm_num)
  have hpos : 0 < G * Θ ^ 4 := Nat.mul_pos (by omega) (pow_pos (by omega) 4)
  calc 160 * K * G * (32 * Θ) ^ 3 ≤ 160 * Θ * G * (32 * Θ) ^ 3 :=
        Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul le_rfl hKΘ) le_rfl) le_rfl
    _ = 5242880 * (G * Θ ^ 4) := by ring
    _ < 2 ^ 63 * (G * Θ ^ 4) := by
        generalize G * Θ ^ 4 = x at hpos ⊢
        omega
    _ = 2 ^ 63 * G * Θ ^ 4 := by ring
    _ ≤ 2 ^ 63 * G ^ 4 * Θ ^ 9 := Nat.mul_le_mul (Nat.mul_le_mul le_rfl hG4) hΘ49
    _ ≤ m := D.hadd

/-- the fine lift: `freq_lf` with `A = 32Θ` -/
theorem lift_fine_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ 16 * G * (32 * Θ) ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * (32 * Θ) ^ 3 ∧
      Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (r : ℝ) ^ 2 * (m + 1) := by
  have hΘ1 : 1 ≤ Θ := (bp_basic D).1
  obtain ⟨i, hi, hFE⟩ := block_of_mode_p D h hbig
  have hh2 : 2 * |h| ≤ (m : ℤ) + 1 := by
    have := sres_abs hh; push_cast at this; exact this
  have hE : ((m : ℝ) + 1)
      ≤ ((32 * Θ : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
    have hP : (0 : ℝ) ≤ (Θ : ℝ) := by positivity
    calc ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖ := hbig
      _ ≤ (Θ : ℝ) * (32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖) :=
          mul_le_mul_of_nonneg_left hFE hP
      _ = ((32 * Θ : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
          push_cast; ring
  obtain ⟨j, r, p, e₀, hr1, hrG, hp0, hpG, hrel, -, -, -, hK⟩ :=
    freq_lf D.hm (X i) (U i) (α i) (β i) (k₁ i) (N i) (D.hN i hi) G (32 * Θ)
      (48 * LL m * (32 * Θ)) (D.hG i hi) (by omega) le_rfl D.hfine h h0 hh2 hE
  obtain ⟨q, τ, hq1, hqK, hτ0, hτK, hqdiv⟩ := D.hrel i hi
  have hKres := hK q τ K hq1 hqK hτ0 hτK hqdiv (bp_rel_size D)
  refine ⟨p, r, hr1, le_trans hrG (le_of_eq (by push_cast; ring)), hp0,
    le_trans hpG (le_of_eq (by push_cast; ring)), Lumen.Lift.binFrequency hrel, ?_⟩
  have hp2 : (0 : ℝ) ≤ (p : ℝ) ^ 2 := sq_nonneg _
  have h32 := mul_le_mul_of_nonneg_left hFE hp2
  push_cast at hKres
  linarith

/-- the coarse lift: `freq_lf` with `A = 1024W` -/
theorem lift_coarse_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ 16 * G * (1024 * W) ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * (1024 * W) ^ 3 ∧
      Lumen.Lift.Rep m h p r := by
  obtain ⟨hΘ1, h32W, -, -, -⟩ := bp_basic D
  have hW2 := D.hW2
  have h32WR : (32 * (W : ℝ)) ≤ Θ := by exact_mod_cast h32W
  have hfine : ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖ :=
    le_trans hbig (mul_le_mul_of_nonneg_right h32WR (norm_nonneg _))
  obtain ⟨i, hi, hFE⟩ := block_of_mode_p D h hfine
  have hh2 : 2 * |h| ≤ (m : ℤ) + 1 := by
    have := sres_abs hh; push_cast at this; exact this
  have hE : ((m : ℝ) + 1)
      ≤ ((1024 * W : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
    calc ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h‖ := hbig
      _ ≤ 32 * W * (32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖) :=
          mul_le_mul_of_nonneg_left hFE (by positivity)
      _ = ((1024 * W : ℕ) : ℝ) * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖ := by
          push_cast; ring
  have hsize : 4 * G ^ 2 * (48 * LL m * (1024 * W)) ^ 7 ≤ m :=
    le_trans (Nat.mul_le_mul le_rfl (Nat.pow_le_pow_left
      (Nat.mul_le_mul le_rfl (by omega : 1024 * W ≤ 32 * Θ)) 7)) D.hfine
  obtain ⟨j, r, p, e₀, hr1, hrG, hp0, hpG, hrel, -⟩ :=
    freq_lf D.hm (X i) (U i) (α i) (β i) (k₁ i) (N i) (D.hN i hi) G (1024 * W)
      (48 * LL m * (1024 * W)) (D.hG i hi) (by omega) le_rfl hsize h h0 hh2 hE
  exact ⟨p, r, hr1, le_trans hrG (le_of_eq (by push_cast; ring)), hp0,
    le_trans hpG (le_of_eq (by push_cast; ring)), Lumen.Lift.binFrequency hrel⟩

/-- the lifts of all significant modes, with exact additivity and a lower bound at `h₀` -/
theorem lifts_exist_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2 * |((z h₀ : ℚ) : ℝ)| := by
  obtain ⟨hΘ1, h32W, -, -, -⟩ := bp_basic D
  have hG1 := D.hG1
  have hRf1 : (1 : ℤ) ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2 := by
    have : 1 ≤ 16 * G * (32 * Θ) ^ 2 :=
      Nat.succ_le_of_lt (Nat.mul_pos (Nat.mul_pos (by norm_num) (by omega)) (pow_pos (by omega) 2))
    exact_mod_cast this
  have hex : ∀ h : ℤ, ∃ pr : ℤ × ℤ, (h = 0 → pr = (0, 1)) ∧ (h ∈ S →
      1 ≤ pr.2 ∧ pr.2 ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2 ∧
      |pr.1| ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 ∧
      Lumen.Lift.Rep m h pr.1 pr.2 ∧
      (pr.1 : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (K : ℝ) * (pr.2 : ℝ) ^ 2 * (m + 1)) := by
    intro h
    by_cases h0 : h = 0
    · subst h0
      refine ⟨(0, 1), fun _ => rfl, fun _ => ⟨le_rfl, hRf1, ?_, ?_, ?_⟩⟩
      · show |(0 : ℤ)| ≤ _
        rw [abs_zero]; positivity
      · simp [Lumen.Lift.Rep, Int.ModEq]
      · have : (0 : ℝ) ≤ 16 * (K : ℝ) * ((1 : ℤ) : ℝ) ^ 2 * (m + 1) := by positivity
        simpa using this
    · by_cases hS' : h ∈ S
      · obtain ⟨hh, hbig'⟩ := (hS h).mp hS'
        obtain ⟨p, r, hr1, hrH, -, hpH, hrep, hle⟩ := lift_fine_p D h hh h0 hbig'
        exact ⟨(p, r), fun h' => absurd h' h0, fun _ => ⟨hr1, hrH, hpH, hrep, hle⟩⟩
      · exact ⟨(0, 1), fun h' => absurd h' h0, fun h' => absurd h' hS'⟩
  choose pr hpr0 hprS using hex
  -- the bound for `Rep.triple`: `4·P·R³ = 2^63·G^4·Θ^9 ≤ m < m + 1`
  have hNat : 4 * (16 * G * (32 * Θ) ^ 3 * (16 * G * (32 * Θ) ^ 2) ^ 3) < m + 1 := by
    calc 4 * (16 * G * (32 * Θ) ^ 3 * (16 * G * (32 * Θ) ^ 2) ^ 3) = 2 ^ 63 * G ^ 4 * Θ ^ 9 := by
          ring
      _ ≤ m := D.hadd
      _ < m + 1 := Nat.lt_succ_self m
  have hInt : 4 * (16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 * (16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2) ^ 3)
      < (m : ℤ) + 1 := by
    exact_mod_cast hNat
  have hrep0 : Lumen.Lift.Rep m 0 0 1 := by simp [Lumen.Lift.Rep, Int.ModEq]
  have h32WR : (32 * (W : ℝ)) ≤ Θ := by exact_mod_cast h32W
  have h₀S : h₀ ∈ S :=
    (hS h₀).mpr ⟨hh₀, le_trans hbig (mul_le_mul_of_nonneg_right h32WR (norm_nonneg _))⟩
  -- the additivity of the fine lifts, for three significant modes (the third may be `0`)
  have hadd3 : ∀ i j k : ℤ, (1 ≤ (pr i).2 ∧ (pr i).2 ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2 ∧
        |(pr i).1| ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 ∧ Lumen.Lift.Rep m i (pr i).1 (pr i).2) →
      (1 ≤ (pr j).2 ∧ (pr j).2 ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2 ∧
        |(pr j).1| ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 ∧ Lumen.Lift.Rep m j (pr j).1 (pr j).2) →
      ∀ c w : ℤ, 1 ≤ w → w ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2 →
      |c| ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 → Lumen.Lift.Rep m k c w →
      ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ →
      (((pr i).1 * (pr j).2 + (pr j).1 * (pr i).2) * w + c * ((pr i).2 * (pr j).2)) * (pr h₀).2
        = (pr h₀).1 * ((pr i).2 * (pr j).2 * w) := by
    intro i j k ⟨hu1, huH, ha, hri⟩ ⟨hv1, hvH, hb, hrj⟩ c w hw1 hwH hc hrk hdvd
    obtain ⟨hr1, hrH, hp, hrh, -⟩ := hprS h₀ h₀S
    have hit : i + j + k ≡ h₀ [ZMOD (m : ℤ) + 1] := by
      refine (Int.modEq_iff_dvd.mpr ?_).symm
      push_cast at hdvd; exact hdvd
    refine Lumen.Lift.Rep.triple hri hrj hrk hrh hit (ba_natAbs_lt (lt_of_le_of_lt ?_ hInt))
    exact ba_triple_bound ha hb hc hp (by omega) huH (by omega) hvH (by omega) hwH (by omega) hrH
  have hzR : ∀ h, ((((pr h).1 : ℚ) / ((pr h).2 : ℚ) : ℚ) : ℝ) = ((pr h).1 : ℝ) / ((pr h).2 : ℝ) := by
    intro h; rw [Rat.cast_div, Rat.cast_intCast, Rat.cast_intCast]
  refine ⟨fun h => ((pr h).1 : ℚ) / ((pr h).2 : ℚ), ?_, ?_, ?_, ?_, ?_⟩
  · show ((pr 0).1 : ℚ) / ((pr 0).2 : ℚ) = 0
    rw [hpr0 0 rfl]; simp
  · intro h hS'
    obtain ⟨hr1, -, -, -, hle⟩ := hprS h hS'
    have hr : (0 : ℝ) < ((pr h).2 : ℝ) := by exact_mod_cast (by omega : (0 : ℤ) < (pr h).2)
    show ((((pr h).1 : ℚ) / ((pr h).2 : ℚ) : ℚ) : ℝ) ^ 2 * _ ≤ _
    rw [hzR, div_pow, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    linarith
  · intro i hi j hj hdvd
    obtain ⟨hu1, huH, ha, hri, -⟩ := hprS i hi
    obtain ⟨hv1, hvH, hb, hrj, -⟩ := hprS j hj
    obtain ⟨hr1, -, -, -, -⟩ := hprS h₀ h₀S
    have key := hadd3 i j 0 ⟨hu1, huH, ha, hri⟩ ⟨hv1, hvH, hb, hrj⟩ 0 1 le_rfl hRf1
      (by rw [abs_zero]; positivity) hrep0 (by simpa using hdvd)
    have key' : ((((pr i).1 * (pr j).2 + (pr j).1 * (pr i).2) * 1 + 0 * ((pr i).2 * (pr j).2))
        * (pr h₀).2 : ℚ) = (pr h₀).1 * ((pr i).2 * (pr j).2 * 1) := by exact_mod_cast key
    have hu : ((pr i).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr i).2 ≠ 0)
    have hv : ((pr j).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr j).2 ≠ 0)
    have hr : ((pr h₀).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr h₀).2 ≠ 0)
    show ((pr h₀).1 : ℚ) / ((pr h₀).2 : ℚ)
      = ((pr i).1 : ℚ) / ((pr i).2 : ℚ) + ((pr j).1 : ℚ) / ((pr j).2 : ℚ)
    rw [div_add_div _ _ hu hv, div_eq_div_iff hr (mul_ne_zero hu hv)]
    linear_combination -key'
  · intro i hi j hj k hk hdvd
    obtain ⟨hu1, huH, ha, hri, -⟩ := hprS i hi
    obtain ⟨hv1, hvH, hb, hrj, -⟩ := hprS j hj
    obtain ⟨hw1, hwH, hc, hrk, -⟩ := hprS k hk
    obtain ⟨hr1, -, -, -, -⟩ := hprS h₀ h₀S
    have key := hadd3 i j k ⟨hu1, huH, ha, hri⟩ ⟨hv1, hvH, hb, hrj⟩ (pr k).1 (pr k).2 hw1 hwH hc
      hrk hdvd
    have key' : ((((pr i).1 * (pr j).2 + (pr j).1 * (pr i).2) * (pr k).2
        + (pr k).1 * ((pr i).2 * (pr j).2)) * (pr h₀).2 : ℚ)
        = (pr h₀).1 * ((pr i).2 * (pr j).2 * (pr k).2) := by exact_mod_cast key
    have hu : ((pr i).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr i).2 ≠ 0)
    have hv : ((pr j).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr j).2 ≠ 0)
    have hw : ((pr k).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr k).2 ≠ 0)
    have hr : ((pr h₀).2 : ℚ) ≠ 0 := by exact_mod_cast (by omega : (pr h₀).2 ≠ 0)
    show ((pr h₀).1 : ℚ) / ((pr h₀).2 : ℚ)
      = ((pr i).1 : ℚ) / ((pr i).2 : ℚ) + ((pr j).1 : ℚ) / ((pr j).2 : ℚ)
        + ((pr k).1 : ℚ) / ((pr k).2 : ℚ)
    rw [div_add_div _ _ hu hv, div_add_div _ _ (mul_ne_zero hu hv) hw,
      div_eq_div_iff hr (mul_ne_zero (mul_ne_zero hu hv) hw)]
    linear_combination -key'
  · -- the coarse lift of `h₀` is the fine one (`Rep.unique`): height at most `2^24·G·W²`
    obtain ⟨p', r', hr'1, hr'H, hp'0, hp'H, hrep'⟩ := lift_coarse_p D h₀ hh₀ h₀0 hbig
    obtain ⟨hr1, hrH, hp, hrh, -⟩ := hprS h₀ h₀S
    have hWT : (1024 : ℤ) * W ≤ 32 * Θ := by exact_mod_cast (by omega : 1024 * W ≤ 32 * Θ)
    have hW0 : (0 : ℤ) ≤ 1024 * W := by positivity
    have hsmall : |(pr h₀).1 * r' - p' * (pr h₀).2| < (m : ℤ) + 1 := by
      have b1 : |(pr h₀).1 * r'|
          ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 * (16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2) := by
        rw [abs_mul, abs_of_pos (by omega : (0 : ℤ) < r')]
        refine mul_le_mul hp (le_trans hr'H ?_) (by omega) (by positivity)
        exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hW0 hWT 2) (by positivity)
      have b2 : |p' * (pr h₀).2|
          ≤ 16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 * (16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2) := by
        rw [abs_mul, abs_of_pos (by omega : (0 : ℤ) < (pr h₀).2)]
        exact mul_le_mul (le_trans hp'H
          (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hW0 hWT 3) (by positivity)))
          hrH (by omega) (by positivity)
      have hN2 : 2 * (16 * G * (32 * Θ) ^ 3 * (16 * G * (32 * Θ) ^ 2)) < m + 1 := by
        have hG2 : G ^ 2 ≤ G ^ 4 := Nat.pow_le_pow_right (by omega) (by norm_num)
        have hΘ5 : Θ ^ 5 ≤ Θ ^ 9 := Nat.pow_le_pow_right (by omega) (by norm_num)
        calc 2 * (16 * G * (32 * Θ) ^ 3 * (16 * G * (32 * Θ) ^ 2)) = 2 ^ 34 * G ^ 2 * Θ ^ 5 := by
              ring
          _ ≤ 2 ^ 63 * G ^ 4 * Θ ^ 9 := Nat.mul_le_mul (Nat.mul_le_mul (by norm_num) hG2) hΘ5
          _ ≤ m := D.hadd
          _ < m + 1 := Nat.lt_succ_self m
      have hZ : 2 * (16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 3 * (16 * (G : ℤ) * (32 * (Θ : ℤ)) ^ 2))
          < (m : ℤ) + 1 := by
        exact_mod_cast hN2
      obtain ⟨l1, u1⟩ := abs_le.mp b1
      obtain ⟨l2, u2⟩ := abs_le.mp b2
      rw [abs_lt]; constructor <;> linarith
    have key := Lumen.Lift.Rep.unique hrh hrep' (Int.ModEq.refl _) (ba_natAbs_lt hsmall)
    have hrpos : (0 : ℤ) < (pr h₀).2 := by omega
    have h1 : (pr h₀).2 ≤ |(pr h₀).1| * r' := by
      have := congrArg abs key
      rw [abs_mul, abs_mul, abs_of_pos (by omega : (0 : ℤ) < r'), abs_of_pos hrpos] at this
      have hp1 : 1 ≤ |p'| := Int.one_le_abs hp'0
      nlinarith
    have h2 : (pr h₀).2 ≤ |(pr h₀).1| * (2 ^ 24 * (G : ℤ) * (W : ℤ) ^ 2) :=
      le_trans h1 (mul_le_mul_of_nonneg_left (le_trans hr'H (le_of_eq (by ring))) (abs_nonneg _))
    have h2R : ((pr h₀).2 : ℝ) ≤ |((pr h₀).1 : ℝ)| * (2 ^ 24 * (G : ℝ) * (W : ℝ) ^ 2) := by
      exact_mod_cast h2
    have hrR : (0 : ℝ) < ((pr h₀).2 : ℝ) := by exact_mod_cast hrpos
    show 1 ≤ (2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2 * |((((pr h₀).1 : ℚ) / ((pr h₀).2 : ℚ) : ℚ) : ℝ)|
    rw [hzR, abs_div, abs_of_pos hrR, mul_div_assoc', le_div_iff₀ hrR]
    linarith

/-- the smoothed indicator: bounded by `W`, and idempotent up to `(W+2)²·W/Θ` in mean square -/
theorem smooth_idem_p {b : ℕ} (hb : 0 < b) (W Θ : ℕ) (hW2 : 2 ≤ W) (hΘ : 1 ≤ Θ) (Sf : Finset ℕ)
    (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (W : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (Θ : ℝ) * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ W) ∧
      (Θ : ℝ) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ ((W : ℝ) + 2) ^ 2 * W := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hΘ0 : (0 : ℝ) < Θ := by exact_mod_cast hΘ
  obtain ⟨a, ha⟩ : ∃ a : ℤ → ℂ, a = fun h => (1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h) :=
    ⟨fun h => (1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h), rfl⟩
  have hP' : P = ∑ h ∈ S, a h • chi b h := by rw [hP, ha]
  have hSs : S ⊆ sres b := fun h hh => ((hS h).mp hh).1
  have hsumS : ∑ h ∈ S, ‖a h‖ ≤ W := by rw [ha]; exact bb_sum_acoef_le hb W Sf hW S hSs
  have hsumAll : ∑ h ∈ sres b, ‖a h‖ ≤ W := by
    rw [ha]; exact bb_sum_acoef_le hb W Sf hW _ subset_rfl
  have hPd : ∀ d, ‖P d‖ ≤ W := fun d => by
    rw [hP']; exact (bb_norm_trig_le b S a d).trans hsumS
  refine ⟨hPd, ?_⟩
  obtain ⟨f, hf⟩ : ∃ f : Fin b → ℂ, ∀ d, f d = if (d : ℕ) ∈ Sf then (1 : ℂ) else 0 :=
    ⟨fun d => if (d : ℕ) ∈ Sf then (1 : ℂ) else 0, fun d => rfl⟩
  have hfd : ∀ d, f d ^ 2 = f d := fun d => by rw [hf]; split_ifs <;> simp
  have hfn : ∀ d, ‖f d‖ ≤ 1 := fun d => by rw [hf]; split_ifs <;> simp
  have hfP : f - P = ∑ h ∈ sres b \ S, a h • chi b h := by
    funext d
    have e := inversion_fsum hb Sf hSf d
    rw [← Finset.sum_sdiff hSs] at e
    simp only [hP', hf, Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ha, ← e]
    ring
  have hsmall : ∀ h ∈ sres b \ S, (Θ : ℝ) * ‖a h‖ ≤ 1 := by
    intro h hh
    rw [Finset.mem_sdiff] at hh
    have hlt : (Θ : ℝ) * ‖fsum b Sf h‖ < b := by
      by_contra hc
      exact hh.2 ((hS h).mpr ⟨hh.1, not_lt.mp hc⟩)
    rw [ha]; beta_reduce
    rw [bb_norm_acoef, mul_div_assoc', div_le_one hb']
    exact hlt.le
  have hT : (Θ : ℝ) * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 ≤ W := by
    rw [Finset.mul_sum]
    calc ∑ h ∈ sres b \ S, (Θ : ℝ) * ‖a h‖ ^ 2 ≤ ∑ h ∈ sres b \ S, ‖a h‖ := by
          refine Finset.sum_le_sum fun h hh => ?_
          have h35 := hsmall h hh
          have hn := norm_nonneg (a h)
          nlinarith [mul_le_mul_of_nonneg_left h35 hn]
      _ ≤ ∑ h ∈ sres b, ‖a h‖ :=
          Finset.sum_le_sum_of_subset_of_nonneg Finset.sdiff_subset (fun _ _ _ => norm_nonneg _)
      _ ≤ W := hsumAll
  have hl2 : (1 / (b : ℝ)) * ∑ d : Fin b, ‖(f - P) d‖ ^ 2 = ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := by
    rw [hfP]; exact l2_of_coeffs hb _ Finset.sdiff_subset a
  have hpt : ∀ d, ‖(P - P ^ 2) d‖ ^ 2 ≤ ((W : ℝ) + 2) ^ 2 * ‖(f - P) d‖ ^ 2 := by
    intro d
    have e : (P - P ^ 2) d = (f - P) d * (P d + f d - 1) := by
      simp only [Pi.sub_apply, Pi.pow_apply]
      linear_combination (-1 : ℂ) * hfd d
    have hn : ‖P d + f d - 1‖ ≤ W + 2 := by
      calc ‖P d + f d - 1‖ ≤ ‖P d + f d‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
        _ ≤ ‖P d‖ + ‖f d‖ + ‖(1 : ℂ)‖ := by gcongr; exact norm_add_le _ _
        _ ≤ W + 1 + 1 := by rw [norm_one]; linarith [hPd d, hfn d]
        _ = W + 2 := by ring
    rw [e, norm_mul, mul_pow, mul_comm]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hn 2) (sq_nonneg _)
  have hsum : (1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2
      ≤ ((W : ℝ) + 2) ^ 2 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2 := by
    have h1 := Finset.sum_le_sum fun d (_ : d ∈ (univ : Finset (Fin b))) => hpt d
    rw [← Finset.mul_sum] at h1
    rw [← hl2]
    have hb1 : (0 : ℝ) ≤ 1 / b := by positivity
    calc (1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2
        ≤ (1 / b) * (((W : ℝ) + 2) ^ 2 * ∑ d : Fin b, ‖(f - P) d‖ ^ 2) :=
          mul_le_mul_of_nonneg_left h1 hb1
      _ = _ := by ring
  calc (Θ : ℝ) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2)
      ≤ (Θ : ℝ) * (((W : ℝ) + 2) ^ 2 * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2) :=
        mul_le_mul_of_nonneg_left hsum hΘ0.le
    _ = ((W : ℝ) + 2) ^ 2 * ((Θ : ℝ) * ∑ h ∈ sres b \ S, ‖a h‖ ^ 2) := by ring
    _ ≤ ((W : ℝ) + 2) ^ 2 * W := mul_le_mul_of_nonneg_left hT (by positivity)

/-- the scalar contradiction of the chain rule, with two real parameters (proved) -/
theorem scalar_obstruction {a g p e : ℂ} {Rc Bm : ℝ} (hRc : 0 < Rc) (hBm : 0 < Bm)
    (identity : a * g = 6 * e) (ha : 1 ≤ Rc * ‖a‖) (hp : 1 ≤ Bm * ‖p‖)
    (hg : 2 * Bm * ‖p - g‖ ≤ 1) (he : 12 * Rc * Bm * ‖e‖ < 1) : False := by
  have h1 : ‖a‖ * ‖g‖ = 6 * ‖e‖ := by
    rw [← norm_mul, identity, norm_mul]
    simp
  have h2 : ‖p‖ ≤ ‖p - g‖ + ‖g‖ := by
    calc ‖p‖ = ‖(p - g) + g‖ := by rw [sub_add_cancel]
      _ ≤ ‖p - g‖ + ‖g‖ := norm_add_le _ _
  have h2' : Bm * ‖p‖ ≤ Bm * ‖p - g‖ + Bm * ‖g‖ := by
    have := mul_le_mul_of_nonneg_left h2 hBm.le
    linarith [mul_add Bm ‖p - g‖ ‖g‖]
  have h3 : 1 ≤ 2 * (Bm * ‖g‖) := by linarith
  have h4 : 1 ≤ (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) := by
    calc (1 : ℝ) = 1 * 1 := by ring
      _ ≤ (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) := mul_le_mul ha h3 (by norm_num) (by positivity)
  have h5 : (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) = 12 * Rc * Bm * ‖e‖ := by
    calc (Rc * ‖a‖) * (2 * (Bm * ‖g‖)) = 2 * Rc * Bm * (‖a‖ * ‖g‖) := by ring
      _ = 12 * Rc * Bm * ‖e‖ := by rw [h1]; ring
  linarith

/-- the two numeral inequalities of `binary_obstruction_p` (BLUEPRINT-F12C §5 (i), (ii)), from `hΘ`
(BINARY auxiliary) -/
theorem bp_final_ineq {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) :
    (2 * (32 * W)) ^ 2 * (1 + 2 * W) ^ 2 * ((W + 2) ^ 2 * W) ≤ Θ ∧
      (12 * (2 ^ 24 * G * W ^ 2) * (32 * W)) ^ 2 * (16 * K * W) * ((W + 2) ^ 2 * W) < Θ := by
  have hW := D.hW2
  have hG := D.hG1
  have hK := D.hK1
  have hG2 : 1 ≤ G ^ 2 := Nat.one_le_pow _ _ (by omega)
  have e1 : 1 + 2 * W ≤ 3 * W := by omega
  have e2 : W + 2 ≤ 2 * W := by omega
  constructor
  · calc (2 * (32 * W)) ^ 2 * (1 + 2 * W) ^ 2 * ((W + 2) ^ 2 * W)
        ≤ (2 * (32 * W)) ^ 2 * (3 * W) ^ 2 * ((2 * W) ^ 2 * W) := by gcongr
      _ = 147456 * W ^ 7 := by ring
      _ ≤ 2 ^ 72 * W ^ 10 :=
          Nat.mul_le_mul (by norm_num) (Nat.pow_le_pow_right (by omega) (by norm_num))
      _ = 2 ^ 72 * 1 * 1 * W ^ 10 := by ring
      _ ≤ 2 ^ 72 * G ^ 2 * K * W ^ 10 :=
          Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul le_rfl hG2) hK) le_rfl
      _ ≤ Θ := D.hΘ
  · have hpos : 0 < G ^ 2 * K * W ^ 10 :=
      Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (pow_pos (by omega) 10)
    calc (12 * (2 ^ 24 * G * W ^ 2) * (32 * W)) ^ 2 * (16 * K * W) * ((W + 2) ^ 2 * W)
        ≤ (12 * (2 ^ 24 * G * W ^ 2) * (32 * W)) ^ 2 * (16 * K * W) * ((2 * W) ^ 2 * W) := by
          gcongr
      _ = 9 * 2 ^ 68 * (G ^ 2 * K * W ^ 10) := by ring
      _ < 2 ^ 72 * (G ^ 2 * K * W ^ 10) := by
          generalize G ^ 2 * K * W ^ 10 = x at hpos ⊢
          omega
      _ = 2 ^ 72 * G ^ 2 * K * W ^ 10 := by ring
      _ ≤ Θ := D.hΘ

/-- **the binary obstruction** with separate parameters -/
theorem binary_obstruction_p {m W G K Θ : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinP m W G K Θ Sf R Q X U α β k₁ N) : False := by
  obtain ⟨hΘ1, h32W, -, -, -⟩ := bp_basic D
  obtain ⟨hcN, heN⟩ := bp_final_ineq D
  have hW2 := D.hW2
  have hb : 0 < m + 1 := Nat.succ_pos m
  have hbR : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hWr : (2 : ℝ) ≤ W := by exact_mod_cast hW2
  have hW0 : (0 : ℝ) < W := by linarith
  have hΘ0 : (0 : ℝ) < Θ := by exact_mod_cast hΘ1
  have hG0 : (0 : ℝ) < G := Nat.cast_pos.mpr (by have := D.hG1; omega)
  have hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (W : ℝ) * ((m + 1 : ℕ) : ℝ) := by
    push_cast; exact D.hW
  -- a large non-constant mode `h₀`
  obtain ⟨h₀, hh₀, h₀0, hbig₀⟩ := big_mode hb W (by omega) Sf D.hSf D.hmean hW
  have hbig₀' : ((m : ℝ) + 1) ≤ 32 * W * ‖fsum (m + 1) Sf h₀‖ := by exact_mod_cast hbig₀
  -- the significant modes
  obtain ⟨S, hS⟩ : ∃ S : Finset ℤ, ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖ :=
    ⟨(sres (m + 1)).filter (fun h => ((m : ℝ) + 1) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖),
      fun h => Finset.mem_filter⟩
  have hS' : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m + 1 : ℕ) : ℝ) ≤ (Θ : ℝ) * ‖fsum (m + 1) Sf h‖ := by
    intro h; simp only [hS, Nat.cast_add, Nat.cast_one]
  have hSs : S ⊆ sres (m + 1) := fun h hh => ((hS h).mp hh).1
  have h32 : (32 : ℝ) * W ≤ Θ := by exact_mod_cast h32W
  have hh₀S : h₀ ∈ S :=
    (hS h₀).mpr ⟨hh₀, hbig₀'.trans (mul_le_mul_of_nonneg_right h32 (norm_nonneg _))⟩
  -- the lifts
  obtain ⟨z, -, hzb, hz2, hz3, hzh₀⟩ := lifts_exist_p D S hS h₀ hh₀ h₀0 hbig₀'
  -- the smoothed function and its derivative
  obtain ⟨a, ha⟩ : ∃ a : ℤ → ℂ,
      a = fun h => (1 / ((m + 1 : ℕ) : ℂ)) * (starRingEnd ℂ) (fsum (m + 1) Sf h) :=
    ⟨fun h => (1 / ((m + 1 : ℕ) : ℂ)) * (starRingEnd ℂ) (fsum (m + 1) Sf h), rfl⟩
  obtain ⟨P, hP⟩ : ∃ P : Fin (m + 1) → ℂ, P = ∑ h ∈ S, a h • chi (m + 1) h :=
    ⟨∑ h ∈ S, a h • chi (m + 1) h, rfl⟩
  obtain ⟨Dq, hDq⟩ : ∃ Dq : Fin (m + 1) → ℂ,
      Dq = ∑ h ∈ S, (((z h : ℚ) : ℂ) * a h) • chi (m + 1) h :=
    ⟨∑ h ∈ S, (((z h : ℚ) : ℂ) * a h) • chi (m + 1) h, rfl⟩
  obtain ⟨hPd, hQ⟩ := smooth_idem_p hb W Θ hW2 hΘ1 Sf D.hSf hW S hS' P (by rw [hP, ha])
  have hQ0 : 0 ≤ (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2 := by
    positivity
  -- the identity of the chain rule
  have hid := chain_fourier hb S a (fun h => ((z h : ℚ) : ℂ)) h₀
    (fun i hi j hj hd => by
      have := hz2 i hi j hj hd
      beta_reduce
      exact_mod_cast this)
    (fun i hi j hj k hk hd => by
      have := hz3 i hi j hj k hk hd
      beta_reduce
      exact_mod_cast this)
  beta_reduce at hid
  rw [← hP, ← hDq] at hid
  -- norms of the coefficients
  have hna : ∀ h, ‖a h‖ = ‖fsum (m + 1) Sf h‖ / ((m : ℝ) + 1) := by
    intro h; rw [ha]; beta_reduce; rw [bb_norm_acoef, Nat.cast_add, Nat.cast_one]
  have hsumS : ∑ h ∈ S, ‖a h‖ ≤ W := by rw [ha]; exact bb_sum_acoef_le hb W Sf hW S hSs
  -- (a) the height of the lift at `h₀`
  have ha' : 1 ≤ ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * ‖((z h₀ : ℚ) : ℂ)‖ := by
    rw [Complex.norm_ratCast]; exact hzh₀
  -- (p) the coefficient of `P` at `h₀`
  have hLP : coef (m + 1) h₀ P = a h₀ := by
    rw [hP, map_sum, Finset.sum_eq_single h₀]
    · rw [map_smul, coef_chi hb, if_pos (by simp), smul_eq_mul, mul_one]
    · intro h hh hne
      rw [map_smul, coef_chi hb, if_neg, smul_zero]
      intro hd
      exact hne (sres_inj (hSs hh) hh₀ hd)
    · intro hn; exact absurd hh₀S hn
  have hp : 1 ≤ (32 * (W : ℝ)) * ‖coef (m + 1) h₀ P‖ := by
    rw [hLP, hna, mul_div_assoc', le_div_iff₀ hbR, one_mul]
    exact hbig₀'
  -- (g) `p - g` is the coefficient of `(1 - 2P)(P - P²)`
  have hpg : coef (m + 1) h₀ P - (3 * coef (m + 1) h₀ (P ^ 2) - 2 * coef (m + 1) h₀ (P ^ 3))
      = coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2)) := by
    have e : (1 - (2 : ℂ) • P) * (P - P ^ 2) = P - (3 : ℂ) • P ^ 2 + (2 : ℂ) • P ^ 3 := by
      funext d
      simp only [Pi.mul_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, Pi.pow_apply,
        Pi.one_apply, smul_eq_mul]
      ring
    rw [e, map_add, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul]; ring
  have hq : ∀ d, ‖(1 - (2 : ℂ) • P) d‖ ≤ 1 + 2 * W := by
    intro d
    simp only [Pi.sub_apply, Pi.one_apply, Pi.smul_apply, smul_eq_mul]
    calc ‖1 - 2 * P d‖ ≤ ‖(1 : ℂ)‖ + ‖2 * P d‖ := norm_sub_le _ _
      _ = 1 + 2 * ‖P d‖ := by rw [norm_one, norm_mul]; norm_num
      _ ≤ 1 + 2 * W := by linarith [hPd d]
  have hq2 : (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(1 - (2 : ℂ) • P) d‖ ^ 2
      ≤ (1 + 2 * (W : ℝ)) ^ 2 := by
    have hb1 : (0 : ℝ) ≤ 1 / ((m + 1 : ℕ) : ℝ) := by positivity
    calc (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(1 - (2 : ℂ) • P) d‖ ^ 2
        ≤ (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), (1 + 2 * (W : ℝ)) ^ 2 := by
          refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun d _ => ?_) hb1
          exact pow_le_pow_left₀ (norm_nonneg _) (hq d) 2
      _ = (1 + 2 * (W : ℝ)) ^ 2 := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
          field_simp
  have hcR : (2 * (32 * (W : ℝ))) ^ 2 * (1 + 2 * (W : ℝ)) ^ 2 * (((W : ℝ) + 2) ^ 2 * W)
      ≤ (Θ : ℝ) := by
    exact_mod_cast hcN
  have hg : 2 * (32 * (W : ℝ)) * ‖coef (m + 1) h₀ P
      - (3 * coef (m + 1) h₀ (P ^ 2) - 2 * coef (m + 1) h₀ (P ^ 3))‖ ≤ 1 := by
    rw [hpg]
    have h1 := coef_mul_norm_sq_le hb h₀ (1 - (2 : ℂ) • P) (P - P ^ 2)
    have hx0 : 0 ≤ 2 * (32 * (W : ℝ)) * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖ := by
      positivity
    have hsq : (2 * (32 * (W : ℝ)) * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖) ^ 2
        ≤ 1 := by
      have hle : (Θ : ℝ) * ((2 * (32 * (W : ℝ))) ^ 2 * ((1 + 2 * (W : ℝ)) ^ 2
          * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2))) ≤ (Θ : ℝ) * 1 := by
        calc (Θ : ℝ) * ((2 * (32 * (W : ℝ))) ^ 2 * ((1 + 2 * (W : ℝ)) ^ 2
              * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)))
            = (2 * (32 * (W : ℝ))) ^ 2 * (1 + 2 * (W : ℝ)) ^ 2
              * ((Θ : ℝ) * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)) := by
              ring
          _ ≤ (2 * (32 * (W : ℝ))) ^ 2 * (1 + 2 * (W : ℝ)) ^ 2 * (((W : ℝ) + 2) ^ 2 * W) :=
              mul_le_mul_of_nonneg_left hQ (by positivity)
          _ ≤ (Θ : ℝ) * 1 := by rw [mul_one]; exact hcR
      have hle' := le_of_mul_le_mul_left hle hΘ0
      calc (2 * (32 * (W : ℝ)) * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖) ^ 2
          = (2 * (32 * (W : ℝ))) ^ 2
              * ‖coef (m + 1) h₀ ((1 - (2 : ℂ) • P) * (P - P ^ 2))‖ ^ 2 := by ring
        _ ≤ (2 * (32 * (W : ℝ))) ^ 2 * ((1 + 2 * (W : ℝ)) ^ 2
              * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)) :=
          mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_right hq2 hQ0)) (by positivity)
        _ ≤ 1 := hle'
    exact (sq_le_one_iff₀ hx0).mp hsq
  -- (e) the coefficient of `D (P - P²)`
  have hD2 : (1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖Dq d‖ ^ 2 ≤ 16 * (K : ℝ) * W := by
    rw [hDq, l2_of_coeffs hb S hSs]
    calc ∑ h ∈ S, ‖((z h : ℚ) : ℂ) * a h‖ ^ 2 ≤ ∑ h ∈ S, 16 * (K : ℝ) * ‖a h‖ := by
          refine Finset.sum_le_sum fun h hh => ?_
          have hy0 : 0 ≤ ‖fsum (m + 1) Sf h‖ / ((m : ℝ) + 1) := by positivity
          have hzy : ((z h : ℚ) : ℝ) ^ 2 * (‖fsum (m + 1) Sf h‖ / ((m : ℝ) + 1))
              ≤ 16 * (K : ℝ) := by
            rw [← mul_div_assoc, div_le_iff₀ hbR]; exact hzb h hh
          rw [norm_mul, mul_pow, hna h, Complex.norm_ratCast, sq_abs]
          nlinarith [mul_le_mul_of_nonneg_left hzy hy0]
      _ = 16 * (K : ℝ) * ∑ h ∈ S, ‖a h‖ := by rw [Finset.mul_sum]
      _ ≤ 16 * (K : ℝ) * W := by gcongr
  have heR : (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2 * (16 * (K : ℝ) * W)
      * (((W : ℝ) + 2) ^ 2 * W) < (Θ : ℝ) := by
    exact_mod_cast heN
  have he : 12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))
      * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖ < 1 := by
    have h1 := coef_mul_norm_sq_le hb h₀ Dq (P - P ^ 2)
    have hx0 : 0 ≤ 12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))
        * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖ := by positivity
    have hsq : (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))
        * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖) ^ 2 < 1 := by
      have hlt : (Θ : ℝ) * ((12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2
          * (16 * (K : ℝ) * W
            * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)))
          < (Θ : ℝ) * 1 := by
        calc (Θ : ℝ) * ((12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2
              * (16 * (K : ℝ) * W
                * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)))
            = (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2 * (16 * (K : ℝ) * W)
              * ((Θ : ℝ) * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)) := by
              ring
          _ ≤ (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2 * (16 * (K : ℝ) * W)
              * (((W : ℝ) + 2) ^ 2 * W) := mul_le_mul_of_nonneg_left hQ (by positivity)
          _ < (Θ : ℝ) * 1 := by rw [mul_one]; exact heR
      have hlt' := lt_of_mul_lt_mul_left hlt hΘ0.le
      calc (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))
            * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖) ^ 2
          = (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2
              * ‖coef (m + 1) h₀ (Dq * (P - P ^ 2))‖ ^ 2 := by ring
        _ ≤ (12 * ((2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2) * (32 * (W : ℝ))) ^ 2
              * (16 * (K : ℝ) * W
                * ((1 / ((m + 1 : ℕ) : ℝ)) * ∑ d : Fin (m + 1), ‖(P - P ^ 2) d‖ ^ 2)) :=
          mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_right hD2 hQ0))
            (by positivity)
        _ < 1 := hlt'
    exact (sq_lt_one_iff₀ hx0).mp hsq
  have hRc : (0 : ℝ) < (2 : ℝ) ^ 24 * G * (W : ℝ) ^ 2 :=
    mul_pos (mul_pos (by norm_num) hG0) (pow_pos hW0 2)
  have hBm : (0 : ℝ) < 32 * (W : ℝ) := by linarith
  exact scalar_obstruction hRc hBm hid ha' hp hg he

end F12C
