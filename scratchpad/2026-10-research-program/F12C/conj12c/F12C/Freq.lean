import F12C.Defs

/-!
# F12C.Freq: the Frequency lemma with log-free outputs (BLUEPRINT-F12C §4)

`freq_bin` is Steps 0–4 of F12B's `freq_lemma` (its proof text, lines 415–648 of `F12B/Freq.lean`,
with the result of Step 4 exposed).  `freq_lf` adds the tightening step: the logarithm stays in the
auxiliary `A₁` of the size condition and does not enter the heights.
-/

namespace F12C

open Finset WeylTop F12B

set_option maxHeartbeats 1600000 in
/-- Steps 0–4 of BLUEPRINT-F12B §5.5: one bin of small order carries at least half of the sum. -/
theorem freq_bin {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A₁ : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A₁ * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j : ℤ, j ∈ sres (m ^ 3) ∧ |j| ≤ (A₁ : ℤ) ^ 3 ∧
      (∃ d : ℕ, 1 ≤ d ∧ d < A₁ ^ 2 ∧ (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X) ∧
      ‖qsum (m + 1) X U α β k₁ N h‖
        ≤ 2 * (‖binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))‖
            * ‖∑ i ∈ range N,
                ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖) := by
  classical
  -- basic facts
  have hm0 : 0 < m := by omega
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  have hG1 : 1 ≤ G := le_trans hg1 hG
  have hGR : (1 : ℝ) ≤ G := by exact_mod_cast hG1
  have hL1 : (1 : ℝ) ≤ (LL m : ℝ) := by
    unfold LL; exact_mod_cast (Nat.le_add_left 1 _)
  obtain ⟨E, hEdef⟩ : ∃ E, E = qsum (m + 1) X U α β k₁ N h := ⟨_, rfl⟩
  rw [← hEdef] at hE ⊢
  have hEN : ‖E‖ ≤ m := by
    rw [hEdef]; unfold qsum
    exact le_trans (norm_esum_le _ _ _ _) (by exact_mod_cast hN)
  -- A₁ > 48 Λ (the referee's correction), hence A₁ ≥ 49
  have hA48 : 48 * (LL m : ℝ) < A₁ := by
    by_contra hc
    have hc' : (A₁ : ℝ) ≤ 48 * (LL m : ℝ) := not_lt.mp hc
    have : (A₁ : ℝ) * ‖E‖ ≤ 48 * (LL m : ℝ) * m :=
      mul_le_mul hc' hEN (norm_nonneg _) (by positivity)
    nlinarith
  have hA49 : 49 ≤ A₁ := by
    have : (48 : ℝ) < A₁ := by linarith
    have : 48 < A₁ := by exact_mod_cast this
    omega
  have hAR : (49 : ℝ) ≤ A₁ := by exact_mod_cast hA49
  have hA2 : 2 ≤ A₁ := by omega
  -- sizes
  have hGA4 : G * A₁ ^ 4 ≤ m := by
    have : G * A₁ ^ 4 ≤ 4 * G ^ 2 * A₁ ^ 7 := by
      have h1 : 1 ≤ 4 * G * A₁ ^ 3 := by
        have := Nat.one_le_pow 3 A₁ (by omega); nlinarith
      calc G * A₁ ^ 4 = (G * A₁ ^ 4) * 1 := by ring
        _ ≤ (G * A₁ ^ 4) * (4 * G * A₁ ^ 3) := Nat.mul_le_mul_left _ h1
        _ = 4 * G ^ 2 * A₁ ^ 7 := by ring
    omega
  have h18 : 18 * (G * A₁ ^ 5) ≤ m := by
    have h1 : 18 ≤ 4 * G * A₁ ^ 2 := by nlinarith
    have : 18 * (G * A₁ ^ 5) ≤ 4 * G ^ 2 * A₁ ^ 7 := by
      calc 18 * (G * A₁ ^ 5) ≤ (4 * G * A₁ ^ 2) * (G * A₁ ^ 5) := Nat.mul_le_mul_right _ h1
        _ = 4 * G ^ 2 * A₁ ^ 7 := by ring
    omega
  have hA3m : 2 * A₁ ^ 3 + 1 ≤ m := by
    have : A₁ ^ 3 ≤ G * A₁ ^ 4 := by
      calc A₁ ^ 3 ≤ A₁ ^ 4 := Nat.pow_le_pow_right (by omega) (by norm_num)
        _ ≤ G * A₁ ^ 4 := Nat.le_mul_of_pos_left _ (by omega)
    have : 2 * A₁ ^ 3 + 1 ≤ 18 * (G * A₁ ^ 5) := by
      have : A₁ ^ 3 ≤ G * A₁ ^ 5 := by
        calc A₁ ^ 3 ≤ A₁ ^ 5 := Nat.pow_le_pow_right (by omega) (by norm_num)
          _ ≤ G * A₁ ^ 5 := Nat.le_mul_of_pos_left _ (by omega)
      have : 1 ≤ A₁ ^ 3 := Nat.one_le_pow _ _ (by omega)
      omega
    omega
  have hmm3 : m ≤ m ^ 3 := by
    calc m = m ^ 1 := (pow_one m).symm
      _ ≤ m ^ 3 := Nat.pow_le_pow_right hm0 (by norm_num)
  have hM2 : 2 ≤ m ^ 3 := le_trans hm hmm3
  have hM0 : 0 < m ^ 3 := by omega
  -- the bins
  have hκ : |(h : ℝ) / ((m : ℝ) + 1)| ≤ 1 / 2 := by
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1), div_le_iff₀ (by positivity)]
    have : 2 * |(h : ℝ)| ≤ (m : ℝ) + 1 := by
      rw [← Int.cast_abs]; exact_mod_cast hh
    linarith
  set κ : ℝ := (h : ℝ) / ((m : ℝ) + 1) with hκdef
  set c : ℤ → ℂ := fun j => binc (m ^ 3) 0 ((j : ℝ) + κ) with hcdef
  set S : ℤ → ℂ := fun j => ∑ i ∈ range N,
      ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) with hSdef
  have hexp : E = ∑ j ∈ sres (m ^ 3), c j * S j := by
    rw [hEdef]; exact qsum_expand hm X U α β k₁ N h
  have hcast : ∀ j : ℤ, (((h + j * ((m : ℤ) + 1)) : ℤ) : ℝ) = (h : ℝ) + (j : ℝ) * ((m : ℝ) + 1) := by
    intro j; push_cast; ring
  have hSN : ∀ j, ‖S j‖ ≤ m := fun j => le_trans (fq_norm_S N _) (by exact_mod_cast hN)
  have hc1 : ∀ j, ‖c j‖ ≤ 1 := fun j => binc_norm_le_one hM0 0 _
  have hcsum : ∑ j ∈ sres (m ^ 3), ‖c j‖ ≤ 6 * (LL m : ℝ) := by
    have h1 := sum_binc_le hM2 0 hκ
    have h2 : (LL (m ^ 3) : ℝ) ≤ 3 * (LL m : ℝ) := by exact_mod_cast LL_cube m
    exact le_trans h1 (by linarith)
  have hnorm : ‖E‖ ≤ ∑ j ∈ sres (m ^ 3), ‖c j‖ * ‖S j‖ := by
    rw [hexp]
    refine le_trans (norm_sum_le _ _) (le_of_eq ?_)
    exact Finset.sum_congr rfl (fun j _ => norm_mul _ _)
  -- the bad bins
  let bad : ℤ → Prop := fun j => ∃ d ∈ Finset.Ico 1 (A₁ ^ 2), (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X
  set Sg := (sres (m ^ 3)).filter (fun j => ¬ bad j) with hSg
  set Sb := (sres (m ^ 3)).filter bad with hSb
  set Sf := Sb.filter (fun j => (A₁ : ℤ) ^ 3 < |j|) with hSf
  set Sn := Sb.filter (fun j => ¬ (A₁ : ℤ) ^ 3 < |j|) with hSn
  have hsplit : ∑ j ∈ sres (m ^ 3), ‖c j‖ * ‖S j‖
      = ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ + ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ + ∑ j ∈ Sn, ‖c j‖ * ‖S j‖ := by
    rw [← Finset.sum_filter_add_sum_filter_not (sres (m ^ 3)) bad,
      ← Finset.sum_filter_add_sum_filter_not ((sres (m ^ 3)).filter bad) (fun j => (A₁ : ℤ) ^ 3 < |j|)]
    ring
  -- Step 1: the good bins
  have hgood : ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ ≤ 6 * (LL m : ℝ) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2) := by
    have hb : ∀ j ∈ Sg, ‖S j‖ ≤ (m : ℝ) / A₁ + (A₁ : ℝ) ^ 2 := by
      intro j hj
      have hnb := (Finset.mem_filter.mp hj).2
      have hord : ∀ d : ℤ, 0 < |d| → |d| < A₁ ^ 2 → ¬ (m : ℤ) ∣ d * (h + j * ((m : ℤ) + 1)) * X := by
        intro d hd0 hdA hdv
        apply hnb
        refine ⟨d.natAbs, ?_, ?_⟩
        · have e : ((d.natAbs : ℕ) : ℤ) = |d| := Int.natCast_natAbs d
          rw [Finset.mem_Ico]
          constructor
          · have : (0 : ℤ) < ((d.natAbs : ℕ) : ℤ) := by rw [e]; exact hd0
            exact_mod_cast this
          · have : ((d.natAbs : ℕ) : ℤ) < ((A₁ ^ 2 : ℕ) : ℤ) := by rw [e]; push_cast; exact hdA
            exact_mod_cast this
        · rw [Int.natCast_natAbs]
          rcases abs_choice d with hd | hd
          · rw [hd]; exact hdv
          · rw [hd]
            have e : -d * (h + j * ((m : ℤ) + 1)) * X = -(d * (h + j * ((m : ℤ) + 1)) * X) := by ring
            rw [e]; exact (dvd_neg).mpr hdv
      have hw := bin_weyl hm X U α β k₁ N hN A₁ hA (h + j * ((m : ℤ) + 1)) hord
      rw [hcast] at hw
      exact hw
    calc ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ ≤ ∑ j ∈ Sg, ‖c j‖ * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2) :=
          Finset.sum_le_sum (fun j hj => mul_le_mul_of_nonneg_left (hb j hj) (norm_nonneg _))
      _ = (∑ j ∈ Sg, ‖c j‖) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2) := by rw [Finset.sum_mul]
      _ ≤ (6 * (LL m : ℝ)) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
            (fun _ _ _ => norm_nonneg _)) hcsum
  -- Step 2: the bad bins far out
  set D₁ := m / (G * A₁ ^ 4) with hD₁
  have hGA0 : 0 < G * A₁ ^ 4 := Nat.mul_pos (by omega) (pow_pos (by omega) _)
  have hD1 : 1 ≤ D₁ := Nat.div_pos hGA4 hGA0
  have hmD : (m : ℝ) ≤ 2 * (G * A₁ ^ 4 : ℕ) * D₁ := by
    have h1 : m < (G * A₁ ^ 4) * (m / (G * A₁ ^ 4) + 1) := Nat.lt_mul_div_succ m hGA0
    have h2 : m ≤ 2 * (G * A₁ ^ 4) * D₁ := by
      rw [hD₁]; nlinarith
    exact_mod_cast h2
  have hfar : ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ ≤ 2 * (m : ℝ) / (A₁ : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A₁ : ℝ) ^ 4 := by
    have hinv : ∀ j ∈ Sf, ‖c j‖ ≤ 1 / |(j : ℝ)| := by
      intro j hj
      obtain ⟨hjb, hjA⟩ := Finset.mem_filter.mp hj
      have hjs := (Finset.mem_filter.mp hjb).1
      have hj0 : j ≠ 0 := by
        rintro rfl; simp at hjA
        have : (0 : ℤ) ≤ (A₁ : ℤ) ^ 3 := by positivity
        linarith
      exact fq_coef_inv hM2 hjs hj0 hκ
    have hsp := fq_spaced_int (T := Sf) (D := D₁) (J := A₁ ^ 3) (Mb := m ^ 3) hD1
      (Nat.one_le_pow _ _ (by omega))
      (by
        intro j hj
        obtain ⟨hjb, hjA⟩ := Finset.mem_filter.mp hj
        have hjs := (Finset.mem_filter.mp hjb).1
        have := sres_abs hjs
        constructor
        · push_cast; exact hjA
        · have h0' : (0 : ℤ) ≤ |j| := abs_nonneg _
          push_cast at this ⊢; linarith)
      (by
        intro j hj j' hj' hlt
        obtain ⟨hjb, -⟩ := Finset.mem_filter.mp hj
        obtain ⟨hjb', -⟩ := Finset.mem_filter.mp hj'
        obtain ⟨-, d, hd, hdv⟩ := Finset.mem_filter.mp hjb
        obtain ⟨-, d', hd', hdv'⟩ := Finset.mem_filter.mp hjb'
        rw [Finset.mem_Ico] at hd hd'
        exact fq_gap hm hG hd.2 hd'.2 hd.1 hd'.1 hdv hdv' hlt)
    have hLL3 : (LL (m ^ 3) : ℝ) ≤ 3 * (LL m : ℝ) := by exact_mod_cast LL_cube m
    have hD1R : (1 : ℝ) ≤ D₁ := by exact_mod_cast hD1
    have hmD' : (m : ℝ) / D₁ ≤ 2 * G * (A₁ : ℝ) ^ 4 := by
      rw [div_le_iff₀ (by linarith)]; push_cast at hmD; linarith
    calc ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ ≤ ∑ j ∈ Sf, 1 / |(j : ℝ)| * m :=
          Finset.sum_le_sum (fun j hj => mul_le_mul (hinv j hj) (hSN j) (norm_nonneg _) (by positivity))
      _ = (∑ j ∈ Sf, 1 / |(j : ℝ)|) * m := by rw [Finset.sum_mul]
      _ ≤ (2 * (1 / ((A₁ ^ 3 : ℕ) : ℝ) + (LL (m ^ 3) : ℝ) / D₁)) * m :=
          mul_le_mul_of_nonneg_right hsp (by positivity)
      _ = 2 * (m : ℝ) / (A₁ : ℝ) ^ 3 + 2 * (LL (m ^ 3) : ℝ) * ((m : ℝ) / D₁) := by
          push_cast; ring
      _ ≤ 2 * (m : ℝ) / (A₁ : ℝ) ^ 3 + 2 * (3 * (LL m : ℝ)) * (2 * G * (A₁ : ℝ) ^ 4) := by
          gcongr
      _ = 2 * (m : ℝ) / (A₁ : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A₁ : ℝ) ^ 4 := by ring
  -- Step 4: the good and the far bins make less than half of `‖E‖`
  set R := ∑ j ∈ Sg, ‖c j‖ * ‖S j‖ + ∑ j ∈ Sf, ‖c j‖ * ‖S j‖ with hRdef
  have hAp : (0 : ℝ) < A₁ := by linarith
  have hL0 : (0 : ℝ) ≤ (LL m : ℝ) := by linarith
  have hR : (A₁ : ℝ) * R ≤ 8 * (LL m : ℝ) * m := by
    have e1 : (A₁ : ℝ) * (6 * (LL m : ℝ) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2))
        = 6 * (LL m : ℝ) * m + 6 * (LL m : ℝ) * (A₁ : ℝ) ^ 3 := by
      field_simp
    have e2 : (A₁ : ℝ) * (2 * (m : ℝ) / (A₁ : ℝ) ^ 3) ≤ m := by
      rw [show (A₁ : ℝ) * (2 * (m : ℝ) / (A₁ : ℝ) ^ 3) = 2 * m / (A₁ : ℝ) ^ 2 by field_simp]
      rw [div_le_iff₀ (by positivity)]
      have hA2sq : (2 : ℝ) ≤ (A₁ : ℝ) ^ 2 := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left hA2sq hmR.le]
    have e3 : (A₁ : ℝ) ^ 3 ≤ G * (A₁ : ℝ) ^ 5 := by
      calc (A₁ : ℝ) ^ 3 ≤ (A₁ : ℝ) ^ 5 := pow_le_pow_right₀ (by linarith) (by norm_num)
        _ = 1 * (A₁ : ℝ) ^ 5 := by ring
        _ ≤ G * (A₁ : ℝ) ^ 5 := mul_le_mul_of_nonneg_right hGR (by positivity)
    have e4 : 18 * ((G : ℝ) * (A₁ : ℝ) ^ 5) ≤ m := by exact_mod_cast h18
    have e3' := mul_le_mul_of_nonneg_left e3 hL0
    have e4' := mul_le_mul_of_nonneg_left e4 hL0
    have e6 : (m : ℝ) ≤ (LL m : ℝ) * m := by nlinarith
    have hRle : R ≤ 6 * (LL m : ℝ) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2)
        + (2 * (m : ℝ) / (A₁ : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A₁ : ℝ) ^ 4) := add_le_add hgood hfar
    calc (A₁ : ℝ) * R ≤ (A₁ : ℝ) * (6 * (LL m : ℝ) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2)
          + (2 * (m : ℝ) / (A₁ : ℝ) ^ 3 + 12 * (LL m : ℝ) * G * (A₁ : ℝ) ^ 4)) :=
          mul_le_mul_of_nonneg_left hRle hAp.le
      _ = (A₁ : ℝ) * (6 * (LL m : ℝ) * ((m : ℝ) / A₁ + (A₁ : ℝ) ^ 2))
          + (A₁ : ℝ) * (2 * (m : ℝ) / (A₁ : ℝ) ^ 3) + 12 * (LL m : ℝ) * (G * (A₁ : ℝ) ^ 5) := by ring
      _ ≤ 8 * (LL m : ℝ) * m := by linarith
  have h2R : 2 * R < ‖E‖ := by
    have : (A₁ : ℝ) * (2 * R) < (A₁ : ℝ) * ‖E‖ := by nlinarith
    exact lt_of_mul_lt_mul_left this hAp.le
  have hRnn : 0 ≤ R := add_nonneg (Finset.sum_nonneg (fun j _ => by positivity))
    (Finset.sum_nonneg (fun j _ => by positivity))
  have hEsplit : ‖E‖ ≤ R + ∑ j ∈ Sn, ‖c j‖ * ‖S j‖ := by
    rw [hRdef]; linarith [hnorm, hsplit]
  -- Step 3: exactly one bad bin near zero
  have hSn_ne : Sn.Nonempty := by
    rw [Finset.nonempty_iff_ne_empty]
    intro he
    rw [he, Finset.sum_empty] at hEsplit
    linarith [norm_nonneg E]
  obtain ⟨j₀, hj₀⟩ := hSn_ne
  obtain ⟨hj₀b, hj₀A₁⟩ := Finset.mem_filter.mp hj₀
  obtain ⟨hj₀s, d₀, hd₀, hdv₀⟩ := Finset.mem_filter.mp hj₀b
  rw [Finset.mem_Ico] at hd₀
  have hj₀A₁' : |j₀| ≤ (A₁ : ℤ) ^ 3 := not_lt.mp hj₀A₁
  have hSn1 : Sn = {j₀} := by
    apply Finset.eq_singleton_iff_unique_mem.mpr
    refine ⟨hj₀, fun j hj => ?_⟩
    obtain ⟨hjb, hjA⟩ := Finset.mem_filter.mp hj
    obtain ⟨-, d, hd, hdv⟩ := Finset.mem_filter.mp hjb
    rw [Finset.mem_Ico] at hd
    exact fq_near hm hG hbig hd.2 hd₀.2 hd.1 hd₀.1 hdv hdv₀ (not_lt.mp hjA) hj₀A₁'
  rw [hSn1, Finset.sum_singleton] at hEsplit
  have hE2 : ‖E‖ ≤ 2 * (‖c j₀‖ * ‖S j₀‖) := by linarith
  exact ⟨j₀, hj₀s, hj₀A₁', ⟨d₀, hd₀.1, hd₀.2, hdv₀⟩, hE2⟩

