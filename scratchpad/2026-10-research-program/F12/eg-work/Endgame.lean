import F12.Cert

/-!
# The endgame: numerical lemmas at `b ≥ 2^24` and the core theorem (BLUEPRINT-F12 §3.7–3.8;
XII7 §3.3, §3.4, §3.6 with the constants of the blueprint)

Every statement of the module is proved; `core`, `core_hi`, `core_lo` compose the lemmas above
them.  The numerical lemmas are reduced to statements about real numbers (`kern_ge9`,
`kern_eq8`, `kappa_real`, `half_real`) before the casts enter.
-/

namespace F12

open Finset WeylTop

theorem TT_bounds {b : ℕ} (hb : BB ≤ b) : 20 * TT b + 50 ≤ b ∧ b ≤ 20 * TT b + 69 := by
  unfold BB at hb
  unfold TT
  omega

/-- (K3) the non-resonant mass: `4 b √m ≤ 0.393 T²` -/
theorem rho_bound {b : ℕ} (hb : BB ≤ b) :
    4 * (b : ℝ) * Real.sqrt ((b - 1 : ℕ) : ℝ) ≤ 393 / 1000 * (TT b : ℝ) ^ 2 := by
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hn2 : b - 1 ≤ 20 * TT b + 68 := by omega
  have hn3 : 16777215 ≤ b - 1 := by omega
  have hbm : (b : ℝ) = ((b - 1 : ℕ) : ℝ) + 1 := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [hbm]
  generalize b - 1 = m at hn2 hn3 ⊢
  generalize TT b = T at hn2 ⊢
  have hmR : (16777215 : ℝ) ≤ m := by exact_mod_cast hn3
  have hT : ((m : ℝ) - 68) / 20 ≤ T := by
    have : (m : ℝ) ≤ 20 * T + 68 := by exact_mod_cast hn2
    rw [div_le_iff₀ (by norm_num)]; linarith
  have hr : (4095 : ℝ) ≤ Real.sqrt (m : ℝ) := by
    rw [Real.le_sqrt (by norm_num) (by positivity)]
    norm_num
    linarith
  have hr2 : Real.sqrt (m : ℝ) ^ 2 = m := Real.sq_sqrt (by positivity)
  generalize Real.sqrt (m : ℝ) = r at hr hr2 ⊢
  have hpoly : 1600 * (r ^ 2 + 1) * r ≤ 393 / 1000 * (r ^ 2 - 68) ^ 2 := by
    have ht : 0 ≤ r - 4095 := by linarith
    nlinarith [mul_nonneg ht ht, mul_nonneg (mul_nonneg ht ht) ht,
      mul_nonneg (mul_nonneg ht ht) (mul_nonneg ht ht)]
  rw [← hr2] at hT ⊢
  have hT0 : (0 : ℝ) ≤ (r ^ 2 - 68) / 20 := by
    apply div_nonneg _ (by norm_num); nlinarith
  have hTT := pow_le_pow_left₀ hT0 hT 2
  have e : ((r ^ 2 - 68) / 20) ^ 2 = (r ^ 2 - 68) ^ 2 / 400 := by ring
  rw [e] at hTT
  nlinarith

/-- (N2) in real numbers -/
theorem kappa_real {B T s c nI nJ R : ℝ} (hB : 16777216 ≤ B) (hnI0 : 0 ≤ nI)
    (hnJ0 : 0 ≤ nJ) (hnI : T ≤ 2 * nI) (hnJ : T ≤ 2 * nJ) (hs0 : 0 ≤ s) (hR0 : 0 ≤ R)
    (hrho : 4 * B * s ≤ 393 / 1000 * T ^ 2) (hct : c ≤ 3 / B ^ 4)
    (hc : nI * nJ * T ^ 2 / (2 * B) ≤ T * s * (nI + nJ) / 2
      + 2 * ((B + 2) / (4 * B ^ 2)) * R + 2 * c * (nI * nJ * T ^ 2)) :
    606 / 1000 * (nI * nJ * T ^ 2) ≤ R := by
  have hB0 : (0 : ℝ) < B := by linarith
  have hN0 : 0 ≤ nI * nJ * T ^ 2 := by positivity
  -- the first term
  have hA : B * (T * s * (nI + nJ)) ≤ 393 / 1000 * (nI * nJ * T ^ 2) := by
    have h1 : T * (nI + nJ) ≤ 4 * (nI * nJ) := by nlinarith
    calc B * (T * s * (nI + nJ)) = B * s * (T * (nI + nJ)) := by ring
      _ ≤ B * s * (4 * (nI * nJ)) := by gcongr
      _ = (4 * B * s) * (nI * nJ) := by ring
      _ ≤ (393 / 1000 * T ^ 2) * (nI * nJ) := by gcongr
      _ = 393 / 1000 * (nI * nJ * T ^ 2) := by ring
  generalize nI * nJ * T ^ 2 = N at hc hA hN0 ⊢
  -- multiply by 2B
  have h2 : N ≤ B * (T * s * (nI + nJ)) + (B + 2) / B * R + 4 * B * c * N := by
    have h := mul_le_mul_of_nonneg_left hc (by positivity : (0 : ℝ) ≤ 2 * B)
    have e1 : 2 * B * (N / (2 * B)) = N := by field_simp
    have e2 : 2 * B * (T * s * (nI + nJ) / 2 + 2 * ((B + 2) / (4 * B ^ 2)) * R + 2 * c * N)
        = B * (T * s * (nI + nJ)) + (B + 2) / B * R + 4 * B * c * N := by
      field_simp; ring
    rw [e1, e2] at h
    exact h
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y = 1 / B := ⟨_, rfl⟩
  have hyB : B * y = 1 := by rw [hy]; field_simp
  have hy0 : 0 < y := by rw [hy]; positivity
  have hy1 : y ≤ 1 / 16777216 := by
    rw [hy]; exact one_div_le_one_div_of_le (by norm_num) hB
  have hC : 4 * B * c * N ≤ 12 * y ^ 3 * N := by
    have hc4 : c ≤ 3 * y ^ 4 := by
      have : 3 / B ^ 4 = 3 * y ^ 4 := by rw [hy]; field_simp
      linarith
    calc 4 * B * c * N ≤ 4 * B * (3 * y ^ 4) * N := by gcongr
      _ = 12 * (B * y) * y ^ 3 * N := by ring
      _ = 12 * y ^ 3 * N := by rw [hyB]; ring
  have hBR : (B + 2) / B * R = (1 + 2 * y) * R := by rw [hy]; field_simp
  rw [hBR] at h2
  by_contra hcon
  have hcon' : R < 606 / 1000 * N := lt_of_not_ge hcon
  have h3 : (1 + 2 * y) * R ≤ (1 + 2 * y) * (606 / 1000 * N) :=
    mul_le_mul_of_nonneg_left hcon'.le (by positivity)
  have h4 : y * N ≤ 1 / 16777216 * N := mul_le_mul_of_nonneg_right hy1 hN0
  have h5 : y ^ 3 * N ≤ y * N := by
    have : y ^ 3 ≤ y := by
      have : y ^ 2 ≤ 1 := by nlinarith
      nlinarith
    exact mul_le_mul_of_nonneg_right this hN0
  have h6 : (1 + 2 * y) * (606 / 1000 * N) = 606 / 1000 * N + 1212 / 1000 * (y * N) := by ring
  -- N ≤ 0.393 N + (0.606 N + 1.212 y N) + 12 y³ N; so 0.001 N ≤ 1.212 yN + 12 y³ N ≤ 13.212 N / 2^24
  have h7 : N ≤ 0 := by nlinarith
  have h8 : N = 0 := le_antisymm h7 hN0
  rw [h8] at hcon'
  linarith

