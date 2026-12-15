import F12B.Bins

/-!
# F12B.Linear: the ℓ¹ estimate for a linear block (PROOF §2 "Linear estimate"; CHECK-A GAP 1)
-/

namespace F12B

open Finset WeylTop

theorem linLab_lt {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) : linLab m B s y₀ i < m + 1 := by
  unfold linLab
  have := Nat.mod_lt (B + s * i) (show m > 0 by omega)
  split_ifs <;> omega

/-- `m ∣ s · (m / gcd(s, m))` -/
theorem dvd_mul_period (m s : ℕ) : m ∣ s * (m / Nat.gcd s m) := by
  obtain ⟨k, hk⟩ := Nat.gcd_dvd_left s m
  refine ⟨k, ?_⟩
  calc s * (m / Nat.gcd s m) = Nat.gcd s m * k * (m / Nat.gcd s m) := by rw [← hk]
    _ = k * (Nat.gcd s m * (m / Nat.gcd s m)) := by ring
    _ = k * m := by rw [Nat.mul_div_cancel' (Nat.gcd_dvd_right s m)]
    _ = m * k := by ring

/-- the labels repeat after any multiple of the period -/
theorem linLab_add_period {m : ℕ} (B s y₀ i k : ℕ) :
    linLab m B s y₀ (i + m / Nat.gcd s m * k) = linLab m B s y₀ i := by
  obtain ⟨c, hc⟩ := dvd_mul_period m s
  have h : B + s * (i + m / Nat.gcd s m * k) = (B + s * i) + m * (c * k) := by
    rw [show s * (i + m / Nat.gcd s m * k) = s * i + s * (m / Nat.gcd s m) * k by ring, hc]
    ring
  unfold linLab
  rw [h, Nat.add_mul_mod_self_left]

/-- the labels of a linear block have the period `m / gcd(s, m)` -/
theorem linLab_period {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) :
    linLab m B s y₀ (i + m / Nat.gcd s m) = linLab m B s y₀ i := by
  simpa using linLab_add_period (m := m) B s y₀ i 1

/-- distinct labels outside at most two exceptional indices bound the length by the period + 2 -/
theorem linLab_card {m : ℕ} (hm : 1 ≤ m) (B s y₀ N : ℕ) (Z : Finset ℕ) (hZ : Z.card ≤ 2)
    (hinj : ∀ i < N, ∀ i' < N, i ∉ Z → i' ∉ Z → i ≠ i' →
      linLab m B s y₀ i ≠ linLab m B s y₀ i') :
    N ≤ m / Nat.gcd s m + 2 := by
  have hP1 : 0 < m / Nat.gcd s m :=
    Nat.div_pos (Nat.le_of_dvd (by omega) (Nat.gcd_dvd_right s m)) (Nat.gcd_pos_of_pos_right s (by omega))
  have key : ∀ i, linLab m B s y₀ i = linLab m B s y₀ (i % (m / Nat.gcd s m)) := by
    intro i
    have := linLab_add_period (m := m) B s y₀ (i % (m / Nat.gcd s m)) (i / (m / Nat.gcd s m))
    rw [Nat.mod_add_div] at this
    exact this
  by_contra hlt
  have hlt' : m / Nat.gcd s m + 2 < N := not_le.mp hlt
  have hcard : (range (m / Nat.gcd s m)).card < ((range N) \ Z).card := by
    have h1 := Finset.le_card_sdiff Z (range N)
    rw [Finset.card_range] at h1
    rw [Finset.card_range]
    omega
  obtain ⟨i, hi, i', hi', hne, heq⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to hcard
    (f := fun i => i % (m / Nat.gcd s m))
    (by intro i _; simp only [Finset.coe_range, Set.mem_Iio]; exact Nat.mod_lt _ hP1)
  rw [Finset.mem_sdiff, Finset.mem_range] at hi hi'
  apply hinj i hi.1 i' hi'.1 hi.2 hi'.2 hne
  rw [key i, key i']
  exact congrArg _ heq

/-- `|x| ≤ ‖x‖` when `|x| ≤ 1/2` -/
theorem abs_le_distInt_lin {x : ℝ} (hx : |x| ≤ 1 / 2) : |x| ≤ distInt x := by
  unfold distInt
  rcases eq_or_ne (round x) 0 with h | h
  · simp [h]
  · have h1 : (1 : ℝ) ≤ |((round x : ℤ) : ℝ)| := by
      have : (1 : ℤ) ≤ |round x| := Int.one_le_abs h
      exact_mod_cast this
    have h2 := abs_sub_abs_le_abs_sub ((round x : ℤ) : ℝ) x
    rw [abs_sub_comm] at h2
    linarith

/-- `min(l, M - l)/M ≤ ‖l/M‖` for `1 ≤ l < M` -/
theorem min_le_distInt {M l : ℕ} (hlM : l < M) :
    min (l : ℝ) ((M : ℝ) - l) / M ≤ distInt ((l : ℝ) / M) := by
  have hM : (0 : ℝ) < M := by
    have : (0 : ℕ) < M := by omega
    exact_mod_cast this
  have hl : (l : ℝ) < M := by exact_mod_cast hlM
  have hl0 : (0 : ℝ) ≤ l := Nat.cast_nonneg l
  by_cases h2 : 2 * (l : ℝ) ≤ M
  · have habs : |(l : ℝ) / M| = (l : ℝ) / M := abs_of_nonneg (by positivity)
    have hh : |(l : ℝ) / M| ≤ 1 / 2 := by
      rw [habs, div_le_iff₀ hM]; linarith
    have := abs_le_distInt_lin hh
    rw [habs] at this
    calc min (l : ℝ) ((M : ℝ) - l) / M ≤ (l : ℝ) / M :=
          div_le_div_of_nonneg_right (min_le_left _ _) hM.le
      _ ≤ _ := this
  · have hrw : distInt ((l : ℝ) / M) = distInt ((l : ℝ) / M + ((-1 : ℤ) : ℝ)) :=
      (distInt_add_int _ _).symm
    have hval : (l : ℝ) / M + ((-1 : ℤ) : ℝ) = -(((M : ℝ) - l) / M) := by
      field_simp; push_cast; ring
    have habs : |(l : ℝ) / M + ((-1 : ℤ) : ℝ)| = ((M : ℝ) - l) / M := by
      rw [hval, abs_neg]; exact abs_of_nonneg (div_nonneg (by linarith) hM.le)
    have hh : |(l : ℝ) / M + ((-1 : ℤ) : ℝ)| ≤ 1 / 2 := by
      rw [habs, div_le_iff₀ hM]; linarith
    have := abs_le_distInt_lin hh
    rw [habs, ← hrw] at this
    calc min (l : ℝ) ((M : ℝ) - l) / M ≤ ((M : ℝ) - l) / M :=
          div_le_div_of_nonneg_right (min_le_right _ _) hM.le
      _ ≤ _ := this

/-- `Σ_{l=1}^{M-1} 1/(2‖l/M‖) ≤ M Λ(M)` -/
theorem sum_inv_distInt {M : ℕ} (hM : 1 ≤ M) :
    ∑ l ∈ Icc 1 (M - 1), 1 / (2 * distInt ((l : ℝ) / M)) ≤ M * LL M := by
  have hM0 : (0 : ℝ) < M := by
    have : (0 : ℕ) < M := by omega
    exact_mod_cast this
  have hterm : ∀ l ∈ Icc 1 (M - 1), 1 / (2 * distInt ((l : ℝ) / M))
      ≤ (M : ℝ) / 2 * (1 / (l : ℝ)) + (M : ℝ) / 2 * (1 / ((M - l : ℕ) : ℝ)) := by
    intro l hl
    rw [Finset.mem_Icc] at hl
    have hl1 : (1 : ℝ) ≤ l := by exact_mod_cast hl.1
    have hlM : (l : ℝ) + 1 ≤ M := by
      have : l + 1 ≤ M := by omega
      exact_mod_cast this
    have hsub : ((M - l : ℕ) : ℝ) = (M : ℝ) - l := by
      rw [Nat.cast_sub (by omega)]
    rw [hsub]
    have hmin := min_le_distInt (M := M) (l := l) (by omega)
    have hminpos : 0 < min (l : ℝ) ((M : ℝ) - l) := lt_min (by linarith) (by linarith)
    have hd : 0 < min (l : ℝ) ((M : ℝ) - l) / M := div_pos hminpos hM0
    calc 1 / (2 * distInt ((l : ℝ) / M)) ≤ 1 / (2 * (min (l : ℝ) ((M : ℝ) - l) / M)) :=
          one_div_le_one_div_of_le (by positivity) (by linarith)
      _ = (M : ℝ) / 2 * (1 / min (l : ℝ) ((M : ℝ) - l)) := by
          field_simp
      _ ≤ (M : ℝ) / 2 * (1 / (l : ℝ)) + (M : ℝ) / 2 * (1 / ((M : ℝ) - l)) := by
          rcases min_cases (l : ℝ) ((M : ℝ) - l) with ⟨h, _⟩ | ⟨h, _⟩
          · rw [h]
            have : 0 ≤ (M : ℝ) / 2 * (1 / ((M : ℝ) - l)) := by
              apply mul_nonneg (by positivity); apply div_nonneg zero_le_one; linarith
            linarith
          · rw [h]
            have : 0 ≤ (M : ℝ) / 2 * (1 / (l : ℝ)) := by positivity
            linarith
  have hrefl : ∑ l ∈ Icc 1 (M - 1), (1 / ((M - l : ℕ) : ℝ))
      = ∑ l ∈ Icc 1 (M - 1), (1 / (l : ℝ)) := by
    refine Finset.sum_nbij' (fun l => M - l) (fun l => M - l) ?_ ?_ ?_ ?_ ?_
    · intro l hl; simp only [Finset.mem_Icc] at hl ⊢; omega
    · intro l hl; simp only [Finset.mem_Icc] at hl ⊢; omega
    · intro l hl; simp only [Finset.mem_Icc] at hl; omega
    · intro l hl; simp only [Finset.mem_Icc] at hl; omega
    · intro l _; rfl
  have hharm := harm_le (M - 1)
  have hLL : (LL (M - 1) : ℝ) ≤ LL M := by
    exact_mod_cast LL_mono (Nat.sub_le M 1)
  calc ∑ l ∈ Icc 1 (M - 1), 1 / (2 * distInt ((l : ℝ) / M))
      ≤ ∑ l ∈ Icc 1 (M - 1),
          ((M : ℝ) / 2 * (1 / (l : ℝ)) + (M : ℝ) / 2 * (1 / ((M - l : ℕ) : ℝ))) :=
        Finset.sum_le_sum hterm
    _ = (M : ℝ) / 2 * ∑ l ∈ Icc 1 (M - 1), (1 / (l : ℝ))
          + (M : ℝ) / 2 * ∑ l ∈ Icc 1 (M - 1), (1 / ((M - l : ℕ) : ℝ)) := by
        rw [Finset.sum_add_distrib, Finset.mul_sum, Finset.mul_sum]
    _ = (M : ℝ) * ∑ l ∈ Icc 1 (M - 1), (1 / (l : ℝ)) := by rw [hrefl]; ring
    _ ≤ (M : ℝ) * LL M := by
        apply mul_le_mul_of_nonneg_left _ hM0.le
        exact le_trans hharm hLL

/-- a sum of an `M`-periodic function over `M t` consecutive naturals -/
theorem sum_range_mul_periodic (M : ℕ) (f : ℕ → ℝ) (hf : ∀ l, f (l + M) = f l) (t : ℕ) :
    ∑ l ∈ range (M * t), f l = t * ∑ l ∈ range M, f l := by
  have hper : ∀ y k, f (M * k + y) = f y := by
    intro y k
    induction k with
    | zero => simp
    | succ k ihk =>
      rw [Nat.mul_succ, show M * k + M + y = (M * k + y) + M by ring, hf, ihk]
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.mul_succ, Finset.sum_range_add, ih]
    simp_rw [hper]
    push_cast
    ring

/-- multiplication by a unit permutes the residues -/
theorem sum_range_mul_coprime {M a : ℕ} (ha : Nat.Coprime a M) (f : ℕ → ℝ) :
    ∑ l ∈ range M, f (l * a % M) = ∑ l ∈ range M, f l := by
  have hinj : Set.InjOn (fun l => l * a % M) (range M) := by
    intro x hx y hy hxy
    simp only [Finset.coe_range, Set.mem_Iio] at hx hy
    have h1 : x * a ≡ y * a [MOD M] := hxy
    have h2 : x ≡ y [MOD M] := Nat.ModEq.cancel_right_of_coprime (Nat.Coprime.symm ha) h1
    unfold Nat.ModEq at h2
    rwa [Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] at h2
  have himg : (range M).image (fun l => l * a % M) = range M := by
    apply Finset.eq_of_subset_of_card_le
    · intro x hx
      rw [Finset.mem_image] at hx
      obtain ⟨l, hl, rfl⟩ := hx
      rw [Finset.mem_range] at hl ⊢
      exact Nat.mod_lt _ (by omega)
    · rw [Finset.card_image_of_injOn hinj]
  rw [← Finset.sum_image (f := f) hinj, himg]

/-- the geometric sums of a progression of step `s`, summed over all frequencies of `ℤ/m` -/
theorem sum_geom_full {m : ℕ} (hm : 1 ≤ m) (s N : ℕ) (γ : ℕ → ℝ) :
    ∑ l ∈ range m, ‖∑ i ∈ range N, ee (γ l + (l : ℝ) * s * i / m)‖
      ≤ N * Nat.gcd s m + m * LL m := by
  set g := Nat.gcd s m with hgdef
  have hg : 0 < g := Nat.gcd_pos_of_pos_right s (by omega)
  set M := m / g with hMdef
  set a := s / g with hadef
  have hmM : m = g * M := (Nat.mul_div_cancel' (Nat.gcd_dvd_right s m)).symm
  have hsa : s = g * a := (Nat.mul_div_cancel' (Nat.gcd_dvd_left s m)).symm
  have hM1 : 1 ≤ M := by
    rcases Nat.eq_zero_or_pos M with h | h
    · rw [h] at hmM; omega
    · exact h
  have hcop : Nat.Coprime a M := Nat.coprime_div_gcd_div_gcd hg
  have hM0 : (0 : ℝ) < M := by exact_mod_cast hM1
  have hg0 : (0 : ℝ) < g := by exact_mod_cast hg
  -- the bound of one term through the residue `l a mod M`
  let Fb : ℕ → ℝ := fun x => if x = 0 then (N : ℝ) else 1 / (2 * distInt ((x : ℝ) / M))
  have hterm : ∀ l : ℕ, ‖∑ i ∈ range N, ee (γ l + (l : ℝ) * s * i / m)‖ ≤ Fb (l * a % M) := by
    intro l
    have harg : ∀ i : ℕ, γ l + (l : ℝ) * s * i / m = γ l + ((l * a : ℕ) : ℝ) / M * i := by
      intro i
      rw [hsa, hmM]
      push_cast
      field_simp
    simp_rw [harg]
    have hq : ((l * a : ℕ) : ℝ) / M = (((l * a / M : ℕ) : ℤ) : ℝ) + ((l * a % M : ℕ) : ℝ) / M := by
      have h := Nat.div_add_mod (l * a) M
      have h' : ((l * a : ℕ) : ℝ) = (M : ℝ) * ((l * a / M : ℕ) : ℝ) + ((l * a % M : ℕ) : ℝ) := by
        exact_mod_cast h.symm
      rw [h', Int.cast_natCast, add_div, mul_div_cancel_left₀ _ hM0.ne']
    have hdist : distInt (((l * a : ℕ) : ℝ) / M) = distInt (((l * a % M : ℕ) : ℝ) / M) := by
      rw [hq, add_comm, distInt_add_int]
    have hb := linear_sum_bound (γ l) (((l * a : ℕ) : ℝ) / M) N
    rw [hdist] at hb
    have htriv : ‖∑ i ∈ range N, ee (γ l + ((l * a : ℕ) : ℝ) / M * i)‖ ≤ N := by
      calc _ ≤ ∑ i ∈ range N, ‖ee (γ l + ((l * a : ℕ) : ℝ) / M * i)‖ := norm_sum_le _ _
        _ = N := by simp [norm_ee]
    simp only [Fb]
    split_ifs with hx
    · exact htriv
    · have hxlt : l * a % M < M := Nat.mod_lt _ (by omega)
      have hmin := min_le_distInt (M := M) (l := l * a % M) hxlt
      have hx1 : (1 : ℝ) ≤ ((l * a % M : ℕ) : ℝ) := by
        have : 1 ≤ l * a % M := by omega
        exact_mod_cast this
      have hxM : ((l * a % M : ℕ) : ℝ) + 1 ≤ M := by
        have : l * a % M + 1 ≤ M := by omega
        exact_mod_cast this
      have hminpos : 0 < min ((l * a % M : ℕ) : ℝ) ((M : ℝ) - ((l * a % M : ℕ) : ℝ)) :=
        lt_min (by linarith) (by linarith)
      have hdpos : 0 < distInt (((l * a % M : ℕ) : ℝ) / M) :=
        lt_of_lt_of_le (div_pos hminpos hM0) hmin
      rw [le_div_iff₀ (by positivity)]
      linarith
  have hper : ∀ l, Fb ((l + M) * a % M) = Fb (l * a % M) := by
    intro l
    rw [show (l + M) * a = l * a + M * a by ring, Nat.add_mul_mod_self_left]
  have hFb0 : ∀ x, 0 ≤ Fb x := by
    intro x
    simp only [Fb]
    split_ifs
    · exact Nat.cast_nonneg _
    · exact div_nonneg zero_le_one (mul_nonneg zero_le_two (distInt_nonneg _))
  have hsplit : ∑ x ∈ range M, Fb x = N + ∑ x ∈ Icc 1 (M - 1), 1 / (2 * distInt ((x : ℝ) / M)) := by
    have hr : range M = insert 0 (Icc 1 (M - 1)) := by
      ext x; simp only [Finset.mem_range, Finset.mem_insert, Finset.mem_Icc]; omega
    rw [hr, Finset.sum_insert (by simp)]
    congr 1
    refine Finset.sum_congr rfl (fun x hx => ?_)
    rw [Finset.mem_Icc] at hx
    simp only [Fb]
    rw [if_neg (by omega)]
  have hinv := sum_inv_distInt hM1
  have hLL : (LL M : ℝ) ≤ LL m := by
    exact_mod_cast LL_mono (Nat.div_le_self m g)
  calc ∑ l ∈ range m, ‖∑ i ∈ range N, ee (γ l + (l : ℝ) * s * i / m)‖
      ≤ ∑ l ∈ range m, Fb (l * a % M) := Finset.sum_le_sum (fun l _ => hterm l)
    _ = g * ∑ l ∈ range M, Fb (l * a % M) := by
        rw [hmM, mul_comm g M]
        exact sum_range_mul_periodic M (fun l => Fb (l * a % M)) hper g
    _ = g * ∑ x ∈ range M, Fb x := by rw [sum_range_mul_coprime hcop Fb]
    _ ≤ g * (N + M * LL M) := by
        rw [hsplit]
        apply mul_le_mul_of_nonneg_left _ hg0.le
        linarith
    _ ≤ N * g + m * LL m := by
        have hmR : (m : ℝ) = g * M := by exact_mod_cast hmM
        rw [hmR]
        have : (g : ℝ) * M * LL M ≤ g * M * LL m :=
          mul_le_mul_of_nonneg_left hLL (by positivity)
        nlinarith

/-- a sum over `n` consecutive integers, reindexed from `0` -/
theorem sum_Ico_int_eq (c : ℤ) (n : ℕ) (φ : ℤ → ℝ) :
    ∑ x ∈ Ico c (c + n), φ x = ∑ k ∈ range n, φ (c + k) := by
  symm
  refine Finset.sum_nbij' (fun k : ℕ => c + k) (fun x => (x - c).toNat) ?_ ?_ ?_ ?_ ?_
  · intro k hk; simp only [Finset.mem_range, Finset.mem_Ico] at hk ⊢; omega
  · intro x hx; simp only [Finset.mem_range, Finset.mem_Ico] at hx ⊢; omega
  · intro k _; omega
  · intro x hx; simp only [Finset.mem_Ico] at hx; omega
  · intro k _; rfl

/-- an `m`-periodic function has the same sum over any `m` consecutive integers -/
theorem sum_range_shift_periodic (m : ℕ) (φ : ℤ → ℝ) (hφ : ∀ x, φ (x + m) = φ x) (c : ℤ) :
    ∑ k ∈ range m, φ (c + k) = ∑ k ∈ range m, φ k := by
  have step : ∀ c : ℤ, ∑ k ∈ range m, φ (c + 1 + k) = ∑ k ∈ range m, φ (c + k) := by
    intro c
    have h1 := Finset.sum_range_succ (fun k : ℕ => φ (c + k)) m
    have h2 := Finset.sum_range_succ' (fun k : ℕ => φ (c + k)) m
    have h3 : ∑ k ∈ range m, φ (c + ((k + 1 : ℕ) : ℤ)) = ∑ k ∈ range m, φ (c + 1 + k) :=
      Finset.sum_congr rfl (fun k _ => by congr 1; push_cast; ring)
    rw [h3] at h2
    have h4 := hφ c
    simp only [Nat.cast_zero, add_zero] at h2
    linarith
  refine Int.induction_on c ?_ ?_ ?_
  · simp only [zero_add]
  · intro i ih; rw [step]; exact ih
  · intro i ih
    have := step (-(i : ℤ) - 1)
    rw [show -(i : ℤ) - 1 + 1 = -(i : ℤ) by ring] at this
    rw [← this]; exact ih

set_option maxHeartbeats 1000000 in
/-- **the linear estimate**: the unnormalised ℓ¹ norm of the Fourier transform of a linear block
whose length is at most three periods is at most `64 Λ² b` -/
theorem linear_estimate {m : ℕ} (hm : 2 ≤ m) (B s y₀ N : ℕ) (hN : N * Nat.gcd s m ≤ 3 * m) :
    ∑ h ∈ sres (m + 1), ‖esum (m + 1) N (linLab m B s y₀) h‖
      ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1) := by
  have hm0 : (0 : ℝ) < m := by
    have : (0 : ℕ) < m := by omega
    exact_mod_cast this
  have hL1 : (1 : ℝ) ≤ LL m := by
    have : 1 ≤ LL m := by unfold LL; omega
    exact_mod_cast this
  have hg1 : 1 ≤ Nat.gcd s m := Nat.gcd_pos_of_pos_right s (by omega)
  -- the geometric sums of the progression
  let G : ℤ → ℂ := fun l => ∑ i ∈ range N, ee ((l : ℝ) * ((B + s * i : ℕ) : ℝ) / m)
  have hGle : ∀ l, ‖G l‖ ≤ N := by
    intro l
    calc ‖G l‖ ≤ ∑ i ∈ range N, ‖ee ((l : ℝ) * ((B + s * i : ℕ) : ℝ) / m)‖ := norm_sum_le _ _
      _ = N := by simp [norm_ee]
  have hGper : ∀ l : ℤ, ‖G (l + m)‖ = ‖G l‖ := by
    intro l
    have : G (l + m) = G l := by
      refine Finset.sum_congr rfl (fun i _ => ?_)
      have harg : (((l + m : ℤ)) : ℝ) * ((B + s * i : ℕ) : ℝ) / m
          = (l : ℝ) * ((B + s * i : ℕ) : ℝ) / m + (((B + s * i : ℕ) : ℤ) : ℝ) := by
        push_cast; field_simp
      rw [harg, ee_add, ee_intCast, mul_one]
    rw [this]
  have hGsum : ∑ k ∈ range m, ‖G k‖ ≤ N * Nat.gcd s m + m * LL m := by
    have h := sum_geom_full (m := m) (by omega) s N (fun l => (l : ℝ) * B / m)
    refine le_trans (le_of_eq (Finset.sum_congr rfl (fun k _ => ?_))) h
    congr 1
    refine Finset.sum_congr rfl (fun i _ => ?_)
    congr 1
    push_cast
    ring
  have hGshift : ∀ j : ℤ, ∑ h ∈ sres (m + 1), ‖G (h + j)‖ ≤ 7 * m * LL m := by
    intro j
    have hsres : sres (m + 1) = Ico (-(((m + 1) / 2 : ℕ) : ℤ)) (-(((m + 1) / 2 : ℕ) : ℤ) + ((m + 1 : ℕ) : ℤ)) := by
      unfold sres; congr 1; push_cast; ring
    rw [hsres, sum_Ico_int_eq _ _ (fun x => ‖G (x + j)‖), Finset.sum_range_succ]
    have hshift := sum_range_shift_periodic m (fun x => ‖G x‖) hGper (-(((m + 1) / 2 : ℕ) : ℤ) + j)
    have hre : ∑ k ∈ range m, ‖G (-(((m + 1) / 2 : ℕ) : ℤ) + k + j)‖
        = ∑ k ∈ range m, ‖G (-(((m + 1) / 2 : ℕ) : ℤ) + j + k)‖ :=
      Finset.sum_congr rfl (fun k _ => by congr 2; ring)
    rw [hre, hshift]
    have h1 := hGle (-(((m + 1) / 2 : ℕ) : ℤ) + (m : ℤ) + j)
    have hNg : (N : ℝ) * Nat.gcd s m ≤ 3 * m := by exact_mod_cast hN
    have hN3 : (N : ℝ) ≤ 3 * m := by
      have : N ≤ 3 * m := le_trans (Nat.le_mul_of_pos_right N hg1) hN
      exact_mod_cast this
    have hmL : (m : ℝ) ≤ m * LL m := le_mul_of_one_le_right hm0.le hL1
    push_cast at h1 ⊢
    linarith
  -- the envelope of the coefficients
  let env : ℤ → ℝ := fun j => if j = 0 then 3 else 3 / |(j : ℝ)|
  have henv : ∀ h ∈ sres (m + 1), ∀ j ∈ sres m,
      ‖binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
        + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))‖
        ≤ env j := by
    intro h hh j hj
    have hκ : |(h : ℝ) / ((m : ℝ) + 1)| ≤ 1 / 2 := by
      unfold sres at hh
      rw [Finset.mem_Ico] at hh
      have h1 : -((m : ℤ) + 1) ≤ 2 * h := by omega
      have h2 : 2 * h ≤ (m : ℤ) + 1 := by omega
      have h1' : -((m : ℝ) + 1) ≤ 2 * (h : ℝ) := by exact_mod_cast h1
      have h2' : 2 * (h : ℝ) ≤ (m : ℝ) + 1 := by exact_mod_cast h2
      rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (m : ℝ) + 1), div_le_iff₀ (by positivity)]
      rw [abs_le] at *
      constructor <;> linarith
    have hee : ‖ee ((h : ℝ) / ((m : ℝ) + 1)) - 1‖ ≤ 2 := by
      calc _ ≤ ‖ee ((h : ℝ) / ((m : ℝ) + 1))‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
        _ = 2 := by rw [norm_ee, norm_one]; norm_num
    set c0 := binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
    set c1 := binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
    have hc : ‖c0 + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * c1‖ ≤ ‖c0‖ + 2 * ‖c1‖ := by
      calc _ ≤ ‖c0‖ + ‖(ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * c1‖ := norm_add_le _ _
        _ = ‖c0‖ + ‖ee ((h : ℝ) / ((m : ℝ) + 1)) - 1‖ * ‖c1‖ := by rw [norm_mul]
        _ ≤ ‖c0‖ + 2 * ‖c1‖ := by gcongr
    simp only [env]
    split_ifs with hj0
    · have h0 := binc_norm_le_one (M := m) (by omega) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
      have h1 := binc_norm_le_one (M := m) (by omega) y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
      linarith
    · have hj1 : (1 : ℝ) ≤ |(j : ℝ)| := by
        have : (1 : ℤ) ≤ |j| := Int.one_le_abs hj0
        exact_mod_cast this
      have h0 := binc_env (M := m) hm 0 hj hj0 hκ
      have h1 := binc_env (M := m) hm y₀ hj hj0 hκ
      have h0' : ‖c0‖ * |(j : ℝ)| ≤ 1 := by
        have := norm_nonneg c0
        nlinarith
      have h1' : ‖c1‖ * |(j : ℝ)| ≤ 1 := by
        have := norm_nonneg c1
        nlinarith
      rw [le_div_iff₀ (by linarith)]
      have := mul_le_mul_of_nonneg_right hc (by linarith : (0 : ℝ) ≤ |(j : ℝ)|)
      nlinarith
  -- one frequency
  have hEh : ∀ h ∈ sres (m + 1),
      ‖esum (m + 1) N (linLab m B s y₀) h‖ ≤ ∑ j ∈ sres m, env j * ‖G (h + j)‖ := by
    intro h hh
    have hexp : esum (m + 1) N (linLab m B s y₀) h
        = ∑ j ∈ sres m, (binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
            + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1)))
            * G (h + j) := by
      unfold esum
      rw [Finset.sum_congr rfl (fun i _ => linLab_expand hm B s y₀ h i), Finset.sum_comm]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl (fun i _ => ?_)
      congr 2
      push_cast
      ring
    rw [hexp]
    calc _ ≤ ∑ j ∈ sres m, ‖(binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
            + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1)))
            * G (h + j)‖ := norm_sum_le _ _
      _ ≤ ∑ j ∈ sres m, env j * ‖G (h + j)‖ := by
        refine Finset.sum_le_sum (fun j hj => ?_)
        rw [norm_mul]
        exact mul_le_mul_of_nonneg_right (henv h hh j hj) (norm_nonneg _)
  -- the sum of the envelope
  have henv0 : ∀ j, 0 ≤ env j := by
    intro j; simp only [env]; split_ifs
    · norm_num
    · positivity
  have hsumenv : ∑ j ∈ sres m, env j ≤ 9 * LL m := by
    have h0mem : (0 : ℤ) ∈ sres m := by
      unfold sres; rw [Finset.mem_Ico]; omega
    rw [← Finset.add_sum_erase _ _ h0mem]
    have hsub : (sres m).erase 0 ⊆ (Icc 1 m).image (fun k : ℕ => (k : ℤ))
        ∪ (Icc 1 m).image (fun k : ℕ => -(k : ℤ)) := by
      intro j hj
      rw [Finset.mem_erase] at hj
      have hj2 := hj.2
      unfold sres at hj2
      rw [Finset.mem_Ico] at hj2
      rw [Finset.mem_union, Finset.mem_image, Finset.mem_image]
      rcases lt_or_gt_of_ne hj.1 with h | h
      · right; exact ⟨(-j).toNat, by rw [Finset.mem_Icc]; omega, by omega⟩
      · left; exact ⟨j.toNat, by rw [Finset.mem_Icc]; omega, by omega⟩
    have hharm := harm_le m
    have himg1 : ∑ j ∈ (Icc 1 m).image (fun k : ℕ => (k : ℤ)), env j
        = 3 * ∑ k ∈ Icc 1 m, (1 : ℝ) / k := by
      rw [Finset.sum_image (fun x _ y _ hxy => by exact_mod_cast hxy), Finset.mul_sum]
      refine Finset.sum_congr rfl (fun k hk => ?_)
      rw [Finset.mem_Icc] at hk
      simp only [env]
      rw [if_neg (by omega)]
      push_cast
      rw [abs_of_nonneg (Nat.cast_nonneg _)]
      ring
    have himg2 : ∑ j ∈ (Icc 1 m).image (fun k : ℕ => -(k : ℤ)), env j
        = 3 * ∑ k ∈ Icc 1 m, (1 : ℝ) / k := by
      rw [Finset.sum_image (fun x _ y _ hxy => by simp only [neg_inj] at hxy; exact_mod_cast hxy),
        Finset.mul_sum]
      refine Finset.sum_congr rfl (fun k hk => ?_)
      rw [Finset.mem_Icc] at hk
      simp only [env]
      rw [if_neg (by omega)]
      push_cast
      rw [abs_neg, abs_of_nonneg (Nat.cast_nonneg _)]
      ring
    have hle : ∑ j ∈ (sres m).erase 0, env j ≤ 6 * LL m := by
      calc ∑ j ∈ (sres m).erase 0, env j
          ≤ ∑ j ∈ (Icc 1 m).image (fun k : ℕ => (k : ℤ))
              ∪ (Icc 1 m).image (fun k : ℕ => -(k : ℤ)), env j :=
            Finset.sum_le_sum_of_subset_of_nonneg hsub (fun j _ _ => henv0 j)
        _ ≤ ∑ j ∈ (Icc 1 m).image (fun k : ℕ => (k : ℤ)), env j
              + ∑ j ∈ (Icc 1 m).image (fun k : ℕ => -(k : ℤ)), env j := by
            rw [← Finset.sum_union_inter]
            have : 0 ≤ ∑ j ∈ (Icc 1 m).image (fun k : ℕ => (k : ℤ))
                ∩ (Icc 1 m).image (fun k : ℕ => -(k : ℤ)), env j :=
              Finset.sum_nonneg (fun j _ => henv0 j)
            linarith
        _ ≤ 6 * LL m := by rw [himg1, himg2]; linarith
    have : env 0 = 3 := by simp [env]
    rw [this]
    linarith
  have hGshift0 : ∀ j, 0 ≤ ∑ h ∈ sres (m + 1), ‖G (h + j)‖ :=
    fun j => Finset.sum_nonneg (fun _ _ => norm_nonneg _)
  calc ∑ h ∈ sres (m + 1), ‖esum (m + 1) N (linLab m B s y₀) h‖
      ≤ ∑ h ∈ sres (m + 1), ∑ j ∈ sres m, env j * ‖G (h + j)‖ := Finset.sum_le_sum hEh
    _ = ∑ j ∈ sres m, env j * ∑ h ∈ sres (m + 1), ‖G (h + j)‖ := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl (fun j _ => ?_)
        rw [Finset.mul_sum]
    _ ≤ ∑ j ∈ sres m, env j * (7 * m * LL m) :=
        Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hGshift j) (henv0 j))
    _ = (∑ j ∈ sres m, env j) * (7 * m * LL m) := by rw [Finset.sum_mul]
    _ ≤ (9 * LL m) * (7 * m * LL m) :=
        mul_le_mul_of_nonneg_right hsumenv (by positivity)
    _ ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1) := by
        have : (0 : ℝ) ≤ (LL m : ℝ) ^ 2 := by positivity
        nlinarith

end F12B