/-- the lift of a bad bin with its denominator exposed: `r = gcd(X, m)·d` -/
theorem fq_lift_exact {m : ℕ} (hm : 2 ≤ m) {X h j : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    {d : ℕ} (hd1 : 1 ≤ d) (hdv : (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X) :
    ∃ p : ℤ, p ≠ 0 ∧ ((Int.gcd X m * d : ℕ) : ℤ) * (h + j * ((m : ℤ) + 1)) = p * m := by
  have hν0 : h + j * ((m : ℤ) + 1) ≠ 0 := fq_nu_ne h0 hh j
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  obtain ⟨p, hp⟩ := bad_den hm hdv
  have hr1 : 1 ≤ Int.gcd X m * d := Nat.mul_le_mul hg1 hd1
  have hrep : ((Int.gcd X m * d : ℕ) : ℤ) * (h + j * ((m : ℤ) + 1)) = p * m := by
    push_cast; linear_combination hp
  refine ⟨p, ?_, hrep⟩
  rintro rfl
  rw [zero_mul] at hrep
  rcases mul_eq_zero.mp hrep with h1 | h1
  · have : ((Int.gcd X m * d : ℕ) : ℤ) ≥ 1 := by exact_mod_cast hr1
    linarith
  · exact hν0 h1

/-- the signed residue of `2 p X` is not zero when `2·G·|p| < m` -/
theorem fq_residue {m : ℕ} (hm : 2 ≤ m) {X p : ℤ} {G P : ℕ} (hG : Int.gcd X m ≤ G) (hp0 : p ≠ 0)
    (hp : |p| ≤ P) (hsmall : 2 * G * P < m) :
    ∃ e₀ : ℤ, e₀ ≠ 0 ∧ 2 * |e₀| ≤ m ∧ (m : ℤ) ∣ 2 * p * X - e₀ := by
  have hmz : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  -- m does not divide 2 p X
  have hndv : ¬ (m : ℤ) ∣ 2 * p * X := by
    intro hdv2
    have h1 := dvd_mul_gcd hm hdv2
    have hlt : |(Int.gcd X m : ℤ) * (2 * p)| < m := by
      rw [abs_mul, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ (Int.gcd X m : ℤ)), abs_two]
      have hgG : ((Int.gcd X m : ℕ) : ℤ) ≤ G := by exact_mod_cast hG
      have hsz : (2 : ℤ) * G * P < m := by exact_mod_cast hsmall
      calc ((Int.gcd X m : ℕ) : ℤ) * (2 * |p|) ≤ (G : ℤ) * (2 * P) :=
            mul_le_mul hgG (by linarith) (by positivity) (by positivity)
        _ = 2 * G * P := by ring
        _ < m := hsz
    have hz := Int.eq_zero_of_abs_lt_dvd h1 hlt
    rcases mul_eq_zero.mp hz with h2 | h2
    · have : (Int.gcd X m : ℤ) ≥ 1 := by exact_mod_cast hg1
      linarith
    · exact hp0 (by linarith)
  -- the signed residue
  set x := 2 * p * X % m with hx
  have hx0 : 0 ≤ x := Int.emod_nonneg _ hmz.ne'
  have hxm : x < m := Int.emod_lt_of_pos _ hmz
  have hxdv : (m : ℤ) ∣ 2 * p * X - x := by
    rw [hx, Int.emod_def]; exact ⟨2 * p * X / m, by ring⟩
  have hxne : x ≠ 0 := by
    intro hx0'
    apply hndv
    rw [hx0', sub_zero] at hxdv
    exact hxdv
  refine ⟨if 2 * x ≤ m then x else x - m, ?_, ?_, ?_⟩
  · split_ifs <;> omega
  · split_ifs with hc
    · rw [abs_of_nonneg hx0]; exact hc
    · rw [abs_of_neg (by omega)]; omega
  · split_ifs
    · exact hxdv
    · have e : 2 * p * X - (x - m) = (2 * p * X - x) + m := by ring
      rw [e]; exact dvd_add hxdv (dvd_refl _)

set_option maxHeartbeats 1600000 in
/-- **Frequency lemma with log-free outputs.**  Hypothesis `b ≤ A·|E(h)|`; the logarithm is only in
`A₁ ≥ 48·Λ·A` of the size condition.  Outputs `r ≤ 16GA²`, `|p| ≤ 16GA³`, `|e₀| ≤ 32GA³`. -/
theorem freq_lf {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A A₁ : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hA₁ : 48 * LL m * A ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : ((m : ℝ) + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, 1 ≤ r ∧ r ≤ 16 * G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 16 * G * A ^ 3 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ 32 * G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        160 * K * G * A ^ 3 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1) := by
  classical
  -- basic facts
  have hm0 : 0 < m := by omega
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hg1 : 1 ≤ Int.gcd X m := Nat.pos_of_ne_zero (by
    intro hg; have := Int.gcd_eq_zero_iff.mp hg; omega)
  have hG1 : 1 ≤ G := le_trans hg1 hG
  have hL1 : 1 ≤ LL m := by unfold LL; exact Nat.le_add_left 1 _
  have hA48 : 48 * A ≤ A₁ := by
    have : 48 * A ≤ 48 * LL m * A := by
      calc 48 * A = 48 * 1 * A := by ring
        _ ≤ 48 * LL m * A := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hL1)
    omega
  have hA₁1 : 1 ≤ A₁ := by omega
  have hAp : (0 : ℝ) < A := by exact_mod_cast (show 0 < A by omega)
  -- sizes
  have hG2 : 1 ≤ G ^ 2 := Nat.one_le_pow _ _ hG1
  have hA37 : A ^ 3 ≤ A ^ 7 := Nat.pow_le_pow_right hA (by norm_num)
  have hA₁7 : (48 * A) ^ 7 ≤ A₁ ^ 7 := Nat.pow_le_pow_left hA48 7
  have hkey : 64 * (G ^ 2 * A ^ 3) ≤ m := by
    calc 64 * (G ^ 2 * A ^ 3) ≤ (4 * 48 ^ 7) * (G ^ 2 * A ^ 7) :=
          Nat.mul_le_mul (by norm_num) (Nat.mul_le_mul_left _ hA37)
      _ = 4 * G ^ 2 * (48 * A) ^ 7 := by ring
      _ ≤ 4 * G ^ 2 * A₁ ^ 7 := Nat.mul_le_mul_left _ hA₁7
      _ ≤ m := hbig
  have hx1 : 1 ≤ G ^ 2 * A ^ 3 := Nat.mul_le_mul hG2 (Nat.one_le_pow _ _ hA)
  have h64 : 64 * A ^ 3 ≤ m := by
    have : A ^ 3 ≤ G ^ 2 * A ^ 3 := Nat.le_mul_of_pos_left _ hG2
    omega
  have hsmall : 2 * G * (16 * G * A ^ 3) < m := by
    have : 2 * G * (16 * G * A ^ 3) = 32 * (G ^ 2 * A ^ 3) := by ring
    omega
  have hA3m : 2 * A₁ ^ 3 + 1 ≤ m := by
    have h1 : A₁ ^ 3 ≤ A₁ ^ 7 := Nat.pow_le_pow_right hA₁1 (by norm_num)
    have h2 : 1 ≤ A₁ ^ 3 := Nat.one_le_pow _ _ hA₁1
    have h3 : A₁ ^ 7 ≤ G ^ 2 * A₁ ^ 7 := Nat.le_mul_of_pos_left _ hG2
    have h4 : 4 * G ^ 2 * A₁ ^ 7 = 4 * (G ^ 2 * A₁ ^ 7) := by ring
    omega
  have hmm3 : m ≤ m ^ 3 := by
    calc m = m ^ 1 := (pow_one m).symm
      _ ≤ m ^ 3 := Nat.pow_le_pow_right hm0 (by norm_num)
  have hM0 : 0 < m ^ 3 := by positivity
  -- Steps 0–4 at A₁ (`freq_bin`)
  have hEA : 48 * (LL m : ℝ) * (m + 1) ≤ A₁ * ‖qsum (m + 1) X U α β k₁ N h‖ := by
    have h1 : ((48 * LL m * A : ℕ) : ℝ) ≤ (A₁ : ℝ) := by exact_mod_cast hA₁
    push_cast at h1
    have hn := norm_nonneg (qsum (m + 1) X U α β k₁ N h)
    have hL0 : (0 : ℝ) ≤ (LL m : ℝ) := by positivity
    calc 48 * (LL m : ℝ) * (m + 1) ≤ 48 * (LL m : ℝ) * (A * ‖qsum (m + 1) X U α β k₁ N h‖) :=
          mul_le_mul_of_nonneg_left hE (by positivity)
      _ = (48 * (LL m : ℝ) * A) * ‖qsum (m + 1) X U α β k₁ N h‖ := by ring
      _ ≤ A₁ * ‖qsum (m + 1) X U α β k₁ N h‖ := mul_le_mul_of_nonneg_right h1 hn
  obtain ⟨j₀, -, hj₀A, ⟨d₀, hd₀1, -, hdv₀⟩, hE2⟩ :=
    freq_bin hm X U α β k₁ N hN G A₁ hG hA₁1 hbig h h0 hh hEA
  obtain ⟨E, hEdef⟩ : ∃ E, E = qsum (m + 1) X U α β k₁ N h := ⟨_, rfl⟩
  rw [← hEdef] at hE hE2 ⊢
  have hκ : |(h : ℝ) / ((m : ℝ) + 1)| ≤ 1 / 2 := by
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1), div_le_iff₀ (by positivity)]
    have : 2 * |(h : ℝ)| ≤ (m : ℝ) + 1 := by
      rw [← Int.cast_abs]; exact_mod_cast hh
    linarith
  set κ : ℝ := (h : ℝ) / ((m : ℝ) + 1) with hκdef
  set c : ℂ := binc (m ^ 3) 0 ((j₀ : ℝ) + κ) with hcdef
  set S : ℂ := ∑ i ∈ range N,
      ee (((h : ℝ) + j₀ * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) with hSdef
  have hcast : (((h + j₀ * ((m : ℤ) + 1)) : ℤ) : ℝ) = (h : ℝ) + (j₀ : ℝ) * ((m : ℝ) + 1) := by
    push_cast; ring
  have hSN : ‖S‖ ≤ m := le_trans (fq_norm_S N _) (by exact_mod_cast hN)
  have hc1 : ‖c‖ ≤ 1 := binc_norm_le_one hM0 0 _
  have hcn : 0 ≤ ‖c‖ := norm_nonneg _
  have hSn : 0 ≤ ‖S‖ := norm_nonneg _
  -- the tightening: (T1) b ≤ 2A|S|, (T2') b ≤ 2Am|c|
  have hT1 : (m : ℝ) + 1 ≤ 2 * A * ‖S‖ := by
    have h1 : ‖c‖ * ‖S‖ ≤ ‖S‖ := by nlinarith
    calc (m : ℝ) + 1 ≤ A * ‖E‖ := hE
      _ ≤ A * (2 * (‖c‖ * ‖S‖)) := mul_le_mul_of_nonneg_left hE2 hAp.le
      _ ≤ A * (2 * ‖S‖) := by gcongr
      _ = 2 * A * ‖S‖ := by ring
  have hT2 : (m : ℝ) + 1 ≤ 2 * A * m * ‖c‖ := by
    have h1 : ‖c‖ * ‖S‖ ≤ ‖c‖ * m := mul_le_mul_of_nonneg_left hSN hcn
    calc (m : ℝ) + 1 ≤ A * ‖E‖ := hE
      _ ≤ A * (2 * (‖c‖ * ‖S‖)) := mul_le_mul_of_nonneg_left hE2 hAp.le
      _ ≤ A * (2 * (‖c‖ * m)) := by gcongr
      _ = 2 * A * m * ‖c‖ := by ring
  -- the least order d₁ of the bin, and d₁ < 16 A²
  have hex : ∃ d : ℕ, 0 < d ∧ (m : ℤ) ∣ (d : ℤ) * (h + j₀ * ((m : ℤ) + 1)) * X :=
    ⟨d₀, hd₀1, hdv₀⟩
  obtain ⟨d₁, ⟨hd₁0, hd₁dv⟩, hd₁min⟩ : ∃ d₁ : ℕ,
      (0 < d₁ ∧ (m : ℤ) ∣ (d₁ : ℤ) * (h + j₀ * ((m : ℤ) + 1)) * X) ∧
      ∀ d < d₁, ¬ (0 < d ∧ (m : ℤ) ∣ (d : ℤ) * (h + j₀ * ((m : ℤ) + 1)) * X) :=
    ⟨Nat.find hex, Nat.find_spec hex, fun d hd => Nat.find_min hex hd⟩
  have hd₁A : d₁ < (4 * A) ^ 2 := by
    by_contra hcon
    have hcon' : (4 * A) ^ 2 ≤ d₁ := not_lt.mp hcon
    have hord : ∀ d : ℤ, 0 < |d| → |d| < ((4 * A : ℕ) : ℤ) ^ 2 →
        ¬ (m : ℤ) ∣ d * (h + j₀ * ((m : ℤ) + 1)) * X := by
      intro d hd0 hdA hdv
      have e : ((d.natAbs : ℕ) : ℤ) = |d| := Int.natCast_natAbs d
      have hlt : d.natAbs < (4 * A) ^ 2 := by
        have : ((d.natAbs : ℕ) : ℤ) < (((4 * A) ^ 2 : ℕ) : ℤ) := by
          rw [e]; push_cast at hdA ⊢; exact hdA
        exact_mod_cast this
      apply hd₁min d.natAbs (by omega)
      refine ⟨?_, ?_⟩
      · have : (0 : ℤ) < ((d.natAbs : ℕ) : ℤ) := by rw [e]; exact hd0
        exact_mod_cast this
      · rw [e]
        rcases abs_choice d with hd | hd
        · rw [hd]; exact hdv
        · rw [hd]
          have e2 : -d * (h + j₀ * ((m : ℤ) + 1)) * X = -(d * (h + j₀ * ((m : ℤ) + 1)) * X) := by ring
          rw [e2]; exact (dvd_neg).mpr hdv
    have hw := bin_weyl hm X U α β k₁ N hN (4 * A) (by omega) (h + j₀ * ((m : ℤ) + 1)) hord
    rw [hcast] at hw
    have hw' : ‖S‖ ≤ (m : ℝ) / (4 * A) + (4 * (A : ℝ)) ^ 2 := by
      push_cast at hw; exact hw
    have h1 : 2 * (A : ℝ) * ((m : ℝ) / (4 * A) + (4 * (A : ℝ)) ^ 2) = m / 2 + 32 * (A : ℝ) ^ 3 := by
      field_simp; ring
    have h2 : (m : ℝ) + 1 ≤ m / 2 + 32 * (A : ℝ) ^ 3 := by
      calc (m : ℝ) + 1 ≤ 2 * A * ‖S‖ := hT1
        _ ≤ 2 * A * ((m : ℝ) / (4 * A) + (4 * (A : ℝ)) ^ 2) :=
            mul_le_mul_of_nonneg_left hw' (by positivity)
        _ = m / 2 + 32 * (A : ℝ) ^ 3 := h1
    have h3 : (64 * (A : ℝ) ^ 3) ≤ m := by exact_mod_cast h64
    linarith
  have hd16 : d₁ ≤ 16 * A ^ 2 := by
    have e : (4 * A) ^ 2 = 16 * A ^ 2 := by ring
    rw [e] at hd₁A; omega
  -- the lift r ν = p m with r = gcd · d₁
  obtain ⟨p, hp0, hrep⟩ := fq_lift_exact hm h0 hh hd₁0 hd₁dv
  have hr1n : 1 ≤ Int.gcd X m * d₁ := Nat.mul_le_mul hg1 hd₁0
  have hr16n : Int.gcd X m * d₁ ≤ 16 * G * A ^ 2 := by
    calc Int.gcd X m * d₁ ≤ G * (16 * A ^ 2) := Nat.mul_le_mul hG hd16
      _ = 16 * G * A ^ 2 := by ring
  set r : ℤ := ((Int.gcd X m * d₁ : ℕ) : ℤ) with hrdef
  have hr1 : 1 ≤ r := by rw [hrdef]; exact_mod_cast hr1n
  have hr16 : r ≤ 16 * G * A ^ 2 := by rw [hrdef]; exact_mod_cast hr16n
  have hr0 : (0 : ℝ) < r := by exact_mod_cast hr1
  have hrR : (r : ℝ) ≤ 16 * G * (A : ℝ) ^ 2 := by exact_mod_cast hr16
  -- the numerator: |c|·2|p|·m ≤ r·b
  have hθ : 2 * |(j₀ : ℝ) + κ| ≤ ((m ^ 3 : ℕ) : ℝ) := by
    have h1 : |(j₀ : ℝ) + κ| ≤ (A₁ : ℝ) ^ 3 + 1 / 2 := by
      have : |(j₀ : ℝ)| ≤ (A₁ : ℝ) ^ 3 := by
        have := (Int.cast_le (R := ℝ)).mpr hj₀A
        push_cast at this; exact this
      calc |(j₀ : ℝ) + κ| ≤ |(j₀ : ℝ)| + |κ| := abs_add_le _ _
        _ ≤ (A₁ : ℝ) ^ 3 + 1 / 2 := add_le_add this hκ
    have h2 : (2 * A₁ ^ 3 + 1 : ℕ) ≤ m ^ 3 := le_trans hA3m hmm3
    have h3 : (2 * (A₁ : ℝ) ^ 3 + 1) ≤ ((m ^ 3 : ℕ) : ℝ) := by exact_mod_cast h2
    linarith
  have hb := binc_norm_le hM0 0 ((j₀ : ℝ) + κ)
  rw [distInt_small hM0 hθ] at hb
  have hcθ : ‖c‖ * (2 * |(j₀ : ℝ) + κ|) ≤ 1 := by
    have e : 2 * ((m ^ 3 : ℕ) : ℝ) * (|(j₀ : ℝ) + κ| / ((m ^ 3 : ℕ) : ℝ)) = 2 * |(j₀ : ℝ) + κ| := by
      field_simp
    rw [e] at hb; exact hb
  have hθν : |(j₀ : ℝ) + κ| * ((m : ℝ) + 1) = |(h : ℝ) + j₀ * ((m : ℝ) + 1)| := by
    rw [show (h : ℝ) + j₀ * ((m : ℝ) + 1) = ((j₀ : ℝ) + κ) * ((m : ℝ) + 1) by
      rw [hκdef]; field_simp; ring, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1)]
  have hrepR : (r : ℝ) * ((h : ℝ) + j₀ * ((m : ℝ) + 1)) = p * m := by
    have := congrArg (Int.cast : ℤ → ℝ) hrep
    push_cast at this; exact this
  have hrν : (r : ℝ) * |(h : ℝ) + j₀ * ((m : ℝ) + 1)| = |(p : ℝ)| * m := by
    have := congrArg abs hrepR
    rw [abs_mul, abs_mul, abs_of_pos hr0, abs_of_pos hmR] at this
    exact this
  have hcs1 : ‖c‖ * (2 * |(p : ℝ)| * m) ≤ (r : ℝ) * ((m : ℝ) + 1) := by
    have h1 := mul_le_mul_of_nonneg_right hcθ
      (by positivity : (0 : ℝ) ≤ (r : ℝ) * ((m : ℝ) + 1))
    have e : ‖c‖ * (2 * |(j₀ : ℝ) + κ|) * ((r : ℝ) * ((m : ℝ) + 1))
        = ‖c‖ * (2 * |(p : ℝ)| * m) := by
      rw [show ‖c‖ * (2 * |(p : ℝ)| * m) = ‖c‖ * 2 * (|(p : ℝ)| * m) by ring, ← hrν, ← hθν]
      ring
    rw [e, one_mul] at h1; exact h1
  -- |p| ≤ A·r ≤ 16 G A³
  have hpAr : |(p : ℝ)| ≤ A * r := by
    have hpn : 0 ≤ 2 * |(p : ℝ)| * m := by positivity
    have h1 : ((m : ℝ) + 1) * (2 * |(p : ℝ)| * m) ≤ (2 * A * m * ‖c‖) * (2 * |(p : ℝ)| * m) :=
      mul_le_mul_of_nonneg_right hT2 hpn
    have h2 : 2 * A * m * (‖c‖ * (2 * |(p : ℝ)| * m)) ≤ 2 * A * m * ((r : ℝ) * ((m : ℝ) + 1)) :=
      mul_le_mul_of_nonneg_left hcs1 (by positivity)
    have h3 : (2 * m * ((m : ℝ) + 1)) * |(p : ℝ)| ≤ (2 * m * ((m : ℝ) + 1)) * (A * r) := by
      nlinarith
    exact le_of_mul_le_mul_left h3 (by positivity)
  have hpG : |p| ≤ 16 * G * A ^ 3 := by
    have h1 : |(p : ℝ)| ≤ 16 * G * (A : ℝ) ^ 3 := by
      calc |(p : ℝ)| ≤ A * r := hpAr
        _ ≤ A * (16 * G * (A : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hrR hAp.le
        _ = 16 * G * (A : ℝ) ^ 3 := by ring
    have h4 : ((|p| : ℤ) : ℝ) ≤ (((16 : ℤ) * (G : ℤ) * (A : ℤ) ^ 3 : ℤ) : ℝ) := by
      push_cast; exact h1
    exact_mod_cast h4
  -- the residue e₀ of 2 p X, and the drift
  obtain ⟨e₀, he0, he2, hediv⟩ :=
    fq_residue (P := 16 * G * A ^ 3) hm hG hp0 (by exact_mod_cast hpG) hsmall
  have hdrift := drift_bound hm X U α β k₁ N (h + j₀ * ((m : ℤ) + 1)) r p e₀ hr1 hrep hediv he0 he2
  rw [hcast] at hdrift
  change ‖S‖ * |(e₀ : ℝ)| ≤ (r : ℝ) * m at hdrift
  have he32 : |e₀| ≤ 32 * G * A ^ 3 := by
    have h1 : ((m : ℝ) + 1) * |(e₀ : ℝ)| ≤ 2 * A * r * m := by
      calc ((m : ℝ) + 1) * |(e₀ : ℝ)| ≤ (2 * A * ‖S‖) * |(e₀ : ℝ)| :=
            mul_le_mul_of_nonneg_right hT1 (abs_nonneg _)
        _ = 2 * A * (‖S‖ * |(e₀ : ℝ)|) := by ring
        _ ≤ 2 * A * ((r : ℝ) * m) := mul_le_mul_of_nonneg_left hdrift (by positivity)
        _ = 2 * A * r * m := by ring
    have hAr : (0 : ℝ) ≤ 2 * A * r := by positivity
    have h2 : ((m : ℝ) + 1) * |(e₀ : ℝ)| ≤ ((m : ℝ) + 1) * (2 * A * r) := by nlinarith
    have h3 : |(e₀ : ℝ)| ≤ 2 * A * r := le_of_mul_le_mul_left h2 (by positivity)
    have h5 : |(e₀ : ℝ)| ≤ 32 * G * (A : ℝ) ^ 3 := by
      calc |(e₀ : ℝ)| ≤ 2 * A * r := h3
        _ ≤ 2 * A * (16 * G * (A : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hrR (by positivity)
        _ = 32 * G * (A : ℝ) ^ 3 := by ring
    have h4 : ((|e₀| : ℤ) : ℝ) ≤ (((32 : ℤ) * (G : ℤ) * (A : ℤ) ^ 3 : ℤ) : ℝ) := by
      push_cast; exact h5
    exact_mod_cast h4
  refine ⟨j₀, r, p, e₀, hr1, hr16, hp0, hpG, hrep, he0, he32, hediv, ?_⟩
  -- the relation (Step 7 of F12B, with `fq_align` at G := 32GA³, A := 1)
  intro q τ K hq hqK hτ hτK hdiv hKbig
  have hGA0 : (0 : ℤ) ≤ (G : ℤ) * (A : ℤ) ^ 3 := by positivity
  have hal : q * e₀ = 2 * p * τ :=
    fq_align (G := 32 * G * A ^ 3) (A := 1) le_rfl hediv
      (le_trans he32 (le_of_eq (by push_cast; ring)))
      (le_trans hpG (by push_cast; linarith))
      hq hqK hτK hdiv
      (by
        calc 5 * K * (32 * G * A ^ 3) * 1 ^ 5 = 160 * K * G * A ^ 3 := by ring
          _ < m := hKbig)
  have hKe : 2 * |p| ≤ (K : ℤ) * |e₀| := by
    have h1 : q * |e₀| = 2 * |p| * |τ| := by
      have := congrArg abs hal
      rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by linarith : (0 : ℤ) < q), abs_two] at this
      linarith
    have hτ1 : 1 ≤ |τ| := Int.one_le_abs hτ
    have h2 : 2 * |p| ≤ 2 * |p| * |τ| := by nlinarith [abs_nonneg p]
    have h3 : q * |e₀| ≤ (K : ℤ) * |e₀| := mul_le_mul_of_nonneg_right hqK (abs_nonneg _)
    linarith
  have hKeR : 2 * |(p : ℝ)| ≤ (K : ℝ) * |(e₀ : ℝ)| := by
    have := (Int.cast_le (R := ℝ)).mpr hKe
    push_cast at this; exact this
  have hcs2 : ‖S‖ * (2 * |(p : ℝ)|) ≤ (K : ℝ) * r * m := by
    calc ‖S‖ * (2 * |(p : ℝ)|) ≤ ‖S‖ * ((K : ℝ) * |(e₀ : ℝ)|) :=
          mul_le_mul_of_nonneg_left hKeR (norm_nonneg _)
      _ = (K : ℝ) * (‖S‖ * |(e₀ : ℝ)|) := by ring
      _ ≤ (K : ℝ) * ((r : ℝ) * m) := mul_le_mul_of_nonneg_left hdrift (by positivity)
      _ = (K : ℝ) * r * m := by ring
  have h3 := mul_le_mul hcs1 hcs2 (by positivity) (by positivity)
  have hfin : 2 * (p : ℝ) ^ 2 * ‖E‖ * m ≤ (r : ℝ) ^ 2 * K * ((m : ℝ) + 1) * m := by
    have hp2 : (p : ℝ) ^ 2 = |(p : ℝ)| ^ 2 := (sq_abs _).symm
    calc 2 * (p : ℝ) ^ 2 * ‖E‖ * m ≤ 2 * (p : ℝ) ^ 2 * (2 * (‖c‖ * ‖S‖)) * m := by
          gcongr
      _ = (‖c‖ * (2 * |(p : ℝ)| * m)) * (‖S‖ * (2 * |(p : ℝ)|)) := by rw [hp2]; ring
      _ ≤ ((r : ℝ) * ((m : ℝ) + 1)) * ((K : ℝ) * r * m) := h3
      _ = (r : ℝ) ^ 2 * K * ((m : ℝ) + 1) * m := by ring
  exact le_of_mul_le_mul_right hfin hmR

/-- **Forcing a relation**, log-free: proved from `F12B.forcing` and `freq_lf`. -/
theorem force_lf {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A A₁ : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hA₁ : 48 * LL m * A ≤ A₁)
    (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ m) (hpos : 0 < NB * N)
    (hforce : ((m : ℝ) + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * G * A ^ 3 ∧ τ ≠ 0 ∧ |τ| ≤ 32 * G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ := by
  have hq : ∀ i < N, qLab (m + 1) X U α β (k₁ + i) < m + 1 :=
    fun i _ => bdig_lt (by omega) (by norm_num) _
  have hf := forcing (Nat.succ_pos m) NB N labB (fun i => qLab (m + 1) X U α β (k₁ + i)) hB hq hdisj
  have hne : ((sres (m + 1)).erase 0).Nonempty := by
    refine ⟨1, Finset.mem_erase.mpr ⟨one_ne_zero, ?_⟩⟩
    unfold sres
    rw [Finset.mem_Ico]
    constructor <;> omega
  obtain ⟨h, hh, hmax⟩ :=
    Finset.exists_max_image _ (fun h => ‖qsum (m + 1) X U α β k₁ N h‖) hne
  have hh' := Finset.mem_erase.mp hh
  have hposR : (0 : ℝ) < (NB : ℝ) * N := by exact_mod_cast hpos
  have hsum : (NB : ℝ) * N ≤ ‖qsum (m + 1) X U α β k₁ N h‖ * W := by
    calc (NB : ℝ) * N
        ≤ ∑ h' ∈ (sres (m + 1)).erase 0, ‖esum (m + 1) NB labB h'‖
            * ‖esum (m + 1) N (fun i => qLab (m + 1) X U α β (k₁ + i)) h'‖ := hf
      _ ≤ ∑ h' ∈ (sres (m + 1)).erase 0, ‖esum (m + 1) NB labB h'‖
            * ‖qsum (m + 1) X U α β k₁ N h‖ := by
          apply Finset.sum_le_sum
          intro h' hh''
          exact mul_le_mul_of_nonneg_left (hmax h' hh'') (norm_nonneg _)
      _ = (∑ h' ∈ (sres (m + 1)).erase 0, ‖esum (m + 1) NB labB h'‖)
            * ‖qsum (m + 1) X U α β k₁ N h‖ := by
          rw [Finset.sum_mul]
      _ ≤ W * ‖qsum (m + 1) X U α β k₁ N h‖ := by
          apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
          exact le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
            (fun _ _ _ => norm_nonneg _)) hW
      _ = ‖qsum (m + 1) X U α β k₁ N h‖ * W := mul_comm _ _
  have hWpos : 0 < W := by
    by_contra hW0
    have hW0' : W ≤ 0 := not_lt.mp hW0
    have : ‖qsum (m + 1) X U α β k₁ N h‖ * W ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (norm_nonneg _) hW0'
    linarith
  have hE : ((m : ℝ) + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖ := by
    have h1 : ((m : ℝ) + 1) * W ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖ * W := by
      calc ((m : ℝ) + 1) * W ≤ A * ((NB : ℝ) * N) := hforce
        _ ≤ A * (‖qsum (m + 1) X U α β k₁ N h‖ * W) :=
            mul_le_mul_of_nonneg_left hsum (Nat.cast_nonneg A)
        _ = A * ‖qsum (m + 1) X U α β k₁ N h‖ * W := by ring
    exact le_of_mul_le_mul_right h1 hWpos
  have hh2 : 2 * |h| ≤ m + 1 := by
    have := sres_abs hh'.2
    exact_mod_cast this
  obtain ⟨j, r, p, e₀, -, -, hp0, hp, -, he0, he, hdiv, -⟩ :=
    freq_lf hm X U α β k₁ N hN G A A₁ hG hA hA₁ hbig h hh'.1 hh2 hE
  rcases lt_or_gt_of_ne hp0 with hneg | hpos'
  · refine ⟨-(2 * p), -e₀, by omega, ?_, neg_ne_zero.mpr he0, by rwa [abs_neg], ?_⟩
    · rw [abs_of_neg hneg] at hp
      linarith
    · have h3 : -(2 * p) * X - -e₀ = -(2 * p * X - e₀) := by ring
      rw [h3]
      exact (dvd_neg).mpr hdiv
  · refine ⟨2 * p, e₀, by omega, ?_, he0, he, hdiv⟩
    rw [abs_of_pos hpos'] at hp
    linarith

end F12C