/-- (K4) from the certificate to `κ₀ = 0.606` -/
theorem cert_kappa {b x : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (I J : Finset ℕ) (hI : TT b ≤ 2 * I.card) (hJ : TT b ≤ 2 * J.card) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j))
    (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < TT b, ∀ k'' < TT b, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    606 / 1000 * (I.card * J.card * (TT b : ℝ) ^ 2)
      ≤ ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖ * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
          * ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2 := by
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hc := cert (by omega) hp hx (by omega) I J α β hα hα' hβ hβ' A Y hY k₀ hne
  have hBR : (16777216 : ℝ) ≤ (b : ℝ) := by exact_mod_cast hb'
  have hnI : (TT b : ℝ) ≤ 2 * (I.card : ℝ) := by exact_mod_cast hI
  have hnJ : (TT b : ℝ) ≤ 2 * (J.card : ℝ) := by exact_mod_cast hJ
  have hc' := le_of_le_of_eq hc (by ring : _ = (TT b : ℝ) * Real.sqrt ((b - 1 : ℕ) : ℝ)
      * ((I.card : ℝ) + J.card) / 2
      + 2 * (((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2)) * (‖∑ i ∈ I, ee ((α i : ℝ) / b)‖
        * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
        * ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2)
      + 2 * ct b (2 * b - 2) * (I.card * J.card * (TT b : ℝ) ^ 2))
  exact kappa_real hBR (by positivity) (by positivity) hnI hnJ
    (Real.sqrt_nonneg _) (by positivity) (rho_bound hb) (ct_top (by omega)) hc'

/-- `T sin(cπ/m) ≥ c π/20 · (1 - 68/m) - tiny`, the shape of (N3) -/
theorem T_sin_ge {m T c : ℝ} (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) (hc0 : 0 < c)
    (hc : c ≤ 9) :
    T * (c * Real.pi / m) * (1 - 1 / 10 ^ 10) ≤ T * Real.sin (c * Real.pi / m)
      ∧ c * Real.pi / 20 * (1 - 68 / m) ≤ T * (c * Real.pi / m) := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  have hx : 0 < c * Real.pi / m := by positivity
  have hs := Real.sin_gt_sub_cube hx
  have hxs : c * Real.pi / m ≤ 1 / 100000 := by
    rw [div_le_iff₀ hm0]; nlinarith
  have hsq : (c * Real.pi / m) ^ 2 ≤ (1 / 100000) ^ 2 := by gcongr
  have hT0 : (0 : ℝ) ≤ T := by
    have : (0 : ℝ) ≤ (m - 68) / 20 := by
      apply div_nonneg _ (by norm_num); linarith
    linarith
  constructor
  · have h1 : c * Real.pi / m * (1 - 1 / 10 ^ 10) ≤ Real.sin (c * Real.pi / m) := by
      have : (c * Real.pi / m) ^ 3 = c * Real.pi / m * (c * Real.pi / m) ^ 2 := by ring
      have h2 : c * Real.pi / m * (c * Real.pi / m) ^ 2 ≤ c * Real.pi / m * (1 / 100000) ^ 2 :=
        mul_le_mul_of_nonneg_left hsq hx.le
      nlinarith
    calc T * (c * Real.pi / m) * (1 - 1 / 10 ^ 10) = T * (c * Real.pi / m * (1 - 1 / 10 ^ 10)) := by
          ring
      _ ≤ T * Real.sin (c * Real.pi / m) := mul_le_mul_of_nonneg_left h1 hT0
  · have h1 : (m - 68) / 20 * (c * Real.pi / m) ≤ T * (c * Real.pi / m) := by gcongr
    have h2 : (m - 68) / 20 * (c * Real.pi / m) = c * Real.pi / 20 * (1 - 68 / m) := by
      field_simp
    linarith

/-- (N3), the residues `|τ| ≥ 9` -/
theorem kern_ge9 {m T a : ℝ} (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) (ha9 : 9 ≤ a)
    (ha : 2 * a ≤ m) :
    (|Real.sin (Real.pi * T * (a / m))| / |Real.sin (Real.pi * (a / m))|) ^ 2
      ≤ 6 / 10 * T ^ 2 := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  obtain ⟨h1, h2⟩ := T_sin_ge hm hT (by norm_num : (0 : ℝ) < 9) le_rfl
  have h3 : 68 / m ≤ 1 / 100000 := by rw [div_le_iff₀ hm0]; linarith
  have hT0 : (0 : ℝ) ≤ T := by
    have : (0 : ℝ) ≤ (m - 68) / 20 := by
      apply div_nonneg _ (by norm_num); linarith
    linarith
  have h13 : 13 / 10 ≤ T * Real.sin (9 * Real.pi / m) := by nlinarith
  have hs9 : Real.sin (9 * Real.pi / m) ≤ Real.sin (Real.pi * (a / m)) := by
    apply Real.sin_le_sin_of_le_of_le_pi_div_two
    · have : 0 ≤ 9 * Real.pi / m := by positivity
      linarith
    · rw [mul_div_assoc', div_le_iff₀ hm0]; nlinarith
    · rw [mul_div_assoc', div_le_div_iff_of_pos_right hm0]; nlinarith
  have hsa : 0 < Real.sin (Real.pi * (a / m)) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · have : 0 < a := by linarith
      positivity
    · rw [mul_div_assoc', div_lt_iff₀ hm0]; nlinarith
  rw [abs_of_pos hsa]
  have hnum : |Real.sin (Real.pi * T * (a / m))| ≤ 1 := Real.abs_sin_le_one _
  have hTs : T * Real.sin (9 * Real.pi / m) ≤ T * Real.sin (Real.pi * (a / m)) :=
    mul_le_mul_of_nonneg_left hs9 hT0
  have hq : |Real.sin (Real.pi * T * (a / m))| / Real.sin (Real.pi * (a / m)) ≤ T * (10 / 13) := by
    rw [div_le_iff₀ hsa]; nlinarith
  have hq0 : 0 ≤ |Real.sin (Real.pi * T * (a / m))| / Real.sin (Real.pi * (a / m)) := by positivity
  calc _ ≤ (T * (10 / 13)) ^ 2 := pow_le_pow_left₀ hq0 hq 2
    _ ≤ 6 / 10 * T ^ 2 := by nlinarith [sq_nonneg T]

/-- `cos(π/10) ≤ 0.96` (Probe2) -/
theorem cos_pi_div_ten_le : Real.cos (Real.pi / 10) ≤ 96 / 100 := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hpos : (0 : ℝ) < Real.pi / 10 := by positivity
  have hx : |Real.pi / 10| ≤ 1 := by
    rw [abs_of_pos hpos]; linarith
  have h := (abs_le.1 (Real.cos_bound hx)).2
  rw [abs_of_pos hpos] at h
  have hx1 : (0.31415 : ℝ) ≤ Real.pi / 10 := by linarith
  have hx2 : Real.pi / 10 ≤ 0.31416 := by linarith
  have hsq : (0.31415 : ℝ) ^ 2 ≤ (Real.pi / 10) ^ 2 := by gcongr
  have h4 : (Real.pi / 10) ^ 4 ≤ (0.31416 : ℝ) ^ 4 := by gcongr
  norm_num at hsq h4
  linarith

/-- (N3), the residues `|τ| = 8` -/
theorem kern_eq8 {m T : ℝ} (hm : 16777215 ≤ m) (hT : (m - 68) / 20 ≤ T) (hT' : T ≤ m / 20) :
    (|Real.sin (Real.pi * T * (8 / m))| / |Real.sin (Real.pi * (8 / m))|) ^ 2
      ≤ 6 / 10 * T ^ 2 := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d4
  have hm0 : (0 : ℝ) < m := by linarith
  obtain ⟨h1, h2⟩ := T_sin_ge hm hT (by norm_num : (0 : ℝ) < 8) (by norm_num)
  have h3 : 68 / m ≤ 1 / 100000 := by rw [div_le_iff₀ hm0]; linarith
  have hT0 : (0 : ℝ) ≤ T := by
    have : (0 : ℝ) ≤ (m - 68) / 20 := by
      apply div_nonneg _ (by norm_num); linarith
    linarith
  have h125 : 125 / 100 ≤ T * Real.sin (8 * Real.pi / m) := by nlinarith
  have e8 : Real.pi * (8 / m) = 8 * Real.pi / m := by ring
  have hsa : 0 < Real.sin (Real.pi * (8 / m)) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · positivity
    · rw [mul_div_assoc', div_lt_iff₀ hm0]; nlinarith
  rw [abs_of_pos hsa]
  -- the numerator
  have hy0 : 0 ≤ Real.pi * T * (8 / m) := by positivity
  have hy1 : Real.pi * T * (8 / m) ≤ 2 * Real.pi / 5 := by
    have : T * (8 / m) ≤ 2 / 5 := by
      rw [mul_div_assoc', div_le_iff₀ hm0]; linarith [(le_div_iff₀ (by norm_num : (0:ℝ) < 20)).1 hT']
    calc Real.pi * T * (8 / m) = Real.pi * (T * (8 / m)) := by ring
      _ ≤ Real.pi * (2 / 5) := by gcongr
      _ = 2 * Real.pi / 5 := by ring
  have hsin : Real.sin (Real.pi * T * (8 / m)) ≤ 96 / 100 := by
    have hmono : Real.sin (Real.pi * T * (8 / m)) ≤ Real.sin (2 * Real.pi / 5) := by
      apply Real.sin_le_sin_of_le_of_le_pi_div_two
      · linarith
      · linarith
      · exact hy1
    have hc : Real.sin (2 * Real.pi / 5) = Real.cos (Real.pi / 10) := by
      rw [← Real.cos_pi_div_two_sub]; congr 1; ring
    linarith [cos_pi_div_ten_le]
  have hsin0 : 0 ≤ Real.sin (Real.pi * T * (8 / m)) :=
    Real.sin_nonneg_of_nonneg_of_le_pi hy0 (by linarith)
  rw [abs_of_nonneg hsin0]
  have hq : Real.sin (Real.pi * T * (8 / m)) / Real.sin (Real.pi * (8 / m)) ≤ T * (768 / 1000) := by
    rw [div_le_iff₀ hsa, e8]; nlinarith
  have hq0 : 0 ≤ Real.sin (Real.pi * T * (8 / m)) / Real.sin (Real.pi * (8 / m)) := by positivity
  calc _ ≤ (T * (768 / 1000)) ^ 2 := pow_le_pow_left₀ hq0 hq 2
    _ ≤ 6 / 10 * T ^ 2 := by nlinarith [sq_nonneg T]

/-- the centred residue of `X` modulo `m` -/
theorem centred_res {m : ℕ} (hm : 0 < m) (X : ℤ) :
    ∃ τ q : ℤ, X = (m : ℤ) * q + τ ∧ 2 * |τ| ≤ (m : ℤ) := by
  have h1 := Int.emod_add_mul_ediv X (m : ℤ)
  have h2 := Int.emod_nonneg X (by omega : (m : ℤ) ≠ 0)
  have h3 := Int.emod_lt_of_pos X (by omega : (0 : ℤ) < m)
  by_cases h : 2 * (X % (m : ℤ)) ≤ m
  · refine ⟨X % m, X / m, by linarith, ?_⟩
    rw [abs_of_nonneg h2]; exact h
  · refine ⟨X % m - m, X / m + 1, by linarith, ?_⟩
    rw [abs_of_neg (by linarith)]; linarith

/-- (K5, K6) the Dirichlet kernel away from the seven smallest residues (XII7 Lemma D and
conditions (C1), (C2), with `|τ| ≤ 7`) -/
theorem dirichlet_big {b x : ℕ} (hb : BB ≤ b)
    (hX : ∀ τ : ℤ, |τ| ≤ 7 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ) :
    ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
      ≤ 6 / 10 * (TT b : ℝ) ^ 2 := by
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hn1 : 20 * TT b + 49 ≤ b - 1 := by omega
  have hn2 : b - 1 ≤ 20 * TT b + 68 := by omega
  have hn3 : 16777215 ≤ b - 1 := by omega
  generalize b - 1 = m at hX hn1 hn2 hn3 ⊢
  generalize TT b = T at hn1 hn2 ⊢
  have hmR : (16777215 : ℝ) ≤ m := by exact_mod_cast hn3
  have hm0 : (0 : ℝ) < m := by linarith
  have hT1R : ((m : ℝ) - 68) / 20 ≤ T := by
    have : (m : ℝ) ≤ 20 * T + 68 := by exact_mod_cast hn2
    rw [div_le_iff₀ (by norm_num)]; linarith
  have hT2R : (T : ℝ) ≤ m / 20 := by
    have : 20 * (T : ℝ) + 49 ≤ m := by exact_mod_cast hn1
    rw [le_div_iff₀ (by norm_num)]; linarith
  obtain ⟨τ, q, hXq, hτm⟩ := centred_res (by omega : 0 < m) ((x : ℤ) ^ 3)
  have hτ8 : 8 ≤ |τ| := by
    by_contra h
    exact hX τ (by omega) ⟨q, by rw [hXq]; ring⟩
  -- the summand depends on the residue only
  have hXR : (x : ℝ) ^ 3 = (m : ℝ) * q + τ := by exact_mod_cast hXq
  have hsum : ∀ k : ℕ, ee ((k : ℝ) * ((x : ℝ) ^ 3 / (m : ℝ))) = ee ((k : ℝ) * ((τ : ℝ) / m)) := by
    intro k
    have : (k : ℝ) * ((x : ℝ) ^ 3 / (m : ℝ)) = (k : ℝ) * ((τ : ℝ) / m) + (((k : ℤ) * q : ℤ) : ℝ) := by
      rw [hXR]; push_cast; field_simp; ring
    rw [this, ee_add, ee_intCast, mul_one]
  simp_rw [hsum]
  -- the modulus of the residue
  set a : ℝ := |(τ : ℝ)| with ha
  have ha8 : a = 8 ∨ 9 ≤ a := by
    rcases (show |τ| = 8 ∨ 9 ≤ |τ| by omega) with h | h
    · left; rw [ha, ← Int.cast_abs, h]; norm_num
    · right; rw [ha, ← Int.cast_abs]; exact_mod_cast h
  have ham : 2 * a ≤ m := by
    rw [ha, ← Int.cast_abs]; exact_mod_cast hτm
  have ha0 : 0 < a := by rcases ha8 with h | h <;> linarith
  have hsa : 0 < Real.sin (Real.pi * (a / m)) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · positivity
    · rw [mul_div_assoc', div_lt_iff₀ hm0]; nlinarith [Real.pi_pos]
  have hz : ∀ w : ℝ, w = a ∨ w = -a →
      |Real.sin (Real.pi * (T : ℝ) * (w / m))| = |Real.sin (Real.pi * (T : ℝ) * (a / m))| ∧
      |Real.sin (Real.pi * (w / m))| = |Real.sin (Real.pi * (a / m))| := by
    rintro w (rfl | rfl)
    · exact ⟨rfl, rfl⟩
    · constructor
      · rw [show Real.pi * (T : ℝ) * (-a / m) = -(Real.pi * T * (a / m)) by ring, Real.sin_neg,
          abs_neg]
      · rw [show Real.pi * (-a / m) = -(Real.pi * (a / m)) by ring, Real.sin_neg, abs_neg]
  obtain ⟨hz1, hz2⟩ := hz (τ : ℝ) (by
    rcases abs_choice (τ : ℝ) with h | h
    · left; rw [ha, h]
    · right; rw [ha, h, neg_neg])
  have hne : Real.sin (Real.pi * ((τ : ℝ) / m)) ≠ 0 := by
    intro h0; rw [h0, abs_zero] at hz2; linarith [abs_of_pos hsa]
  rw [norm_sum_ee_range T _ hne, hz1, hz2]
  rcases ha8 with h | h
  · rw [h]; exact kern_eq8 hmR hT1R hT2R
  · exact kern_ge9 hmR hT1R h ham

/-- (N4) in real numbers -/
theorem half_real {M T n S P1 P2 : ℝ} (hM : 16777215 ≤ M) (hMT : M ≤ 20 * T + 68)
    (hTM : 20 * T + 49 ≤ M) (hTn : T ≤ 2 * n)
    (hS : S ≤ 99 / 280 * T + 1 / 2 * P1 + 5 / 28 * P2)
    (h1 : P1 ≤ M / (2 * (((250 : ℕ) : ℝ) + 1)) + 2 * Real.pi * ((1 : ℕ) : ℝ) * T / (M + 1))
    (h2 : P2 ≤ M / (2 * (((250 : ℕ) : ℝ) + 1)) + 2 * Real.pi * ((2 : ℕ) : ℝ) * T / (M + 1)) :
    S ≤ 77 / 100 * n := by
  have hpi := Real.pi_lt_d4
  have hpi0 := Real.pi_pos
  have hM0 : (0 : ℝ) < M + 1 := by linarith
  have hT0 : (0 : ℝ) ≤ T := by linarith
  have hpT : Real.pi * T ≤ 3.1416 * T := mul_le_mul_of_nonneg_right hpi.le hT0
  have hp1 : 2 * Real.pi * ((1 : ℕ) : ℝ) * T / (M + 1) ≤ 1 := by
    rw [div_le_one hM0]; push_cast; nlinarith
  have hp2 : 2 * Real.pi * ((2 : ℕ) : ℝ) * T / (M + 1) ≤ 1 := by
    rw [div_le_one hM0]; push_cast; nlinarith
  have hd : M / (2 * (((250 : ℕ) : ℝ) + 1)) = M / 502 := by norm_num
  rw [hd] at h1 h2
  linarith

/-- (K7) a half-sample of the progression `(l + i s) mod m` on the circle `ℝ/bℤ` when neither `s`
nor `2s` has a residue of absolute value `≤ 250` (XII7 Corollary V, condition (C3)) -/
theorem half_ap_bound {b : ℕ} (hb : BB ≤ b) (l s : ℕ) {I : Finset ℕ} (hI : I ⊆ range (TT b))
    (hI2 : TT b ≤ 2 * I.card)
    (h1 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (s : ℤ) - r)
    (h2 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ 2 * (s : ℤ) - r) :
    ‖∑ i ∈ I, ee ((((l + i * s) % (b - 1) : ℕ) : ℝ) / b)‖ ≤ 77 / 100 * I.card := by
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hm2 : 2 ≤ b - 1 := by omega
  have hbR : (b : ℝ) = ((b - 1 : ℕ) : ℝ) + 1 := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  have hHS := half_sample (TT b) (fun i => ee ((((l + i * s) % (b - 1) : ℕ) : ℝ) / b))
    (fun i => norm_ee _) hI
  beta_reduce at hHS
  have hS1 : ∑ i ∈ range (TT b), ee ((((l + i * s) % (b - 1) : ℕ) : ℝ) / b)
      = ∑ i ∈ range (TT b),
          ee (((1 : ℕ) : ℝ) * (((l + i * s) % (b - 1) : ℕ) : ℝ) / (((b - 1 : ℕ) : ℝ) + 1)) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Nat.cast_one, one_mul, ← hbR]
  have hS2 : ∑ i ∈ range (TT b), ee ((((l + i * s) % (b - 1) : ℕ) : ℝ) / b) ^ 2
      = ∑ i ∈ range (TT b),
          ee (((2 : ℕ) : ℝ) * (((l + i * s) % (b - 1) : ℕ) : ℝ) / (((b - 1 : ℕ) : ℝ) + 1)) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← hbR, pow_two, ← ee_add]
    congr 1
    push_cast
    ring
  have hA1 := ap_sum_small (T := TT b) hm2 l s 1 250 (fun r hr hd => h1 r hr (by simpa using hd))
  have hA2 := ap_sum_small (T := TT b) hm2 l s 2 250 (fun r hr hd => h2 r hr (by simpa using hd))
  rw [← hS1] at hA1
  rw [← hS2] at hA2
  have hmR : (16777215 : ℝ) ≤ ((b - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 16777215 ≤ b - 1)
  have hmT : ((b - 1 : ℕ) : ℝ) ≤ 20 * (TT b : ℝ) + 68 := by
    exact_mod_cast (by omega : b - 1 ≤ 20 * TT b + 68)
  have hTm : 20 * (TT b : ℝ) + 49 ≤ ((b - 1 : ℕ) : ℝ) := by
    exact_mod_cast (by omega : 20 * TT b + 49 ≤ b - 1)
  have hTI : (TT b : ℝ) ≤ 2 * (I.card : ℝ) := by exact_mod_cast hI2
  exact half_real hmR hmT hTm hTI hHS hA1 hA2

/-- (K8, XII7 Lemma Z in the form used) two small residues force `s ≡ 1` -/
theorem endgame_arith {m : ℕ} (hm : m.Prime) (hm' : 16777215 ≤ m) {s : ℕ} {X τ σ : ℤ} {h : ℕ}
    (hh : h = 1 ∨ h = 2) (hsX : (m : ℤ) ∣ (s : ℤ) ^ 3 - X ^ 2) (hX : ¬ (m : ℤ) ∣ X)
    (hτ : |τ| ≤ 7) (hτ' : (m : ℤ) ∣ X - τ) (hσ : |σ| ≤ 250) (hσ' : (m : ℤ) ∣ (h : ℤ) * s - σ) :
    (m : ℤ) ∣ (s : ℤ) - 1 := by
  have hpz : Prime (m : ℤ) := Nat.prime_iff_prime_int.mp hm
  have hmZ : (16777215 : ℤ) ≤ m := by exact_mod_cast hm'
  -- σ³ ≡ h³τ² (mod m)
  have hdiv : (m : ℤ) ∣ σ ^ 3 - (h : ℤ) ^ 3 * τ ^ 2 := by
    have e : σ ^ 3 - (h : ℤ) ^ 3 * τ ^ 2
        = -(((h : ℤ) * s - σ) * (σ ^ 2 + σ * (h * s) + (h : ℤ) ^ 2 * (s : ℤ) ^ 2))
          + (h : ℤ) ^ 3 * ((s : ℤ) ^ 3 - X ^ 2) + (h : ℤ) ^ 3 * (X + τ) * (X - τ) := by ring
    rw [e]
    exact dvd_add (dvd_add (dvd_neg.2 (dvd_mul_of_dvd_left hσ' _)) (dvd_mul_of_dvd_right hsX _))
      (dvd_mul_of_dvd_right hτ' _)
  obtain ⟨hσ1, hσ2⟩ := abs_le.1 hσ
  obtain ⟨hτ1, hτ2⟩ := abs_le.1 hτ
  have hτsq : τ ^ 2 ≤ 49 := by nlinarith
  have hσ3 : |σ ^ 3| ≤ 250 ^ 3 := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg σ) hσ 3
  have hh8 : (h : ℤ) ^ 3 ≤ 8 := by rcases hh with rfl | rfl <;> norm_num
  have hh0 : (0 : ℤ) ≤ (h : ℤ) ^ 3 := by positivity
  have hτ0 : 0 ≤ τ ^ 2 := sq_nonneg τ
  have hprod : (h : ℤ) ^ 3 * τ ^ 2 ≤ 392 := by nlinarith
  have hprod0 : 0 ≤ (h : ℤ) ^ 3 * τ ^ 2 := mul_nonneg hh0 hτ0
  have heq : σ ^ 3 = (h : ℤ) ^ 3 * τ ^ 2 := by
    have habs : |σ ^ 3 - (h : ℤ) ^ 3 * τ ^ 2| < m := by
      rw [abs_lt]; obtain ⟨a1, a2⟩ := abs_le.1 hσ3; constructor <;> linarith
    have := Int.eq_zero_of_abs_lt_dvd hdiv habs
    linarith
  have hτne : τ ≠ 0 := by
    rintro rfl
    exact hX (by simpa using hτ')
  have hτpos : 0 < τ ^ 2 := by positivity
  have hσpos : 0 < σ := by
    by_contra hc
    have hc' : σ ≤ 0 := by omega
    have : σ ^ 3 ≤ 0 := by nlinarith [sq_nonneg σ]
    rcases hh with rfl | rfl <;> norm_num at heq <;> linarith
  have hσ7 : σ ≤ 7 := by
    by_contra hc
    have hc' : 8 ≤ σ := by omega
    have := pow_le_pow_left₀ (by norm_num) hc' 3
    linarith
  have hkey : σ = (h : ℤ) := by
    rcases hh with rfl | rfl <;> push_cast at heq ⊢ <;>
      interval_cases σ <;> interval_cases τ <;> omega
  rw [hkey] at hσ'
  have e2 : (h : ℤ) * s - h = h * ((s : ℤ) - 1) := by ring
  rw [e2] at hσ'
  rcases hpz.dvd_or_dvd hσ' with hd | hd
  · exfalso
    have hh2 : (h : ℤ) ≤ 2 := by rcases hh with rfl | rfl <;> norm_num
    have hh1 : (0 : ℤ) < h := by rcases hh with rfl | rfl <;> norm_num
    have := Int.le_of_dvd hh1 hd
    omega
  · exact hd

/-- a digit `2 ≤ x ≤ m - 2` does not have `x² ≡ 1 (mod m)`, `m` prime -/
theorem sq_ne_one {m x : ℕ} (hm : m.Prime) (hx2 : 2 ≤ x) (hxm : x + 2 ≤ m) :
    ¬ (m : ℤ) ∣ ((x ^ 2 % m : ℕ) : ℤ) - 1 := by
  intro hd
  have hpz : Prime (m : ℤ) := Nat.prime_iff_prime_int.mp hm
  have e : ((x ^ 2 : ℕ) : ℤ) = ((x ^ 2 % m : ℕ) : ℤ) + (m : ℤ) * ((x ^ 2 / m : ℕ) : ℤ) := by
    exact_mod_cast (Nat.mod_add_div _ _).symm
  have h2 : (m : ℤ) ∣ ((x : ℤ) - 1) * ((x : ℤ) + 1) := by
    have e2 : ((x : ℤ) - 1) * ((x : ℤ) + 1) = (((x ^ 2 % m : ℕ) : ℤ) - 1) + (m : ℤ) * ((x ^ 2 / m : ℕ) : ℤ) := by
      push_cast at e ⊢; linear_combination e
    rw [e2]; exact dvd_add hd (dvd_mul_right _ _)
  rcases hpz.dvd_or_dvd h2 with hd' | hd'
  · have := Int.le_of_dvd (by omega) hd'; omega
  · have := Int.le_of_dvd (by omega) hd'; omega

theorem sq_mod_pos {m x : ℕ} (hm : m.Prime) (hx1 : 1 ≤ x) (hxm : x < m) : 0 < x ^ 2 % m := by
  apply Nat.pos_of_ne_zero
  intro h0
  have hd : m ∣ x ^ 2 := Nat.dvd_of_mod_eq_zero h0
  have := Nat.le_of_dvd (by omega) (hm.dvd_of_dvd_pow hd)
  omega

/-- `s = x² mod m` and `X = x³`: `s³ ≡ X²`, and `m ∤ X` -/
theorem res_facts {m x : ℕ} (hm : m.Prime) (hx : ¬ m ∣ x) :
    (m : ℤ) ∣ ((x ^ 2 % m : ℕ) : ℤ) ^ 3 - ((x : ℤ) ^ 3) ^ 2 ∧ ¬ (m : ℤ) ∣ (x : ℤ) ^ 3 := by
  constructor
  · have e : ((x ^ 2 : ℕ) : ℤ) = ((x ^ 2 % m : ℕ) : ℤ) + (m : ℤ) * ((x ^ 2 / m : ℕ) : ℤ) := by
      exact_mod_cast (Nat.mod_add_div _ _).symm
    rw [Nat.cast_pow] at e
    have e2 : ((x ^ 2 % m : ℕ) : ℤ) ^ 3 - ((x : ℤ) ^ 3) ^ 2
        = (m : ℤ) * (-((x ^ 2 / m : ℕ) : ℤ) * (((x ^ 2 % m : ℕ) : ℤ) ^ 2
          + ((x ^ 2 % m : ℕ) : ℤ) * (x : ℤ) ^ 2 + (x : ℤ) ^ 4)) := by
      have e3 : ((x ^ 2 % m : ℕ) : ℤ) = (x : ℤ) ^ 2 - (m : ℤ) * ((x ^ 2 / m : ℕ) : ℤ) := by
        linear_combination -e
      rw [e3]; ring
    rw [e2]; exact dvd_mul_right _ _
  · intro hd
    have hd' : m ∣ x ^ 3 := by exact_mod_cast hd
    exact hx (hm.dvd_of_dvd_pow hd')

/-- the progression is injective on a window of length `≤ m` -/
theorem ap_inj {m T s : ℕ} (hm : m.Prime) (hs : ¬ m ∣ s) (hT : T ≤ m) (l : ℕ) :
    ∀ i < T, ∀ i' < T, (l + i * s) % m = (l + i' * s) % m → i = i' := by
  intro i hi i' hi' h
  have h1 : i * s ≡ i' * s [MOD m] := Nat.ModEq.add_left_cancel' l h
  have hc : Nat.gcd m s = 1 := (Nat.Prime.coprime_iff_not_dvd hm).2 hs
  have h2 : i ≡ i' [MOD m] := Nat.ModEq.cancel_right_of_coprime hc h1
  unfold Nat.ModEq at h2
  rwa [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h2

/-- the square position `T + i - j` on the rectangle, without wrap -/
theorem ap_rect_ge {m T s l₀ i j : ℕ} (hm : 0 < m) (hj : j < T)
    (h : (0 + j * s) % m ≤ (l₀ + T * s + i * s) % m) :
    (((l₀ + (T + i - j) * s) % m : ℕ) : ℤ)
      = (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) := by
  have hN : ((l₀ + (T + i - j) * s : ℕ) : ℤ) = (l₀ : ℤ) + ((T : ℤ) + i - j) * s := by
    push_cast [Nat.cast_sub (by omega : j ≤ T + i)]; ring
  have hA : (((l₀ + T * s + i * s) % m : ℕ) : ℤ) + (m : ℤ) * (((l₀ + T * s + i * s) / m : ℕ) : ℤ)
      = (l₀ : ℤ) + T * s + i * s := by
    have := Nat.mod_add_div (l₀ + T * s + i * s) m
    have h' : ((((l₀ + T * s + i * s) % m + m * ((l₀ + T * s + i * s) / m) : ℕ)) : ℤ)
        = ((l₀ + T * s + i * s : ℕ) : ℤ) := by rw [this]
    push_cast at h' ⊢; linarith
  have hB : (((0 + j * s) % m : ℕ) : ℤ) + (m : ℤ) * (((0 + j * s) / m : ℕ) : ℤ) = (j : ℤ) * s := by
    have := Nat.mod_add_div (0 + j * s) m
    have h' : ((((0 + j * s) % m + m * ((0 + j * s) / m) : ℕ)) : ℤ) = ((0 + j * s : ℕ) : ℤ) := by
      rw [this]
    push_cast at h' ⊢; linarith
  have hdiv : (m : ℤ) ∣ ((l₀ + (T + i - j) * s : ℕ) : ℤ)
      - ((((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ)) :=
    ⟨(((l₀ + T * s + i * s) / m : ℕ) : ℤ) - (((0 + j * s) / m : ℕ) : ℤ), by
      linear_combination hN - hA + hB⟩
  have hlt := Nat.mod_lt (l₀ + T * s + i * s) hm
  have h0 : (0 : ℤ) ≤ (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) := by
    have : ((((0 + j * s) % m : ℕ)) : ℤ) ≤ (((l₀ + T * s + i * s) % m : ℕ) : ℤ) := by exact_mod_cast h
    linarith
  have h1 : (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) < m := by
    have : (((l₀ + T * s + i * s) % m : ℕ) : ℤ) < m := by exact_mod_cast hlt
    have : (0 : ℤ) ≤ (((0 + j * s) % m : ℕ) : ℤ) := by positivity
    linarith
  rw [Int.natCast_mod]
  rw [← Int.emod_eq_of_lt h0 h1]
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.2 (Int.emod_eq_zero_of_dvd hdiv)

/-- the square position `T + i - j` on the rectangle, with wrap -/
theorem ap_rect_lt {m T s l₀ i j : ℕ} (hm : 0 < m) (hj : j < T)
    (h : (l₀ + T * s + i * s) % m < (0 + j * s) % m) :
    (((l₀ + (T + i - j) * s) % m : ℕ) : ℤ)
      = (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) + (m : ℤ) := by
  have hN : ((l₀ + (T + i - j) * s : ℕ) : ℤ) = (l₀ : ℤ) + ((T : ℤ) + i - j) * s := by
    push_cast [Nat.cast_sub (by omega : j ≤ T + i)]; ring
  have hA : (((l₀ + T * s + i * s) % m : ℕ) : ℤ) + (m : ℤ) * (((l₀ + T * s + i * s) / m : ℕ) : ℤ)
      = (l₀ : ℤ) + T * s + i * s := by
    have := Nat.mod_add_div (l₀ + T * s + i * s) m
    have h' : ((((l₀ + T * s + i * s) % m + m * ((l₀ + T * s + i * s) / m) : ℕ)) : ℤ)
        = ((l₀ + T * s + i * s : ℕ) : ℤ) := by rw [this]
    push_cast at h' ⊢; linarith
  have hB : (((0 + j * s) % m : ℕ) : ℤ) + (m : ℤ) * (((0 + j * s) / m : ℕ) : ℤ) = (j : ℤ) * s := by
    have := Nat.mod_add_div (0 + j * s) m
    have h' : ((((0 + j * s) % m + m * ((0 + j * s) / m) : ℕ)) : ℤ) = ((0 + j * s : ℕ) : ℤ) := by
      rw [this]
    push_cast at h' ⊢; linarith
  have hdiv : (m : ℤ) ∣ ((l₀ + (T + i - j) * s : ℕ) : ℤ)
      - ((((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) + (m : ℤ)) :=
    ⟨(((l₀ + T * s + i * s) / m : ℕ) : ℤ) - (((0 + j * s) / m : ℕ) : ℤ) - 1, by
      linear_combination hN - hA + hB⟩
  have hlt := Nat.mod_lt (0 + j * s) hm
  have h0 : (0 : ℤ) ≤ (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) + m := by
    have : (((0 + j * s) % m : ℕ) : ℤ) < m := by exact_mod_cast hlt
    have : (0 : ℤ) ≤ (((l₀ + T * s + i * s) % m : ℕ) : ℤ) := by positivity
    linarith
  have h1 : (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) + m < m := by
    have : (((l₀ + T * s + i * s) % m : ℕ) : ℤ) < (((0 + j * s) % m : ℕ) : ℤ) := by exact_mod_cast h
    linarith
  rw [Int.natCast_mod]
  rw [← Int.emod_eq_of_lt h0 h1]
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.2 (Int.emod_eq_zero_of_dvd hdiv)

theorem norm_sum_ee_le (I : Finset ℕ) (f : ℕ → ℝ) : ‖∑ i ∈ I, ee (f i)‖ ≤ (I.card : ℝ) := by
  calc ‖∑ i ∈ I, ee (f i)‖ ≤ ∑ i ∈ I, ‖ee (f i)‖ := norm_sum_le _ _
    _ = (I.card : ℝ) := by simp [norm_ee]

/-- **The core theorem.** Square digits `y p`, `1 ≤ p < 2T`, in arithmetic progression modulo `m`
with step `x² mod m`, and the cube digits of `x` on any window `k₀ + k' - k''`, `k', k'' < T`,
have a common value. -/
theorem core {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b)
    (A : ℤ) (l₀ : ℕ) (y : ℕ → ℕ) (k₀ : ℤ)
    (hy : ∀ p, 1 ≤ p → p < 2 * TT b → y p < b ∧
      (b : ℤ) ∣ (y p : ℤ) - (A + (((l₀ + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ))) :
    ∃ p k' k'', 1 ≤ p ∧ p < 2 * TT b ∧ k' < TT b ∧ k'' < TT b ∧
      cubeDig b x (k₀ + k' - k'') = y p := by
  by_contra hcon
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hm0 : 0 < b - 1 := by omega
  have hxm' : ¬ (b - 1) ∣ x := fun h => by
    have := Nat.le_of_dvd (by omega) h
    omega
  have hs0 : 0 < x ^ 2 % (b - 1) := sq_mod_pos hp (by omega) (by omega)
  have hslt : x ^ 2 % (b - 1) < b - 1 := Nat.mod_lt _ hm0
  have hsm : ¬ (b - 1) ∣ x ^ 2 % (b - 1) := fun h => by
    have := Nat.le_of_dvd hs0 h
    omega
  obtain ⟨I, J, hI, hJ, hI2, hJ2, halt⟩ := median_split (TT b)
    (fun i => (l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1))
    (fun j => (0 + j * (x ^ 2 % (b - 1))) % (b - 1))
  have hIT : ∀ i ∈ I, i < TT b := fun i hi => Finset.mem_range.1 (hI hi)
  have hJT : ∀ j ∈ J, j < TT b := fun j hj => Finset.mem_range.1 (hJ hj)
  -- the constant of the rectangle
  obtain ⟨A', hA'⟩ : ∃ A' : ℤ, ∀ i ∈ I, ∀ j ∈ J,
      (b : ℤ) ∣ (y (TT b + i - j) : ℤ) - (A'
        + (((l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ)
        - (((0 + j * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ)) := by
    rcases halt with h0 | h1
    · refine ⟨A, fun i hi j hj => ?_⟩
      have hjT := hJT j hj
      obtain ⟨z, hz⟩ := (hy (TT b + i - j) (by omega) (by have := hIT i hi; omega)).2
      rw [ap_rect_ge hm0 hjT (h0 i hi j hj)] at hz
      exact ⟨z, by rw [← hz]; ring⟩
    · refine ⟨A + ((b - 1 : ℕ) : ℤ), fun i hi j hj => ?_⟩
      have hjT := hJT j hj
      obtain ⟨z, hz⟩ := (hy (TT b + i - j) (by omega) (by have := hIT i hi; omega)).2
      rw [ap_rect_lt hm0 hjT (h1 i hi j hj)] at hz
      exact ⟨z, by rw [← hz]; ring⟩
  have hκ := cert_kappa hb hp hxm' I J hI2 hJ2
    (fun i => (l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1))
    (fun j => (0 + j * (x ^ 2 % (b - 1))) % (b - 1))
    (fun i hi i' hi' h => ap_inj hp hsm (by omega) _ i (hIT i hi) i' (hIT i' hi') h)
    (fun i _ => by have := Nat.mod_lt (l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) hm0; omega)
    (fun j hj j' hj' h => ap_inj hp hsm (by omega) _ j (hJT j hj) j' (hJT j' hj') h)
    (fun j _ => by have := Nat.mod_lt (0 + j * (x ^ 2 % (b - 1))) hm0; omega)
    A' (fun i j => y (TT b + i - j))
    (fun i hi j hj => ⟨(hy (TT b + i - j) (by have := hJT j hj; omega)
      (by have := hIT i hi; have := hJT j hj; omega)).1, hA' i hi j hj⟩)
    k₀
    (fun i hi j hj k' hk' k'' hk'' h => hcon ⟨TT b + i - j, k', k'', by have := hJT j hj; omega,
      by have := hIT i hi; have := hJT j hj; omega, hk', hk'', h⟩)
  -- sizes
  have hTpos : (0 : ℝ) < (TT b : ℝ) := by exact_mod_cast (by omega : 0 < TT b)
  have hIpos : (0 : ℝ) < (I.card : ℝ) := by exact_mod_cast (by omega : 0 < I.card)
  have hJpos : (0 : ℝ) < (J.card : ℝ) := by exact_mod_cast (by omega : 0 < J.card)
  have hpos : (0 : ℝ) < (I.card : ℝ) * J.card * (TT b : ℝ) ^ 2 := by positivity
  have hSI := norm_sum_ee_le I
    (fun i => (((l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℝ) / b)
  have hSJ := norm_sum_ee_le J (fun j => (((0 + j * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℝ) / b)
  have hD : ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
      ≤ (TT b : ℝ) ^ 2 := by
    have h := norm_sum_ee_le (range (TT b)) (fun k => (k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))
    rw [Finset.card_range] at h
    exact pow_le_pow_left₀ (norm_nonneg _) h 2
  -- the cube residue is small
  have hτ : ∃ τ : ℤ, |τ| ≤ 7 ∧ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ := by
    by_contra hno
    have hno' : ∀ τ : ℤ, |τ| ≤ 7 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ :=
      fun τ hτ hdvd => hno ⟨τ, hτ, hdvd⟩
    have hbig := dirichlet_big hb hno'
    have h1 := mul_le_mul hSI hSJ (norm_nonneg _) hIpos.le
    have h2 := mul_le_mul h1 hbig (by positivity) (by positivity)
    beta_reduce at hκ h2
    nlinarith [hκ, h2, hpos]
  -- the square residue, or its double, is small
  have hσ : ∃ h : ℕ, (h = 1 ∨ h = 2) ∧ ∃ σ : ℤ, |σ| ≤ 250 ∧
      (((b - 1 : ℕ) : ℤ)) ∣ (h : ℤ) * ((x ^ 2 % (b - 1) : ℕ) : ℤ) - σ := by
    by_contra hno
    have h1 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ ((x ^ 2 % (b - 1) : ℕ) : ℤ) - r :=
      fun r hr hdvd => hno ⟨1, Or.inl rfl, r, hr, by simpa using hdvd⟩
    have h2 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ 2 * ((x ^ 2 % (b - 1) : ℕ) : ℤ) - r :=
      fun r hr hdvd => hno ⟨2, Or.inr rfl, r, hr, by simpa using hdvd⟩
    have hPI := half_ap_bound hb (l₀ + TT b * (x ^ 2 % (b - 1))) (x ^ 2 % (b - 1)) hI hI2 h1 h2
    have hPJ := half_ap_bound hb 0 (x ^ 2 % (b - 1)) hJ hJ2 h1 h2
    have h3 := mul_le_mul hPI hPJ (norm_nonneg _) (by positivity)
    have h4 := mul_le_mul h3 hD (by positivity) (by positivity)
    beta_reduce at hκ h4
    nlinarith [hκ, h4, hpos]
  obtain ⟨τ, hτ1, hτ2⟩ := hτ
  obtain ⟨h, hh, σ, hσ1, hσ2⟩ := hσ
  obtain ⟨hsX, hX⟩ := res_facts hp hxm'
  exact sq_ne_one hp hx2 (by omega) (endgame_arith hp (by omega) hh hsX hX hτ1 hτ2 hσ1 hσ2)

/-- high end: a square digit `k_s + 1 ∈ [2, 2T]` and a cube digit `k_c + 1 ∈ [3, 2T + 1]` after the
point coincide -/
theorem core_hi {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ p k : ℕ, 1 ≤ p ∧ p < 2 * TT b ∧ 2 ≤ k ∧ k ≤ 2 * TT b ∧ sqHi b x p = cubeDig b x k := by
  have hb' : 16777216 ≤ b := hb
  have hs : 0 < x ^ 2 % (b - 1) := sq_mod_pos hp (by omega) (by omega)
  obtain ⟨p, k', k'', hp1, hp2, hk', hk'', h⟩ :=
    core hb hp hx2 hxm (-((x ^ 2 % (b - 1) : ℕ) : ℤ)) (x ^ 2 / (b - 1) + x ^ 2 % (b - 1))
      (fun p => sqHi b x p) ((TT b : ℤ) + 1)
      (fun p _ _ => ⟨sqHi_lt (by omega), sqHi_ap (by omega) (by omega) hs⟩)
  have h' : cubeDig b x ((TT b : ℤ) + 1 + k' - k'') = sqHi b x p := h
  have e : ((TT b + 1 + k' - k'' : ℕ) : ℤ) = (TT b : ℤ) + 1 + k' - k'' := by omega
  exact ⟨p, TT b + 1 + k' - k'', hp1, hp2, by omega, by omega, by rw [e, h']⟩

/-- low end: a square digit at position `i ∈ [2, 2T]` and a cube digit at position
`i' ∈ [3, 2T + 1]` coincide -/
theorem core_lo {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ i i' : ℕ, 2 ≤ i ∧ i ≤ 2 * TT b ∧ 3 ≤ i' ∧ i' ≤ 2 * TT b + 1 ∧
      sqLo b x i = cubeDig b x (-(i' : ℤ) - 1) := by
  have hb' : 16777216 ≤ b := hb
  have hs : 0 < x ^ 2 % (b - 1) := sq_mod_pos hp (by omega) (by omega)
  obtain ⟨p, k', k'', hp1, hp2, hk', hk'', h⟩ :=
    core hb hp hx2 hxm (((x ^ 2 % (b - 1) : ℕ) : ℤ) + 1)
      (x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1)))
      (fun p => sqLo b x (p + 1)) (-(TT b : ℤ) - 3)
      (fun p _ _ => ⟨sqLo_lt (by omega), sqLo_ap (by omega) (by omega) hs⟩)
  have h' : cubeDig b x (-(TT b : ℤ) - 3 + k' - k'') = sqLo b x (p + 1) := h
  have e : -((TT b + 2 + k'' - k' : ℕ) : ℤ) - 1 = -(TT b : ℤ) - 3 + k' - k'' := by omega
  exact ⟨p + 1, TT b + 2 + k'' - k', by omega, by omega, by omega, by omega, by rw [e, h']⟩

end F12
