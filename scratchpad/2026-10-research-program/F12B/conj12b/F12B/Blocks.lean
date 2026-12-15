import F12B.TwoRun
import F12B.Linear

/-!
# F12B.Blocks: linear structure of the labels, the partition of the positions by the junctions,
and niceness as a sum (PROOF §2 "A linear block …", "split k modulo q"; CHECK-B "Linear blocks")
-/

namespace F12B

open Finset WeylTop

theorem lf_lab_div (m M r N : ℕ) (hm : 1 ≤ m) (hr : r < M) (hN : N < m) :
    (m + 1) * (r + M * N) / (m * M) = N + if m * M ≤ (m + 1) * r + M * N then 1 else 0 := by
  have hM : 0 < M := lt_of_le_of_lt (Nat.zero_le _) hr
  have hmM : 0 < m * M := Nat.mul_pos (by omega) hM
  have hsplit : (m + 1) * (r + M * N) = ((m + 1) * r + M * N) + (m * M) * N := by ring
  rw [hsplit, Nat.add_mul_div_left _ _ hmM, Nat.add_comm]
  congr 1
  have hlt : (m + 1) * r + M * N < 2 * (m * M) := by
    have h1 : r + 1 ≤ M := hr
    have h2 : N + 1 ≤ m := hN
    nlinarith
  split_ifs with h
  · exact Nat.div_eq_of_lt_le (by omega) (by omega)
  · exact Nat.div_eq_of_lt (by omega)

theorem lf_bdig_of (m p M ρ N : ℕ) (Y : ℤ) (hm : 1 ≤ m) (hP : m ^ p = m * M) (hρ : ρ < M)
    (hN : N < m) (hY : ((m : ℤ) ^ p) ∣ Y - ((ρ : ℤ) + (M : ℤ) * N)) :
    bdig (m + 1) p Y = N + if m * M ≤ (m + 1) * ρ + M * N then 1 else 0 := by
  unfold bdig
  simp only [Nat.add_sub_cancel]
  have hlt : ρ + M * N < m * M := by
    have h2 : N + 1 ≤ m := hN
    nlinarith
  have h1 : ((ρ : ℤ) + (M : ℤ) * N) % (m : ℤ) ^ p = (ρ : ℤ) + (M : ℤ) * N := by
    apply Int.emod_eq_of_lt (by positivity)
    have : ((ρ + M * N : ℕ) : ℤ) < ((m ^ p : ℕ) : ℤ) := by rw [hP]; exact_mod_cast hlt
    push_cast at this; exact this
  have h2 : Y % (m : ℤ) ^ p = (ρ : ℤ) + (M : ℤ) * N := by
    rw [← h1]; exact ((Int.modEq_iff_dvd.mpr hY)).symm
  rw [h2, show (ρ : ℤ) + (M : ℤ) * N = ((ρ + M * N : ℕ) : ℤ) by push_cast; ring, Int.toNat_natCast,
    hP]
  exact lf_lab_div m M ρ N hm hρ hN

