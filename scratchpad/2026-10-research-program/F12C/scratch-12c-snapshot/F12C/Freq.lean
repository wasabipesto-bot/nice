import F12C.Defs

/-!
# F12C.Freq: the Frequency lemma with log-free outputs (BLUEPRINT-F12C §4)

`freq_bin` is Steps 0–4 of F12B's `freq_lemma` (its proof text, lines 415–648 of `F12B/Freq.lean`,
with the result of Step 4 exposed).  `freq_lf` adds the tightening step: the logarithm stays in the
auxiliary `A₁` of the size condition and does not enter the heights.
-/

namespace F12C

open Finset WeylTop F12B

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
  sorry

/-- the lift of a bad bin with its denominator exposed: `r = gcd(X, m)·d` -/
theorem fq_lift_exact {m : ℕ} (hm : 2 ≤ m) {X h j : ℤ} (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    {d : ℕ} (hd1 : 1 ≤ d) (hdv : (m : ℤ) ∣ (d : ℤ) * (h + j * ((m : ℤ) + 1)) * X) :
    ∃ p : ℤ, p ≠ 0 ∧ ((Int.gcd X m * d : ℕ) : ℤ) * (h + j * ((m : ℤ) + 1)) = p * m := by
  sorry

/-- the signed residue of `2 p X` is not zero when `2·G·|p| < m` -/
theorem fq_residue {m : ℕ} (hm : 2 ≤ m) {X p : ℤ} {G P : ℕ} (hG : Int.gcd X m ≤ G) (hp0 : p ≠ 0)
    (hp : |p| ≤ P) (hsmall : 2 * G * P < m) :
    ∃ e₀ : ℤ, e₀ ≠ 0 ∧ 2 * |e₀| ≤ m ∧ (m : ℤ) ∣ 2 * p * X - e₀ := by
  sorry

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
  sorry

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
