import F12B.Fourier

/-!
# F12B.Shift: the shift bound for a quadratic phase with an exact rational second difference
(PROOF §3.1 "For completeness, shift the interval …"; CHECK-A GAP 2, CHECK-B G2, CHECK-C §1(a))
-/

namespace F12B

open Finset WeylTop

/-- the difference of the quadratic phase at two shifts is linear in `k` with slope `t (i - i') / m` -/
theorem shift_diff {m : ℕ} (hm : 0 < m) (t : ℤ) (β γ : ℝ) (k₁ i i' k : ℕ) :
    ((t : ℝ) * (((k₁ + k + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i : ℕ) : ℝ) + γ)
      - ((t : ℝ) * (((k₁ + k + i').choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i' : ℕ) : ℝ) + γ)
      = ((t * ((i : ℤ) - i') : ℤ) : ℝ) * k / m
        + ((t : ℝ) * ((i : ℝ) * (i - 1) / 2 - (i' : ℝ) * (i' - 1) / 2 + (k₁ : ℝ) * (i - i')) / m
          + β * ((i : ℝ) - i')) := by
  have hm' : (m : ℝ) ≠ 0 := by positivity
  rw [Nat.cast_choose_two, Nat.cast_choose_two]
  push_cast
  field_simp
  ring

/-- orthogonality of two shifts over a full period -/
theorem shift_orth {m : ℕ} (hm : 0 < m) (t : ℤ) (β γ : ℝ) (k₁ i i' : ℕ)
    (hd : ¬ (m : ℤ) ∣ t * ((i : ℤ) - i')) :
    ∑ k ∈ range m,
        ee ((t : ℝ) * (((k₁ + k + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i : ℕ) : ℝ) + γ)
          * (starRingEnd ℂ)
            (ee ((t : ℝ) * (((k₁ + k + i').choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i' : ℕ) : ℝ) + γ))
      = 0 := by
  simp_rw [ee_mul_conj, shift_diff hm t β γ k₁ i i', ee_add]
  rw [← Finset.sum_mul, F12.sum_ee_full_period hm]
  simp [hd]

/-- `Σ_{i<H} 2 i ≤ H²` -/
theorem sum_two_mul_le_sq (H : ℕ) : ∑ i ∈ range H, (2 * (i : ℝ)) ≤ (H : ℝ) ^ 2 := by
  induction H with
  | zero => simp
  | succ H ih =>
    rw [Finset.sum_range_succ]
    push_cast
    nlinarith

/-- **the shift bound**: if `e(t/m)` has order at least `H` and `N ≤ m`, then
`H |Σ_{k<N} e(t C(k₁+k, 2)/m + β (k₁+k) + γ)| ≤ √(N m H) + H²` -/
theorem shift_bound {m : ℕ} (hm : 0 < m) (t : ℤ) (H N : ℕ) (hH : 1 ≤ H) (hN : N ≤ m)
    (hord : ∀ d : ℤ, 0 < |d| → |d| < H → ¬ (m : ℤ) ∣ t * d) (β γ : ℝ) (k₁ : ℕ) :
    (H : ℝ) * ‖∑ i ∈ range N,
        ee ((t : ℝ) * (((k₁ + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + i : ℕ) : ℝ) + γ)‖
      ≤ Real.sqrt (N * m * H) + (H : ℝ) ^ 2 := by
  classical
  set f : ℕ → ℂ := fun k =>
    ee ((t : ℝ) * (((k₁ + k).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k : ℕ) : ℝ) + γ) with hf
  have hfn : ∀ k, ‖f k‖ = 1 := fun k => norm_ee _
  set S : ℂ := ∑ k ∈ range N, f k with hS
  show (H : ℝ) * ‖S‖ ≤ _
  -- the shifted sums
  set R : ℕ → ℂ := fun k => ∑ i ∈ range H, f (k + i) with hR
  have hshift : ∀ i : ℕ, ‖(∑ k ∈ range N, f (k + i)) - S‖ ≤ 2 * i := by
    intro i
    have h1 := Finset.sum_range_add f i N
    have h2 := Finset.sum_range_add f N i
    have h3 : ∑ k ∈ range N, f (k + i) = ∑ k ∈ range N, f (i + k) :=
      Finset.sum_congr rfl (fun k _ => by rw [Nat.add_comm])
    have he : (∑ k ∈ range N, f (k + i)) - S
        = ∑ k ∈ range i, f (N + k) - ∑ k ∈ range i, f k := by
      rw [h3, hS]
      have : i + N = N + i := Nat.add_comm i N
      rw [this] at h1
      linear_combination h2 - h1
    rw [he]
    calc ‖∑ k ∈ range i, f (N + k) - ∑ k ∈ range i, f k‖
        ≤ ‖∑ k ∈ range i, f (N + k)‖ + ‖∑ k ∈ range i, f k‖ := norm_sub_le _ _
      _ ≤ ∑ k ∈ range i, ‖f (N + k)‖ + ∑ k ∈ range i, ‖f k‖ :=
          add_le_add (norm_sum_le _ _) (norm_sum_le _ _)
      _ = 2 * i := by simp [hfn]; ring
  have hHS : (H : ℂ) * S = ∑ k ∈ range N, R k
      - ∑ i ∈ range H, ((∑ k ∈ range N, f (k + i)) - S) := by
    rw [hR, Finset.sum_comm, Finset.sum_sub_distrib]
    simp
  have hE : ‖∑ i ∈ range H, ((∑ k ∈ range N, f (k + i)) - S)‖ ≤ (H : ℝ) ^ 2 :=
    (norm_sum_le _ _).trans ((Finset.sum_le_sum (fun i _ => hshift i)).trans
      (sum_two_mul_le_sq H))
  -- the second moment of the shifted sums over a full period
  have hR2 : ∀ k : ℕ, ((‖R k‖ ^ 2 : ℝ) : ℂ)
      = ∑ i ∈ range H, ∑ i' ∈ range H, f (k + i) * (starRingEnd ℂ) (f (k + i')) := by
    intro k
    rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj]
    simp only [hR, map_sum, Finset.sum_mul_sum]
  have horth : ∀ i ∈ range H, ∀ i' ∈ range H,
      ∑ k ∈ range m, f (k + i) * (starRingEnd ℂ) (f (k + i'))
        = if i = i' then (m : ℂ) else 0 := by
    intro i hi i' hi'
    rw [mem_range] at hi hi'
    have hrw : ∀ k j : ℕ, f (k + j) =
        ee ((t : ℝ) * (((k₁ + k + j).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + j : ℕ) : ℝ) + γ) := by
      intro k j; simp only [hf, Nat.add_assoc]
    simp_rw [hrw]
    split_ifs with hii
    · subst hii
      simp [ee_mul_conj, F12.ee_zero]
    · apply shift_orth hm t β γ k₁ i i'
      apply hord
      · exact abs_pos.mpr (sub_ne_zero.mpr (by omega))
      · rw [abs_lt]; constructor <;> omega
  have hsum : ∑ k ∈ range m, ‖R k‖ ^ 2 = H * m := by
    have : ((∑ k ∈ range m, ‖R k‖ ^ 2 : ℝ) : ℂ) = ((H * m : ℝ) : ℂ) := by
      rw [Complex.ofReal_sum, Finset.sum_congr rfl (fun k _ => hR2 k), Finset.sum_comm]
      rw [Finset.sum_congr rfl (fun i _ => Finset.sum_comm)]
      calc ∑ i ∈ range H, ∑ i' ∈ range H, ∑ k ∈ range m, f (k + i) * (starRingEnd ℂ) (f (k + i'))
          = ∑ i ∈ range H, ∑ i' ∈ range H, (if i = i' then (m : ℂ) else 0) :=
            sum_congr rfl fun i hi => sum_congr rfl fun i' hi' => horth i hi i' hi'
        _ = ∑ i ∈ range H, (m : ℂ) := sum_congr rfl fun i hi => by simp [Finset.sum_ite_eq, hi]
        _ = ((H * m : ℝ) : ℂ) := by simp
    exact_mod_cast this
  have h1 : ‖∑ k ∈ range N, R k‖ ≤ ∑ k ∈ range N, ‖R k‖ := norm_sum_le _ _
  have h2 : (∑ k ∈ range N, ‖R k‖) ^ 2 ≤ N * ∑ k ∈ range N, ‖R k‖ ^ 2 := by
    have := sq_sum_le_card_mul_sum_sq (s := range N) (f := fun k => ‖R k‖)
    simpa using this
  have h3 : ∑ k ∈ range N, ‖R k‖ ^ 2 ≤ ∑ k ∈ range m, ‖R k‖ ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (range_subset_range.mpr hN)
      (fun _ _ _ => by positivity)
  have hmain : ‖∑ k ∈ range N, R k‖ ≤ Real.sqrt (N * m * H) := by
    apply Real.le_sqrt_of_sq_le
    calc ‖∑ k ∈ range N, R k‖ ^ 2 ≤ (∑ k ∈ range N, ‖R k‖) ^ 2 :=
          pow_le_pow_left₀ (norm_nonneg _) h1 2
      _ ≤ N * ∑ k ∈ range N, ‖R k‖ ^ 2 := h2
      _ ≤ N * (H * m) := by rw [← hsum]; gcongr
      _ = N * m * H := by ring
  calc (H : ℝ) * ‖S‖ = ‖(H : ℂ) * S‖ := by rw [norm_mul, Complex.norm_natCast]
    _ ≤ ‖∑ k ∈ range N, R k‖ + ‖∑ i ∈ range H, ((∑ k ∈ range N, f (k + i)) - S)‖ := by
        rw [hHS]; exact norm_sub_le _ _
    _ ≤ Real.sqrt (N * m * H) + (H : ℝ) ^ 2 := add_le_add hmain hE

end F12B
