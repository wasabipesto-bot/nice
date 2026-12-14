import F12B.Bins
import F12B.Linear
import F12B.Shift
import F12B.Tail
import F12B.Drift

/-!
# F12B.Freq: the Frequency lemma and the forcing of a relation (PROOF §3; CHECK-C §1(c)–(g))
-/

namespace F12B

open Finset WeylTop

theorem bdig_lt {b p : ℕ} (hb : 2 ≤ b) (hp : 1 ≤ p) (Y : ℤ) : bdig b p Y < b := by
  sorry

/-- the exponential sum of a quadratic block as a sum over the bins -/
theorem qsum_expand {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) :
    qsum (m + 1) X U α β k₁ N h
      = ∑ j ∈ sres (m ^ 3), binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ∑ i ∈ range N,
              ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3) := by
  sorry

/-- a bin whose second difference has order at least `A²` is small -/
theorem bin_weyl {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (A : ℕ) (hA : 1 ≤ A)
    (ν : ℤ) (hord : ∀ d : ℤ, 0 < |d| → |d| < A ^ 2 → ¬ (m : ℤ) ∣ d * ν * X) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖
      ≤ (m : ℝ) / A + (A : ℝ) ^ 2 := by
  sorry

/-- **Frequency lemma** (PROOF §3, (2) and (3), with the constants of the blueprint) -/
theorem freq_lemma {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, |j| ≤ A ^ 3 ∧ 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        5 * K * G * A ^ 5 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1) := by
  sorry

/-- **Forcing a relation** (PROOF §3, last paragraph): a family of labels of small ℓ¹ norm that
avoids the labels of a quadratic block gives `q X ≡ τ (mod m)` with small `q`, `τ ≠ 0` -/
theorem force_relation {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (hpos : 0 < NB * N)
    (hforce : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ := by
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
  have hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖ := by
    have h1 : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖ * W := by
      calc 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N) := hforce
        _ ≤ A * (‖qsum (m + 1) X U α β k₁ N h‖ * W) :=
            mul_le_mul_of_nonneg_left hsum (Nat.cast_nonneg A)
        _ = A * ‖qsum (m + 1) X U α β k₁ N h‖ * W := by ring
    exact le_of_mul_le_mul_right h1 hWpos
  have hh2 : 2 * |h| ≤ m + 1 := by
    have := sres_abs hh'.2
    exact_mod_cast this
  obtain ⟨j, r, p, e₀, -, -, -, hp0, hp, -, he0, he, hdiv, -⟩ :=
    freq_lemma hm X U α β k₁ N hN G A hG hA hbig h hh'.1 hh2 hE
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

end F12B