theorem lf_prog_dvd (m : ℕ) (hm : 1 ≤ m) (A D : ℤ) (i : ℕ) :
    (m : ℤ) ∣ A + i * D - (((A % m).toNat + (D % m).toNat * i) % m : ℕ) := by
  have hm0 : (m : ℤ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hA : (((A % m).toNat : ℕ) : ℤ) = A % m := Int.toNat_of_nonneg (Int.emod_nonneg _ hm0)
  have hD : (((D % m).toNat : ℕ) : ℤ) = D % m := Int.toNat_of_nonneg (Int.emod_nonneg _ hm0)
  have hc : ((((A % m).toNat + (D % m).toNat * i) % m : ℕ) : ℤ)
      = (A % m + D % m * i) % m := by push_cast; rw [hA, hD]
  rw [hc]
  apply Int.ModEq.dvd
  calc (A % m + D % m * i) % m ≡ A % m + D % m * i [ZMOD m] := Int.mod_modEq _ _
    _ ≡ A + D * i [ZMOD m] := (Int.mod_modEq _ _).add ((Int.mod_modEq _ _).mul_right _)
    _ = A + i * D := by ring

/-- **square labels form a linear block**: step `-X mod m`, one cut -/
theorem sLab_linear {m : ℕ} (hm : 2 ≤ m) (X U : ℤ) (k₁ : ℕ) :
    ∃ B y₀ : ℕ, ∀ i, sLab (m + 1) X U (k₁ + i) = linLab m B ((-X) % (m : ℤ)).toNat y₀ i := by
  have hm0 : (m : ℤ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hmpos : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  set A : ℤ := X / m + U - ((k₁ : ℤ) + 1) * X with hAdef
  set ρ : ℕ := (X % (m : ℤ)).toNat with hρdef
  have hρ : (ρ : ℤ) = X % m := Int.toNat_of_nonneg (Int.emod_nonneg _ hm0)
  have hρm : ρ < m := by
    have := Int.emod_lt_of_pos X hmpos
    omega
  refine ⟨(A % m).toNat, m - ρ, fun i => ?_⟩
  set N : ℕ := ((A % m).toNat + ((-X) % (m : ℤ)).toNat * i) % m with hNdef
  have hNm : N < m := Nat.mod_lt _ (by omega)
  unfold sLab linLab
  rw [← hNdef]
  simp only [Nat.add_sub_cancel]
  rw [lf_bdig_of m 2 m ρ N _ (by omega) (sq m) hρm hNm]
  · congr 1
    split_ifs with h1 h2 h2
    · rfl
    · exfalso; apply h2
      by_contra h3
      have : N + ρ + 1 ≤ m := by omega
      nlinarith
    · exfalso; apply h1
      have : m ≤ N + ρ := by omega
      nlinarith
    · rfl
  · obtain ⟨t, ht⟩ := lf_prog_dvd m (by omega) A (-X) i
    rw [← hNdef] at ht
    refine ⟨t, ?_⟩
    have hX := Int.emod_add_mul_ediv X (m : ℤ)
    unfold sY
    rw [hρ, hAdef] at *
    push_cast
    linear_combination (-1 : ℤ) * hX + (m : ℤ) * ht

theorem lf_two_choose (n : ℕ) : 2 * ((n.choose 2 : ℕ) : ℤ) = n * ((n : ℤ) - 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.choose_succ_succ, Nat.choose_one_right]; push_cast; linear_combination ih

/-- **cube labels along a class modulo `q` with `m ∣ q X` form a linear block** -/
theorem qLab_linear {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (q k₀ : ℕ) (hq : 1 ≤ q)
    (hdiv : (m : ℤ) ∣ q * X) :
    ∃ B s y₀ : ℕ, ∀ i, qLab (m + 1) X U α β (k₀ + q * i) = linLab m B s y₀ i := by
  have hm0 : (m : ℤ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hmpos : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  obtain ⟨w, hw⟩ := hdiv
  have hYi : ∀ i : ℕ, qY m X U α β (k₀ + q * i) = qY m X U α β k₀
      + (m : ℤ) ^ 2 * (i * (β * q + X * k₀ * q + X * ((q.choose 2 : ℕ) : ℤ) - w))
      + (m : ℤ) ^ 3 * (w * q * ((i.choose 2 : ℕ) : ℤ)) := by
    intro i
    have hc : (((k₀ + q * i).choose 2 : ℕ) : ℤ) = ((k₀.choose 2 : ℕ) : ℤ) + k₀ * q * i
        + (q : ℤ) ^ 2 * ((i.choose 2 : ℕ) : ℤ) + i * ((q.choose 2 : ℕ) : ℤ) := by
      have h := lf_two_choose (k₀ + q * i)
      have h1 := lf_two_choose k₀
      have h2 := lf_two_choose i
      have h3 := lf_two_choose q
      push_cast at h
      have key : (2 : ℤ) * (((k₀ + q * i).choose 2 : ℕ) : ℤ) = 2 * (((k₀.choose 2 : ℕ) : ℤ)
          + k₀ * q * i + (q : ℤ) ^ 2 * ((i.choose 2 : ℕ) : ℤ) + i * ((q.choose 2 : ℕ) : ℤ)) := by
        linear_combination h - h1 - (q : ℤ) ^ 2 * h2 - (i : ℤ) * h3
      exact mul_left_cancel₀ two_ne_zero key
    unfold qY
    push_cast
    linear_combination ((m : ℤ) ^ 2 * X) * hc
      + (-(m : ℤ) * i + (m : ℤ) ^ 2 * q * ((i.choose 2 : ℕ) : ℤ)) * hw
  set Y0 : ℤ := qY m X U α β k₀ with hY0def
  set D : ℤ := β * q + X * k₀ * q + X * ((q.choose 2 : ℕ) : ℤ) - w with hDdef
  set Q : ℤ := Y0 / (m : ℤ) ^ 2 with hQdef
  set ρ : ℕ := (Y0 % (m : ℤ) ^ 2).toNat with hρdef
  have hm2 : (0 : ℤ) < (m : ℤ) ^ 2 := by positivity
  have hρ : (ρ : ℤ) = Y0 % (m : ℤ) ^ 2 := Int.toNat_of_nonneg (Int.emod_nonneg _ hm2.ne')
  have hρm : ρ < m ^ 2 := by
    have h1 := Int.emod_lt_of_pos Y0 hm2
    rw [← hρ] at h1
    exact_mod_cast h1
  refine ⟨(Q % m).toNat, (D % m).toNat, (m * m ^ 2 - (m + 1) * ρ + m ^ 2 - 1) / m ^ 2,
    fun i => ?_⟩
  set N : ℕ := ((Q % m).toNat + (D % m).toNat * i) % m with hNdef
  have hNm : N < m := Nat.mod_lt _ (by omega)
  unfold qLab linLab
  rw [← hNdef]
  simp only [Nat.add_sub_cancel]
  rw [lf_bdig_of m 3 (m ^ 2) ρ N _ (by omega) (by ring) hρm hNm]
  · have hiff : m * m ^ 2 ≤ (m + 1) * ρ + m ^ 2 * N ↔
        (m * m ^ 2 - (m + 1) * ρ + m ^ 2 - 1) / m ^ 2 ≤ N := by
      have hP : 0 < m ^ 2 := by positivity
      rw [show (m * m ^ 2 - (m + 1) * ρ + m ^ 2 - 1) / m ^ 2 ≤ N ↔
          ¬ N + 1 ≤ (m * m ^ 2 - (m + 1) * ρ + m ^ 2 - 1) / m ^ 2 by omega,
        Nat.le_div_iff_mul_le hP, show (N + 1) * m ^ 2 = m ^ 2 * N + m ^ 2 by ring]
      generalize m * m ^ 2 = P
      generalize m ^ 2 * N = Q'
      generalize (m + 1) * ρ = R
      generalize m ^ 2 = M2 at hP ⊢
      omega
    congr 1
    split_ifs with h1 h2 h2
    · rfl
    · exact absurd (hiff.mp h1) h2
    · exact absurd (hiff.mpr h2) h1
    · rfl
  · obtain ⟨t, ht⟩ := lf_prog_dvd m (by omega) Q D i
    rw [← hNdef] at ht
    refine ⟨t + w * q * ((i.choose 2 : ℕ) : ℤ), ?_⟩
    have hY := Int.emod_add_mul_ediv Y0 ((m : ℤ) ^ 2)
    rw [← hρ, ← hQdef] at hY
    push_cast
    linear_combination hYi i - hY + (m : ℤ) ^ 2 * ht

/-- the step of a square block has the same gcd with `m` as `X` -/
theorem gcd_step {m : ℕ} (hm : 1 ≤ m) (X : ℤ) :
    Nat.gcd ((-X) % (m : ℤ)).toNat m = Int.gcd X m := by
  have hm0 : (m : ℤ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  rw [← Int.gcd_natCast_natCast, Int.toNat_of_nonneg (Int.emod_nonneg _ hm0), Int.gcd_emod,
    Int.gcd_comm, Int.gcd_neg, Int.gcd_comm]

section
variable {n : ℕ}

/-- on the block of `ε` the sums over the junctions are those at `ε` -/
theorem blk_const (e : Fin n → ℕ) (z : Fin n → ℤ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    JX e z k = JX e z ε ∧ JU e z k = JU e z ε ∧ JA e z k = JA e z ε := by
  simp only [blk, mem_filter, mem_range] at hk
  obtain ⟨_, hq, hf⟩ := hk
  have key : ∀ t, (k < e t ↔ ε < e t) := by
    intro t
    constructor
    · intro h
      omega
    · intro h
      by_contra h'
      have := hf t (by omega)
      omega
  refine ⟨?_, ?_, ?_⟩ <;> simp only [JX, JU, JA, key]

/-- every position of a block is `q` above the last junction -/
theorem blk_free (e : Fin n → ℕ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    ∀ t, e t ≤ k → e t + q ≤ k := by
  intro t ht
  simp only [blk, mem_filter, mem_range] at hk
  have := hk.2.2 t ht
  omega

/-- a block is convex -/
theorem xv_blk_convex (e : Fin n → ℕ) (q len ε : ℕ) {k₁ k k₃ : ℕ} (h₁ : k₁ ∈ blk e q len ε)
    (h₃ : k₃ ∈ blk e q len ε) (hk₁ : k₁ ≤ k) (hk₃ : k ≤ k₃) : k ∈ blk e q len ε := by
  simp only [blk, mem_filter, mem_range] at h₁ h₃ ⊢
  exact ⟨by omega, by omega, fun t ht => h₃.2.2 t (by omega)⟩

/-- a block is an interval of positions -/
theorem blk_interval (e : Fin n → ℕ) (q len ε : ℕ) :
    ∃ k₁ N : ℕ, blk e q len ε = Finset.Ico k₁ (k₁ + N) := by
  by_cases hne : (blk e q len ε).Nonempty
  · refine ⟨(blk e q len ε).min' hne,
      (blk e q len ε).max' hne + 1 - (blk e q len ε).min' hne, ?_⟩
    have hmin := Finset.min'_mem _ hne
    have hmax := Finset.max'_mem _ hne
    have hle := Finset.min'_le _ _ hmax
    ext k
    rw [mem_Ico]
    constructor
    · intro hk
      have h1 := Finset.min'_le _ _ hk
      have h2 := Finset.le_max' _ _ hk
      omega
    · intro hk
      exact xv_blk_convex e q len ε hmin hmax hk.1 (by omega)
  · rw [Finset.not_nonempty_iff_eq_empty] at hne
    exact ⟨0, 0, by simp [hne]⟩

/-- blocks of different junction values are disjoint -/
theorem blk_disjoint (e : Fin n → ℕ) (q len : ℕ) {ε ε' : ℕ} (hε : ε ∈ jvals e)
    (hε' : ε' ∈ jvals e) (hne : ε ≠ ε') : Disjoint (blk e q len ε) (blk e q len ε') := by
  rw [Finset.disjoint_left]
  intro k hk hk'
  simp only [jvals, mem_image, mem_univ, true_and] at hε hε'
  obtain ⟨t, rfl⟩ := hε
  obtain ⟨t', rfl⟩ := hε'
  simp only [blk, mem_filter, mem_range] at hk hk'
  have h1 := hk'.2.2 t (by omega)
  have h2 := hk.2.2 t' (by omega)
  exact hne (le_antisymm h1 h2)

/-- at most `q` positions per junction are in no block -/
theorem blk_cover (e : Fin n → ℕ) (q len : ℕ) (h0 : ∃ t, e t = 0) :
    ((range len).filter (fun k => ∀ ε ∈ jvals e, k ∉ blk e q len ε)).card ≤ q * n := by
  classical
  calc _ ≤ (univ.biUnion (fun t : Fin n => Ico (e t) (e t + q))).card := by
        apply card_le_card
        intro k hk
        simp only [mem_filter, mem_range] at hk
        obtain ⟨hk1, hk2⟩ := hk
        obtain ⟨t0, ht0⟩ := h0
        have hne : (univ.filter (fun t => e t ≤ k)).Nonempty :=
          ⟨t0, by simp [ht0]⟩
        obtain ⟨t1, ht1, hmax⟩ := Finset.exists_max_image _ e hne
        simp only [mem_filter, mem_univ, true_and] at ht1 hmax
        simp only [mem_biUnion, mem_univ, true_and, mem_Ico]
        refine ⟨t1, ht1, ?_⟩
        by_contra hlt
        apply hk2 (e t1) (by simp [jvals])
        simp only [blk, mem_filter, mem_range]
        exact ⟨hk1, by omega, fun t ht => hmax t ht⟩
    _ ≤ ∑ t : Fin n, (Ico (e t) (e t + q)).card := card_biUnion_le
    _ = q * n := by
        simp only [Nat.card_Ico, Nat.add_sub_cancel_left, sum_const, card_univ, Fintype.card_fin,
          smul_eq_mul]
        ring

end

theorem lf_parts {L2 L3 : ℕ} {d2 d3 : ℕ → ℕ} (hcross : ∀ i < L2, ∀ j < L3, d2 i ≠ d3 j)
    (h2 : ∀ i < L2, ∀ j < L2, i ≠ j → d2 i ≠ d2 j) (h3 : ∀ i < L3, ∀ j < L3, i ≠ j → d3 i ≠ d3 j) :
    Set.InjOn d2 (range L2) ∧ Set.InjOn d3 (range L3) ∧
      ∀ s ⊆ range L2, ∀ t ⊆ range L3, Disjoint (s.image d2) (t.image d3) := by
  refine ⟨fun x hx y hy hxy => ?_, fun x hx y hy hxy => ?_, fun s hs t ht => ?_⟩
  · by_contra hne
    exact h2 x (by simpa using hx) y (by simpa using hy) hne hxy
  · by_contra hne
    exact h3 x (by simpa using hx) y (by simpa using hy) hne hxy
  · rw [Finset.disjoint_left]
    intro d hd2 hd3
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hd2
    obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp hd3
    exact hcross x (by simpa using hs hx) y (by simpa using ht hy) hxy.symm

/-- niceness as a sum over the positions -/
theorem nice_sum {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) (F : ℕ → ℂ) :
    ∑ k ∈ range (Niceness.len b (n ^ 2)), F (Niceness.dig b (n ^ 2) k)
        + ∑ k ∈ range (Niceness.len b (n ^ 3)), F (Niceness.dig b (n ^ 3) k)
      = ∑ d ∈ range b, F d := by
  obtain ⟨hlen, hcross, h2, h3⟩ := h
  obtain ⟨i2, i3, hdisj⟩ := lf_parts hcross h2 h3
  have hd := hdisj _ (subset_refl _) _ (subset_refl _)
  have hsub : (range (Niceness.len b (n ^ 2))).image (Niceness.dig b (n ^ 2))
      ∪ (range (Niceness.len b (n ^ 3))).image (Niceness.dig b (n ^ 3)) ⊆ range b := by
    intro d hdm
    rw [Finset.mem_union] at hdm
    rw [Finset.mem_range]
    rcases hdm with hdm | hdm <;> obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hdm <;>
      exact Nat.mod_lt _ (by omega)
  have heq := Finset.eq_of_subset_of_card_le hsub (by
    rw [Finset.card_union_of_disjoint hd, card_image_of_injOn i2, card_image_of_injOn i3,
      card_range, card_range, card_range, hlen])
  rw [← heq, Finset.sum_union hd, sum_image i2, sum_image i3]

/-- at most two positions of a nice number carry a digit `0` or `b - 1` -/
theorem nice_extreme {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) :
    ((range (Niceness.len b (n ^ 2))).filter
        (fun k => Niceness.dig b (n ^ 2) k = 0 ∨ Niceness.dig b (n ^ 2) k = b - 1)).card
      + ((range (Niceness.len b (n ^ 3))).filter
        (fun k => Niceness.dig b (n ^ 3) k = 0 ∨ Niceness.dig b (n ^ 3) k = b - 1)).card ≤ 2 := by
  obtain ⟨-, hcross, h2, h3⟩ := h
  obtain ⟨i2, i3, hdisj⟩ := lf_parts hcross h2 h3
  set F2 := (range (Niceness.len b (n ^ 2))).filter
        (fun k => Niceness.dig b (n ^ 2) k = 0 ∨ Niceness.dig b (n ^ 2) k = b - 1) with hF2
  set F3 := (range (Niceness.len b (n ^ 3))).filter
        (fun k => Niceness.dig b (n ^ 3) k = 0 ∨ Niceness.dig b (n ^ 3) k = b - 1) with hF3
  have j2 : Set.InjOn (Niceness.dig b (n ^ 2)) F2 :=
    i2.mono (Finset.coe_subset.mpr (Finset.filter_subset _ _))
  have j3 : Set.InjOn (Niceness.dig b (n ^ 3)) F3 :=
    i3.mono (Finset.coe_subset.mpr (Finset.filter_subset _ _))
  have hd := hdisj F2 (Finset.filter_subset _ _) F3 (Finset.filter_subset _ _)
  have hsub : F2.image (Niceness.dig b (n ^ 2)) ∪ F3.image (Niceness.dig b (n ^ 3))
      ⊆ ({0, b - 1} : Finset ℕ) := by
    intro d hdm
    rw [Finset.mem_union] at hdm
    rcases hdm with hdm | hdm <;> obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hdm <;>
      · rw [Finset.mem_filter] at hx
        rcases hx.2 with h | h <;> simp [h]
  calc F2.card + F3.card
      = (F2.image (Niceness.dig b (n ^ 2))).card + (F3.image (Niceness.dig b (n ^ 3))).card := by
        rw [card_image_of_injOn j2, card_image_of_injOn j3]
    _ = (F2.image (Niceness.dig b (n ^ 2)) ∪ F3.image (Niceness.dig b (n ^ 3))).card :=
        (Finset.card_union_of_disjoint hd).symm
    _ ≤ ({0, b - 1} : Finset ℕ).card := Finset.card_le_card hsub
    _ ≤ 2 := (Finset.card_insert_le _ _).trans (by simp)

/-- an interval of positions inside a block: no junction strictly between `ε` and the interval's
end, and the interval inside `[ε + q, len)` -/
theorem xv_Ico_le_card {n : ℕ} (e : Fin n → ℕ) (q len ε s t : ℕ) (hs : ε + q ≤ s) (ht : t ≤ len)
    (he : ∀ j, e j ≤ ε ∨ t ≤ e j) : t - s ≤ (blk e q len ε).card := by
  rw [← Nat.card_Ico s t]
  apply card_le_card
  intro k hk
  rw [mem_Ico] at hk
  simp only [blk, mem_filter, mem_range]
  refine ⟨by omega, by omega, fun j hj => ?_⟩
  rcases he j with h | h
  · exact h
  · omega

/-- the end blocks of the high run -/
theorem end_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    u ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ((u + v) + v)).card + 4 ∧
    u ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 := by
  obtain ⟨h2l, h2u, h3l, h3u⟩ := tworun_len hb hu hT
  constructor
  · have := xv_Ico_le_card (je2 u v) 3 (Niceness.len b (n ^ 2)) ((u + v) + v)
      ((u + v) + v + 3) (2 * (u + v) - 1) le_rfl (by omega)
      (by intro j; fin_cases j <;> simp [je2] <;> omega)
    omega
  · have := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)
      (2 * (u + v) + v + 4) (3 * (u + v) - 2) le_rfl (by omega)
      (by intro j; fin_cases j <;> simp [je3] <;> omega)
    omega

/-- the end blocks of the low run -/
theorem end_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    v ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) 0).card + 3 ∧
    v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card + 4 := by
  obtain ⟨h2l, h2u, h3l, h3u⟩ := tworun_len hb hu hT
  constructor
  · have := xv_Ico_le_card (je2 u v) 3 (Niceness.len b (n ^ 2)) 0 3 v le_rfl (by omega)
      (by intro j; fin_cases j <;> simp [je2] <;> omega)
    omega
  · have := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) 0 4 v le_rfl (by omega)
      (by intro j; fin_cases j <;> simp [je3] <;> omega)
    omega

/-- the middle blocks `[v, v + w)` and `[2L + v - w, 2L + v)`, `w = min u v` -/
theorem mid_blocks {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hT : TwoRun b n u v a c) :
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) v).card + 4 ∧
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)).card + 4 := by
  obtain ⟨h2l, h2u, h3l, h3u⟩ := tworun_len hb hu hT
  constructor
  · have := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) v (v + 4) (v + min u v) le_rfl
      (by omega) (by intro j; fin_cases j <;> simp [je3] <;> omega)
    omega
  · have := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)
      (2 * (u + v) + v - min u v + 4) (min (2 * (u + v) + v) (3 * (u + v) - 2)) le_rfl
      (by omega) (by intro j; fin_cases j <;> simp [je3] <;> omega)
    omega

/-- short low run: the three gaps cover all but `6v + 14` positions of the cube -/
theorem short_blocks_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * v < u) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (3 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ((u + v) + 2 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 * v + 14 := by
  obtain ⟨h2l, h2u, h3l, h3u⟩ := tworun_len hb hu hT
  have hA := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) (3 * v) (3 * v + 4) (u + v)
    le_rfl (by omega) (by intro j; fin_cases j <;> simp [je3] <;> omega)
  have hB := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) ((u + v) + 2 * v)
    ((u + v) + 2 * v + 4) (min (2 * (u + v)) (3 * (u + v) - 2)) le_rfl (by omega)
    (by intro j; fin_cases j <;> simp [je3] <;> omega)
  have hC := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)
    (2 * (u + v) + v + 4) (3 * (u + v) - 2) le_rfl (by omega)
    (by intro j; fin_cases j <;> simp [je3] <;> omega)
  omega

/-- short high run: the three gaps cover all but `6u + 14` positions of the cube -/
theorem short_blocks_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * u < v) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (v + u)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v))).card + 6 * u + 14 := by
  obtain ⟨h2l, h2u, h3l, h3u⟩ := tworun_len hb hu hT
  have hA := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) 0 4 v le_rfl (by omega)
    (by intro j; fin_cases j <;> simp [je3] <;> omega)
  have hB := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) (v + u) (v + u + 4) (2 * v)
    le_rfl (by omega) (by intro j; fin_cases j <;> simp [je3] <;> omega)
  have hC := xv_Ico_le_card (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v)) (2 * (u + v) + 4)
    (3 * v) le_rfl (by omega) (by intro j; fin_cases j <;> simp [je3] <;> omega)
  omega

end F12B
